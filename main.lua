-- SPDX-License-Identifier: MIT OR WTFPL

local UEHelpers = require("UEHelpers")

local TAG = "[GA10Durability]"
local CONFIG = {
    damage_scale = 0.50,
    repair_delay_seconds = 12,
    repair_hull_per_second = 1,
    repair_hull_ceiling = 65,
    repair_hull_budget = 30,
}

local FULL_HULL = 100
local HEALTH_POLL_MS = 16
local PAWN_SCAN_MS = 250
local REPAIR_TICK_SECONDS = 1
local MISSION_PAWN_PREFIXES = {
    "FlyingPawn_C /Game/ProjectWingman/Maps/LevelStreaming_Production/PersistentLevel.PersistentLevel:PersistentLevel.FlyingPawn_C_",
    "FlyingPawn_C /Game/MagadanFront/Maps/MF_PersistentLevel.MF_PersistentLevel:PersistentLevel.FlyingPawn_C_",
}

local tracked_address = 0
local tracked_name = nil
local sortie = nil
local reported_clock_error = false
local scan_started = false

local function log(message)
    print(string.format("%s %s\n", TAG, message))
end

local function is_valid(object)
    return object ~= nil and object:IsValid()
end

local function read_health(pawn)
    local health = pawn.g_Health
    if type(health) == "number" and health == health and math.abs(health) < math.huge then
        return health
    end
    return nil
end

local function mission_pawn_name(pawn)
    if not is_valid(pawn) then
        return nil
    end
    local name = pawn:GetFullName()
    for _, prefix in ipairs(MISSION_PAWN_PREFIXES) do
        if name:sub(1, #prefix) == prefix then
            return name
        end
    end
end

local function controller_flight_pawn()
    for _, controller in ipairs(FindAllOf("WingmanPlayerController_C") or {}) do
        if is_valid(controller) and controller:IsLocalPlayerController() then
            local pawn = controller:K2_GetPawn()
            if mission_pawn_name(pawn) then
                return pawn
            end
        end
    end
end

local function player_flight_pawn()
    local ok, controlled = pcall(controller_flight_pawn)
    if ok and controlled then
        return controlled, "controller"
    end

    -- The original script observed FlyingPawn_C in the campaign's persistent level.
    -- Require uniqueness so a new sortie cannot accidentally select the previous pawn.
    local candidate = nil
    for _, pawn in ipairs(FindAllOf("FlyingPawn_C") or {}) do
        if mission_pawn_name(pawn) then
            if candidate then
                return nil
            end
            candidate = pawn
        end
    end
    return candidate, "mission instance"
end

local function ga10_anim_instance_for(pawn)
    local owned_mesh_prefix = pawn:GetFullName():match("^%S+ (.+)$") .. ".ThirdPersonModel."
    for _, instance in ipairs(FindAllOf("GA10_AnimBlueprint_C") or {}) do
        if is_valid(instance) then
            local instance_path = instance:GetFullName():match("^GA10_AnimBlueprint_C (.+)$")
            if instance_path and instance_path:sub(1, #owned_mesh_prefix) == owned_mesh_prefix then
                local mesh = instance:GetOuter()
                if is_valid(mesh) then
                    local owner = mesh:GetOuter()
                    if is_valid(owner) and owner:GetAddress() == pawn:GetAddress() then
                        return instance
                    end
                end
            end
        end
    end
end

local function scan_player_pawn()
    if not scan_started then
        scan_started = true
        log("flight scanner running")
    end
    local pawn, detection = player_flight_pawn()
    if not is_valid(pawn) then
        if sortie and not sortie.finished then
            sortie.suspended = true
        end
        return
    end

    local address = pawn:GetAddress()
    local name = pawn:GetFullName()
    if address ~= tracked_address or name ~= tracked_name then
        tracked_address = address
        tracked_name = name
        sortie = nil
        log("flight pawn via " .. detection .. ": " .. name)
    end
    if sortie and sortie.finished then
        return
    end

    local instance = ga10_anim_instance_for(pawn)
    if not instance then
        if sortie then
            sortie.suspended = true
        end
        return
    end

    if sortie then
        return
    end
    local health = read_health(pawn)
    local destroyed = pawn.g_IsDestroyed
    local complete = pawn.MissionCompleteFlag
    local failed = pawn.FailureFlag
    if health == nil or health <= 0 or destroyed == true or complete == true or failed == true then
        return
    end

    sortie = {
        pawn = pawn,
        last_health = health,
        remaining = CONFIG.repair_hull_budget,
        adjusted_hits = 0,
    }
    log(string.format("GA-10 sortie: damage scale %.2f, HULL %.3f, repair budget %.3f, marker %s",
        CONFIG.damage_scale, health, sortie.remaining, instance:GetFullName()))
    if destroyed ~= false or complete ~= false or failed ~= false then
        log(string.format("repair waiting for mission flags: destroyed=%s complete=%s failed=%s",
            tostring(destroyed), tostring(complete), tostring(failed)))
    end
end

local function finish_sortie(state, reason)
    log(string.format("GA-10 sortie ended (%s); unused repair %.3f HULL", reason, state.remaining))
    sortie = { finished = true }
end

local function read_game_time(pawn)
    local statics = UEHelpers.GetGameplayStatics()
    if is_valid(statics) then
        local now = statics:GetTimeSeconds(pawn)
        if type(now) == "number" and now >= 0 and now < math.huge then
            return now
        end
    end
    return nil
end

local function game_time(pawn)
    local ok, now = pcall(read_game_time, pawn)
    if ok and now ~= nil then
        reported_clock_error = false
        return now
    end
    if not reported_clock_error then
        reported_clock_error = true
        log("game clock unavailable; repair paused" .. (ok and "" or ": " .. tostring(now)))
    end
end

local function restart_repair_delay(state, now)
    -- The delay elapses first. The first HULL is earned during the next second.
    state.next_repair = now and (now + CONFIG.repair_delay_seconds + REPAIR_TICK_SECONDS)
end

local function is_current_ga10(pawn)
    local player = player_flight_pawn()
    return is_valid(player) and player:GetAddress() == pawn:GetAddress()
        and ga10_anim_instance_for(pawn) ~= nil
end

local function adjust_damage(state, current_health, now)
    local pawn = state.pawn
    local raw_damage = state.last_health - current_health
    state.last_health = current_health
    restart_repair_delay(state, now)

    if not is_current_ga10(pawn) then
        state.suspended = true
        return
    end
    local adjusted = math.min(FULL_HULL, current_health + raw_damage * (1 - CONFIG.damage_scale))
    pawn.g_Health = adjusted
    local actual = read_health(pawn)
    if actual ~= nil then
        state.last_health = actual
        state.adjusted_hits = state.adjusted_hits + 1
        if state.adjusted_hits <= 3 then
            log(string.format("GA-10 damage: raw %.3f, applied %.3f, HULL %.3f",
                raw_damage, current_health + raw_damage - actual, actual))
        end
    end
end

local function floor_to_float(value)
    -- g_Health is a float. Rounding up here could exceed the remaining repair budget.
    local bytes = string.pack("<f", value)
    local rounded = string.unpack("<f", bytes)
    if rounded <= value then
        return rounded
    end
    local bits = string.unpack("<I4", bytes)
    return (string.unpack("<f", string.pack("<I4", bits - 1)))
end

local function repair_hull(state, health, now)
    local pawn = state.pawn
    if not is_current_ga10(pawn) then
        state.suspended = true
        return
    end

    local repair = math.min(CONFIG.repair_hull_per_second * REPAIR_TICK_SECONDS,
        CONFIG.repair_hull_ceiling - health, state.remaining)
    local target = floor_to_float(health + repair)
    local next_tick = state.next_repair + REPAIR_TICK_SECONDS
    state.next_repair = next_tick > now and next_tick or now + REPAIR_TICK_SECONDS
    if target <= health then
        return
    end

    state.repair_locked = true
    pawn.g_Health = target
    local actual = read_health(pawn)
    if actual == nil then
        log("repair suspended for this sortie: HULL write could not be verified")
        return
    end
    state.repair_locked = false
    state.last_health = actual
    local restored = math.max(0, actual - health)
    state.remaining = math.max(0, state.remaining - restored)
    if restored > 0 then
        log(string.format("GA-10 repair: +%.3f HULL, HULL %.3f, remaining %.3f",
            restored, actual, state.remaining))
    end
end

local function update_hull()
    local state = sortie
    if not state or state.finished then
        return
    end
    local pawn = state.pawn
    if not is_valid(pawn) then
        finish_sortie(state, "pawn unloaded")
        return
    end
    local health = read_health(pawn)
    local destroyed = pawn.g_IsDestroyed
    local mission_complete = pawn.MissionCompleteFlag
    local failed = pawn.FailureFlag
    if destroyed == true or (health ~= nil and health <= 0) then
        finish_sortie(state, "destroyed")
        return
    end
    if mission_complete == true then
        finish_sortie(state, "mission complete")
        return
    end
    if failed == true then
        finish_sortie(state, "mission failed")
        return
    end
    if health == nil then
        state.suspended = true
        return
    end

    local now = game_time(pawn)
    if state.suspended or (now and state.last_time and now < state.last_time) then
        state.suspended = nil
        state.last_health = health
        restart_repair_delay(state, now)
    end
    local time_advanced = now ~= nil and (state.last_time == nil or now > state.last_time)
    state.last_time = now

    if health < state.last_health then
        adjust_damage(state, health, now)
        return
    end
    state.last_health = health

    if not time_advanced or destroyed ~= false or mission_complete ~= false or failed ~= false or state.repair_locked
        or health >= CONFIG.repair_hull_ceiling or state.remaining <= 0 or CONFIG.repair_hull_per_second <= 0 then
        return
    end
    if state.next_repair == nil then
        restart_repair_delay(state, now)
        return
    end
    if now >= state.next_repair then
        repair_hull(state, health, now)
    end
end

local function run_safely(label, callback)
    local last_error = nil
    return function(...)
        local ok, err = pcall(callback, ...)
        if ok then
            last_error = nil
        elseif tostring(err) ~= last_error then
            last_error = tostring(err)
            log(label .. ": " .. last_error)
        end
    end
end

log("v2.0.0 standalone loaded; waiting for local GA-10")
LoopInGameThreadWithDelay(PAWN_SCAN_MS, run_safely("pawn scan error", scan_player_pawn))
LoopInGameThreadWithDelay(HEALTH_POLL_MS, run_safely("HULL update error", update_hull))

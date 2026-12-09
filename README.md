# GA-10 Durability v2.0.0

A standalone UE4SS Lua add-on for the player-flown GA-10 in Project Wingman. It adds armor and limited field repairs. Thanks to aralanche for creating the GA-10 aircraft add-on and granting permission for this project. [Original GA-10 aircraft add-on](https://www.nexusmods.com/projectwingman/mods/809?tab=description)

## English

- **Armor** applies a `0.50` multiplier to incoming HULL loss that leaves the aircraft alive. The script returns half of that loss after the game resolves the hit. Base HULL is 100, and hits the game has already resolved as lethal remain lethal.
- **Field repair** becomes eligible after 12 in-game seconds without damage, then restores up to 1 HULL per second until the aircraft reaches 65 HULL. Another hit restarts the wait. The repair budget is 30 HULL and resets on a new sortie.
- **Scope** is the local player's GA-10. The download contains a Lua script and this README. Install the original aircraft separately.

### Requirements and installation

1. Install UE4SS 4.0.0 and aralanche's GA-10 using their respective instructions. The armor and repair logic was exercised in-game during development on Steam build `16671873`, Unreal Engine `4.27`, and UE4SS `4.0.0` (`30afe5ff`). [UE4SS download](https://github.com/UE4SS-RE/RE-UE4SS/releases/tag/v4.0.0) · [GA-10 download](https://www.nexusmods.com/projectwingman/mods/809?tab=files)
2. Close the game. If updating an older `GA10Durability`, move the existing folder outside `Mods` as a backup. Extract the archive's `GA10Durability` folder into `ProjectWingman/Binaries/Win64/ue4ss/Mods/`. The resulting script path is `Mods/GA10Durability/Scripts/main.lua` relative to `ue4ss`.
3. Open `Mods/mods.txt`. Add `GA10Durability : 1`, or set the existing entry to `1`. Start a sortie in the GA-10 and look for `GA-10 sortie` in `ue4ss/UE4SS.log` to confirm activation.

Run a single HULL-modifying script for the GA-10. Disable overlapping mods such as Regenerating HULL (UE4SS), health locks, or other scripts that adjust damage on the same aircraft. To disable this add-on, close the game and set `GA10Durability : 0`. To uninstall, also remove the `GA10Durability` folder.

## 简体中文

这是《Project Wingman》GA-10 的独立 UE4SS Lua 耐久强化。感谢 aralanche 制作原版 GA-10 并许可本项目。 [原版 GA-10 机体 MOD](https://www.nexusmods.com/projectwingman/mods/809?tab=description)

- **装甲**。游戏结算一次攻击后，若 GA-10 仍然存活，脚本会返还这次损失的一半，相当于 `0.50` 伤害倍率。基础 HULL 为 100，原版判定为致死的攻击仍然致死。
- **战场维修**。连续 12 秒游戏内时间未受伤后才可维修，每秒最多恢复 1 HULL，最高修到 65 HULL。再次受伤会重新计时。每次出击的维修总额度为 30 HULL，新出击恢复额度。
- **生效范围**。仅作用于本机玩家驾驶的 GA-10。压缩包内是 Lua 脚本和本说明，原版机体需单独安装。

### 依赖与安装

1. 按各自说明安装 UE4SS 4.0.0 与 aralanche 的 GA-10。装甲和维修逻辑在开发期间已于 Steam 构建 `16671873`、Unreal Engine `4.27` 和 UE4SS `4.0.0`（`30afe5ff`）组合下进行实机测试。 [UE4SS 下载](https://github.com/UE4SS-RE/RE-UE4SS/releases/tag/v4.0.0) · [GA-10 下载](https://www.nexusmods.com/projectwingman/mods/809?tab=files)
2. 关闭游戏。若已安装旧版 `GA10Durability`，先把旧目录移到 `Mods` 之外备份。将压缩包中的 `GA10Durability` 文件夹解压到 `ProjectWingman/Binaries/Win64/ue4ss/Mods/`，使脚本位于 `ue4ss` 下的 `Mods/GA10Durability/Scripts/main.lua`。
3. 打开 `Mods/mods.txt`，新增 `GA10Durability : 1`，或将已有条目改为 `1`。选择 GA-10 开始出击，在 `ue4ss/UE4SS.log` 中查找 `GA-10 sortie` 即可确认生效。

为 GA-10 保留一套修改 HULL 的脚本。使用本版时请关闭同样作用于 GA-10 的回血、锁血或减伤脚本，例如 Regenerating HULL (UE4SS)。停用时先关闭游戏，将条目改为 `GA10Durability : 0`。卸载时再移除 `GA10Durability` 文件夹。

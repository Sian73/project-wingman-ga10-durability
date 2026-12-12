# GA-10 Durability v2.0.0

[![License: MIT OR WTFPL](https://img.shields.io/badge/License-MIT%20OR%20WTFPL-blue.svg)](#licensing)

A standalone UE4SS Lua add-on for the player-flown GA-10 in Project Wingman. It adds armor and limited field repairs. Thanks to aralanche for creating the GA-10 aircraft add-on and granting permission for this project. [Original GA-10 aircraft add-on](https://www.nexusmods.com/projectwingman/mods/809?tab=description)

## English

### Features

- **Armor** applies a `0.50` multiplier to incoming HULL loss that leaves the aircraft alive. The script returns half of that loss after the game resolves the hit. Base HULL is 100, and hits the game has already resolved as lethal remain lethal.
- **Field repair** becomes eligible after 12 in-game seconds without damage, then restores up to 1 HULL per second until the aircraft reaches 65 HULL. Another hit restarts the wait. The repair budget is 30 HULL and resets on a new sortie.
- **Scope** is the local player's GA-10. Install the original aircraft separately.

### Choose one package

Install [aralanche’s GA-10](https://www.nexusmods.com/projectwingman/mods/809?tab=files) separately for **both** packages. Neither includes aircraft assets. Choose **Standalone** if you already have [UE4SS 4.0.0](https://github.com/UE4SS-RE/RE-UE4SS/releases/tag/v4.0.0). **All-in-One** includes the Windows player runtime for a clean installation. Both use the same Lua script.

**Compatibility:** Preliminary in-game testing by the maintainer has confirmed that [Regenerating HULL](https://github.com/Sian73/project-wingman-regenerating-hull-ue4ss) can run alongside GA-10 Durability when both mods are correctly enabled in UE4SS. However, comprehensive compatibility testing has not been completed. Both mods write to HULL, and their effects may interact. Official game modifiers, including Glass Cannon, have not been tested with this mod. Disable other untested healing, health lock or damage scripts affecting the GA-10. Compatibility reports are welcome via [GitHub Issues](https://github.com/Sian73/project-wingman-ga10-durability/issues). Close the game before making changes. Mods below means `ProjectWingman/Binaries/Win64/ue4ss/Mods/` under the game root.

#### GA10Durability-v2.0.0-Standalone.zip

1. **Install** — Install UE4SS 4.0.0 first. Extract GA10Durability into Mods. Add or update a single line in `Mods/mods.txt` to read `GA10Durability : 1`.
2. **Upgrade** — Back up mods.txt, move the old GA10Durability folder outside Mods and repeat installation. Keep other entries.
3. **Disable** — Set `GA10Durability : 0` in mods.txt.
4. **Uninstall** — Remove that entry and the GA10Durability folder. Keep UE4SS and the aircraft.

#### GA10Durability-v2.0.0-All-in-One.zip

1. **Install** — If Win64 contains dwmapi.dll or ue4ss, stop and check your loader. Never overwrite it. On a clean setup extract the archive into the game root (normally `Steam/steamapps/common/Project Wingman/`), merging ProjectWingman. GA10Durability is enabled by default.
2. **Upgrade** — Use the Standalone upgrade steps to preserve shared settings.
3. **Disable** — Set `GA10Durability : 0` in Mods/mods.txt.
4. **Uninstall** — Follow Standalone removal. Only if this package installed UE4SS and nothing else uses it, back up Win64/ue4ss and remove that folder and its sibling dwmapi.dll. Remove only documentation you extracted. Keep the aircraft.

**Verify** — Check for `Mods/GA10Durability/Scripts/main.lua` and look for `GA-10 sortie` in `ue4ss/UE4SS.log` after starting a GA-10 sortie. Armor and repair were tested during development on Steam build 16671873, UE 4.27 and UE4SS 4.0.0 (30afe5ff).

To enable both mods, use Standalone for the second mod if UE4SS 4.0.0 is already installed. Add or update the following entries in the existing `ue4ss/Mods/mods.txt`. Preserve all other entries and shared UE4SS settings.

```text
GA10Durability : 1
RegeneratingHealthUE4SS : 1
```

### Why I Made This

The real A-10 Thunderbolt II was designed with survivability in mind. Its famous titanium "bathtub" protects the pilot, while additional protection and redundant systems help the aircraft survive battle damage and return home.

Thanks to aralanche, I can fly the GA-10 in *Project Wingman*. However, I noticed that the aircraft's distinctive armor protection and damage tolerance weren't really reflected in its gameplay.

So I decided to make a small durability enhancement myself.

The current version adds damage reduction and a limited field-repair system, with a total repair budget of 30 HULL per sortie. It is intended for **Easy, Normal, and Hard difficulties**.

**I do not recommend using this version on Mercenary difficulty.**

I am currently developing a separate GA-10 enhancement specifically for Mercenary difficulty. The planned version will introduce a combat-earned repair reserve and additional FLARE charges awarded for destroying ground targets, allowing the GA-10 to improve its survivability by doing what an attack aircraft does best.

<a name="licensing"></a>

### Credits, Permission, and Reuse

Special thanks to **aralanche**, creator of the original GA-10 aircraft add-on, for creating the aircraft and explicitly granting me permission to publish my modifications on Nexus Mods, including work developed with AI-assisted tools.

This project was developed with the assistance of OpenAI Codex.

I hope this project contributes something useful to the *Project Wingman* modding community, just as aralanche's work inspired me to create something of my own.

You’re welcome to use, study, modify, improve, and redistribute my original Lua code, including in your own projects. You may choose either the [MIT License](LICENSE) or the [Do What The Fuck You Want To Public License, Version 2](LICENSE-WTFPL) (WTFPL v2).

The `MIT OR WTFPL` license choice applies only to my original Lua code. Install the aircraft separately. Only All-in-One includes UE4SS. See THIRD_PARTY_NOTICES.txt in that archive. Each remains subject to its own terms, and this project grants no rights to third-party code or assets.

**Original GA-10 by aralanche:** https://www.nexusmods.com/projectwingman/mods/809

**Real-world reference:** https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104490/a-10c-thunderbolt-ii/

## 简体中文

### 功能

这是《Project Wingman》GA-10 的独立 UE4SS Lua 耐久强化。感谢 aralanche 制作原版 GA-10 并许可本项目。 [原版 GA-10 机体 MOD](https://www.nexusmods.com/projectwingman/mods/809?tab=description)

- **装甲**。游戏结算一次攻击后，若 GA-10 仍然存活，脚本会返还这次损失的一半，相当于 `0.50` 伤害倍率。基础 HULL 为 100，原版判定为致死的攻击仍然致死。
- **战场维修**。连续 12 秒游戏内时间未受伤后才可维修，每秒最多恢复 1 HULL，最高修到 65 HULL。再次受伤会重新计时。每次出击的维修总额度为 30 HULL，新出击恢复额度。
- **生效范围**。仅作用于本机玩家驾驶的 GA-10。原版机体需单独安装。

### 版本选择

**两包均需单独安装 [aralanche 的原版 GA-10](https://www.nexusmods.com/projectwingman/mods/809?tab=files)**，均不含机体资产。已有 [UE4SS 4.0.0](https://github.com/UE4SS-RE/RE-UE4SS/releases/tag/v4.0.0) 请选 **Standalone 独立包**。首次安装可选 **All-in-One 整合包**，内含 Windows 玩家运行库。两包脚本一致，任选其一。

**兼容性：** 经开发者初步实机测试，在 UE4SS 中正确启用两个 MOD 后，本 MOD 可以与 [Regenerating HULL](https://github.com/Sian73/project-wingman-regenerating-hull-ue4ss) 同时运行，但尚未完成全面兼容性测试。两个 MOD 均会修改 HULL，其效果可能相互影响。尚未验证 Glass Cannon 等游戏官方突变模式与本 MOD 同时启用时的表现。请停用其他未经测试的、影响 GA-10 的锁血、回血或减伤脚本。欢迎通过 [GitHub Issues](https://github.com/Sian73/project-wingman-ga10-durability/issues) 反馈兼容性问题。操作前关闭游戏。下文 Mods 位于游戏根目录的 `ProjectWingman/Binaries/Win64/ue4ss/Mods/`。

#### GA10Durability-v2.0.0-Standalone.zip

1. **安装** — 先安装 UE4SS 4.0.0。将 GA10Durability 文件夹解压到 Mods，在 `Mods/mods.txt` 中新增或修改一行 `GA10Durability : 1`，避免重复。
2. **升级** — 备份 mods.txt，把旧 GA10Durability 文件夹移到 Mods 外，再按安装步骤放入新版本。保留其他条目。
3. **停用** — 在 mods.txt 中改为 `GA10Durability : 0`。
4. **卸载** — 删除对应条目和 GA10Durability 文件夹。保留 UE4SS 与机体。

#### GA10Durability-v2.0.0-All-in-One.zip

1. **安装** — 若 Win64 中已有 dwmapi.dll 或 ue4ss 文件夹，请先确认加载器来源，切勿覆盖。全新安装时将整包解压到游戏根目录（通常为 `Steam/steamapps/common/Project Wingman/`），合并 ProjectWingman 文件夹。脚本默认启用。
2. **升级** — 按独立包升级步骤更新脚本，保留共享设置。
3. **停用** — 在 Mods/mods.txt 中改为 `GA10Durability : 0`。
4. **卸载** — 先按独立包步骤移除脚本。仅当运行库由本包安装且没有其他 MOD 依赖时，备份 Win64 下的 ue4ss 后再移除该文件夹及同级 dwmapi.dll。仅清理本包解压出的文档，保留机体。

**验证** — 确认 `Mods/GA10Durability/Scripts/main.lua` 存在。驾驶 GA-10 出击后，在 `ue4ss/UE4SS.log` 查找 `GA-10 sortie`。装甲和维修逻辑在开发期间已于 Steam 构建 16671873、UE 4.27、UE4SS 4.0.0（30afe5ff）组合下实测。

如需同时启用两个 MOD，在已有 UE4SS 4.0.0 的情况下，第二个 MOD 应使用 Standalone 独立包。在现有 `ue4ss/Mods/mods.txt` 中添加或修改以下启用项，保留其他条目及共享 UE4SS 设置。

```text
GA10Durability : 1
RegeneratingHealthUE4SS : 1
```

### 我为什么制作这个 MOD

现实中的 A-10“雷电 II”攻击机，在设计之初就十分重视战场生存能力。它最具代表性的设计之一，就是保护飞行员的钛合金“浴缸”式装甲。此外，飞机还通过重要系统防护、冗余设计等方式，提高受损后的生存与返航能力。

感谢 aralanche 制作的 GA-10 MOD，让我得以在《Project Wingman》中驾驶这架经典攻击机。不过，我发现，GA-10 在游戏中并没有充分体现现实中 A-10 特有的装甲防护和抗损伤能力。

所以，我决定自己做一个简单的耐久强化脚本。

目前版本增加了减伤和有限的战场维修机制，每次出击拥有总计 30 HULL 的维修额度，主要面向**简单、普通和困难难度**设计。

**我不建议在佣兵难度下使用当前版本。**

目前，我正在开发另一套专门面向佣兵难度的 GA-10 强化 MOD。计划中的新版本将允许玩家通过击毁地面目标积累维修储备，并获得额外的 FLARE 热诱弹使用次数，让攻击机通过完成自己最擅长的对地攻击任务，获得继续留在战场上的生存能力。

### 致谢、授权与二次开发

特别感谢 **aralanche** 制作了原版 GA-10 机体 MOD，并明确授权我在 Nexus Mods 发布修改成果，同时允许我使用 AI 辅助工具进行开发。

本项目使用 OpenAI Codex 辅助开发。

正如 aralanche 的作品启发了我进行自己的创作一样，我也希望自己的工作能够为《Project Wingman》的 MOD 社区带来一些新的玩法和思路。

**欢迎任何人自由使用、研究、修改、改进及再发布本项目中由我原创的 Lua 代码。** 你可以任选 [MIT 许可证](LICENSE) 或 [WTFPL 第二版](LICENSE-WTFPL)（Do What The Fuck You Want To Public License）。你可以将它用于自己的项目，也可以继续开发我没有完成的功能。

`MIT OR WTFPL` 双许可仅适用于我原创的 Lua 代码。机体需单独安装。仅整合包附带 UE4SS，详见包内 THIRD_PARTY_NOTICES.txt。第三方内容分别遵循各自的许可条款。本项目不授予第三方代码或资产的使用或再分发权。

**原版 GA-10 MOD：** https://www.nexusmods.com/projectwingman/mods/809

**现实 A-10 参考资料（美国空军）：** https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104490/a-10c-thunderbolt-ii/

BRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRR

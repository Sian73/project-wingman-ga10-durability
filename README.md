# GA-10 Durability v2.0.0

[![License: MIT OR WTFPL](https://img.shields.io/badge/License-MIT%20OR%20WTFPL-blue.svg)](#licensing)

A standalone UE4SS Lua add-on for the player-flown GA-10 in Project Wingman. It adds armor and limited field repairs. Thanks to aralanche for creating the GA-10 aircraft add-on and granting permission for this project. [Original GA-10 aircraft add-on](https://www.nexusmods.com/projectwingman/mods/809?tab=description)

## English

### Features

- **Armor** applies a `0.50` multiplier to incoming HULL loss that leaves the aircraft alive. The script returns half of that loss after the game resolves the hit. Base HULL is 100, and hits the game has already resolved as lethal remain lethal.
- **Field repair** becomes eligible after 12 in-game seconds without damage, then restores up to 1 HULL per second until the aircraft reaches 65 HULL. Another hit restarts the wait. The repair budget is 30 HULL and resets on a new sortie.
- **Scope** is the local player's GA-10. The download contains a Lua script and this README. Install the original aircraft separately.

### Requirements and installation

1. Install UE4SS 4.0.0 and aralanche's GA-10 using their respective instructions. The armor and repair logic was exercised in-game during development on Steam build `16671873`, Unreal Engine `4.27`, and UE4SS `4.0.0` (`30afe5ff`). [UE4SS download](https://github.com/UE4SS-RE/RE-UE4SS/releases/tag/v4.0.0) · [GA-10 download](https://www.nexusmods.com/projectwingman/mods/809?tab=files)
2. Close the game. If updating an older `GA10Durability`, move the existing folder outside `Mods` as a backup. Extract the archive's `GA10Durability` folder into `ProjectWingman/Binaries/Win64/ue4ss/Mods/`. The resulting script path is `Mods/GA10Durability/Scripts/main.lua` relative to `ue4ss`.
3. Open `Mods/mods.txt`. Add `GA10Durability : 1`, or set the existing entry to `1`. Start a sortie in the GA-10 and look for `GA-10 sortie` in `ue4ss/UE4SS.log` to confirm activation.

Run a single HULL-modifying script for the GA-10. Disable overlapping mods such as Regenerating HULL (UE4SS), health locks, or other scripts that adjust damage on the same aircraft. To disable this add-on, close the game and set `GA10Durability : 0`. To uninstall, also remove the `GA10Durability` folder.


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

The `MIT OR WTFPL` license choice applies only to my original Lua code. Install aralanche's GA-10 and UE4SS separately. Neither is included in this download. Each remains subject to its own terms, and this project grants no rights to third-party code or assets.

**Original GA-10 by aralanche:** https://www.nexusmods.com/projectwingman/mods/809

**Real-world reference:** https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104490/a-10c-thunderbolt-ii/

## 简体中文

### 功能

这是《Project Wingman》GA-10 的独立 UE4SS Lua 耐久强化。感谢 aralanche 制作原版 GA-10 并许可本项目。 [原版 GA-10 机体 MOD](https://www.nexusmods.com/projectwingman/mods/809?tab=description)

- **装甲**。游戏结算一次攻击后，若 GA-10 仍然存活，脚本会返还这次损失的一半，相当于 `0.50` 伤害倍率。基础 HULL 为 100，原版判定为致死的攻击仍然致死。
- **战场维修**。连续 12 秒游戏内时间未受伤后才可维修，每秒最多恢复 1 HULL，最高修到 65 HULL。再次受伤会重新计时。每次出击的维修总额度为 30 HULL，新出击恢复额度。
- **生效范围**。仅作用于本机玩家驾驶的 GA-10。压缩包内是 Lua 脚本和本说明，原版机体需单独安装。

### 依赖与安装

1. 按各自说明安装 UE4SS 4.0.0 与 aralanche 的 GA-10。装甲和维修逻辑在开发期间已于 Steam 构建 `16671873`、Unreal Engine `4.27` 和 UE4SS `4.0.0`（`30afe5ff`）组合下进行实机测试。 [UE4SS 下载](https://github.com/UE4SS-RE/RE-UE4SS/releases/tag/v4.0.0) · [GA-10 下载](https://www.nexusmods.com/projectwingman/mods/809?tab=files)
2. 关闭游戏。若已安装旧版 `GA10Durability`，先把旧目录移到 `Mods` 之外备份。将压缩包中的 `GA10Durability` 文件夹解压到 `ProjectWingman/Binaries/Win64/ue4ss/Mods/`，使脚本位于 `ue4ss` 下的 `Mods/GA10Durability/Scripts/main.lua`。
3. 打开 `Mods/mods.txt`，新增 `GA10Durability : 1`，或将已有条目改为 `1`。选择 GA-10 开始出击，在 `ue4ss/UE4SS.log` 中查找 `GA-10 sortie` 即可确认生效。

为 GA-10 保留一套修改 HULL 的脚本。使用本版时请关闭同样作用于 GA-10 的回血、锁血或减伤脚本，例如 Regenerating HULL (UE4SS)。停用时先关闭游戏，将条目改为 `GA10Durability : 0`。卸载时再移除 `GA10Durability` 文件夹。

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

`MIT OR WTFPL` 双许可仅适用于我原创的 Lua 代码。本下载包不含 aralanche 的 GA-10 机体 MOD 或 UE4SS，两者均需单独安装，并分别遵循各自的许可条款。本项目不授予第三方代码或资产的使用或再分发权。

**原版 GA-10 MOD：** https://www.nexusmods.com/projectwingman/mods/809

**现实 A-10 参考资料（美国空军）：** https://www.af.mil/About-Us/Fact-Sheets/Display/Article/104490/a-10c-thunderbolt-ii/

BRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRRR

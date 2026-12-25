# Burnout 3: Takedown on Android phones with Vulkan 1.1

An unofficial modification of [Takedawn](https://github.com/xenophobentx/takedawn) 0.3.1, the native port of Burnout 3 made by static recompilation. It makes the game start and run well on phones Takedawn does not support, such as those with a Mali GPU and only Vulkan 1.1.

![Race](docs/port-screenshots/race-1.jpg)

| | |
|---|---|
| ![](docs/port-screenshots/race-2.jpg) | ![](docs/port-screenshots/race-3.jpg) |
| ![](docs/port-screenshots/race-4.jpg) | ![](docs/port-screenshots/race-5.jpg) |

All pictures were taken on the phones. The red bar shows only during automated tests.

## What is different from Takedawn

- **Vulkan 1.1**: stand-ins for the Vulkan 1.3 calls the renderer needs.
- **Game and renderer side by side**: each on its own fast core instead of taking turns (`RECOMP_ASYNC_KICK`, on by default on Android). Sent to the toolkit as [xboxrecomp#16](https://github.com/xenophobentx/xboxrecomp/pull/16).
- **Threads placed by core**: sound and the rest go to the remaining cores.
- **NEON sound mixing** and a fix for noisy pixels at the picture's edges on Mali.

| Phone | fps in a race, taking turns | side by side |
|---|---|---|
| Redmi Note 11 Pro (Helio G96, Mali-G57, Vulkan 1.1) | 16 | 42 |
| Xiaomi 2510ERA8BG (Snapdragon SM7635, Adreno 810, Vulkan 1.3) | 48-51 | 60 (the game's cap) |

## Install

1. Install the APK from Releases (Android 13 or newer, arm64).
2. Start it and pick a disc image of **your own** copy: the European En/Es/Nl/Sv edition. The app copies the game's data from it.

No game data is in this repository or in the APK.

## Build

`build-vk11.sh` builds the APK. The code generated from the disc is not in the repository; make it with `regen.sh` from your own disc. The original documentation is in [README-takedawn.md](README-takedawn.md) and [docs/](docs/).

## Thanks to

This project is a small layer on other people's work:

- **[Takedawn](https://github.com/xenophobentx/takedawn)** by xenophobentx and its [contributors](CONTRIBUTORS.md): the Burnout 3 port itself, its Android app, touch controls and installer.
- **[xboxrecomp](https://github.com/sp00nznet/xboxrecomp)** by sp00nznet and its [contributors](xboxrecomp/CONTRIBUTORS.md): the Xbox recompiler and runtime, used here through [Takedawn's fork](https://github.com/xenophobentx/xboxrecomp).
- **[xemu](https://github.com/xemu-project/xemu)**: the sound processor and GPU register code.
- **SDL2, glslang, Dear ImGui, ncnn, Real-ESRGAN, libadrenotools**: see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
- **Criterion Games and Electronic Arts**: the game.

The changes were written with AI assistance (Claude).

## Licence

MIT, as Takedawn and xboxrecomp ([LICENSE](LICENSE)); the parts from xemu are LGPL-2.1-or-later ([xboxrecomp/NOTICE](xboxrecomp/NOTICE)). Not affiliated with or endorsed by Electronic Arts, Criterion Games or Microsoft. Burnout is a trademark of Electronic Arts.

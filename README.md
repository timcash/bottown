# Bottown

Pilot a mech through destructible cities, fight through fortified crossings and hunt the boss on each planet. Cave minibosses drop weapons. Walk over a weapon to equip it or leave it behind to keep your current gun.

## Install and play

Download a build below or visit [all releases](https://github.com/timcash/bottown/releases). No GitHub account, compiler or game launcher is required.

| Platform | Latest build | Launch |
| --- | --- | --- |
| Apple Silicon, macOS 15+ | [Download for Mac](https://github.com/timcash/bottown/releases/latest/download/Bottown-macos-arm64.tar.gz) | Extract and open Bottown.app. The app is ad hoc signed and macOS may prompt you. |
| Windows x64 | [Download for Windows](https://github.com/timcash/bottown/releases/latest/download/Bottown-windows-x86_64.zip) | Extract and run Bottown.exe. This experimental build is unsigned and supports keyboard and mouse. Live audio is unavailable. |
| Linux x86-64 | [Download for Linux](https://github.com/timcash/bottown/releases/latest/download/Bottown-linux-x86_64.tar.gz) | Extract into a folder and run `./Bottown` with X11 and Vulkan. |
| Steam Deck | [Download for SteamOS](https://github.com/timcash/bottown/releases/latest/download/Bottown-linux-x86_64.tar.gz) | Extract in Desktop Mode. Add `Bottown` to Steam as a non-Steam game and leave Proton off. |

For automatic installation or updates, close Bottown and use one of these installers. Both check the archive against its SHA-256 file.

**macOS, Linux and Steam Deck** · [Review the installer](install.sh)

```sh
curl -fsSL https://raw.githubusercontent.com/timcash/bottown/main/install.sh | bash
```

**Windows PowerShell** · [Review the installer](install.ps1)

```powershell
Invoke-RestMethod https://raw.githubusercontent.com/timcash/bottown/main/install.ps1 | Invoke-Expression
```

## Controls

The AI plays until you take control. Move either stick or use WASD to jump in. After three minutes without input, the pilot takes over again.

| Action | Keyboard | Steam Deck |
| --- | --- | --- |
| Walk | WASD | Left stick |
| Aim manually | Arrow keys | Right stick |
| Boost | C | L2 |
| Shield | Space | L1 |
| Missiles | Shift | R1 |
| Trigger | F | R2 |
| Pause and settings | Esc | Menu |

This repository contains public downloads, checksums and installers. GitHub's automatic source archives contain these instructions and the installers only. Choose the build for your platform to play.

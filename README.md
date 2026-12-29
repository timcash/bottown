# BOT TOWN

[![BOT TOWN · Watch the comic trailer](https://timcash.github.io/bottown/comic-cover.jpg)](https://timcash.github.io/#preview)

**[Play in your browser](https://timcash.github.io/play.html)** · [Watch the 38-second trailer](https://timcash.github.io/bottown/bot-town-preview.mp4) · [Download](#install-and-play) · [Changelog](#changelog) · [Give feedback](#give-feedback)

A tank is charging its beam. The building in front of you will take the first hit. Do you hold the shield for the second shot or dash through the wall and close the distance?

Pilot a mech through fortified cities. Hunt the boss, raid a cave for a new weapon, and decide whether to keep it. The AI pilot can take over when you step away.

## Changelog

### December 29 · Earth campaign preview

[Try it on the web](https://timcash.github.io/). The latest downloadable version is still **v0.27.0**.

- Follow the descent from the globe through a 128 km terrain survey to a 396 m mission map. Occupied ground is red, water is blue and trees are green.
- Fight across nine Earth regions, from the Mississippi Delta to the Kenya Rift. Real elevation profiles shape the terrain. Bases, crossings and combat routes are fictional.
- Face the Carapace and Ascended alongside the industrial forces. Watch the approach for intel on the local defenders and boss.
- The [new trailer](https://timcash.github.io/#preview) shows a cave ambush, a flamethrower pickup and the moment a boss exposes its core.

### Download history

| Version | What changed |
| --- | --- |
| [v0.27.0](https://github.com/timcash/bottown/releases/tag/v0.27.0) | Bosses, tracked minibosses and plasma tanks can shoot through the buildings you use for cover. |
| [v0.26.1](https://github.com/timcash/bottown/releases/tag/v0.26.1) | Your weapon survives death, travel and relaunches. Defeat a cave miniboss and walk over its drop to swap weapons. |
| [v0.26.0](https://github.com/timcash/bottown/releases/tag/v0.26.0) | Tougher turrets defend fortified crossings. Clear the defenders and nearby miniboss before pushing north. |
| v0.25.1 | First public builds for Mac, Windows, Linux and Steam Deck. |

[All releases and checksums](https://github.com/timcash/bottown/releases)

## Give feedback

[Search existing reports](https://github.com/timcash/bottown/issues) first. If someone has the same problem, add a comment with your setup. Sign in to GitHub to open a new issue.

- [Report a bug](https://github.com/timcash/bottown/issues/new?title=Bug%20%E2%80%94%20&body=Version%20and%20device%3A%0AMap%20and%20weapon%3A%0ASteps%3A%0AExpected%3A%0AObserved%3A) with the version, platform or browser, controls and the steps that reproduce it.
- [Report a balance or AI problem](https://github.com/timcash/bottown/issues/new?title=Balance%20%E2%80%94%20&body=Version%20and%20device%3A%0AMap%20and%20loadout%3A%0AEnemy%3A%0AHuman%20or%20AI%20pilot%3A%0AWhat%20happened%3A) with your weapon, enemy, location and whether you or the AI was driving.
- [Suggest a change](https://github.com/timcash/bottown/issues/new?title=Idea%20%E2%80%94%20) by describing the moment in the game you want to improve.

Short clips help. Issues are public, so crop out private information before uploading.

## Install and play

Download a build below or visit [all releases](https://github.com/timcash/bottown/releases). No GitHub account, compiler or game launcher is required.

| Platform | Latest build | Launch |
| --- | --- | --- |
| Apple Silicon, macOS 15+ | [Download for Mac](https://github.com/timcash/bottown/releases/latest/download/Bottown-macos-arm64.tar.gz) | Extract and open Bottown.app. The app is ad hoc signed and macOS may prompt you. |
| Windows x64 | [Download for Windows](https://github.com/timcash/bottown/releases/latest/download/Bottown-windows-x86_64.zip) | Extract and run Bottown.exe. This experimental build is unsigned and supports keyboard and mouse. Live audio is unavailable. |
| Linux x86-64 | [Download for Linux](https://github.com/timcash/bottown/releases/latest/download/Bottown-linux-x86_64.tar.gz) | Extract into a folder and run `./Bottown` with X11 and Vulkan. |
| Steam Deck | [Download for SteamOS](https://github.com/timcash/bottown/releases/latest/download/Bottown-linux-x86_64.tar.gz) | Extract in Desktop Mode. Add `Bottown` to Steam as a non-Steam game and leave Proton off. |

For automatic installation or updates, close BOT TOWN and use one of these installers. Both check the archive against its SHA-256 file.

**macOS, Linux and Steam Deck** · [Review the installer](install.sh)

```sh
curl -fsSL https://raw.githubusercontent.com/timcash/bottown/main/install.sh | bash
```

**Windows PowerShell** · [Review the installer](install.ps1)

```powershell
Invoke-RestMethod https://raw.githubusercontent.com/timcash/bottown/main/install.ps1 | Invoke-Expression
```

## Controls

In the browser, press **P** for controls, **G** for fullscreen and **M** for sound. On a phone, use the left stick to move and drag on the battlefield to aim.

### Downloadable game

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

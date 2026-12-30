# BOT TOWN

**[Play in your browser](https://timcash.github.io/play.html)** · [Install and play](#install-and-play) · [Give feedback](#give-feedback) · [Controls](#controls) · [Changelog](#changelog)

Pilot a mech through fortified cities, raid caves for new weapons and hunt the boss. Move to take over from the AI.

**Playing on a phone?** Open [the game](https://timcash.github.io/play.html) and choose **Install** in the controller menu. On iPhone, open it in Safari and choose **Share → Add to Home Screen**. Launch once while online to cache the game for offline play.

## Install and play

Download a build below or visit [all releases](https://github.com/timcash/bottown/releases). No GitHub account, compiler or game launcher is required.

| Platform | Latest build | Launch |
| --- | --- | --- |
| Apple Silicon, macOS 15+ | [Download for Mac](https://github.com/timcash/bottown/releases/latest/download/Bottown-macos-arm64.tar.gz) | Extract and open Bottown.app. The app is ad hoc signed and macOS may prompt you. |
| Windows x64 | [Download for Windows](https://github.com/timcash/bottown/releases/latest/download/Bottown-windows-x86_64.zip) | Extract and run Bottown.exe. This experimental build is unsigned and supports keyboard and mouse. Live audio is unavailable. |
| Linux x86-64 | [Download for Linux](https://github.com/timcash/bottown/releases/latest/download/Bottown-linux-x86_64.tar.gz) | Extract into a folder and run `./Bottown` with X11 and Vulkan. |
| Steam Deck | [Download for SteamOS](https://github.com/timcash/bottown/releases/latest/download/Bottown-linux-x86_64.tar.gz) | Extract in Desktop Mode. Add `Bottown` to Steam as a non-Steam game and leave Proton off. |

### Install or update from a terminal

Close BOT TOWN before installing or updating. Both installers download the latest build for your device and verify its SHA-256 checksum. Run the same command again to update.

**macOS, Linux and Steam Deck** · [Read install.sh](install.sh)

```sh
curl -fsSL https://raw.githubusercontent.com/timcash/bottown/main/install.sh | bash
```

On Mac, open `~/Applications/Bottown.app`. On Linux or Steam Deck, run `~/Games/Bottown/Bottown`. On Deck, use Desktop Mode to add that file to Steam.

**Windows PowerShell** · [Review the installer](install.ps1)

```powershell
Invoke-RestMethod https://raw.githubusercontent.com/timcash/bottown/main/install.ps1 | Invoke-Expression
```

Launch **Bottown** from Start or open `%LOCALAPPDATA%\Programs\Bottown\Bottown.exe`.

**Downloaded a ZIP with just instructions and installers?** GitHub's automatic “Source code” archives contain this page and the installers. Choose the download for your platform in the table above.

## Give feedback

1. [Search GitHub Issues](https://github.com/timcash/bottown/issues?q=is%3Aissue) and sign in. If you find the same problem, add a comment with your setup and what happened.
2. Otherwise, open a report below. Give it a short title that describes the moment in the game. Fill in what you know and submit the issue.
3. Add a screenshot or short clip if it helps. Issues are public, so crop out private information. Return to the issue to answer questions or confirm a fix.

| What happened? | What helps us reproduce it |
| --- | --- |
| [Report a bug or installation problem](https://github.com/timcash/bottown/issues/new?title=Bug%20%E2%80%94%20&body=Game%20version%20or%20web%3A%20%0ADevice%20and%20OS%3A%20%0ABrowser%20if%20playing%20online%3A%20%0AController%2C%20touch%20or%20keyboard%3A%20%0AMap%20and%20loadout%3A%20%0ASteps%20to%20reproduce%3A%20%0AExpected%20result%3A%20%0AActual%20result%20or%20exact%20error%3A%20%0A) | Include your device, download or browser, steps, expected result and the exact error. |
| [Report a balance or AI problem](https://github.com/timcash/bottown/issues/new?title=Balance%20%E2%80%94%20&body=Game%20version%20or%20web%3A%20%0ADevice%20and%20OS%3A%20%0ABrowser%20if%20playing%20online%3A%20%0AController%2C%20touch%20or%20keyboard%3A%20%0AMap%20and%20loadout%3A%20%0AHuman%20or%20AI%20pilot%3A%20%0AEnemy%20and%20location%3A%20%0AWhat%20happened%3A%20%0AWhat%20you%20expected%3A%20%0A) | Name the map, weapon, enemy and who was driving. Tell us what felt unfair or surprising. |
| [Suggest a change](https://github.com/timcash/bottown/issues/new?title=Idea%20%E2%80%94%20&body=Moment%20in%20the%20game%3A%20%0AWhat%20you%20want%20to%20do%3A%20%0AWhy%20it%20would%20help%3A%20%0A) | Describe the moment you want to improve and what you wish you could do. |

**Illustrative report** — “On Steam Deck, the AI pilot drove into the bridge wall on SURGE three times. I could cross with the left stick. I was using artillery on v0.27.0.”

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

## Changelog

### December 29 · Earth campaign preview

[Try it on the web](https://timcash.github.io/). See the download history below for current builds.

- Follow the descent from the globe through a 128 km terrain survey to a 396 m mission map. Occupied ground is red, water is blue and trees are green.
- Fight across nine Earth regions, from the Mississippi Delta to the Kenya Rift. Real elevation profiles shape the terrain. Bases, crossings and combat routes are fictional.
- Face the Carapace and Ascended alongside the industrial forces. Watch the approach for intel on the local defenders and boss.
- The [new trailer](https://timcash.github.io/#preview) shows a cave ambush, a flamethrower pickup and the moment a boss exposes its core.

### Download history

| Version | What changed |
| --- | --- |
| [v0.28.1](https://github.com/timcash/bottown/releases/tag/v0.28.1) | Corrects a pilot issue in v0.28.0 that prevented artillery from sidestepping guard fire while aiming at a turret. Includes the updated Mac and Linux audio. [Watch the trailer](https://github.com/timcash/bottown/releases/download/v0.28.1/BOT-TOWN.mp4) |
| [v0.28.0](https://github.com/timcash/bottown/releases/tag/v0.28.0) | Weapons react to heat, charge and movement on Mac and Linux. The artillery sidestep was inactive in this build and is fixed in v0.28.1. [Watch the trailer](https://github.com/timcash/bottown/releases/download/v0.28.0/BOT-TOWN.mp4) |
| [v0.27.0](https://github.com/timcash/bottown/releases/tag/v0.27.0) | Bosses, tracked minibosses and plasma tanks can shoot through the buildings you use for cover. |
| [v0.26.1](https://github.com/timcash/bottown/releases/tag/v0.26.1) | Your weapon survives death, travel and relaunches. Defeat a cave miniboss and walk over its drop to swap weapons. |
| [v0.26.0](https://github.com/timcash/bottown/releases/tag/v0.26.0) | Tougher turrets defend fortified crossings. Clear the defenders and nearby miniboss before pushing north. |
| v0.25.1 | First public builds for Mac, Windows, Linux and Steam Deck. |

[All releases and checksums](https://github.com/timcash/bottown/releases)

[Watch the gameplay trailer](https://timcash.github.io/#preview)

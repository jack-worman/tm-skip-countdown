# Skip Countdown

> [!WARNING]
> **Archived: this plugin doesn't work.** Trackmania holds every spawn for 1.5 seconds itself. In tests in November 2026, the car's start landed about 1.5 s after the spawn whatever start time the plugin passed: the game's own, now, or 1.5 s and 3 s in the past. The mode's `SpawnDelayDuration` and `UnspawnAnimDuration` were already 0. A plugin can't shorten the countdown without patching the game's code.

An [Openplanet](https://openplanet.dev) plugin for Trackmania (2020) that tried to shorten or remove the 3-2-1 countdown before the car can drive, so restarts would be quicker.

## How it was meant to work

The game mode spawns the car with a start time 1.5 seconds in the future. The plugin intercepts that spawn and makes it again with the start time you set. The race timer still starts when the car can drive, so your times don't change, and ghosts stay in sync.

It only changes two game modes, both of which take race times from when the car can drive:

- Campaign mode: the official campaign, Track of the Day and club campaigns.
- Play map, for maps you play from **Local**.

Other modes, such as stunt, Royal Time Attack and multiplayer modes, also time sessions, segments or rounds from the start they planned, so a shorter countdown would give you extra time or wrong times. The plugin leaves their countdown alone, including in games you host. Online servers run their own game mode, so their countdown stays as it is too.

Both supported modes upload your records for maps on Nadeo's servers. Nobody has checked yet whether Nadeo's record validation accepts runs with a shortened countdown.

## Settings

| Setting | Default | What it does |
|---|---|---|
| Countdown (ms) | 0 | How long the car waits at the start, from 0 to 1500 (the game's own value). |
| Also in campaign mode | On | Campaign mode runs the official campaign, Track of the Day and club campaigns. Turn it off to keep the normal countdown there. |

## Install

1. Download `SkipCountdown.op` from the [latest release](https://github.com/jack-worman/tm-skip-countdown/releases/latest) into `%USERPROFILE%\OpenplanetNext\Plugins\`. Or copy `info.toml` and `main.as` into `%USERPROFILE%\OpenplanetNext\Plugins\SkipCountdown\`.
2. Openplanet loads unsigned plugins only in developer mode. In the Openplanet overlay, choose **Developer → Signature Mode → Developer**.
3. Load the plugin from **Developer → Load plugin**, or restart the game.

## Releasing

Set `version` in `info.toml`, then push a matching tag, such as `v1.0.1`. CI type-checks the plugin and attaches `SkipCountdown.op` to a new GitHub release.

## License

[MIT](LICENSE)

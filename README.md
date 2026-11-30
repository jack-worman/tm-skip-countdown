# Skip Countdown

An [Openplanet](https://openplanet.dev) plugin for Trackmania (2020) that shortens or removes the 3-2-1 countdown before the car can drive, so restarts are quicker.

## How it works

The game mode spawns the car with a start time 1.5 seconds in the future. The plugin intercepts that spawn and makes it again with the start time you set. The race timer still starts when the car can drive, so your times don't change, and ghosts stay in sync.

It only works where the game mode runs on your own machine: the campaign, Track of the Day, club campaigns and local play. Online servers run their own game mode, so their countdown stays as it is.

## Settings

| Setting | Default | What it does |
|---|---|---|
| Countdown (ms) | 0 | How long the car waits at the start, from 0 to 1500 (the game's own value). |
| Also in campaign mode | On | Campaign mode runs the official campaign, Track of the Day and club campaigns, which upload your records. Turn it off to keep the normal countdown there. |

## Install

1. Copy `info.toml` and `main.as` to `%USERPROFILE%\OpenplanetNext\Plugins\SkipCountdown\`.
2. Openplanet loads unsigned plugins only in developer mode. In the Openplanet overlay, choose **Developer → Signature Mode → Developer**.
3. Load the plugin from **Developer → Load plugin**, or restart the game.

## License

[MIT](LICENSE)

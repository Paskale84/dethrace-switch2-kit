# Dethrace for Nintendo Switch 2

Scripts and a small patch to build [alexart878/dethrace-switch](https://github.com/alexart878/dethrace-switch),
the Nintendo Switch port of [Dethrace](https://github.com/dethrace-labs/dethrace) (Carmageddon),
as Switch 2 homebrew for kaiHEN.

The only source change is `audio-fix.patch`, in `src/harness/audio/miniaudio.c`. It addresses crackling audio:

- **Gaps in the sound** (short silences many times per second, even with the car standing still): audio is now
  produced at 48000 Hz, the console's native rate, in 20 ms blocks (960 samples), and SDL is no longer allowed
  to change the format behind the code's back.
- **Loud peaks wrapping around:** the volume is lowered to 80% and samples are clamped before the 16-bit
  conversion.

The same change has been proposed to the original port as [pull request #3](https://github.com/alexart878/dethrace-switch/pull/3).

**Status:** tested on real hardware: the game runs and the audio is clean.

This repository **contains no game, game data or binaries**: you need the files from your own original copy.

## Building (Linux or WSL, with git and Docker)

    bash build.sh

If Docker requires root: `sudo bash build.sh`. The results are `out/dethrace.nro` and `out/config.txt`.

## SD card

    /switch/dethrace/dethrace.nro
    /switch/dethrace/config.txt
    /switch/dethrace/DATA/ ...     (with the rest of your Carmageddon installation)

## Settings

Edit `config.txt`. Note that with `novoodoo=false` (the default) the game already runs at 640x480,
whatever the value of `hires`.

## Controls

| Action | Button |
|---|---|
| Steer | Left stick |
| Accelerate / brake | ZR / ZL (or D-pad up / down) |
| Camera | Right stick |
| Screen size | D-pad left / right |
| Pause / back | - |
| Confirm (menus) | + |

The other buttons send keys of the PC version: A = Space, B = B, X = X, Y = Y, L = L, R = R.

## Warning

Using a modified console can get you banned online, and homebrew can damage it.
Use at your own risk, with no warranty. Not affiliated with Nintendo or the game rights holders.

## Thanks

A big thank you to all the developers whose work made this possible. This repository only adds a small fix
and a few scripts on top of what they built. See also [THANKS.md](THANKS.md).

- [alexart878](https://github.com/alexart878/dethrace-switch): the Nintendo Switch port this is built from
- [dethrace-labs](https://github.com/dethrace-labs/dethrace) and contributors: Dethrace
- [madebr](https://github.com/madebr): license contribution to the Switch port
- Argonaut Software: BRender, the 3D engine
- [ouncebrew](https://github.com/ouncebrew): kaiHEN, libounce, ounce-devkit
- [devkitPro](https://devkitpro.org) and [switchbrew](https://github.com/switchbrew/libnx): devkitA64 and libnx
- [SDL](https://libsdl.org), [miniaudio](https://miniaud.io) and [Mesa](https://mesa3d.org)
- **Claude** (Anthropic): wrote the audio fix and these build scripts; building and console testing were done by the repository author

## License

GPL-3.0 (see `LICENSE`), same as Dethrace. BRender is under the MIT license.

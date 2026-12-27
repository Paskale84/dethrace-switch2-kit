# Dethrace for Nintendo Switch 2

Patches and scripts to build [Dethrace](https://github.com/dethrace-labs/dethrace) (Carmageddon)
as Switch 2 homebrew for kaiHEN.

**Status:** it compiles; it has not yet been confirmed working on a console.

This repository **contains no game, game data or binaries**: you need the files from your own original copy.

## Building (Linux or WSL, with git and Docker)

    bash build.sh

If Docker requires root: `sudo bash build.sh`. The result is `out/dethrace.nro`.

## SD card

    /switch/dethrace/dethrace.nro
    /switch/dethrace/DATA/ ...     (with the rest of your Carmageddon installation)

Log file: `/switch/dethrace/dethrace.log`

For high resolution (requires `DATA/64X48X8`), create `/switch/dethrace/dethrace.ini`:

    [General]
    Hires=1

## Controls

| Action | Button |
|---|---|
| Steer | Left stick |
| Accelerate / brake and reverse | ZR / ZL |
| Handbrake | B |
| Recover car | Y |
| Map / view | X / L |
| Driver's face / repair | R / - |
| Menus: move, confirm, back | D-pad, A, + |

Network multiplayer is not available.

## Warning

Using a modified console can get you banned online, and homebrew can damage it.
Use at your own risk, with no warranty. Not affiliated with Nintendo or the game rights holders.

## Credits

- [dethrace-labs](https://github.com/dethrace-labs/dethrace) and contributors: Dethrace
- Argonaut Software: BRender, the 3D engine
- [ouncebrew](https://github.com/ouncebrew): kaiHEN, libounce, ounce-devkit, OunceVK
- [devkitPro](https://devkitpro.org) and [switchbrew](https://github.com/switchbrew/libnx): devkitA64 and libnx
- [SDL](https://libsdl.org), [miniaudio](https://miniaud.io) and [Mesa](https://mesa3d.org)
- **Claude** (Anthropic): wrote the Switch 2 adaptation and the scripts; building was done by the repository author

## License

GPL-3.0 (see `LICENSE`), same as Dethrace. BRender is under the MIT license.

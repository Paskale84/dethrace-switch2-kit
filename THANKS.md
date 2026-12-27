# Thank you, developers

Thank you, [alexart878](https://github.com/alexart878/dethrace-switch), for your Switch port of Dethrace,
and thank you to the [dethrace-labs](https://github.com/dethrace-labs/dethrace) team and contributors for the
original project. Thanks also to everyone listed in the README for the engine, tools and libraries.

## A small fix for crackling audio

The change is in `audio-fix.patch`:

- **Gaps in the sound** (short silences many times per second, even with the car standing still): audio is now
  produced at 48000 Hz, the console's native rate, in 20 ms blocks (960 samples), and SDL is no longer allowed
  to change the format behind the code's back.
- **Loud peaks wrapping around:** the volume is lowered to 80% and samples are clamped before the 16-bit
  conversion.

Claude (Anthropic's AI) helped find the problem and write the fix. The result was tested on console: the audio is clean.

The same change has been proposed to the original port as [pull request #3](https://github.com/alexart878/dethrace-switch/pull/3).

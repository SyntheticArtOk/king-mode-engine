# King Mode: chess engine source (GPL v3)

Source code of the chess engine used by **King Mode** (web and Android). Only the engine is published here;
King Mode itself is a separate program that talks to the engine with UCI text commands.

*Código fuente del motor de ajedrez que usa **King Mode** (web y Android). Acá se publica solo el motor;
King Mode es un programa aparte que le habla con comandos de texto UCI.*

## Contents

| File | What it is |
|---|---|
| `stockfish.js-v10.0.2-fuente.tar.gz` | Tag v10.0.2 of [nmrugg/stockfish.js](https://github.com/nmrugg/stockfish.js) (commit `8e50b722353b5fc111b240ea060e872b8b97f42e`): Stockfish 10 C++ code with its adaptations, build tools, `AUTHORS` and `Copying.txt` |
| `compilar-motor.sh` | Build script for the Android ARM64 binary, including our only change |
| `LICENSE` | GNU General Public License, version 3 |

SHA-256 of the archive: `3f4dac344e7c7bf680d402c7ffe018bc2fe26cd3f408789dcd6c0599bc7c8486`

## Web version

Stockfish.js 10.0.2 (WebAssembly build by Nathan Rugg / Chess.com), **unmodified**. The delivered files are the
ones inside the archive, in `src/`:

- `stockfish.js` SHA-256 `e9efe5d7758f51784a565db0c490082069d6986c3a7652d23b9241b7e00aef16`
- `stockfish.wasm` SHA-256 `782f305b7925d9c135317031e1710227184cd7e14255e87a9f98425141caa962`

## Android version

The same C++ code compiled for ARM64, **modified on 2026-11-30**: one line in `search.cpp`, so the program does
not crash on start (`skill_` is initialised with 20 instead of reading `Options` before it exists). The change is
applied by `compilar-motor.sh`.

    NDK=/path/to/android-ndk sh compilar-motor.sh

## Credits and license

[Stockfish](https://github.com/official-stockfish/Stockfish) by its authors (see `AUTHORS` in the archive),
distributed under the GPL v3. This repository is distributed under the same license.

Contact: hola@synthetic.com.ar

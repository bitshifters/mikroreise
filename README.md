# Mikroreise (Acorn Archimedes)

Source code for **Mikroreise**, a red/cyan anaglyph 3D demo for the Acorn Archimedes by Bitshifters & Torment. It won 1st place in the Three Dee Compo at [Deadline](https://deadline.untergrund.net/) 2023 in Berlin. You need red/cyan glasses to see it in 3D.

- Prod page: https://bitshifters.github.io/posts/prods/bs-mikroreise.html
- Pouet: https://www.pouet.net/prod.php?which=95235
- Video: https://www.youtube.com/watch?v=PmjDv7u55BE

This repository is a snapshot of the source for the released build, cut down to only the code, data and tools the demo uses. The full development history is in [kieranhj/archie-verse](https://github.com/kieranhj/archie-verse), the demo framework Mikroreise was built in, at tag `archive/mikroreise-main`. Post-release work (ARM2 support, profiling) continues in archie-verse on the branches `mikroreise/arm2-50hz` and `mikroreise/2026-11-tidy`.

## Credits

Kieran^Bitshifters, Rhino^Torment, Spiny^Torment.

Powered by the [QTMTracker](http://www.pi-star.co.uk/qtm/) MOD player. Special thanks to Progen^DESiRE.

## Running

You need an ARM250 Archimedes (for example an A3020 or A3010) with RISC OS 3.1 and 4 MB of RAM. Under emulation use [Arculator](http://b-em.bbcmicro.com/arculator/) v2.1 or later: emulate an A3020 and set the sound output filter to "more reduced".

## Building

Builds on Windows, from cmd or Windows Terminal (not Git Bash). You need Python 3 on the PATH as `python.exe`; the PNG converters use the copy of pypng in `bin/`. The assembler (vasm), linker (vlink), make (`snmake.exe`) and dos2unix are in `bin/` too.

| Command | Builds |
|---|---|
| `make` or `make.bat` | Release build: the `!Reise` app folder, plus the Spark archive `build\bs-mikroreise,ddc`. |
| `make.bat folder` | Just the `!Reise` folder. |
| `make.bat debug` | `!Reise` assembled with `_DEBUG=1`. Run `make.bat clean` first. |
| `make.bat deploy` | Copies `!Reise` to `..\arculator\hostfs\Builds`. Use `make.bat deploy HOSTFS=path` to copy somewhere else. |
| `make.bat clean` | Removes `build` and `!Reise`. |

The release build reproduces the released `!Reise` byte for byte. SHA-256 of the released files:

```
9dc72cd6b71172d066e8cad70204f7ce7cd76f9c92790066ae6cc76e6218f382  !Run,feb
5839a2b6c8a9dab9ee0eec592b5031f2478e541ca559138ca0d84994565c6770  !RunImage,ff8
58a96ac2f6bf4c68df627ffa70e360c2a018521eb06f89e0adba1140cee624e3  !Sprites,ff9
e799448b746e544bfa6c4ca720e4e88d61a897c99da0d18a411ba795647a9c8a  MemAlloc,ffa
1a2b9d00109761ce07efd5707b6daf4b672d47a3708940b487eedea607411cda  Music,001
8276ea9aaefc42a59fce39fda4b1bc6009d47641f2e5ca20bf0db50455108095  QTM149c,ffa
42cb7e0b1ee675302e401e47bea4020136f69d78ee411a0277d3f3f51f01c2dc  Seq,ffd
```

The Spark archive won't match the released `bs-mikroreise,ddc` byte for byte: that one was made with SparkFS on RISC OS and is compressed, while `bin\make_spark.py` stores files uncompressed with their build timestamps.

## Release history

| Version | Date | Notes |
|---|---|---|
| Party release | 2023-10-01 | Released at Deadline 2023 and published on the prod page. Built from archie-verse commit `8e08d0a` ("RC build (ended up being party version)") with `_CHECK_FRAME_DROP` turned off, a change that was never committed. This snapshot includes it. |

The prod page promised ARM2 support in a final version. That work was never released; see the archie-verse branches above.

## Layout

| Path | Contents |
|---|---|
| `archie-verse.asm` | Entry point, build options, main loop. Linked twice: once for `!RunImage`, and once (`.rodata` only, `link_script2.txt`) for the sequence file `Seq`. |
| `src/` | The effects: 3D scene, 2D scenes, dot tunnel, sine dots, starfield. Also the sequence (`sequence-data.asm`), the script system and the generated dot plotters. |
| `src/obj/` | The 3D line models (greets, logos) as assembler data. `data/obj/` has the `.obj` files they came from. |
| `lib/` | The parts of the archie-verse framework library this demo uses. |
| `data/` | Lookup tables (dot tunnel, sine dots, sine), graphics (PNG), the MOD (`data/music2/mikroreise.mod`, loaded as the loose file `Music`) and `!run.txt`. |
| `ref/*.lua` | Lua scripts that generated the dot tunnel and sine dot tables and the model normals. The build doesn't run them; their output is committed in `data/`. |
| `folder/` | QTMTracker 1.49 and MemAlloc modules, copied into `!Reise`. |

## License

The code is MIT licensed (see `LICENSE`). The music, graphics and the QTMTracker and MemAlloc modules belong to their authors.

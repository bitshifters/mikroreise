# mikroreise: start here

Mikroreise, a red/cyan anaglyph 3D demo for the Acorn Archimedes (ARM250, 4 MB) by Bitshifters & Torment, 1st in the Three Dee Compo at Deadline 2023. This repo is the clean release record: a single-commit snapshot cut down from archie-verse to only what the demo uses. It rebuilds the released `!Reise` byte for byte.

| | |
|---|---|
| GitHub | https://github.com/bitshifters/mikroreise (public) |
| Origin | Cut from archie-verse commit 8e08d0a (2023-09-29, "RC build (ended up being party version)") plus the uncommitted `_CHECK_FRAME_DROP` = 0 from the release build, on 2026-11-27. Full history: archie-verse tag `archive/mikroreise-main`. |
| Local path | D:\bitshifters\mikroreise |
| Branch | main (only branch) |
| Prod page | https://bitshifters.github.io/posts/prods/bs-mikroreise.html (download `bs-mikroreise,ddc`, published 2023-10-01) |

## What's in here

- `archie-verse.asm`: entry point and build options; `src\`: effects, sequence, script system, generated dot plotters; `src\obj\`: 3D models; `lib\`: the 19 archie-verse library files the build opens (from vasm `-depend=list`).
- `data\`: lookup tables, PNGs, `music2\mikroreise.mod`, `text\!run.txt`; `data\obj\`: the `.obj` sources of the models; `ref\*.lua`: the generators for the tables in `data\` (not run by the build).
- `folder\`: QTM149c and MemAlloc modules; `bin\`: vasm, vlink, snmake, dos2unix, Python 3 PNG converters (with bundled pypng), `make_spark.py`.

## Build and run

- `make` (or `make.bat`): release build: `!Reise` (uncompressed `!RunImage`, `Seq`, loose `Music`) plus `build\bs-mikroreise,ddc`. Verified 2026-11-27, from a fresh clone, as byte-identical to the released files; SHA-256s are in README.md.
- `make folder`, `make debug` (`_DEBUG=1`, clean first), `make deploy` (to `..\arculator\hostfs\Builds`; override with `make.bat deploy HOSTFS=...`), `make clean`.
- Needs `python.exe` (Python 3). Use cmd / Windows Terminal, not Git Bash.
- Run `!Reise` in Arculator (`D:\bitshifters\arculator`), A3020 preset.

## Local changes

- None.

## Status and next steps

- Done: published 2026-11-27 as the release record. Only one version was ever published.
- Post-release work (ARM2 / 50 Hz, profiling harness, 3D fixes) lives in archie-verse branches `mikroreise/arm2-50hz` and `mikroreise/2026-11-tidy`, not here.

## See also

- README.md; `D:\archie\mine\archie-verse` (framework, full history, WIP branches); `D:\bitshifters\push`, `D:\bitshifters\chipo-django3`.

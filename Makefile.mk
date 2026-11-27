##########################################################################
# MIKROREISE MAKEFILE
# Run with bin\snmake.exe via make.bat (Windows, cmd.exe).
##########################################################################

RM_RF:=-cmd /c rd /s /q
MKDIR_P:=-cmd /c mkdir
COPY:=copy
VASM?=bin\vasmarm_std_win32.exe
VLINK?=bin\vlink.exe
PYTHON3?=python.exe
DOS2UNIX?=bin\dos2unix.exe

PNG2ARC=./bin/png2arc.py
PNG2ARC_SPRITE=./bin/png2arc_sprite.py
PNG2ARC_DEPS:=./bin/png2arc.py ./bin/arc.py ./bin/png.py ./bin/png2arc_sprite.py
MAKE_SPARK=./bin/make_spark.py

FOLDER=!Reise
ARCHIVE=build/bs-mikroreise,ddc
HOSTFS?=..\arculator\hostfs\Builds

##########################################################################
# RELEASE BUILD (default)
# !Reise as released: uncompressed !RunImage, sequence in Seq, MOD loaded
# as the loose file Music. Plus a Spark archive of the folder.
##########################################################################

.PHONY:release
release: folder
	$(PYTHON3) $(MAKE_SPARK) $(FOLDER) -o $(ARCHIVE)

.PHONY:folder
folder: build ./build/archie-verse.bin ./build/seq.bin ./build/!run.txt ./build/icon.bin ./build/three-dee.mod
	$(RM_RF) $(FOLDER)
	$(MKDIR_P) $(FOLDER)
	$(COPY) .\folder\*.* "$(FOLDER)\*.*"
	$(COPY) .\build\!run.txt "$(FOLDER)\!Run,feb"
	$(COPY) .\build\icon.bin "$(FOLDER)\!Sprites,ff9"
	$(COPY) .\build\archie-verse.bin "$(FOLDER)\!RunImage,ff8"
	$(COPY) .\build\three-dee.mod "$(FOLDER)\Music,001"
	$(COPY) .\build\seq.bin "$(FOLDER)\Seq,ffd"

# Assembled with _DEBUG=1 (debug overlay, keyboard controls). Run `make clean` first.
.PHONY:debug
debug: VASM_FLAGS=-D_DEBUG=1
debug: folder

# Copy the built folder to an Arculator hostfs (override HOSTFS=... as needed).
.PHONY:deploy
deploy:
	$(RM_RF) "$(HOSTFS)\$(FOLDER)"
	$(MKDIR_P) "$(HOSTFS)\$(FOLDER)"
	$(COPY) "$(FOLDER)\*.*" "$(HOSTFS)\$(FOLDER)\*.*"

build:
	$(MKDIR_P) "./build"

.PHONY:clean
clean:
	$(RM_RF) "build"
	$(RM_RF) "$(FOLDER)"

##########################################################################
# CODE
# The same source is linked twice: the main binary, and the sequence
# (.rodata only) as the separate Seq file.
##########################################################################

./build/archie-verse.bin: build ./build/archie-verse.o ./build/seq.o link_script.txt
	$(VLINK) -T link_script.txt -b rawbin1 -o $@ build/archie-verse.o -Mbuild/linker.txt

./build/seq.bin: build ./build/seq.o link_script2.txt
	$(VLINK) -T link_script2.txt -b rawbin1 -o $@ build/seq.o -Mbuild/linker2.txt

.PHONY:./build/archie-verse.o	# always build as source dependencies aren't tracked.
./build/archie-verse.o: build archie-verse.asm ./build/three-dee.mod ./build/assets.txt ./build/dot_gen_code_a.bin ./build/dot_gen_code_b.bin
	$(VASM) -L build/compile.txt -m250 -Fvobj -opt-adr $(VASM_FLAGS) -o build/archie-verse.o archie-verse.asm

./build/seq.o: build archie-verse.asm ./src/sequence-data.asm ./build/three-dee.mod ./build/assets.txt ./build/dot_gen_code_a.bin ./build/dot_gen_code_b.bin
	$(VASM) -L build/compile.txt -m250 -Fvobj -opt-adr $(VASM_FLAGS) -o build/seq.o archie-verse.asm

# Generated dot plotting code (src/dot_plot_generated*.asm), assembled to raw binaries.
./build/dot_gen_code_a.bin: ./src/dot_plot_generated.asm
	$(VASM) -L build/dot_a.txt -m250 -Fbin -opt-adr -o $@ $<

./build/dot_gen_code_b.bin: ./src/dot_plot_generated_b.asm
	$(VASM) -L build/dot_b.txt -m250 -Fbin -opt-adr -o $@ $<

##########################################################################
# ASSETS
##########################################################################

./build/assets.txt: build ./build/icon.bin ./build/bs-logo.bin ./build/tmt-logo.bin ./build/credits.bin
	echo done > $@

./build/bs-logo.bin: ./data/gfx/BITSHIFERS-logo-anaglyph.png $(PNG2ARC_DEPS)
	$(PYTHON3) $(PNG2ARC) -o $@ -p $@.pal $< 9

./build/tmt-logo.bin: ./data/gfx/TORMENT-logo-anaglyph.png $(PNG2ARC_DEPS)
	$(PYTHON3) $(PNG2ARC) -o $@ -p $@.pal $< 9

./build/credits.bin: ./data/gfx/crew-credits2.png $(PNG2ARC_DEPS)
	$(PYTHON3) $(PNG2ARC) -o $@ -p $@.pal $< 9

./build/icon.bin: ./data/gfx/mikroreise_icon.png $(PNG2ARC_DEPS)
	$(PYTHON3) $(PNG2ARC_SPRITE) --name !reise -o $@ $< 9

./build/three-dee.mod: ./data/music2/mikroreise.mod
	$(COPY) $(subst /,\\,$+) $(subst /,\\,$@)

./build/!run.txt: ./data/text/!run.txt
	$(DOS2UNIX) -n $< $@

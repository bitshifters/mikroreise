# Wrapper so that `make` works from PowerShell / Windows Terminal.
# GNU make runs recipes with cmd.exe here (no sh on PATH).
# The real build is Makefile.mk, run by bin\snmake.exe via make.bat.
.PHONY: all release folder debug deploy clean help
all: release

release folder debug deploy clean:
	cmd /c .\make.bat $@

help:
	@echo make        - release build: !Reise and build\bs-mikroreise,ddc
	@echo make folder - !Reise only
	@echo make debug  - !Reise assembled with _DEBUG=1 (make clean first)
	@echo make deploy - copy !Reise to ..\arculator\hostfs\Builds (make.bat deploy HOSTFS=path to override)
	@echo make clean  - remove build and !Reise

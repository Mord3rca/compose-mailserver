.PHONY += all clean menuconfig

all: .config
	./run.sh

.config:
	@echo '.config file in required before running this program.' >&2
	@echo 'please use `make menuconfig` first and save your configuration' >&2
	@echo 'then, rerun `make` to generate outputs files.' >&2
	@exit 1

clean:
	$(RM) -r artifacts/ out/ tools/kconfig/build

tools/kconfig/build/%conf:
	+make obj=build -C tools/kconfig -f Makefile.standalone "build/$$(basename "$@")"

menuconfig: tools/kconfig/build/mconf
	tools/kconfig/build/mconf Config

%_defconfig: configs/%_defconfig tools/kconfig/build/conf
	tools/kconfig/build/conf --defconfig $< Config

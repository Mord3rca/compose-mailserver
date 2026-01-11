.PHONY += all menuconfig

all: .config
	./run.sh

.config:
	@echo '.config file in required before running this program.' >&2
	@echo 'please use `make menuconfig` first and save your configuration' >&2
	@echo 'then, rerun `make` to generate outputs files.' >&2
	@exit 1

tools/kconfig/build/%conf:
	+cd tools/kconfig/ && make obj=build -f Makefile.standalone

menuconfig: tools/kconfig/build/mconf
	tools/kconfig/build/mconf Config

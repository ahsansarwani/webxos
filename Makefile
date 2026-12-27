# WebxOS top-level Makefile
.PHONY: all kernel rootfs iso run clean distclean help download

include config.mk

all: iso

help:
	@echo "WebxOS build targets:"
	@echo "  kernel    - build the Linux kernel"
	@echo "  rootfs    - assemble the BusyBox root filesystem"
	@echo "  iso       - build a bootable ISO image"
	@echo "  run       - boot the ISO in QEMU"
	@echo "  clean     - remove build output"
	@echo "  distclean - remove build output and downloaded sources"

download: $(SRC)/.kernel-downloaded $(SRC)/.busybox-downloaded

$(SRC):
	mkdir -p $(SRC)

$(SRC)/.kernel-downloaded: | $(SRC)
	@if [ ! -d $(KERNEL_SRC) ]; then \
		echo "Downloading Linux kernel $(KERNEL_VER)"; \
		curl -L $(KERNEL_URL) | tar -xJ -C $(SRC); \
	fi
	touch $@

$(SRC)/.busybox-downloaded: | $(SRC)
	@if [ ! -d $(BUSYBOX_SRC) ]; then \
		echo "Downloading BusyBox $(BUSYBOX_VER)"; \
		curl -L $(BUSYBOX_URL) | tar -xj -C $(SRC); \
	fi
	touch $@

kernel: download
	$(MAKE) -C kernel build
	$(MAKE) -C kernel install

rootfs: download
	$(MAKE) -C rootfs build
	$(MAKE) -C rootfs install

iso: kernel rootfs
	$(MAKE) -C iso build

run: iso
	qemu-system-x86_64 -cdrom $(ISO_OUT) -m 2048 -accel hvf -vga std

clean:
	rm -rf $(OUT)

distclean: clean
	rm -rf $(SRC)

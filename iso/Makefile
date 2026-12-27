# WebxOS ISO image build
.PHONY: build clean

ISO_STAGE := $(ROOT)/iso
ISO_OUT := $(OUT)/webxos.iso

build: kernel rootfs
	@echo "Building WebxOS ISO image"
	rm -rf $(ISO_STAGE)
	mkdir -p $(ISO_STAGE)/boot/grub

	# Copy kernel
	cp $(OUT)/bzImage $(ISO_STAGE)/boot/bzImage 2>/dev/null || \
	cp $(KERNEL_SRC)/arch/x86/boot/bzImage $(ISO_STAGE)/boot/bzImage

	# Build initrd from rootfs
	cd $(ROOTFS) && find . | cpio -o -H newc | gzip > $(ISO_STAGE)/boot/initrd.img

	# Copy grub config
	cp $(ROOT)/boot/grub/grub.cfg $(ISO_STAGE)/boot/grub/grub.cfg

	# Build ISO with grub-mkrescue (fallback to xorriso)
	if command -v grub-mkrescue >/dev/null 2>&1; then \
		grub-mkrescue -o $(ISO_OUT) $(ISO_STAGE); \
	elif command -v xorriso >/dev/null 2>&1; then \
		xorriso -as mkisofs -o $(ISO_OUT) -b boot/grub/stage2_eltorito \
			-no-emul-boot -boot-load-size 4 -boot-info-table $(ISO_STAGE); \
	else \
		echo "ERROR: grub-mkrescue or xorriso required to build ISO"; \
		exit 1; \
	fi

	@echo "ISO image: $(ISO_OUT)"

clean:
	rm -rf $(ISO_STAGE) $(ISO_OUT)

# WebxOS kernel build
.PHONY: build config menuconfig clean install

build: $(KERNEL_SRC)/.built

$(KERNEL_SRC)/.built: $(KERNEL_CONFIG) | $(KERNEL_SRC)
	@echo "Configuring Linux kernel for WebxOS"
	cp $(KERNEL_CONFIG) $(KERNEL_SRC)/.config
	$(MAKE) -C $(KERNEL_SRC) olddefconfig JOBS=$(JOBS)
	$(MAKE) -C $(KERNEL_SRC) bzImage JOBS=$(JOBS)
	touch $@

config:
	$(MAKE) -C $(KERNEL_SRC) menuconfig

menuconfig: config

clean:
	$(MAKE) -C $(KERNEL_SRC) clean 2>/dev/null || true
	rm -f $(KERNEL_SRC)/.built

install:
	cp $(KERNEL_SRC)/arch/x86/boot/bzImage $(OUT)/bzImage

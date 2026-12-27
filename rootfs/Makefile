# WebxOS root filesystem build
.PHONY: build clean install

BUSYBOX_INSTALL := $(BUSYBOX_SRC)/_install
ROOTFS := $(ROOT)/build/rootfs

build: $(ROOTFS)/.built

$(ROOTFS)/.built: | $(BUSYBOX_INSTALL)
	@echo "Assembling WebxOS root filesystem"
	rm -rf $(ROOTFS)
	mkdir -p $(ROOTFS)
	# Copy busybox install
	cp -a $(BUSYBOX_INSTALL)/. $(ROOTFS)/
	# Create required directories
	mkdir -p $(ROOTFS)/{proc,sys,dev,run,tmp,root,home,media,mnt,opt,var,etc,usr,lib,lib64,bin,sbin}
	# Copy skeleton files
	cp -a skeleton/* $(ROOTFS)/
	# Install symlinks for busybox applets
	cd $(ROOTFS)/bin && ln -sf busybox sh 2>/dev/null || true
	chmod +x $(ROOTFS)/sbin/init
	chmod +x $(ROOTFS)/etc/init.d/*
	touch $@

install:
	mkdir -p $(OUT)
	cp -a $(ROOTFS) $(OUT)/rootfs

clean:
	rm -rf $(ROOTFS)

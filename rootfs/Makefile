# WebxOS root filesystem build
.PHONY: build clean install

BUSYBOX_INSTALL := $(BUSYBOX_SRC)/_install
ROOTFS := $(ROOTFS)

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
	# Install package manager
	mkdir -p $(ROOTFS)/usr/bin
	cp $(ROOT)/packages/webkit/Makefile $(ROOTFS)/usr/bin/webxos-pkg
	chmod +x $(ROOTFS)/usr/bin/webxos-pkg
	# Substitute build-time config values
	sed -i "s/@@HOSTNAME@@/$(HOSTNAME)/g" $(ROOTFS)/sbin/init $(ROOTFS)/etc/hostname 2>/dev/null || true
	sed -i "s/@@DOMAIN@@/$(DOMAIN)/g" $(ROOTFS)/etc/resolv.conf $(ROOTFS)/etc/hosts 2>/dev/null || true
	sed -i "s/@@DNS_SERVERS@@/$(subst $(), ,$(DNS_SERVERS))/g" $(ROOTFS)/etc/resolv.conf 2>/dev/null || true
	sed -i "s/@@DHCP_INTERFACE@@/$(DHCP_INTERFACE)/g" $(ROOTFS)/sbin/init $(ROOTFS)/etc/init.d/* 2>/dev/null || true
	sed -i "s/@@INIT_TTY@@/$(INIT_TTY)/g" $(ROOTFS)/sbin/init 2>/dev/null || true
	sed -i "s/@@WEB_TTY@@/$(WEB_TTY)/g" $(ROOTFS)/etc/init.d/webxos-start 2>/dev/null || true
	sed -i "s/@@BROWSER@@/$(BROWSER)/g" $(ROOTFS)/etc/init.d/webxos-start 2>/dev/null || true
	sed -i "s/@@BROWSER_ARGS@@/$(BROWSER_ARGS)/g" $(ROOTFS)/etc/init.d/webxos-start 2>/dev/null || true
	sed -i "s/@@BROWSER_FALLBACK@@/$(BROWSER_FALLBACK)/g" $(ROOTFS)/etc/init.d/webxos-start 2>/dev/null || true
	sed -i "s/@@WEB_URL@@/$(WEB_URL)/g" $(ROOTFS)/etc/init.d/webxos-start 2>/dev/null || true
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

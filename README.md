WEbXOS — Lightweight Web-First Linux OS
======================================

WebxOS is a minimal, fast-booting Linux distribution built around the web.
It pairs a trimmed-down Linux kernel with a BusyBox userspace and a
chromium-based browser stack, all packaged into a bootable ISO.

Project layout
--------------

webxos/
├── Makefile              # top-level build entry point
├── config.mk             # build configuration (ARCH, KERNEL_VER, etc.)
├── kernel/               # kernel config + patches
│   └── config            # .config for the Linux kernel
├── boot/                 # bootloader config + kernel image placeholders
│   └── grub/
│       └── grub.cfg
├── rootfs/               # target root filesystem skeleton
│   ├── bin/              -> busybox symlinks
│   ├── sbin/
│   ├── etc/
│   ├── usr/
│   ├── var/
│   ├── proc/
│   ├── sys/
│   ├── dev/
│   ├── run/
│   ├── tmp/
│   ├── root/
│   ├── home/
│   ├── media/
│   ├── mnt/
│   └── opt/
├── packages/             # third-party package sources/patches
│   └── webkit/
├── build/                # build output directory
├── iso/                  # ISO9660 image staging area
│   └── boot/
│       └── grub/
└── docs/                 # documentation
    └── build.md

Build targets
-------------

make kernel        # configure + build the Linux kernel
make rootfs        # assemble the BusyBox root filesystem
make iso           # build a bootable ISO image
make run           # boot the ISO in QEMU
make clean         # remove build artifacts
make distclean     # remove everything including downloaded sources

Requirements
------------

- gcc, make, binutils, bison, flex, libssl-dev
- busybox source (downloaded automatically)
- linux kernel source (downloaded automatically)
- grub-mkrescue / xorriso (for ISO)
- qemu-system-x86_64 (for testing)

Quick start
-----------

    make kernel   # builds the kernel (long)
    make rootfs   # builds the rootfs
    make iso      # produces build/webxos.iso
    make run      # boots it in QEMU

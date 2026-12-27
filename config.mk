# WebxOS build configuration
# All values overridable via environment or make command line

ARCH ?= x86_64
KERNEL_VER ?= 6.6.51
BUSYBOX_VER ?= 1.36.1

# Toolchain
CROSS_COMPILE ?=
CC ?= $(CROSS_COMPILE)gcc

# Jobs
JOBS ?= $(shell nproc)

# Directories
ROOT := $(shell pwd)
SRC := $(ROOT)/build/src
KERNEL_SRC := $(SRC)/linux-$(KERNEL_VER)
BUSYBOX_SRC := $(SRC)/busybox-$(BUSYBOX_VER)
OUT := $(ROOT)/build
ROOTFS := $(OUT)/rootfs
ISO_OUT := $(OUT)/webxos.iso

# Kernel config
KERNEL_CONFIG := $(ROOT)/kernel/config

# Download URLs
KERNEL_URL := https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-$(KERNEL_VER).tar.xz
BUSYBOX_URL := https://busybox.net/downloads/busybox-$(BUSYBOX_VER).tar.bz2

# Runtime configuration (overridable)
HOSTNAME ?= webxos
DOMAIN ?= local
BROWSER ?= chromium
BROWSER_ARGS ?= --kiosk --no-sandbox --disable-gpu --app=https://webxos.local
BROWSER_FALLBACK ?= minibrowser
WEB_URL ?= https://webxos.local
INIT_TTY ?= tty1
WEB_TTY ?= tty2
DNS_SERVERS ?= 1.1.1.1 8.8.8.8
DHCP_INTERFACE ?= eth0

export ARCH CROSS_COMPILE CC JOBS KERNEL_SRC BUSYBOX_SRC OUT ROOTFS ISO_OUT KERNEL_CONFIG
export HOSTNAME DOMAIN BROWSER BROWSER_ARGS BROWSER_FALLBACK WEB_URL INIT_TTY WEB_TTY DNS_SERVERS DHCP_INTERFACE

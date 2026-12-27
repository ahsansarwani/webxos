# WebxOS build configuration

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
ISO_OUT := $(OUT)/webxos.iso

# Kernel config
KERNEL_CONFIG := $(ROOT)/kernel/config

# Download URLs
KERNEL_URL := https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-$(KERNEL_VER).tar.xz
BUSYBOX_URL := https://busybox.net/downloads/busybox-$(BUSYBOX_VER).tar.bz2

export ARCH CROSS_COMPILE CC JOBS KERNEL_SRC BUSYBOX_SRC OUT KERNEL_CONFIG

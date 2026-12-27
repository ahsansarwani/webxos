# Building WebxOS

## Prerequisites

- Linux host (or macOS with Docker)
- `make`, `gcc`, `binutils`, `bison`, `flex`, `libssl-dev`
- `curl`, `cpio`, `gzip`
- `grub-mkrescue` or `xorriso` (for ISO)
- `qemu-system-x86_64` (for `make run`)

## Build steps

1. Download sources and build the kernel:

   ```
   make kernel
   ```

   This downloads Linux 6.6.51, applies the WebxOS minimal config, and builds `bzImage`.

2. Assemble the BusyBox root filesystem:

   ```
   make rootfs
   ```

3. Build the bootable ISO:

   ```
   make iso
   ```

   Output: `build/webxos.iso`

4. Test in QEMU:

   ```
   make run
   ```

## Cleaning

```
make clean      # remove build output
make distclean  # remove build output and downloaded sources
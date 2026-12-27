#!/bin/sh
# WebxOS package manager - lightweight ipk/opkg-style package handler
# Usage: webxos-pkg <install|remove|list|update> [pkg]

PATH=/usr/bin:/usr/sbin:/bin:/sbin
export PATH

PKG_DIR=/opt/webxos/packages
PKG_LIST=$PKG_DIR/installed
PKG_URL=${WEBXOS_PKG_URL:-https://packages.webxos.local}

mkdir -p "$PKG_DIR"

case "$1" in
  install)
    pkg="$2"
    [ -z "$pkg" ] && { echo "Usage: webxos-pkg install <pkg>"; exit 1; }
    if grep -qx "$pkg" "$PKG_LIST" 2>/dev/null; then
      echo "webxos-pkg: $pkg already installed"
      exit 0
    fi
    echo "webxos-pkg: installing $pkg ..."
    if command -v wget >/dev/null 2>&1; then
      wget -q "$PKG_URL/$pkg.ipk" -O /tmp/$pkg.ipk || { echo "webxos: download failed"; exit 1; }
    elif command -v curl >/dev/null 2>&1; then
      curl -sfL "$PKG_URL/$pkg.ipk" -o /tmp/$pkg.ipk || { echo "webxos pkg: download failed"; exit 1; }
    else
      echo "webxos pkg: no wget or curl available"; exit 1
    fi
    # Extract ipk (ar archive containing data.tar.gz)
    mkdir -p /tmp/$pkg
    ar x /tmp/$pkg.ipk 2>/dev/null || true
    tar -xzf /tmp/data.tar.gz -C / 2>/dev/null || tar -xzf /tmp/$pkg-data.tar.gz -C / 2>/dev/null || true
    echo "$pkg" >> "$PKG_LIST"
    echo "webxos pkg: $pkg installed"
    ;;
  remove)
    pkg="$2"
    [ -z "$pkg" ] && { echo "Usage: webxos-pkg remove <pkg>"; exit 1; }
    echo "webxos pkg: removing $pkg ..."
    sed -i "/^$pkg$/d" "$PKG_LIST" 2>/dev/null || true
    echo "webxos pkg: $pkg removed"
    ;;
  list)
    [ -f "$PKG_LIST" ] && cat "$PKG_LIST" || echo "(no packages installed)"
    ;;
  update)
    echo "webxos pkg: updating package index ..."
    if command -v wget >/dev/null 2>&1; then
      wget -q "$PKG_URL/Packages" -O $PKG_DIR/Packages || true
    elif command -v curl >/dev/null 2>&1; then
      curl -sfL "$PKG_URL/Packages" -o $PKG_DIR/Packages || true
    fi
    echo "webxos pkg: index updated"
    ;;
  *)
    echo "Usage: webxos-pkg <install|remove|list|update> [pkg]"
    exit 1
    ;;
esac

#!/bin/sh
# webxos-package: minimal package helper for WebxOS
# Usage: webxos-package <install|remove|list> <pkg>

PKG_DIR=/opt/webxos/packages
case "$1" in
  install)
    echo "Installing $2 ..."
    ;;
  remove)
    echo "Removing $2 ..."
    ;;
  list)
    ls "$PKG_DIR" 2>/dev/null
    ;;
  *)
    echo "Usage: webxos-package <install|remove|list> <pkg>"
    exit 1
    ;;
esac

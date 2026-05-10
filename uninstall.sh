#!/bin/bash

DOC_NAME="kde-service-menu-txt-renamer"

# Require KDE
if command -v kbuildsycoca6 >/dev/null 2>&1; then
    kde_version=6
elif command -v kbuildsycoca5 >/dev/null 2>&1; then
    kde_version=5
else
    echo "Plasma KDE 5 or Plasma KDE 6 environment required! Exit..."
    exit 1
fi

if [[ $EUID -eq 0 ]]; then
    echo "Uninstalling system-wide KDE service menu..."
    bin_dir="/usr/local/bin"
    desktop_dir="/usr/share/kio/servicemenus"
    doc_dir="/usr/share/doc/$DOC_NAME"
else
    echo "Uninstalling KDE service menu locally for user..."
    bin_dir="$HOME/.local/bin"
    desktop_dir="$HOME/.local/share/kio/servicemenus"
    doc_dir="$HOME/.local/share/doc/$DOC_NAME"
fi

cd "$(dirname "$0")"

echo "Removing binaries..."
for f in bin/*; do
    [ -e "$f" ] || continue
    rm -vf "$bin_dir/$(basename "$f")"
done

echo "Removing service menus..."
for f in servicemenus/*; do
    [ -e "$f" ] || continue
    rm -vf "$desktop_dir/$(basename "$f")"
done

echo "Removing documentation..."
[ -d "$doc_dir" ] && rm -rvf "$doc_dir"

if [[ $kde_version -eq 6 ]]; then
    echo "Updating service cache (Plasma 6)"
    kbuildsycoca6 --noincremental >/dev/null 2>&1 || true
else
    echo "Updating service cache (Plasma 5)"
    kbuildsycoca5 --noincremental >/dev/null 2>&1 || true
fi

echo "Uninstallation completed!"

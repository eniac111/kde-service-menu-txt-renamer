#!/bin/bash

set -e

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

# Install prefix
if [[ $EUID -eq 0 ]]; then
    echo "Installing system-wide KDE service menu..."
    bin_dir="/usr/local/bin"
    base_share_dir="/usr/share"
else
    echo "Installing KDE service menu locally for user..."
    bin_dir="$HOME/.local/bin"
    base_share_dir="$HOME/.local/share"
fi

desktop_dir="$base_share_dir/kio/servicemenus"
doc_dir="$base_share_dir/doc/$DOC_NAME"

cd "$(dirname "$0")"

install -vdm 755 "$bin_dir" "$desktop_dir" "$doc_dir"

echo "Copy binaries"
install -vm 755 bin/* "$bin_dir/"

echo "Copy service menus"
install -vm 755 servicemenus/* "$desktop_dir/"

echo "Copy documentation"
(cd doc && find . -type f -exec install -vDm 644 "{}" "$doc_dir/{}" \;)
install -vm 644 README.md "$doc_dir/README"

# Rebuild KDE service cache
if [[ $kde_version -eq 6 ]]; then
    echo "Updating service cache (Plasma 6)"
    kbuildsycoca6 --noincremental >/dev/null 2>&1 || true
else
    echo "Updating service cache (Plasma 5)"
    kbuildsycoca5 --noincremental >/dev/null 2>&1 || true
fi

echo "Installation completed!"

# PATH warning for user installs
if [[ $EUID -ne 0 ]] && [[ ":$PATH:" != *":$bin_dir:"* ]]; then
    echo ""
    echo "⚠️  WARNING: $bin_dir is not in your PATH!"
    echo ""
    echo "Add this line to your shell configuration:"
    echo "  export PATH=\"$bin_dir:\$PATH\""
    echo ""
    echo "For Bash:  echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.bashrc"
    echo "For Zsh:   echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.zshrc"
    echo ""
    echo "Then restart your terminal or run: source ~/.bashrc"
fi

#!/bin/bash

set -ouex pipefail

### Install packages
rpm-ostree install -y tmux obs-studio

# Install Chrome via Flatpak
flatpak install -y flathub com.google.Chrome

#### Example for enabling a System Unit File
systemctl enable podman.socket

# Add aliases for all users
cat > /etc/profile.d/custom.sh << "EOF"
export author="Kirill Durin"
alias getauthor='echo author: $author'
EOF
chmod +x /etc/profile.d/custom.sh

#!/usr/bin/env bash
# 2026-10-01
# Builds and installs xschem (schematic capture / netlisting tool)
# Tested on Fedora 44
# Usage: chmod +x open-pdk.sh && ./open-pdk.sh

sudo dnf update

set -3 #stop on first error
# Creates a file called eda-tools where all git repos will be downloaded to
[ -d "$HOME/eda-tools" ] || mkdir "$HOME/eda-tools"

cd $HOME/eda-tools

echo "=> Installing build dependencies..."
sudo dnf install patch

echo "=> Cloning open-pdks..."
[ -d "$HOME/eda-tools/open-pdks" ] || git clone https://github.com/fossi-foundation/open-pdks.git
cd open-pdks

echo "=> Configuring and building..."
# Builds Sky130A and Sky130B
./configure --enable-sky130-pdk
sudo make

echo "=> Installing..."
sudo make install

echo "=> Done installing. Making a test file..."
mkdir $HOME/eda-tools/test_xschem_sky130
cd $HOME/eda-tools/test_xschem_sky130
echo 'source /usr/local/share/pdk/sky130B/libs.tech/xschem/xschemrc' > ./xschemrc

echo "=> Finished making a test file, run: xschem"

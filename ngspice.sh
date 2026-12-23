#!/usr/bin/env bash
# 2026-10-01
# Builds and installs ngspice (mixed-signal circuit simulator)
# Tested on Fedora 44
# Usage: chmod +x ngspice.sh && ./ngspice.sh

sudo dnf update

set -e  # stop on first error

# Creates a file called eda-tools where all the git repos will be downloaded to  
[ -d "$HOME/eda-tools" ] || mkdir "$HOME/eda-tools" 

cd $HOME/eda-tools

echo "==> Installing build dependencies..."
sudo dnf install gcc-c++ git make bison flex libXaw-devel \
    libX11-devel readline-devel libtool automake autoconf

echo "==> Cloning ngspice..."
[ -d "$HOME/eda-tools/ngspice" ] || git clone https://github.com/ngspice/ngspice.git
cd ngspice

echo "==> Configuring"
./configure

echo "==> Building..."
make CFLAGS="-std=gnu17"

echo "==> Installing..."
sudo make install

echo "=> Done. To test run: "
# make a directory called test_xschem_sky130
echo "mkdir ~/eda-tools/test_xschem_sky130"
# move to the newly directory
echo "cd test_xschem_sky130"
# create a file called xschemrc the following line
echo "echo 'source /usr/local/pdk/sky130B/libs.tech/xschem/xschemrc' > ./xschemrc"
# then run xschem
echo "xschem"

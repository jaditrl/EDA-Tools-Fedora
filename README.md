# EDA Toolchain Install Scripts (Fedora)

Shell scripts to build and install a basic open-source analog/digital IC design
toolchain from source on Fedora including: **xschem**, **magic** and **ngspice**. 
Each script installs its own build dependencies via`dnf`, clones the upstream repo, 
builds it, and installs it system-wide.

## Scripts

| Script               | Installs                                       |
|----------------------|------------------------------------------------|
| `xschem.sh`  | [xschem](https://github.com/StefanSchippers/xschem) - schematic capture / netlisting                  |
| `magic.sh`   | [magic](https://github.com/RTimothyEdwards/magic) - VLSI layout tool                                  |
| `ngspice.sh` | [ngspice](https://github.com/ngspice/ngspice) - mixed-signal circuit simulator                        |
| `gaw.sh`     | [gaw](https://www.rvq.fr/php/ndl.php?id=gaw.?-.*) - Analog waveform visualizer                        |
| `open-pdk.sh`| [open-pdk](https://github.com/fossi-foundation/open-pdks) - SkyWater 130nm and Global Foundries 180nm |

## Requirements

- Fedora (tested on Fedora 44)
- `sudo` access (the scripts install packages and run `make install`)
- Access to GitHub and the Fedora package repos like `git`

## Usage
Install `git` and `make`

```bash
sudo dnf install git make
```
Make a script executable and run it:

```bash
chmod +x xschem.sh
./xschem.sh
```

Repeat for whichever tools you need. There's no strict order required, but a
typical setup installs `magic` and `xschem` before pulling in a PDK (e.g.
sky130 via `open-pdks`), since PDK generation often invokes `magic` directly.

Each script is self-contained, so run only the ones you need, except for open-pdk.

## Alternative: install from Fedora's repos

All three tools are also packaged directly in Fedora, if you'd rather skip
building from source and don't need the latest upstream version, note that through 
this method you will not be able to update to the latest of version of xschem:

```bash
sudo dnf install xschem magic ngspice
```

Building from source is mainly worth it if you want the newest features/
fixes, or need a version that matches a specific PDK's requirements.


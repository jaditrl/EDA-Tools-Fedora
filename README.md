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

Each script is self-contained, so run only the ones you need.

## Notes and troubleshooting 

These scripts fix issues that were encountered when building some these tools on current
Fedora releases that occurred due to the installation of GCC 14/15, Tcl/Tk 9.0 when  
installed using the packages [tcl-devel].(https://packages.fedoraproject.org/pkgs/tcl/tcl/) 
and [tk-devel].(https://packages.fedoraproject.org/pkgs/tk/tk/): 

Issues encountered when 

- **xschem**: The script installs the `tcl8-devel`/`tk8-devel` compat headers
so the headers and linked library match, avoiding `undefined reference to Tcl_GetBool`
link that errors occures with Tcl/Tk 9.0.
  -  Fix: run 
  ```bash
  sudo dnf remove tcl-devel tk-devel
  ```
  then 
  ```bash
  sudo dnf install tcl8-devel and tk8-devel
  ```
  
- **magic**: Modern GCC (14+) treats old K&R-style function declarations and
  incompatible-pointer-type assignments as hard errors instead of warnings.
  The script builds with `-std=gnu17 -Wno-error=incompatible-pointer-types`
  to restore the old, more permissive behavior for this older codebase.

Re-running a script is safe: if the repo directory already exists, the
script runs `git pull` instead of failing on a duplicate `git clone`.

## Alternative: install from Fedora's repos

All three tools are also packaged directly in Fedora, if you'd rather skip
building from source and don't need the latest upstream version, note that through 
this method you will not be able to update to the latest of version of xschem:

```bash
sudo dnf install xschem magic ngspice
```

Building from source is mainly worth it if you want the newest features/
fixes, or need a version that matches a specific PDK's requirements.


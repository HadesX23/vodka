# VODKA on Linux (experimental)

VODKA runs on Linux the same way LarpCity does: `vodka.exe` is cross-compiled for
Windows MSVC on Linux and executed under Proton's `vkd3d-proton` through
`umu-launcher`. There is no native Linux binary.

Requirements match the Windows build: an NVIDIA RTX GPU and game files you own.
AMD and Intel GPUs are not supported by VODKA; use LarpCity's AMD build instead.

## Requirements

- x86-64 Linux with Vulkan drivers and an NVIDIA RTX GPU.
- Rust 1.98.1 with the `x86_64-pc-windows-msvc` target (`rust-toolchain.toml`).
- `cargo-xwin`, `clang-cl`, `lld-link`, and `dxc` on `PATH`.
- `umu-launcher`, `winetricks`, `cabextract`, and `curl`.
- Proton Experimental or GE-Proton 11+ installed through Steam.
- The game files. VODKA does not include or redistribute them.

## Build

```bash
./linux/build.sh --check-deps
./linux/build.sh
```

The binary is written to
`target/x86_64-pc-windows-msvc/release/vodka.exe`. Add `--profile diag` or
`--profile tracy` for diagnostic builds. `--install-toolchain` installs the
pinned Rust toolchain and target if they are missing.

## Setup

```bash
./linux/setup.sh
./linux/setup.sh --check
```

Setup creates the Proton prefix in `~/.local/share/vodka/pfx`, installs the
native `d3dcompiler_47.dll`, and links the DLSS Frame Generation DLLs from the
NVIDIA driver when they are available. DLSS Super Resolution needs a
user-supplied `nvngx_dlss.dll`: put it in `~/.local/share/vodka/dlss` or point
`LARP_DLSS_SOURCE_DIR` at the folder that contains it. Use `--skip-d3dcompiler`, `--force-d3dcompiler`, or `--skip-fsr` to control those steps.

## Configure

```bash
mkdir -p ~/.config/vodka
cp linux/config.example.env ~/.config/vodka/linux.env
```

Set `LARP_GAME_EXE` to your `game_scarlett_master.exe`, or pass the executable
or its folder to `run.sh`. The runtime still reads `LARP_*` environment
variables; `LARP_HOME`, `LARP_CACHE_DIR`, and `LARP_DATA_DIR` override the
default locations.

## Run

```bash
./linux/run.sh "/path/to/game_scarlett_master.exe" --console series-s
```

`./launch-gta6.sh` is a shortcut for the Series S preset with MangoHud. Useful
options: `--setup` (initialize the prefix first), `--dry-run` (do not pass
`--execute`), `--print-env`, `--no-tail`, and `--gpu auto|nvidia|amd`.

When launching from a shell that does not inherit the desktop session, export
the graphical environment first:

```bash
export XDG_RUNTIME_DIR="/run/user/$(id -u)"
export WAYLAND_DISPLAY=wayland-1
export DISPLAY=:0
```

## Data locations

- Configuration: `~/.config/vodka/linux.env`
- Prefix, DLSS folder, and `play.log`: `~/.local/share/vodka`
- Shader and pipeline caches: `~/.cache/vodka`

The first run compiles pipelines and will stutter while it does. Later runs
reuse the cache.

## Current limitations

- The Windows GUI launcher, WebView2, NSIS installer, and PowerShell scripts are
  not part of the Linux path. Use the scripts in this directory.
- The Direct3D 12 Agility SDK folder is ignored by `vkd3d-proton`; do not copy
  `D3D12/` beside the executable on Linux.
- The NVAPI shader-heap profile is a no-op under Wine.
- DLSS Super Resolution works when `nvngx_dlss.dll` is provided. DLSS Frame
  Generation, Streamline, and MFG-Unlocker are not verified under Proton and are
  disabled unless their DLLs are present.
- VODKA is GPL-3.0-or-later. Game files, DLSS DLLs, and other proprietary
  binaries are not redistributed by this repository.

# Fastfetch Shine

[![BloodPkg](https://bloodpkg.org/badge/niraletter/fastfetch-shine.svg)](https://bloodpkg.org/pkg/niraletter/fastfetch-shine/)

A foil shine animation wrapper for [fastfetch](https://github.com/fastfetch-cli/fastfetch), written in [Blood](https://github.com/anomalyco/blood). It sweeps a diagonal light beam across your fastfetch output (logo, text, icons, bars) and settles back to your normal colors.

## Preview

![fastfetch-shine demo](./demo.gif)

<details open>
<summary><strong>Style Gallery (20 CLI Examples)</strong></summary>

<br>

| | | | |
| :---: | :---: | :---: | :---: |
| ![mocha](./previews/01-mocha.gif)<br>`--preset mocha` | ![nord](./previews/02-nord.gif)<br>`--preset nord` | ![tokyo-night](./previews/03-tokyo-night.gif)<br>`--preset tokyo-night` | ![gruvbox](./previews/04-gruvbox.gif)<br>`--preset gruvbox` |
| ![ice](./previews/05-ice.gif)<br>`--preset ice` | ![gold](./previews/06-gold.gif)<br>`--preset gold` | ![pink](./previews/07-pink.gif)<br>`--color "#ff2a85"` | ![cyan](./previews/08-cyan.gif)<br>`--color "#00f0ff"` |
| ![emerald](./previews/09-emerald.gif)<br>`--color "#a6e3a1"` | ![crimson](./previews/10-crimson.gif)<br>`--color "#f38ba8"` | ![cyberpunk](./previews/11-cyberpunk.gif)<br>`--core "#ffffff" --mid "#ff2a85" --trail "#00f0ff"` | ![sunset](./previews/12-sunset.gif)<br>`--core "#fffbeb" --mid "#ff6b6b" --trail "#ffd93d"` |
| ![laser](./previews/13-laser.gif)<br>`--core "#ffffff" --mid "#e2e8f0" --width 0.5 --no-trail --no-sparkles` | ![wide](./previews/14-wide.gif)<br>`--preset mocha --width 1.8` | ![vertical](./previews/15-vertical.gif)<br>`--preset ice --slant 0` | ![steep](./previews/16-steep.gif)<br>`--preset tokyo-night --slant 4` |
| ![reverse](./previews/17-reverse.gif)<br>`--preset gold --reverse` | ![bounce](./previews/18-bounce.gif)<br>`--preset nord --bounce --loops 2` | ![logo-only](./previews/19-logo-only.gif)<br>`--preset mocha --logo-only` | ![satin](./previews/20-satin.gif)<br>`--preset mocha --intensity 0.5 --no-sparkles` |

</details>

## Highlights

- Compiles to a ~340 KB static native binary with no runtime dependencies
- Uses about 520 KB RSS (static musl) while running and nothing once closed
- Sleeps between sweeps with zero idle CPU wakeups until the next pass or a keypress
- Smooth, flicker-free rendering that only redraws cells touched by the beam
- Works with any fastfetch config (truecolor, 256-color, or 16-color) and syncs live with Noctalia themes

## Requirements

- `fastfetch`
- A truecolor terminal (Windows Terminal, `foot`, `kitty`, `alacritty`, `ghostty`, `wezterm`, etc.)
- Optional: a Nerd Font if you use `examples/fastfetch.jsonc`
- To build from source: Blood (`v0.0.25+`), `clang` 16+, and `lld` (Linux `x86_64` and `aarch64` users can use the prebuilt static binaries from Releases)

## Install

### Linux

```bash
git clone https://github.com/niraletter/fastfetch-shine.git
cd fastfetch-shine
./install.sh
```

`install.sh` builds from source with `blood build` if Blood and Clang are installed, or downloads the prebuilt static binary for Linux `x86_64` or `aarch64` from GitHub Releases. Pass `--with-example-layout` to also copy the demo card layout and logo (backs up existing files as `.bak`).

<details>
<summary><strong>Agent Prompt (paste into Claude Code, Codex, OpenCode, etc.)</strong></summary>

<br>

```text
Clone https://github.com/niraletter/fastfetch-shine.git into a temporary directory and run ./install.sh to install fastfetch-shine to ~/.local/bin/fastfetch-shine and create ~/.config/fastfetch-shine/config.json. Check my active shell (fish, bash, or zsh) and add the TTY-safe fastfetch wrapper from the README so running `fastfetch` interactively uses `fastfetch-shine --loop` while pipes still run plain `fastfetch`. Verify `fastfetch-shine --list-presets` works, then tell me the config path and how to change the preset, speed, and logo text.
```

</details>

### Windows x64

Install Fastfetch with `winget install --id Fastfetch-cli.Fastfetch --exact` and
open a new PowerShell window so `fastfetch.exe` is on your `PATH`.

Download the [Windows x64 preview executable](https://github.com/AsimBasnet11/fastfetch-shine/releases/download/windows-x64-preview/fastfetch-shine.exe) from the contributor fork. The [preview release](https://github.com/AsimBasnet11/fastfetch-shine/releases/tag/windows-x64-preview) includes its SHA-256 checksum.

From the folder containing the executable:

```powershell
.\fastfetch-shine.exe --init-config
.\fastfetch-shine.exe
```

To build from source instead, follow
[Blood's Windows setup](https://github.com/anomalyco/blood/blob/v0.0.25/docs/windows-bootstrap.md)
for Blood, LLVM, and the Windows SDK. Then run this from the repository root:

```powershell
blood build --target windows-x64 --release --opt z -o fastfetch-shine.exe
```

On Windows, the Shine config is at `$HOME/.config/fastfetch-shine/config.json`.
Run in Windows Terminal for the animation. When stdout is redirected, Shine
passes through Fastfetch's output without escape sequences from the animation.
Press a key or Ctrl+C to exit `--loop`.

## Usage

```bash
fastfetch-shine                # single sweep
fastfetch-shine --loop         # loop until any key or Ctrl-C
fastfetch-shine --loops 3      # run 3 sweeps and exit
fastfetch-shine --list-presets # preview built-in palettes with swatches
fastfetch-shine --shine-help
```

Any unknown flags are passed straight to `fastfetch` (e.g. `fastfetch-shine --logo ~/my-logo.txt` or `-c ~/.config/fastfetch/config.jsonc`).

## Configuration

Run `fastfetch-shine --init-config` and edit `~/.config/fastfetch-shine/config.json` (comments below are for reference only; keep valid JSON in the file):

```bash
{
  "preset": "noctalia",    # noctalia, mocha, nord, tokyo-night, gruvbox, ice, gold
  "speed": 1.0,            # speed multiplier (0.75 slower, 1.5 faster)
  "sweep_seconds": 3.5,    # base duration of one sweep in seconds
  "fps": 33,               # animation frame rate
  "delay_seconds": 0.25,   # initial wait before the first sweep
  "rest_seconds": 3.2,     # wait between sweeps in --loop / --loops mode
  "slant": 2,              # beam tilt in cols/row (2 ~ 45 deg, 0 vertical, negative flips)
  "width": 1.0,            # beam width (0.5 thin laser, 1.6 wide sheen)
  "intensity": 1.0,        # glow brightness (0.5 subtle satin, 1.4 vivid holo)
  "reverse": false,        # sweep right-to-left
  "bounce": false,         # alternate left-to-right and right-to-left each pass
  "logo_only": false,      # shine only the ASCII logo, keep system info matte
  "trail": true,           # secondary trailing glint behind the main beam
  "sparkles": 65,          # sparkle count per sweep (0 disables)
  "loop": false,           # loop infinitely by default
  "loops": 0,              # run N sweeps then exit (0 = off)
  "logo_file": "",         # path to a custom ASCII logo .txt file
  "fastfetch_config": "",  # path to a custom fastfetch .jsonc file
  "colors": {}             # hex overrides: core, lead, mid, trail, accent, default_fg
}
```

## Shine & Color Customization

Pick a single color with `--color` or tune individual stops (`core`, `lead`, `mid`, `trail`, `accent`):

```bash
fastfetch-shine --color "#7dd3fc" --loop
fastfetch-shine --core "#ffffff" --mid "#ff2a85" --trail "#00f0ff" --loop
```

Custom colors in `config.json`:

```json
{
  "preset": "mocha",
  "width": 1.2,
  "slant": 2,
  "colors": {
    "core": "#ffffff",
    "lead": "#e0f2fe",
    "mid": "#7dd3fc",
    "trail": "#c4b5fd",
    "accent": "#5eead4"
  }
}
```

More CLI flag examples:

```bash
# Timing & loops
fastfetch-shine --speed 1.5 --fps 60 --loop
fastfetch-shine --sweep 2.2 --delay 0.5 --rest 4.0 --loop
fastfetch-shine --loops 3 --rest 1.2 --bounce --preset gold

# Beam shape & angle
fastfetch-shine --slant 0 --width 0.6 --no-trail --preset ice
fastfetch-shine --slant -3 --width 1.5 --reverse --preset nord
fastfetch-shine --logo-only --intensity 0.6 --no-sparkles --loop

# Custom configs & logos
fastfetch-shine --preset gruvbox --logo ~/my-logo.txt
fastfetch-shine --shine-config ~/shine-alt.json -c ~/.config/fastfetch/config.jsonc
```

## Custom logo text

Put your ASCII logo in `~/.config/fastfetch/logo.txt` (see [`examples/logo.txt`](./examples/logo.txt); `$1`..`$4` map to fastfetch's logo colors), then set `"logo_file"` in `config.json` or pass `--logo ~/.config/fastfetch/logo.txt`.

## Shell integration

Fish (`~/.config/fish/config.fish`):

```fish
function fastfetch --wraps=fastfetch
    if isatty stdout
        test (count $argv) -eq 0; and fastfetch-shine --loop; or fastfetch-shine $argv
    else
        command fastfetch $argv
    end
end
```

Bash (`~/.bashrc`) / Zsh (`~/.zshrc`):

```bash
fastfetch() {
    if [[ -t 1 ]]; then
        [[ $# -eq 0 ]] && fastfetch-shine --loop || fastfetch-shine "$@"
    else
        command fastfetch "$@"
    fi
}
```

Swap `--loop` for `--once` or `--loops 2` if you want your prompt back automatically.

## Build from source

```bash
blood check
blood test
blood build --release --opt z --lto full -o ./fastfetch-shine
strip --strip-all ./fastfetch-shine
```

## Uninstall

```bash
./uninstall.sh         # remove binary, keep config
./uninstall.sh --all   # also remove config and restore .bak backups
```

## License

MIT License. See [LICENSE](./LICENSE).

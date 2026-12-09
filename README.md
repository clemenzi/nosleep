# nosleep

`nosleep` is a macOS command-line tool that keeps your Mac awake, even with the lid closed. It uses the built-in `pmset` command to change the system-wide sleep setting.

## Installation

On macOS, run:

```sh
curl -fsSL https://raw.githubusercontent.com/clemenzi/nosleep/main/install.sh | sh
```

If you already have a checkout, run `./install.sh` from the repository directory. The installer uses `sudo` to place `nosleep` in `/usr/local/bin`.

## Usage

| Command | What it does |
| --- | --- |
| `nosleep` | Shows the current status and help. |
| `nosleep on` | Disables system sleep, including when you close the lid. |
| `nosleep off` | Restores normal sleep behavior. |
| `nosleep --help` | Shows help. |

Changing the setting requires administrator privileges. The tool calls `sudo` for you. The setting stays in effect until you change it, so run `nosleep off` when you want normal sleep behavior again.

## License

[MIT](LICENSE)

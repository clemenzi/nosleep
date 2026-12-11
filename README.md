# nosleep

`nosleep` is a macOS command-line tool that keeps your Mac awake, even with the lid closed. It uses the built-in `pmset` command to change the system-wide sleep setting.

## Installation

On macOS, run:

```sh
curl -fsSL https://raw.githubusercontent.com/clemenzi/nosleep/main/bin/nosleep-install | sh
```

If you already have a checkout, run `./bin/nosleep-install` from the repository directory. The installer uses `sudo` to place `nosleep` in `/usr/local/bin`.

## Usage

| Command | What it does |
| --- | --- |
| `nosleep`, `nosleep status` | Shows the current status. |
| `nosleep status --plain` | Prints only `on` or `off` for scripts. |
| `nosleep on` (aliases `enable`, `true`, `1`) | Disables system sleep, including when you close the lid. |
| `nosleep off` (aliases `disable`, `false`, `0`) | Restores normal sleep behavior. |
| `nosleep --help`, `nosleep help` | Shows commands and options. |

`on` and `off` confirm the resulting sleep behavior and say when the setting already matches. They call `sudo` only when a change is needed and verify the result before reporting success. The setting stays in effect until you change it, so run `nosleep off` to restore normal sleep behavior.

For scripts, add `--no-prompt` to `on` or `off` to fail immediately if `sudo` would need to prompt:

```sh
nosleep on --no-prompt
nosleep status --plain
```

Exit codes are `0` for success, `1` for a runtime error, and `2` for invalid command-line arguments. Errors go to stderr.

## License

[MIT](LICENSE)

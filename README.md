# cs — CLI Snippet Manager

`cs` is a command-line snippet manager written in Rust. It stores shell commands and provides fast search, selection, and execution.

[![cs demo](./assets/demo.gif)](./assets/demo.gif)

## Installation

```bash
curl -fsSL https://raw.githubusercontent.com/dougmaitelli/cs/master/install.sh | bash
```

## Commands

| Command | Description |
|---------|-------------|
| `cs <query>` | Search snippets, select, edit inline, execute (filtered by current OS) |
| `cs add` | Interactive prompts to create a new snippet |
| `cs import` | Import snippets (interactive) |
| `cs list` | Show all snippets (filtered by current OS) |
| `cs delete <query>` | Search, select, confirm deletion |

## Global Flags

| Flag | Description |
|------|-------------|
| `--all-os` | Show/search snippets for all operating systems |
| `--no-fzf` | Disable fzf and use the built-in selector |

## Configuration

- **Primary path**: `$XDG_CONFIG_HOME/cs/snippets.toml`
- **Fallback path**: `~/.config/cs/snippets.toml`

### Configuration

```toml
[config]
nerd_fonts = true
includes = ["extra.toml"]
```

### Fields

- **nerd_fonts**: Enable nerd font icons in the UI (default: `false`)
- **includes**: Additional TOML files to load snippets from (relative to config directory)

### Snippet Structure

```toml
[[snippet]]
cmd = "dnf update -y"
description = "Update all Fedora packages"
tags = ["fedora", "dnf", "update", "packages"]
os = "fedora"
```

### Fields

- **cmd**: The shell command to execute (required)
- **description**: Human-readable description (required)
- **tags**: List of searchable tags (required, can be empty)
- **os**: Target operating system (required)

## Development

Use [Conventional Commits](https://github.com/dougmaitelli/gh-actions#check-commits-and-pr-titles) for PR titles and direct commits to `master`. Mark breaking changes with `!` before the colon in the PR title.

Run `make hooks` to install or refresh the [shared Git hooks](https://github.com/dougmaitelli/gh-actions#install-local-hooks), including if you previously ran `./setup-hooks.sh`. Pushes also run `make fmt-check lint` to check Rust formatting and Clippy.

Push a `vMAJOR.MINOR.PATCH` tag to release manually. The binaries use the tag as their version.

See the [monthly dependency release guide](https://github.com/dougmaitelli/gh-actions#schedule-monthly-patch-releases) for release criteria, previews, and recovery.


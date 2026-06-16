# Pete's Neovim Config

> [!NOTE]
> This config is built on top of **[BreadOnPenguins/nvim](https://github.com/BreadOnPenguins/nvim)** — all credit for the original structure, plugin choices, and design goes to them. This fork adds an [obsidian.nvim](https://github.com/epwalsh/obsidian.nvim) note-linking layer on top for use alongside an Obsidian vault.

---

## Prerequisites

Install these before cloning the config:

| Requirement | Why | Install |
|-------------|-----|---------|
| **Neovim ≥ 0.9** | Required by several plugins | `sudo apt install neovim` or [build from source](https://github.com/neovim/neovim/releases) |
| **A Nerd Font** | Icons in the file tree, statusline, and tabs | Download from [nerdfonts.com](https://www.nerdfonts.com/) and set it in your terminal |
| **git** | Plugin manager bootstrapping + gitsigns | `sudo apt install git` |
| **curl** | vim-plug auto-installs itself via curl | `sudo apt install curl` |
| **ripgrep** | Full-text grep search via fzf-lua (`Space g`) | `sudo apt install ripgrep` |
| **fzf** | Fuzzy finder backend | `sudo apt install fzf` |

### Optional (for linting)

Install whichever linters match the languages you work with. Linting runs automatically on save.

| Language | Linter | Install |
|----------|--------|---------|
| Lua | `luacheck` | `sudo apt install luarocks && sudo luarocks install luacheck` |
| Python | `flake8` | `pip install flake8` |
| Shell | `shellcheck` | `sudo apt install shellcheck` |
| C/C++ | `clang` | `sudo apt install clang` |
| Rust | `clippy` | Included with `rustup` |
| CSS | `stylelint` | `npm install -g stylelint stylelint-config-standard` |
| HTML | `htmlhint` | `npm install -g htmlhint` |

### For the Obsidian note-linking features

- An existing **Obsidian vault** (a directory of `.md` files — doesn't need Obsidian installed on the machine)
- Update the vault path in `lua/plugins/obsidian.lua` if yours differs from the default (`~/Nextcloud/NAS/Documents/Pete's Notes/`)

---

## Setup

```bash
# Back up any existing config first
mv ~/.config/nvim ~/.config/nvim.bak

# Clone this repo
git clone https://github.com/peterwinkley/nvim.git ~/.config/nvim
```

Open Neovim — vim-plug will auto-install itself on first launch. Then:

```
:PlugInstall
```

Wait for all plugins to install, then restart Neovim. That's it.

---

## Key Things to Know

- **Leader key is `Space`** — press it alone and wait for the which-key popup listing all bindings
- **Plugins** are configured in `lua/plugins/`, one file per plugin
- **Keymaps** are in `lua/config/mappings.lua`
- **Options** (line numbers, clipboard, etc.) are in `lua/config/options.lua`
- To add or remove a plugin: edit the `Plug()` block in `init.lua`, add/remove the matching `require()`, then run `:PlugInstall` or `:PlugClean`

---

## Obsidian Note Linking

This config integrates with your Obsidian vault so you can author and link notes without leaving Neovim. Links use Obsidian's `[[wikilink]]` format — notes created here open correctly in Obsidian and vice versa.

All bindings are under `Space o`:

| Binding | Action |
|---------|--------|
| `Space o f` | Fuzzy search / open any note in vault |
| `Space o n` | Create new note in the same folder as current file |
| `Space o e` | Extract selected text → new note, inserts `[[link]]` in place (Visual mode) |
| `Space o i` | Insert a `[[wikilink]]` at cursor |
| `Space o b` | Show backlinks for current note |
| `Space o d` | Open / create today's daily note |
| `Space o t` | Browse tags across vault |
| `Enter` / `gd` | Follow `[[wikilink]]` under cursor |

See [nvim-cheatsheet.md](nvim-cheatsheet.md) for a full reference of all keybindings.

---

## Cheat Sheet

A full beginner-friendly cheat sheet covering every feature and keybinding is in [`nvim-cheatsheet.md`](nvim-cheatsheet.md).

---

## Original Config

This is a fork of **[BreadOnPenguins/nvim](https://github.com/BreadOnPenguins/nvim)**. If you want a clean starting point without the Obsidian additions, start there.

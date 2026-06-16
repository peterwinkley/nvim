# Neovim Cheat Sheet
### Based on bread's neovim config

---

## Understanding Vim Modes

Neovim is modal — the keyboard does different things depending on which mode you're in.
The current mode is always shown in the status bar at the bottom left.

| Mode | How to Enter | What It's For |
|------|-------------|---------------|
| **Normal** | `Esc` (from anywhere) | Moving around, running commands. This is the default mode. |
| **Insert** | `i` (before cursor), `a` (after cursor), `o` (new line below) | Actually typing text |
| **Visual** | `v` (character), `V` (line), `Ctrl+v` (block) | Selecting text |
| **Command** | `:` | Running editor commands like save, quit, search/replace |

> **Golden rule:** When in doubt, press `Esc` to get back to Normal mode.

---

## The Leader Key

The **leader key** is `Space`. Many custom shortcuts start with it.

Press `Space` by itself and wait — a popup (which-key) will appear showing available bindings.

---

## Essential Survival Commands

These work in Normal mode unless noted.

| Key / Command | What It Does |
|---------------|-------------|
| `i` | Enter Insert mode to start typing |
| `Esc` | Go back to Normal mode (stop typing) |
| `:w` | Save the file |
| `:q` | Quit (closes the window) |
| `:wq` or `:x` | Save and quit |
| `:q!` | Quit without saving (force) |
| `u` | Undo |
| `Ctrl+r` | Redo |
| `.` | Repeat the last action |

---

## Navigation (Normal Mode)

### Basic Movement

| Key | What It Does |
|-----|-------------|
| `h` | Move left one character |
| `l` | Move right one character |
| `j` | Move down one line |
| `k` | Move up one line |
| `w` | Jump forward to the start of the next word |
| `b` | Jump backward to the start of the previous word |
| `e` | Jump to the end of the current word |
| `0` | Go to the beginning of the line |
| `$` | Go to the end of the line |
| `gg` | Go to the very first line of the file |
| `G` | Go to the very last line of the file |
| `{number}G` | Go to a specific line number (e.g., `42G` goes to line 42) |
| `Ctrl+d` | Scroll down half a page |
| `Ctrl+u` | Scroll up half a page |
| `zz` | Center the screen on the current line |

### Line Numbers

This config shows **relative line numbers** (distance from your current line) while you're actively editing. Absolute numbers show up when you're in Insert mode or when the window loses focus.

| Key | What It Does |
|-----|-------------|
| `Space nn` | Toggle between relative and absolute line numbers |

---

## Editing (Normal Mode)

| Key | What It Does |
|-----|-------------|
| `x` | Delete the character under the cursor |
| `dd` | Delete (cut) the entire current line |
| `yy` | Copy (yank) the entire current line |
| `p` | Paste after the cursor |
| `P` | Paste before the cursor |
| `r{char}` | Replace the character under the cursor with `{char}` |
| `ciw` | Change (delete and enter Insert mode) the whole word under cursor |
| `cw` | Change from cursor to end of word |
| `C` | Change from cursor to end of line |
| `D` | Delete from cursor to end of line |
| `o` | Open a new line below and enter Insert mode |
| `O` | Open a new line above and enter Insert mode |
| `>>` | Indent the current line to the right |
| `<<` | Indent the current line to the left |
| `~` | Toggle case of the character under cursor |

### In Visual Mode (after selecting text)

| Key | What It Does |
|-----|-------------|
| `d` | Delete selected text |
| `y` | Copy selected text |
| `>` | Indent selected lines right |
| `<` | Indent selected lines left |
| `Space i` | Auto-indent the selected lines |

### Auto-Formatting Extras

- **Auto-pairs**: Brackets, quotes, and parentheses close automatically as you type. Type `(` and you get `()` with cursor in the middle.
- **Clipboard**: Yanked/copied text goes directly to the system clipboard, so you can paste it outside of Neovim with `Ctrl+V`.
- **Undo history is saved to disk**: Even after closing Neovim, you can still undo previous changes when you reopen the file.

---

## Commenting Code

Provided by the Comment.nvim plugin.

| Key | What It Does |
|-----|-------------|
| `gcc` | Toggle comment on the current line |
| `gb` | Toggle block comment on current line |
| `gc{motion}` | Comment using a motion (e.g., `gc3j` comments 3 lines down) |
| `gco` | Add a comment on the line below |
| `gcO` | Add a comment on the line above |
| `gcA` | Add a comment at the end of the current line |
| `gcc` (Visual) | Toggle comment on selected lines |

---

## Saving and File Operations

| Key | What It Does |
|-----|-------------|
| `Space w` | Save the current file (faster than `:w`) |
| `Space d` | Save file with a new name (starts the `:w newname` command for you) |
| `Space x` | Make the current file executable (`chmod +x`) — useful for scripts |
| `Space mv` | Move the current file to a new location (starts the `mv` command) |
| `Space R` | Reload the Neovim config without restarting |

---

## Buffers (Open Files)

In Neovim, each open file is a "buffer." The buffer tabs are shown at the top of the screen (barbar plugin).

| Key | What It Does |
|-----|-------------|
| `Shift+l` | Switch to the next open buffer (tab) |
| `Shift+h` | Switch to the previous open buffer (tab) |
| `Alt+1` through `Alt+9` | Jump directly to buffer number 1–9 |
| `Alt+0` | Jump to the last buffer |
| `Alt+p` | Pin/unpin the current buffer (keeps it in place) |
| `Alt+Shift+l` | Move the current buffer tab one position to the right |
| `Alt+Shift+h` | Move the current buffer tab one position to the left |
| `Space q` | Close the current buffer |
| `Space Q` | Force-close the current buffer (even if unsaved) |
| `Space U` | Close ALL open buffers |

---

## Windows (Splits)

You can split the editor into multiple panes showing different files at once.

| Key | What It Does |
|-----|-------------|
| `Space vs` | Open a vertical split and show the next buffer in it |
| `Ctrl+h` | Move focus to the window on the left |
| `Ctrl+l` | Move focus to the window on the right |
| `Ctrl+j` | Move focus to the window below |
| `Ctrl+k` | Move focus to the window above |
| `F5` | Make the current window taller |
| `F6` | Make the current window shorter |
| `F7` | Make the current window wider |
| `F8` | Make the current window narrower |
| `:vsplit` | Open a vertical split (command) |
| `:split` | Open a horizontal split (command) |

---

## Search and Replace

| Key / Command | What It Does |
|---------------|-------------|
| `/searchterm` | Search forward in the file for "searchterm" |
| `?searchterm` | Search backward in the file |
| `n` | Jump to the next search match |
| `N` | Jump to the previous search match |
| `Space s` | Start a search-and-replace across the whole file (fill in the blanks: `:%s/OLD/NEW/g`) |
| `*` | Search for the word currently under the cursor |

> **Case sensitivity**: Searches ignore case by default. If you include any uppercase letters in your search, it becomes case-sensitive automatically.

---

## Fuzzy File Finder (fzf-lua)

Press these in Normal mode to open a fuzzy-search picker. Type part of a filename or text and it filters in real time. Press `Enter` to open the result.

| Key | What It Does |
|-----|-------------|
| `Space f` | Find files in the current project directory |
| `Space Fh` | Find files starting from your home directory |
| `Space Fc` | Find files inside `~/.config` |
| `Space Fl` | Find files inside `~/.local/src` |
| `Space Ff` | Find files in the directory above the current one |
| `Space Fr` | Resume the last search you ran |
| `Space g` | Search (grep) for text inside files in the project |
| `Space G` | Search for the exact word currently under the cursor |

### Inside the fuzzy finder window

| Key | What It Does |
|-----|-------------|
| Type anything | Filters the list in real time |
| `Enter` | Open the selected file |
| `Ctrl+f` | Scroll the preview down half a page |
| `Ctrl+b` | Scroll the preview up half a page |
| `F4` | Toggle the file preview on/off |
| `F2` | Toggle fullscreen |
| `Ctrl+z` | Cancel and close |

---

## File Tree (nvim-tree)

A sidebar file browser, 25 columns wide on the left.

| Key | What It Does |
|-----|-------------|
| `Space t` | Toggle the file tree open/closed |
| `g?` | Show help for all file tree keybindings (press while inside the tree) |

### Common file tree actions (while focused inside the tree)

| Key | What It Does |
|-----|-------------|
| `Enter` or `o` | Open the file or folder |
| `a` | Create a new file or directory |
| `d` | Delete a file |
| `r` | Rename a file |
| `x` | Cut a file |
| `c` | Copy a file |
| `p` | Paste a file |
| `q` | Close the file tree |

> The file tree automatically follows the file you're currently editing and closes itself if it's the last thing open.

---

## Terminal (FTerm — Floating Terminal)

A floating terminal window you can pop up over your editing session.

| Key | What It Does |
|-----|-------------|
| `Space z` | Open a floating terminal |
| `Esc` (in terminal) | Close the floating terminal (your session is preserved) |
| `Space H` | Open htop in a floating terminal |

---

## Git (gitsigns)

Git change indicators appear in the left gutter (the narrow column to the left of line numbers):

- `┃` — line was added or changed
- `_` — line was deleted
- `~` — line was changed and deleted

The buffer tab bar also shows per-file git status icons.

These are display-only indicators in this config — no custom Git action keybindings are defined beyond what gitsigns provides by default. For git operations, use the terminal (`Space z`).

---

## Markdown

This config has special Markdown support:

- **render-markdown.nvim**: Renders Markdown formatting visually inline (headers, bullets, checkboxes, links, callouts all look styled rather than raw)
- **Spellcheck** is automatically enabled when editing `.md` files
- **Word wrap** is automatically enabled in Markdown files

### Callout blocks (in Markdown)

Type these in a blockquote to get styled callout boxes:

```
> [!NOTE] This is a note
> [!TIP] A helpful tip
> [!WARNING] Pay attention
> [!IMPORTANT] Critical info
> [!CAUTION] Be careful
```

### Checkboxes (in Markdown)

| Syntax | Renders As |
|--------|-----------|
| `- [ ]` | Unchecked checkbox |
| `- [x]` | Checked checkbox |
| `- [-]` | In-progress (todo) |

---

## Note Linking (obsidian.nvim)

This config connects directly to your Obsidian vault at `~/Nextcloud/NAS/Documents/Pete's Notes/`. Notes created here use Obsidian's `[[wikilink]]` format so everything stays compatible when you switch between Neovim and Obsidian.

All commands are under `Space o`. Press `Space o` and wait for the which-key popup if you forget a binding.

### Opening and Finding Notes

| Key | What It Does |
|-----|-------------|
| `Space o f` | Fuzzy search across all notes in the vault — type part of a title or content to filter |
| `Space o d` | Open today's daily note (creates it if it doesn't exist, saved in `journals/`) |

### Creating Notes

| Key | What It Does |
|-----|-------------|
| `Space o n` | Create a new note — you'll be prompted for a title. The new file is saved in **the same folder as the note you're currently editing**. |
| `Space o e` | **Extract selected text to a new note** (Visual mode) — select some text, press this, give the new note a title, and the text moves to the new file. A `[[wikilink]]` is automatically inserted in its place. |

**Extract workflow step by step:**
1. Press `v` to enter Visual mode, then select the text you want to move
2. Press `Space o e`
3. Type a title for the new note and press `Enter`
4. The selected text is moved to the new note; a `[[link]]` replaces it in the original

### Linking Between Notes

| Key | What It Does |
|-----|-------------|
| `Space o i` | Insert a `[[wikilink]]` at the cursor — opens a fuzzy picker to search your vault and pick the target note |
| `Enter` or `gd` | Follow the `[[wikilink]]` under the cursor — opens that note in the current window |
| `Space o p` | **Peek** — shows the linked note's full content in a floating popup without leaving your current note. Press `q` or `Esc` to close. |
| `Space o v` | **Open in split** — opens the linked note in a vertical pane beside your current note so you can see and edit both at once. Use `Ctrl+h` / `Ctrl+l` to switch between panes, `:q` to close the split. |
| `Space o b` | Show all backlinks — lists every note in the vault that links to the current note |

### Tags

| Key | What It Does |
|-----|-------------|
| `Space o t` | Browse all tags used across the vault |

### Notes on format

- Links are written as `[[Note Title]]` — the same format Obsidian uses, so they work in both editors
- New notes get a YAML frontmatter block automatically with `id`, `aliases`, and `tags` fields — Obsidian reads these natively
- Filenames are slugified from the title (e.g. "My Idea" → `my-idea.md`)
- Daily notes go in `journals/YYYY-MM-DD.md` and are tagged `daily` automatically

---

## Twilight (Focus Mode)

Dims everything on screen except the code block you're currently working in.

| Key | What It Does |
|-----|-------------|
| `Space l` | Toggle focus/dim mode (Twilight) |

---

## CSV Files (decisive.nvim)

When editing CSV files:

| Key | What It Does |
|-----|-------------|
| `Space csa` | Align all columns visually (adds spaces to line them up) |
| `Space csA` | Remove column alignment |
| `[c` | Jump to the previous column |
| `]c` | Jump to the next column |

---

## Colorscheme / Themes

Three themes are installed and you can cycle between them.

| Key | What It Does |
|-----|-------------|
| `Space p` | Cycle to the next colorscheme |

Available themes (in cycle order):
1. **Catppuccin** (Frappe flavor, transparent background) — current default
2. **Gruvbox** (warm earthy tones, transparent background)
3. **Pywal16** (matches your terminal's pywal colors, if configured)

Your chosen theme is saved automatically and restored on next startup.

---

## Text Wrapping

| Key | What It Does |
|-----|-------------|
| `Space W` | Toggle line wrapping on/off for the current window |

---

## Plugin Management

| Key / Command | What It Does |
|---------------|-------------|
| `Space P` | Open the vim-plug installer (`:PlugInstall`) |
| `:PlugInstall` | Install any plugins listed in the config that aren't installed yet |
| `:PlugUpdate` | Update all installed plugins |
| `:PlugClean` | Remove plugins that are no longer in the config |

---

## URL Opening

| Key | What It Does |
|-----|-------------|
| `Space u` | Open the URL under the cursor in your default browser |

---

## Linting (Code Error Checking)

Linting runs automatically every time you **save** a file. Errors and warnings appear in the status bar. No manual action needed.

Supported languages: Lua, Python, Shell scripts, C/C++, Rust, CSS, HTML.

---

## Treesitter — Smart Selection

Treesitter understands your code's structure (functions, blocks, etc.) and lets you expand selections intelligently.

| Key | What It Does |
|-----|-------------|
| `gnn` | Start a smart selection at the cursor |
| `grn` | Expand the selection to the next larger code node |
| `grc` | Expand the selection to the enclosing scope |
| `grm` | Shrink the selection back down one level |

---

## Color Highlighting

Hex color codes like `#ff6600` or CSS values like `rgb(255, 100, 0)` are highlighted in their actual color inline in the editor. No action needed — it's always on.

---

## Miscellaneous Behaviors

- **Startup dashboard**: When you open Neovim without a file, you get a menu with shortcuts to common actions.
- **Cursor position restored**: When you reopen a file, the cursor returns to where you left off.
- **Yank highlight**: When you copy text, it briefly highlights in a different color so you can see what you grabbed.
- **Auto-close file tree**: If the file tree is the only thing left open, Neovim quits automatically.
- **No swap files**: Swap files are disabled. If Neovim crashes, rely on the undo file instead.
- **Which-key popup**: Press `Space` and wait — a menu pops up listing all Space-prefixed shortcuts.

---

## Quick Reference Card

```
OPEN/QUIT          MOVE               EDIT               BUFFERS
:e filename  Open  h j k l  Arrow    i  Insert mode     Shift+l  Next tab
:w           Save  w / b    Word     o  New line below   Shift+h  Prev tab
:q           Quit  gg / G   Top/Bot  dd Delete line      Alt+1-9  Go to tab
:wq          Both  Ctrl+d/u Page     yy Copy line        Space q  Close tab
Space w      Save  0 / $    Bol/Eol  p  Paste
                                     u  Undo
SEARCH             FILE TREE          TERMINAL           THEME
/text    Forward   Space t  Toggle    Space z  Float     Space p  Cycle
n / N    Next/Prev g?       Help      Space H  Htop
Space s  Replace
Space f  Fuzzy     COMMENTS           SPLITS             FOCUS
Space g  Grep      gcc  Toggle line   Space vs New split Space l  Twilight
                   gco  Line below    Ctrl+h/l Move win

NOTES (obsidian.nvim — Space o ...)
Space o f  Search vault       Space o n  New note (same folder)
Space o d  Today's daily      Space o i  Insert [[link]]
Space o b  Backlinks          Space o t  Browse tags
Enter/gd   Follow [[link]]    Space o p  Peek note (floating)
Space o e  Extract selection → new note  (Visual mode)
Space o v  Open link in vertical split
```

---

*Config by BreadOnPenguins — https://github.com/BreadOnPenguins/nvim*

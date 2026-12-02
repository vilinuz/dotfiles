# Neovim Cheatsheet

AstroNvim v5 defaults plus the custom `Space a` (Claude Code) group.

**Leader = `Space`.** Press `Space` and wait a moment to see a menu (which-key) of everything you can press next. Forgot a key? Use that menu or `Space f k` to search all keymaps.

## Switching "tabs" (open files)

The bar across the top lists your open files (vim calls them buffers), not real vim tabs.

| Key | Action |
|---|---|
| `]b` / `[b` | Next / previous file in the top bar |
| `Space b b` | Jump to a file by pressing the letter shown on its tab |
| `Space f b` | Search open files by name |
| `>b` / `<b` | Move the current tab right / left |
| `Space c` | Close the current file (`Space C` forces it) |
| `Space b c` | Close every file except this one |
| `Space b d` | Pick a tab to close |
| `]t` / `[t` | Next / previous real vim tab |

## Finding things

| Key | Action |
|---|---|
| `Space f f` | Find file by name |
| `Space f w` | Search text across the whole project |
| `Space f o` | Recently opened files |
| `Space f c` | Search for the word under the cursor |
| `Space f '` | Marks |
| `Space f r` | Registers |
| `Space f u` | Undo history |
| `Space e` | Toggle the file tree |
| `Space o` | Put the cursor in the file tree |

In the file tree: `a` creates a file (end the name with `/` for a folder), `d` deletes, `r` renames, `?` shows help.

## Splits and windows

| Key | Action |
|---|---|
| `\|` / `\` | Split vertically / horizontally |
| `Ctrl h/j/k/l` | Move between splits (this also works from a terminal) |
| `Ctrl + arrow keys` | Resize the current split |
| `Space q` | Close the current window |

## Code and LSP

| Key | Action |
|---|---|
| `gd` | Go to definition (`Ctrl o` takes you back, `Ctrl i` goes forward again) |
| `grr` | List references |
| `gri` | Go to implementation |
| `gy` | Go to type definition |
| `K` | Show docs for the thing under the cursor |
| `Space l a` / `gra` | Code actions (quick fixes, imports) |
| `Space l r` / `grn` | Rename a symbol everywhere |
| `Space l f` | Format the file |
| `Space l s` | Search symbols in the file |
| `Space l S` | Outline panel |
| `]d` / `[d` | Next / previous diagnostic |
| `]e` / `[e` | Next / previous error |
| `gl` | Show the full diagnostic message |
| `Space l D` | Search all diagnostics |
| `Space /` | Comment or uncomment a line or selection |

## Rust

The Rust pack uses rustaceanvim (rust-analyzer, with clippy on save), crates.nvim (in `Cargo.toml`) and codelldb for debugging. Every key in the "Code and LSP" section works in Rust files too.

| Key | Action |
|---|---|
| `Space u h` / `Space u H` | Toggle inlay hints (types and parameter names) in this file / everywhere |
| `Space l L` | Run the code lens on this line (for example "▶ Run" or "Debug" above `main` and tests) |
| `Space l l` | Refresh code lenses |
| `Space u L` | Toggle code lenses |
| `Space l a` | Code actions (rust-analyzer assists such as fill match arms or add derive) |

rustaceanvim has no default keys, so you run its features as commands (type `:RustLsp ` then `Tab` to see them all):

| Command | Action |
|---|---|
| `:RustLsp runnables` | Pick something to run: a binary, a test, an example |
| `:RustLsp testables` | Pick a test to run |
| `:RustLsp debuggables` | Pick something to start in the debugger |
| `:RustLsp run` / `:RustLsp debug` | Run / debug the target under the cursor |
| `:RustLsp expandMacro` | Show what the macro under the cursor expands to |
| `:RustLsp explainError` | Explain the error code under the cursor (`rustc --explain`) |
| `:RustLsp renderDiagnostic` | Show the diagnostic the way `cargo build` prints it |
| `:RustLsp openCargo` | Open this crate's `Cargo.toml` |
| `:RustLsp openDocs` | Open docs.rs for the symbol under the cursor |
| `:RustLsp parentModule` | Go to the parent module |
| `:RustLsp joinLines` | Join lines the Rust-aware way |
| `:RustLsp moveItem up` / `down` | Move the item (function, struct, arm) up / down |
| `:RustLsp hover actions` | Hover with clickable actions (run, debug, go to) |
| `:RustLsp flyCheck` | Run clippy now |

In `Cargo.toml` (crates.nvim): `K` shows a crate's versions and features, and `Space l a` offers to upgrade a dependency, change its version, or open its docs or repository. Completion suggests crate names and versions as you type.

### Debugging (codelldb)

| Key | Action |
|---|---|
| `F5` / `Space d c` | Start or continue |
| `F9` / `Space d b` | Toggle a breakpoint |
| `Space d B` | Clear all breakpoints |
| `F10` / `Space d o` | Step over |
| `F11` / `Space d i` | Step into |
| `Shift F11` / `Space d O` | Step out |
| `Space d s` | Run to the cursor |
| `Space d u` | Toggle the debugger UI |
| `Space d h` | Show the value under the cursor |
| `Space d R` | Toggle the REPL |
| `Shift F5` / `Space d Q` | Stop debugging |

## Git

| Key | Action |
|---|---|
| `Space g g` | Lazygit, a full git interface (needs `lazygit` installed) |
| `]g` / `[g` | Next / previous changed section ("hunk") |
| `Space g t` | Git status |
| `Space g b` | Git branches |

## Terminal

| Key | Action |
|---|---|
| `F7` or `Ctrl '` | Open or close a floating terminal |
| `Space t f` | Floating terminal |
| `Space t h` | Terminal in a horizontal split |
| `Space t v` | Terminal in a vertical split |

## Claude Code (custom mappings)

| Key | Action |
|---|---|
| `Space a c` | Open or close Claude |
| `Space a f` | Focus the Claude window |
| `Space a s` | Send the selected text to Claude (in visual mode) |
| `Space a a` | Accept Claude's proposed change |
| `Space a d` | Reject Claude's proposed change |

## Saving, quitting, sessions, toggles

| Key | Action |
|---|---|
| `Space w` | Save |
| `Ctrl s` | Force save |
| `Space Q` | Exit Neovim |
| `Space S l` | Reopen the last session, with all its files and splits |
| `Space S s` | Save this session |
| `Space u w` | Toggle line wrap |
| `Space u d` | Toggle diagnostics |
| `Space u Z` | Toggle zen mode |
| `Space p s` | Plugin status |
| `Space p a` | Update plugins and Mason tools |

## Core vim habits

| Key | Action |
|---|---|
| `Esc` | Back to normal mode (press it twice if you feel lost) |
| `u` / `Ctrl r` | Undo / redo |
| `ciw` | Change the word under the cursor |
| `ci"` | Change the text inside quotes |
| `dd` / `yy` / `p` | Delete a line / copy a line / paste |
| `*` then `n` / `N` | Search for the word under the cursor, then go to the next / previous match |
| `zc` / `zo` | Close / open a fold |
| `zR` / `zM` | Open / close all folds |

## Top five to learn first

1. `Space f f`: find a file
2. `Space f w`: search the project
3. `]b` / `[b`: switch between open files
4. `gd` then `Ctrl o`: go to a definition and back
5. `Space` on its own: show the menu

# Keybind Cheat Sheet

> Leader key: `<Space>`

This file lists every custom mapping defined in this config.

## Normal mode (core)

| Key | Action |
|---|---|
| `<A-'>` | Go to end of line |
| `<A-;>` | Go to start of line |
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Move between windows |
| `<C-Up>` / `<C-Down>` | Resize window up/down |
| `<C-Left>` / `<C-Right>` | Resize window left/right |
| `<Tab>` / `<S-Tab>` | Cycle windows forward/back |
| `n` / `N` | Next/prev search result and center cursor |
| `<leader>+` / `<leader>-` | Increment/decrement number under cursor |
| `<leader>;;` | Duplicate current line |
| `<leader>bd` | Delete current buffer |
| `<leader>bn` / `<leader>bp` | Next/previous buffer |
| `<leader>bl` | Telescope: list buffers |
| `<leader>w` / `<leader>W` | Save file / save all files |
| `<leader>q` / `<leader>Q` | Quit / force quit all |
| `<leader>nh` | Clear search highlight |
| `<leader>sr` | Start global search/replace (`:%s/`) |
| `<leader>f` | LSP format buffer |
| `<leader>oi` | TypeScript organize imports |

## Visual mode (core)

| Key | Action |
|---|---|
| `J` / `K` | Move selected lines down/up |
| `<leader>sr` | Search/replace in selection (`:s/`) |
| `<` / `>` | Re-indent and keep selection |

## Insert / Terminal / Command mode (core)

| Mode | Key | Action |
|---|---|---|
| Insert | `jj` / `jk` | Exit insert mode |
| Terminal | `<Esc>` | Exit terminal mode |
| Command | `<C-j>` / `<C-k>` | Next/previous command history entry |

## Telescope

| Key | Action |
|---|---|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep (from `remap.lua`) |
| `<leader>fs` | Live grep (from `telescope.lua`) |
| `<leader>fb` | Buffers |
| `<leader>fh` | Help tags |
| `<leader>fr` | Recent files |
| `<leader>fc` | Grep string under cursor |

> Note: `<leader>ff`, `<leader>fr`, and `<leader>fc` are defined in both `remap.lua` and `telescope.lua` with equivalent behavior.

## LSP (buffer-local on attach)

| Key | Action |
|---|---|
| `gd` | Go to definition |
| `gr` | Go to references |
| `gI` | Go to implementation |
| `D` | Go to type definition |
| `ds` | Document symbols |
| `ws` | Workspace symbols |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code action (normal + visual) |
| `K` | Hover docs |
| `gD` | Go to declaration |
| `<leader>rs` | Restart LSP |
| `<C-k>` (insert) | Signature help (if supported) |

## Trouble

| Key | Action |
|---|---|
| `<leader>xx` | Toggle Trouble |
| `<leader>xw` | Workspace diagnostics |
| `<leader>xd` | Document diagnostics |
| `<leader>xq` | Quickfix list |
| `<leader>xl` | Location list |

## Toggle / Utility

| Key | Action |
|---|---|
| `<leader>tt` | Toggle terminal (`ToggleTerm`) |
| `<leader>ul` | Toggle invisible characters |
| `<leader>uc` | Toggle cursorline |
| `<leader>uw` | Toggle line wrap |
| `<leader>?` | Show buffer-local keymaps (which-key) |

## AI / Agentic

| Key | Action |
|---|---|
| `<leader>aa` | Toggle Copilot Chat |
| `<leader>ae` | Explain code |
| `<leader>ax` | Fix diagnostics |
| `<leader>ap` | Agent plan prompt |
| `<leader>ar` (visual) | Agent refactor prompt |
| `<leader>at` | Agent tests prompt |
| `<leader>ai` | Prompt for custom AI question |
| `<leader>af` | Format with Conform (`conform.nvim`) |

## File tree & Harpoon

| Key | Action |
|---|---|
| `<A-n>` | Toggle `nvim-tree` |
| `<leader>ha` | Harpoon: add file |
| `<leader>hh` | Harpoon: toggle menu |

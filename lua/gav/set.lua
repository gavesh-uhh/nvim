-- Performance optimizations
vim.opt.lazyredraw = true -- Don't redraw while executing macros
vim.opt.hidden = true     -- Hide buffers instead of closing them
vim.opt.updatetime = 300  -- Faster completion
vim.opt.timeoutlen = 300  -- Faster key sequence completion
vim.opt.ttimeoutlen = 10  -- Faster key code completion

-- Clipboard
vim.opt.clipboard = "unnamedplus" -- Sync registers between OS and Nvim

-- Indentation
vim.opt.tabstop = 2        -- Number of spaces that a <Tab> in the file counts for
vim.opt.softtabstop = 2    -- Number of spaces inserted for <Tab>
vim.opt.shiftwidth = 2     -- Number of spaces to use for auto-indenting
vim.opt.expandtab = true   -- Convert tabs to spaces
vim.opt.autoindent = true  -- Enable auto-indenting
vim.opt.smartindent = true -- Enable smart-indenting

-- Search
vim.opt.ignorecase = true -- Ignore case when searching
vim.opt.smartcase = true  -- Override 'ignorecase' if the search pattern contains upper case characters
vim.opt.hlsearch = true   -- Highlight search results
vim.opt.incsearch = true  -- Incremental searching
vim.opt.showmatch = true  -- Show matching brackets

-- UI
vim.opt.number = true         -- Show line numbers
vim.opt.relativenumber = true -- Show relative line numbers
vim.opt.wrap = false          -- Disable line wrapping
vim.opt.cursorline = true     -- Highlight the current line
vim.opt.cursorcolumn = false  -- Don't highlight current column
vim.opt.scrolloff = 8         -- Keep 8 lines above/below cursor
vim.opt.sidescrolloff = 8     -- Keep 8 columns left/right of cursor
vim.opt.signcolumn = "yes"    -- Always show sign column
vim.opt.showmode = false      -- Don't show mode in cmd line (handled by lualine)
vim.opt.showcmd = false       -- Don't show command in status line
vim.opt.ruler = false         -- Don't show ruler (handled by lualine)

-- File handling
vim.opt.backup = false                              -- Disable backup files
vim.opt.swapfile = false                            -- Disable swap files
vim.opt.undofile = true                             -- Enable persistent undo
vim.opt.undodir = vim.fn.stdpath("data") .. "/undo" -- Undo directory

-- Window management
vim.opt.splitright = true   -- Split vertically to the right
vim.opt.splitbelow = true   -- Split horizontally below
vim.opt.equalalways = false -- Don't resize windows when splitting/closing

-- Terminal
vim.opt.termguicolors = true -- Enable true color support
vim.opt.shellslash = false   -- Use backslash as path separator on Windows

-- Security
vim.opt.modelines = 0 -- Disable modelines for security
vim.opt.secure = true -- Secure mode for .nvimrc files

-- Folding
vim.opt.foldmethod = "indent" -- Fold based on indentation
vim.opt.foldlevel = 99        -- Don't fold by default
vim.opt.foldnestmax = 10      -- Maximum fold nesting level

-- Wildmenu
vim.opt.wildmenu = true                -- Enable wildmenu
vim.opt.wildmode = "longest:full,full" -- Wildmenu mode
vim.opt.wildignore = "*.o,*.obj,*.dylib,*.bin,*.dll,*.so,*.pyc,*.jpg,*.png,*.gif,*.pdf,*.git,*.hg,*.svn,*.DS_Store"

-- List chars
vim.opt.list = false -- Don't show invisible characters by default
vim.opt.listchars = { tab = "→ ", eol = "↲", nbsp = "␣", trail = "•", extends = "⟩", precedes = "⟨" }

-- Mouse
vim.opt.mouse = "a" -- Enable mouse in all modes

-- Completion
vim.opt.completeopt = "menu,menuone,noselect,preview" -- Completion options

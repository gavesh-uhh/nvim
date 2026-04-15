local keymap = vim.keymap
local opts = { noremap = true, silent = true }

-- Set leader key
vim.g.mapleader = " "
vim.g.localmapleader = " "

-- ============================================================================
-- GENERAL KEYMAPS
-- ============================================================================

-- Quick motions
keymap.set("n", "<A-'>", "$", { desc = "Go to end of line" })
keymap.set("n", "<A-;>", "^", { desc = "Go to start of line" })

-- Better window navigation
keymap.set("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
keymap.set("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
keymap.set("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
keymap.set("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Buffer resizing
keymap.set("n", "<C-Up>", ":resize -2<CR>", opts)
keymap.set("n", "<C-Down>", ":resize +2<CR>", opts)
keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", opts)
keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Buffer navigation
keymap.set("n", "<Tab>", "<C-w>w", { desc = "Switch windows" })
keymap.set("n", "<S-Tab>", "<C-w>W", { desc = "Switch windows (reverse)" })

-- Keep cursor in middle when searching
keymap.set("n", "n", "nzzzv", opts)
keymap.set("n", "N", "Nzzzv", opts)

-- Number incrementing
keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment number" })
keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement number" })

-- Move lines around
keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
keymap.set("v", "K", ":m '<-1<CR>gv=gv", { desc = "Move line up" })

-- Line duplication
keymap.set("n", "<leader>;;", "yy1p", { desc = "Duplicate line" })

-- ============================================================================
-- BUFFER MANAGEMENT
-- ============================================================================

keymap.set("n", "<leader>bd", ":bdelete<CR>", { desc = "Delete buffer" })
keymap.set("n", "<leader>bn", ":bnext<CR>", { desc = "Next buffer" })
keymap.set("n", "<leader>bp", ":bprevious<CR>", { desc = "Previous buffer" })
keymap.set("n", "<leader>bl", ":Telescope buffers<CR>", { desc = "List buffers" })

-- ============================================================================
-- FILE OPERATIONS
-- ============================================================================

keymap.set("n", "<leader>w", ":w<CR>", { desc = "Save file" })
keymap.set("n", "<leader>W", ":wa<CR>", { desc = "Save all files" })
keymap.set("n", "<leader>q", ":q<CR>", { desc = "Quit" })
keymap.set("n", "<leader>Q", ":qa!<CR>", { desc = "Quit all" })

-- ============================================================================
-- SEARCH AND REPLACE
-- ============================================================================

-- Clear search highlights
keymap.set("n", "<leader>nh", ":nohlsearch<CR>", { desc = "Clear search highlights" })

-- Search and replace
keymap.set("n", "<leader>sr", ":%s/", { desc = "Search and replace" })
keymap.set("v", "<leader>sr", ":s/", { desc = "Search and replace in selection" })

-- ============================================================================
-- CODE ACTIONS
-- ============================================================================

-- Formatting
keymap.set("n", "<leader>f", function()
  vim.lsp.buf.format({ async = true })
end, { desc = "Format code" })

-- Organize imports
keymap.set("n", "<leader>oi", function()
  vim.lsp.buf.execute_command({
    command = "_typescript.organizeImports",
    arguments = { vim.fn.expand("%:p") }
  })
end, { desc = "Organize imports" })

-- ============================================================================
-- TELESCOPE INTEGRATION
-- ============================================================================

keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Live grep" })
keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Find buffers" })
keymap.set("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Help tags" })
keymap.set("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>", { desc = "Recent files" })
keymap.set("n", "<leader>fc", "<cmd>Telescope grep_string<CR>", { desc = "Grep string under cursor" })

-- ============================================================================
-- LSP KEYMAPS (will be overridden by LSP attach)
-- ============================================================================

-- These will be set up in the LSP configuration
-- gd - goto definition
-- gr - goto references
-- gI - goto implementation
-- <leader>D - type definition
-- <leader>ds - document symbols
-- <leader>ws - workspace symbols
-- <leader>rn - rename
-- <leader>ca - code actions
-- K - hover documentation
-- gD - goto declaration

-- ============================================================================
-- TROUBLE/TROUBLE-SHOOTING
-- ============================================================================

keymap.set("n", "<leader>xx", "<cmd>TroubleToggle<CR>", { desc = "Toggle trouble" })
keymap.set("n", "<leader>xw", "<cmd>TroubleToggle workspace_diagnostics<CR>", { desc = "Workspace diagnostics" })
keymap.set("n", "<leader>xd", "<cmd>TroubleToggle document_diagnostics<CR>", { desc = "Document diagnostics" })
keymap.set("n", "<leader>xq", "<cmd>TroubleToggle quickfix<CR>", { desc = "Quickfix" })
keymap.set("n", "<leader>xl", "<cmd>TroubleToggle loclist<CR>", { desc = "Location list" })

-- ============================================================================
-- TERMINAL
-- ============================================================================

keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
keymap.set("n", "<leader>tt", "<cmd>ToggleTerm<CR>", { desc = "Toggle terminal" })

-- ============================================================================
-- UTILITY
-- ============================================================================

-- Toggle list chars
keymap.set("n", "<leader>ul", function()
  vim.opt.list = not vim.opt.list
end, { desc = "Toggle invisible characters" })

-- Toggle cursor line
keymap.set("n", "<leader>uc", function()
  vim.opt.cursorline = not vim.opt.cursorline
end, { desc = "Toggle cursor line" })

-- Toggle wrap
keymap.set("n", "<leader>uw", function()
  vim.opt.wrap = not vim.opt.wrap
end, { desc = "Toggle line wrap" })


-- ============================================================================
-- AI / AGENTIC WORKFLOWS
-- ============================================================================

keymap.set("n", "<leader>aa", "<cmd>CopilotChatToggle<CR>", { desc = "AI chat toggle" })
keymap.set("n", "<leader>ae", "<cmd>CopilotChatExplain<CR>", { desc = "AI explain code" })
keymap.set("n", "<leader>ax", "<cmd>CopilotChatFix<CR>", { desc = "AI fix diagnostics" })
keymap.set("n", "<leader>ap", "<cmd>CopilotChat AgentPlan<CR>", { desc = "AI implementation plan" })
keymap.set("v", "<leader>ar", "<cmd>CopilotChat AgentRefactor<CR>", { desc = "AI refactor selection" })
keymap.set("n", "<leader>at", "<cmd>CopilotChat AgentTests<CR>", { desc = "AI suggest tests" })
keymap.set("n", "<leader>ai", function()
  local ok = pcall(require, "CopilotChat")
  if not ok then
    vim.notify("CopilotChat is not available", vim.log.levels.WARN)
    return
  end

  vim.ui.input({ prompt = "Ask AI > " }, function(input)
    if input and input ~= "" then
      vim.cmd("CopilotChat " .. input)
    end
  end)
end, { desc = "AI ask anything" })

-- ============================================================================
-- INSERT MODE
-- ============================================================================

-- Quick escape
keymap.set("i", "jj", "<Esc>", opts)
keymap.set("i", "jk", "<Esc>", opts)

-- ============================================================================
-- VISUAL MODE
-- ============================================================================

-- Stay in indent mode
keymap.set("v", "<", "<gv", opts)
keymap.set("v", ">", ">gv", opts)

-- ============================================================================
-- COMMAND MODE
-- ============================================================================

-- Quick command line navigation
keymap.set("c", "<C-j>", "<Down>", opts)
keymap.set("c", "<C-k>", "<Up>", opts)

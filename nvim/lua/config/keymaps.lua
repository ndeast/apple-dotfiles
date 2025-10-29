-- Basic keymaps
local keymap = vim.keymap

-- General
keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })
keymap.set("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit" })

-- Resize windows
keymap.set("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase window height" })
keymap.set("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease window height" })
keymap.set("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease window width" })
keymap.set("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase window width" })

-- Buffer navigation
keymap.set("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
keymap.set("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })

-- Clear search highlighting
keymap.set("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlights" })

-- Better indenting
keymap.set("v", "<", "<gv", { desc = "Indent left" })
keymap.set("v", ">", ">gv", { desc = "Indent right" })

-- Move lines
keymap.set("n", "<A-j>", "<cmd>m .+1<cr>==", { desc = "Move line down" })
keymap.set("n", "<A-k>", "<cmd>m .-2<cr>==", { desc = "Move line up" })
keymap.set("v", "<A-j>", ":m '>+1<cr>gv=gv", { desc = "Move selection down" })
keymap.set("v", "<A-k>", ":m '<-2<cr>gv=gv", { desc = "Move selection up" })

-- Lazy.nvim
keymap.set("n", "<leader>l", "<cmd>Lazy<cr>", { desc = "Open Lazy" })

-- File browsing: Space+pv opens Neovim's built-in file explorer (Ex command)
keymap.set("n", "<leader>pv", vim.cmd.Ex)

-- Moving lines in visual mode
-- In visual mode, J moves selected lines down, K moves them up
-- gv=gv re-selects and re-indents the moved lines
keymap.set("v", "J", ":m '>+1<CR>gv=gv")
keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Centering screen movements
-- These add zz (center cursor on screen) to common movements
-- When you jump half-page down/up or search, the cursor stays centered—less jarring
keymap.set("n", "<C-d>", "<C-d>zz")
keymap.set("n", "<C-u>", "<C-u>zz")
keymap.set("n", "n", "nzzzv")
keymap.set("n", "N", "Nzzzv")

-- Join lines without moving cursor
-- mz marks current position, J joins lines, `z returns to the mark
-- Keeps cursor in the same spot instead of jumping to end of joined line
keymap.set("n", "J", "mzJ`z")


-- Greatest remap ever: Paste without overwriting clipboard
-- Space+p in visual mode pastes without affecting the clipboard
-- It deletes to _ (void register—discarded) then pastes
keymap.set("x", "<leader>p", [["_dP]])

-- Next greatest remap ever (credit: asbjornHaland)
-- Clipboard integration for yanking to system clipboard
-- Space+y yanks selection to system clipboard (works in normal and visual mode)
-- Space+Y yanks entire line to system clipboard
keymap.set({"n", "v"}, "<leader>y", [["+y]])
keymap.set("n", "<leader>Y", [["+Y]])

-- Delete without affecting clipboard
-- Space+d deletes to void register (discards without copying to clipboard)
keymap.set({"n", "v"}, "<leader>d", [["_d]])

-- Escape from insert mode
-- Ctrl+C exits insert mode (alternative to Esc)
keymap.set("i", "<C-c>", "<Esc>")

-- Disable Ex mode
-- Q normally enters Ex mode (usually accidental), this disables it
keymap.set("n", "Q", "<nop>")

-- Tmux integration: launch tmux-sessionizer
-- Ctrl+F launches tmux-sessionizer in a new tmux window
-- (tmux-sessionizer is a script to quickly jump between projects)
keymap.set("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>")

-- LSP: Format current file
-- Space+f formats the current buffer using LSP (Language Server Protocol)
keymap.set("n", "<leader>f", vim.lsp.buf.format)

-- Location list navigation (LSP diagnostics, etc.)
-- Space+k goes to next item in location list
-- Space+j goes to previous item in location list
-- zz centers cursor on screen after jumping
keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz")
keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz")

-- Find and replace for word under cursor
-- Space+s opens find/replace dialog with the word under cursor pre-filled
-- <C-r><C-w> automatically inserts the word under cursor
-- gI flag makes search case-insensitive
keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

-- Make file executable
-- Space+x runs chmod +x on the current file (makes it executable)
-- silent suppresses the output message
keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

-- Edit plugin configuration file
-- Space+vpp opens your packer/plugin config file for quick editing
-- Note: This path is specific to ThePrimeagen's dotfiles, customize as needed
keymap.set("n", "<leader>vpp", "<cmd>e ~/.dotfiles/nvim/.config/nvim/lua/theprimeagen/packer.lua<CR>");

-- Fun animation: Matrix-style rain effect
-- Space+mr runs a cellular automaton rain animation (requires CellularAutomaton plugin)
keymap.set("n", "<leader>mr", "<cmd>CellularAutomaton make_it_rain<CR>");

-- Source (reload) current Lua file
-- Space+Space sources/reloads the current Lua config file
-- Useful for testing config changes without restarting Neovim
keymap.set("n", "<leader><leader>", function()
    vim.cmd("so")
end)

-- Tmux integration: seamless navigation between Neovim splits and Tmux panes
-- These mappings work with vim-tmux-navigator plugin
-- Ctrl+H moves to left pane/split
-- Ctrl+J moves to bottom pane/split
-- Ctrl+K moves to top pane/split
-- Ctrl+L moves to right pane/split
-- This creates a unified navigation experience across Neovim and Tmux
keymap.set("n", "<C-h>", "<cmd> TmuxNavigateLeft<CR>", { desc = "window left" })
keymap.set("n", "<C-l>", "<cmd> TmuxNavigateRight<CR>", { desc = "window right" })
keymap.set("n", "<C-j>", "<cmd> TmuxNavigateDown<CR>", { desc = "window down" })
keymap.set("n", "<C-k>", "<cmd> TmuxNavigateUp<CR>", { desc = "window up" })




--   ___ ___ .__             .__/\             .__                        --
--  /   |   \|__| ________ __|__)/______ ___  _|__| ____________   ____   --
-- /    ~    \  |/  ___/  |  \  |/  ___/ \  \/ /  |/     \_  __ \_/ ___\  --
-- \    Y    /  |\___ \|  |  /  |\___ \   \   /|  |  Y Y  \  | \/\  \___  --
--  \___|_  /|__/____  >____/|__/____  >   \_/ |__|__|_|  /__|    \___  > --
--        \/         \/              \/                 \/            \/  --

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- keymaps
vim.keymap.set("i", "jj", "<ESC>", { silent = true })
vim.keymap.set("n", "<leader><Space>", "<cmd>wq<CR>", { silent = true })
vim.keymap.set("n", "<leader>Q", "<cmd>confirm qall<CR>", { desc = "Quit All" })
vim.keymap.set("n", "<Esc>", function()
  vim.cmd.nohlsearch()
  local notify = package.loaded["notify"]
  if notify then
    notify.dismiss({ silent = true, pending = true })
  end
end, { desc = "Clear search highlight and dismiss notifications" })

vim.keymap.set("n", "<leader>ll", "<cmd>Lazy<cr>", { desc = "Open Lazy" })

-- Copy whole buffer to clipboard
local function copy_all()
  vim.cmd("silent %yank +")
  vim.notify(("Copied %d lines"):format(vim.api.nvim_buf_line_count(0)))
end
vim.api.nvim_create_user_command("CopyAll", copy_all, { desc = "Copy whole buffer to clipboard" })
vim.keymap.set("n", "<leader>ya", copy_all, { desc = "Copy whole buffer" })

-- Buffer switch
vim.keymap.set("n", "<Tab>", ":bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<S-Tab>", ":bprev<CR>", { desc = "Previous buffer" })

-- Tab pages
vim.keymap.set("n", "<leader>tt", "<cmd>tabs<CR>", { desc = "List Tabs" })
vim.keymap.set("n", "<leader>tn", "<cmd>tabnew<CR>", { desc = "New Tab" })
vim.keymap.set("n", "<leader>tc", "<cmd>tabclose<CR>", { desc = "Close Tab" })
vim.keymap.set("n", "<leader>tl", "<cmd>tabnext<CR>", { desc = "Next Tab" })
vim.keymap.set("n", "<leader>th", "<cmd>tabprevious<CR>", { desc = "Previous Tab" })

-- move cursor in insert mode
vim.keymap.set("i", "<C-h>", "<Left>")
vim.keymap.set("i", "<C-j>", "<Down>")
vim.keymap.set("i", "<C-k>", "<Up>")
vim.keymap.set("i", "<C-l>", "<Right>")
vim.keymap.set("i", "<C-e>", "<Esc>ea")
vim.keymap.set("i", "<C-b>", "<Esc>bi")


-- Plugin Keymaps

-- accelerated_jk
vim.keymap.set("n", "j", "<Plug>(accelerated_jk_gj)", {})
vim.keymap.set("n", "k", "<Plug>(accelerated_jk_gk)", {})

-- oil.nvim
vim.keymap.set("n", "<leader>e", "<cmd>Oil<CR>", { desc = "Open oil.nvim" })

-- Nvim tree
vim.keymap.set("n", "<leader>E", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle File Tree" })

-- render-markdown.nvim
vim.keymap.set("n", "<leader>mt", "<cmd>RenderMarkdown toggle<CR>", { desc = "Toggle Markdown Preview" })

-- Telescope Nvim
local tel = function(fn)
  return function()
    require("telescope.builtin")[fn]()
  end
end

vim.keymap.set("n", "<leader>ff", tel("find_files"), { desc = "Find Files" })
vim.keymap.set("n", "<leader>fg", tel("live_grep"), { desc = "Live Grep" })
vim.keymap.set("n", "<leader>fb", tel("buffers"), { desc = "Buffers" })
vim.keymap.set("n", "<leader>fh", tel("help_tags"), { desc = "Help Tags" })

-- gitsigns
local gs = function(fn) return function() require("gitsigns")[fn]() end end

vim.keymap.set("n", "]h", gs("next_hunk"), { desc = "Next Hunk" })
vim.keymap.set("n", "[h", gs("prev_hunk"), { desc = "Prev Hunk" })
vim.keymap.set("n", "<leader>hs", gs("stage_hunk"), { desc = "Stage Hunk" })
vim.keymap.set("n", "<leader>hr", gs("reset_hunk"), { desc = "Reset Hunk" })
vim.keymap.set("n", "<leader>hp", gs("preview_hunk"), { desc = "Preview Hunk" })
vim.keymap.set("n", "<leader>tb", gs("toggle_current_line_blame"), { desc = "Toggle Blame" })

-- glance.nvim
vim.keymap.set("n", "gD", "<cmd>Glance definitions<CR>", {
  desc = "Glance Definitions",
})

vim.keymap.set("n", "gR", "<cmd>Glance references<CR>", {
  desc = "Glance References",
})

vim.keymap.set("n", "gY", "<cmd>Glance type_definitions<CR>", {
  desc = "Glance Type Definitions",
})

vim.keymap.set("n", "gM", "<cmd>Glance implementations<CR>", {
  desc = "Glance Implementations",
})


-- Window Management
-- Split window
vim.keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Vertical Split" })
vim.keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Horizontal Split" })

-- Move across windows
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-l>", "<C-w>l")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")

-- Change window size
vim.keymap.set("n", "<C-Up>", ":resize -2<CR>")
vim.keymap.set("n", "<C-Down>", ":resize +2<CR>")
vim.keymap.set("n", "<C-Right>", ":vertical resize -2<CR>")
vim.keymap.set("n", "<C-Left>", ":vertical resize +2<CR>")

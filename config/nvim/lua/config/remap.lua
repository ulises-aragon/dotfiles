-- move highlighted text
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- paste over selection without copying selection
vim.keymap.set("x", "<leader>p", [["_dP]])

-- open diagnostic for current line
vim.keymap.set("n", "<leader>lo", "<cmd>lua vim.diagnostic.open_float()<cr>")

-- regenerate sourcemap
vim.keymap.set("n", "<leader>lr", "<cmd>LuauLsp regenerate_sourcemap<cr>")

-- copy to system clipboard
vim.keymap.set("n", "<leader>Y", [["+Y]])
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])

-- delete to void register
vim.keymap.set({ "n", "v" }, "<leader>d", "\"_d")
vim.keymap.set("n", "<leader>e", vim.cmd.Ex)

-- telescope
local telescope = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", telescope.find_files)
vim.keymap.set("n", "<leader>fg", telescope.live_grep)

-- replace all occurrences of current word
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

-- harpoon
local harpoon = require("harpoon")

harpoon:setup()

vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end)
vim.keymap.set("n", "<leader>h", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

vim.keymap.set("n", "<C-h>", function() harpoon:list():select(1) end)
vim.keymap.set("n", "<C-j>", function() harpoon:list():select(2) end)
vim.keymap.set("n", "<C-k>", function() harpoon:list():select(3) end)
vim.keymap.set("n", "<C-l>", function() harpoon:list():select(4) end)

vim.keymap.set("n", "<leader>Left", function() harpoon:list():prev() end)
vim.keymap.set("n", "<leader><Right>", function() harpoon:list():next() end)

--nvim-tree
local nvim_tree = require("nvim-tree.api")

vim.keymap.set("n", "<leader>e", nvim_tree.tree.toggle)

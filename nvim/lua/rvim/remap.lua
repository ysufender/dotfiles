vim.g.mapleader = " "

-- Nvim Tree exists so no need for this
--vim.keymap.set("n", "<leader>e", vim.cmd.Ex)

-- Move block of code
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Append the line below to end of this line
vim.keymap.set("n", "J", "mzJ`z")

-- Restart LSP
vim.keymap.set("n", "<leader>rst", "<cmd>LspRestart<cr>")

-- greatest remap ever
vim.keymap.set("x", "<leader>p", [["_dP]])
vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]])
--vim.keymap.set({ "n", "v" }, "<leader>y", [["_y]])

vim.keymap.set("n", "Q", "<nop>")

vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

--vim.keymap.set("n", "<C-u>", "<C-u>zz")
--vim.keymap.set(
--    "n",
--    "<leader>ee",
--    "oif err != nil {<CR>}<Esc>Oreturn err<Esc>"
--)

-- Source Current File 
vim.keymap.set("n", "<leader><leader>", function()
    vim.cmd("so")
end)

-- Execute Command In Underlying Shell
vim.keymap.set("n", "<leader>cmd", function()
    local input = vim.fn.input("Command to Execute >>> ")
    vim.cmd("!" .. input)
end)

-- Delete Buffer
vim.keymap.set("n", "<leader>bd", vim.cmd.bdelete)

vim.keymap.set("n", "<leader>jp", "<C-o>")
vim.keymap.set("n", "<leader>jn", "<C-i>")

-- Pane Splitting
vim.keymap.set("n", "<leader>vs", vim.cmd.vsplit)
vim.keymap.set("n", "<leader>hs", vim.cmd.split)
vim.keymap.set("n", "<leader>wl", "<C-w>l")
vim.keymap.set("n", "<leader>wh", "<C-w>h")
vim.keymap.set("n", "<leader>wj", "<C-w>j")
vim.keymap.set("n", "<leader>wk", "<C-w>k")

-- Find in File
vim.keymap.set("n", "<leader>fw", function()
    local input = vim.fn.input("String to Find >>> ")
    vim.cmd("/"..input)
end)

-- Open up Diagnostic Window
vim.keymap.set("n", "I", vim.diagnostic.open_float)

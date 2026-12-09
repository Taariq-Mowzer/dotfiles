vim.g.mapleader = " "
vim.keymap.set("n", "<leader>cd", vim.cmd.Ex)
vim.keymap.set("n", "<leader>=", vim.cmd.vsplit)
vim.keymap.set("n", "<leader>-", vim.cmd.split)

-- Scroll the screen and move the cursor one line
vim.keymap.set("n", "<C-j>", "<C-e>j")
vim.keymap.set("n", "<C-k>", "<C-y>k")

-- Move between splits with CTRL + h/j/k/l
vim.keymap.set("n", "<leader>h", "<C-w>h")
vim.keymap.set("n", "<leader>j", "<C-w>j")
vim.keymap.set("n", "<leader>k", "<C-w>k")
vim.keymap.set("n", "<leader>l", "<C-w>l")
-- Move to next split with <leader> + o
vim.keymap.set("n", "<leader>o", "<C-w>w")

-- Paste from clipboard with <leader>p
vim.keymap.set({"n", "v"}, "<leader>p", '"+p', { desc = "Paste from system clipboard" })
-- Copy to clipboard with <leader>y
vim.keymap.set({"n", "v"}, "<leader>y", [["+y]], { desc = "Yank to system clipboard" })

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.expandtab = true
vim.opt.ts=4
vim.opt.sw=4
vim.opt.softtabstop = 4
vim.opt.smartindent = true

-- Use git grep instead of normal grep
vim.opt.grepprg = "git grep -n"

-- manual folding
vim.opt.foldmethod = "manual"

-- Don't change the working directory
vim.opt.autochdir = false
vim.opt.viewoptions:remove("curdir")

vim.api.nvim_create_user_command("Grep", function(opts)
  vim.cmd("Ggrep -q " .. opts.args)
end, { nargs = "+" })

vim.api.nvim_create_user_command('RP', function()
	local file_ext = vim.fn.expand('%:e')
	local first_line = vim.fn.getline(1)
	local shebang = first_line:match("^#!%s*(.+)$")

	local run_cmds = {
		py = "term python %",
	}

  	local run_cmd = run_cmds[file_ext]
	
	if shebang then
		run_cmd = "term " .. shebang .. " %"
	end

  	if run_cmd then
		vim.cmd("vs")
		vim.cmd(run_cmd)
	else
		print("Unsure how to run ." .. file_ext .. " file.")
  	end
end, {})

-- From insert mode jk goes into normal mode
vim.keymap.set("i", "jk", "<Esc>", { noremap = true, silent = true })
-- From insert mode kj moves one to the right
vim.api.nvim_set_keymap('i', 'kj', '<Right>', { noremap = true, silent = true })

-- Timoutlen for key combos is 200 ms in insert mode
vim.api.nvim_create_autocmd("InsertEnter", {
    pattern = "*",
    callback = function()
        vim.opt.timeoutlen = 200
    end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
    pattern = "*",
    callback = function()
        vim.opt.timeoutlen = 1000
    end,
})


vim.api.nvim_create_user_command("Spellcheck", function()
  vim.opt_local.spell = true
  vim.opt_local.spelllang = "en_gb"
end, {})

vim.api.nvim_create_augroup("PersistentViews", { clear = true })

vim.api.nvim_create_autocmd({"BufWinLeave", "BufWinEnter"}, {
    group = "PersistentViews",
    pattern = "*.*",
    callback = function(args)
        if args.event == "BufWinLeave" then
            vim.cmd("mkview")
        elseif args.event == "BufWinEnter" then
            vim.cmd("silent! loadview")
        end
    end,
})

-- Don't save with a newline
vim.opt.fixeol = false
vim.opt.eol = false

vim.keymap.set('n', '<leader>qq', '<cmd>bd<cr>')

-- Send delete into black hole register
vim.keymap.set({'n', 'v'}, 'x', '"_x', { noremap = true })
vim.keymap.set({'n', 'v'}, 'c', '"_c', { noremap = true })
vim.keymap.set({'n', 'v'}, 's', '"_s', { noremap = true })

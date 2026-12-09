require('toggleterm').setup({
	direction = 'horizontal',
	persist_size = true,
})

-- Keep one terminal instance so its running process and scrollback survive
-- closing and reopening the window.
local terminal = require('toggleterm.terminal').Terminal:new({
	direction = 'horizontal',
	hidden = true,
	on_open = function(term)
		vim.wo[term.window].statusline = ' '
	end,
})

vim.keymap.set('n', '<leader>t', function()
	terminal:toggle()
end, { desc = 'Toggle terminal' })

vim.keymap.set('t', '<esc>', [[<C-\><C-n>]], { desc = 'Exit terminal mode' })

local lazygit = require('toggleterm.terminal').Terminal:new({
	cmd = 'lazygit',
	direction = 'float',
	hidden = true,
	on_open = function(term)
		vim.keymap.set('t', '<esc>', function()
			term:close()
		end, { buffer = term.bufnr, desc = 'Close lazygit terminal' })
	end,
	float_opts = {
		width = function()
			return math.floor(vim.o.columns * 0.95)
		end,
		height = function()
			return math.floor(vim.o.lines * 0.95)
		end,
	},
})

vim.api.nvim_create_user_command('LG', function()
	lazygit:toggle()
end, {})

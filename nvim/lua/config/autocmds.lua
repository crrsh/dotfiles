local term = vim.api.nvim_create_augroup("term", { clear = true })
vim.api.nvim_create_autocmd("WinLeave", {
	group = term,
	desc = "Remember terminal mode",
	pattern = "term://*",
	callback = function()
		vim.b.term_mode = vim.api.nvim_get_mode().mode == "t"
	end,
})

vim.api.nvim_create_autocmd("BufEnter", {
	group = term,
	desc = "Restore terminal mode",
	pattern = "term://*",
	callback = function()
		if vim.b.term_mode then
			vim.cmd.startinsert()
		end
	end,
})

vim.api.nvim_create_autocmd("TermOpen", {
	group = term,
	desc = "Open terminal in insert mode",
	pattern = "term://*",
	callback = function()
		vim.b.term_mode = true
		vim.cmd.startinsert()
	end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking",
	group = vim.api.nvim_create_augroup("highlightyank", { clear = true }),
	callback = function()
		vim.hl.hl_op({ timeout = 100 })
	end,
})

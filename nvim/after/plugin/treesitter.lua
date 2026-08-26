require("nvim-treesitter").setup()

require("nvim-treesitter").install({
	"bash",
	"c",
	"c_sharp",
	"cmake",
	"comment",
	"cpp",
	"csv",
	"doxygen",
	"git_config",
	"gitcommit",
	"gitignore",
	"ini",
	"json",
	"lua",
	"markdown",
	"vim",
	"vimdoc",
})

vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
	end,
})

-- nvim-treesitter's main branch: it installs parsers and nothing else, so
-- highlighting is started here for each buffer whose language has a parser.
local parsers = {
	"rust",
	"javascript",
	"typescript",
	"python",
	"proto",
	"c",
	"lua",
	"vim",
	"vimdoc",
	"query",
	"markdown_inline",
	"markdown",
}

require("nvim-treesitter").install(parsers)

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("absolute-treesitter", { clear = true }),
	callback = function(args)
		if vim.bo[args.buf].filetype == "php" then
			return
		end
		pcall(vim.treesitter.start, args.buf)
	end,
})

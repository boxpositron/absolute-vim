return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	dependencies = {
		"OXY2DEV/markview.nvim",
	},
	config = function()
		require("absolute.after.nvim-treesitter")
	end,
}

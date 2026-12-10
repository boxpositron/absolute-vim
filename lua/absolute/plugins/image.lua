return {
	"3rd/image.nvim",
	-- Only on the Mac: the Brewfile installs the ImageMagick and luarocks its magick rock is built with, and its
	-- terminals draw images. The Linux servers are reached over SSH, mosh or Herdr's hc, which carry no terminal
	-- graphics, and have neither, so the plugin there only failed to build on every start.
	enabled = vim.fn.has("mac") == 1,
	config = function()
		require("absolute.after.image")
	end,
}

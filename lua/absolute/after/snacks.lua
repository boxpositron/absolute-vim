local map = vim.keymap.set

local function with_desc(desc)
	return { noremap = true, silent = true, desc = desc }
end

map("n", "<C-p>", function()
	Snacks.picker.files()
end, with_desc("Find files"))

map("n", "<leader>gf", function()
	Snacks.picker.git_files()
end, with_desc("Find git files"))

map("n", "<leader>pr", function()
	Snacks.picker.recent()
end, with_desc("Recent files"))

map("n", "<leader>ps", function()
	Snacks.picker.grep()
end, with_desc("Live grep"))

map("n", "<leader>sb", function()
	Snacks.picker.grep_word()
end, with_desc("Grep word under cursor"))

map("n", "<leader>pf", function()
	Snacks.picker.explorer()
end, with_desc("File explorer (cwd)"))

map("n", "<leader>cf", function()
	Snacks.picker.explorer({ cwd = vim.fn.expand("%:p:h") })
end, with_desc("File explorer (current file dir)"))

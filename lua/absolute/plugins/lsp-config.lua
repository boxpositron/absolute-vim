return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        {
            "antosha417/nvim-lsp-file-operations",
            config = true,
        },
    },
    config = function()
        require("absolute.after.lsp-config")
    end
}

return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            local ts = require("nvim-treesitter")
            local languages = {
                "javascript",
                "python",
                "css",
                "html",
                "c",
                "lua",
                "vim",
                "vimdoc",
                "query",
                "rust",
            }

            ts.setup({})

            -- Installing/compiling parsers on nvim-treesitter `main` requires the `tree-sitter` CLI.
            if vim.fn.executable("tree-sitter") == 1 then
                ts.install(languages)
            end

            vim.api.nvim_create_autocmd("FileType", {
                callback = function()
                    pcall(vim.treesitter.start)
                end,
            })
        end,
    },
}

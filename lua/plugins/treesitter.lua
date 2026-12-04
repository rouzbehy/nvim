return {
    "nvim-treesitter/nvim-treesitter",
    lazy= false,
    build= ":TSUpdate",
    config = function () 
        local parsers = { "rust", 
                        "python",
                           "lua",
                           "c",
                           "markdown",
                           "markdown_inline",
                           "vim",
                           "vimdoc",
                           "zsh",
                           "bash",
                           "sql"
                       } 
        local ts = require("nvim-treesitter")
        if type(ts.install) == "function" then
            ts.install(parsers)
        end
        vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
                local buf = args.buf
                local filetype = vim.bo[buf].filetype
                local lang = vim.treesitter.language.get_lang(filetype) or filetype
                if pcall(vim.treesitter.start, buf, lang) then 
                    vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end})
    end
    
}


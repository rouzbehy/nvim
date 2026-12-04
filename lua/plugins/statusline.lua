-- the status line at the bottom. really just for prettifying purposes
-- but has its uses for the file encoding info, line and character numbers
-- and clear indication of the vim mode.

return {
   'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config= function()
        require('lualine').setup({
            options= {
            theme='dracula'
            }
        })
    end
}


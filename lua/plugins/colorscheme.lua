return {
  -- the colorscheme should be available when starting Neovim
  {
    "Mofiqul/vscode.nvim",
    lazy = false,    -- make sure we load this during startup if it is your main colorscheme
    priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
      vim.o.background = 'dark'
      require('vscode').setup({
        transparent = false,
        italic_comments = true,
        disable_nvimtree_bg = true,
      })
      vim.cmd.colorscheme('vscode')
    end,
  },
}

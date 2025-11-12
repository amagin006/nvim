return {
  "nvim-tree/nvim-tree.lua",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    local nvimtree = require("nvim-tree")
    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1

    -- optionally enable 24-bit colour
    vim.opt.termguicolors = true

    -- OR setup with some options
    nvimtree.setup({
      disable_netrw = true,
      hijack_netrw = true,
      sort = {
        sorter = "case_sensitive",
      },
      view = {
        width = 30,
      },
      git = {
        ignore = false
      },
      renderer = {
        group_empty = true,
      },
      filters = {
        dotfiles = false,
        custom = { "^.git$", ".DS_Store" }
      },
    })

    -- keymap for nvim-tree
    vim.keymap.set("n", "<leader><leader>", ":NvimTreeToggle<cr>")
    vim.keymap.set("n", "<leader>ef", ":NvimTreeFindFileToggle<cr>")
    vim.keymap.set("n", "<leader>ec", ":NvimTreeCollapse<cr>")
    vim.keymap.set("n", "<leader>er", ":NvimTreeRefresh<cr>")

    -- Open nvim-tree when you open and start Neovim
    local function open_nvim_tree()
      require("nvim-tree.api").tree.open()
    end
    vim.api.nvim_create_autocmd({ "VimEnter" }, { callback = open_nvim_tree })
  end
}

return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local lualine = require("lualine")
    local lazy_status = require("lazy.status")

    -- configure lualine with modified theme
    lualine.setup({
      options = {
        icons_enabled = true,
        theme = 'dracula'
      },
      sections = {
        lualine_a = {},
        lualine_b = { 'branch' },
        lualine_c = {
          {
            'filename',
            path = 1,
            color = { fg = '#ffffff' }
          }
        },
        lualine_x = {
          {
            lazy_status.updates,
            cond = lazy_status.has_updates,
            color = { fg = "#ff9e64" },
          },
        },
        lualine_y = {},
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = {
          {
            'filename',
            path = 1
          }
        },
        lualine_x = { 'location' },
        lualine_y = {},
        lualine_z = {}
      }
    })
  end,
}

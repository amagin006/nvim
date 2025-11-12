return {
  "petertriho/nvim-scrollbar",
  event = { "BufReadPost", "BufNewFile" },
  dependencies = {
    "lewis6991/gitsigns.nvim",
  },
  config = function()
    local scrollbar = require("scrollbar")
    scrollbar.setup({
      handle = {
        color = "#3b4261",
      },
      marks = {
        Search = { color = "orange" },
        Error = { color = "red" },
        Warn = { color = "yellow" },
        Info = { color = "blue" },
        Hint = { color = "green" },
        Misc = { color = "purple" },
      },
      handlers = {
        gitsigns = true,
      },
    })

    require("scrollbar.handlers.gitsigns").setup()
  end,
}

return {
  "sindrets/diffview.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  scmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFocusFiles" },
  keys = {
    { "<leader>gd", "<cmd>DiffviewOpen<cr>",        desc = "Open Diffview" },
    { "<leader>gc", "<cmd>DiffviewClose<cr>",       desc = "Close Diffview" },
    { "<leader>gh", "<cmd>DiffviewFileHistory<cr>", desc = "File History" },
    { "<leader>gh", "<cmd>DiffviewFileHistory<cr>", mode = "v",             desc = "Selection History" },
  },
  config = function()
    require("diffview").setup({})
  end,
}

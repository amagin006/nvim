return {
  'stevearc/conform.nvim',
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  opts = {
    -- Define your formatters
    formatters_by_ft = {
      lua = { "stylua" },
      python = { "isort", "black" },
      javascript = { 'eslint_d', "prettier" },
      typescript = { 'eslint_d', "prettier" },
      javascriptreact = { 'eslint_d', "prettier" },
      typescriptreact = { 'eslint_d', "prettier" },
      html = { "prettier" },
      json = { "prettier" },
      markdown = { "prettier" },
      ["*"] = { "codespell" },
    },
    -- Set default options
    default_format_opts = {
      lsp_format = "fallback",
    },
    -- Set up format-on-save
    format_on_save = { timeout_ms = 500, lsp_format = "fallback" },
    -- Customize formatters
    formatters = {
      shfmt = {
        append_args = { "-i", "2" },
      },
    },
  },
  init = function()
    -- If you want the formatexpr, here is the place to set it
    vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
  end,
}

return {
  default = {
    "lsp",
    "snippets",
    "path",
    "buffer",
    "copilot",
    "laravel",
  },
  per_filetype = {
    opencode_ask = { "lsp", "buffer" },
  },
  providers = {
    lsp = { name = "LSP", fallbacks = {} },
    snippets = { name = "snippets" },
    path = { name = "path" },
    copilot = {
      name = "copilot",
      module = "blink-cmp-copilot",
      score_offset = 100,
      async = true,
    },
    laravel = {
      name = "Laravel",
      module = "laravel.extensions.completion.blink",
      score_offset = 95,
    },
    cmdline = {},
    buffer = {
      name = "buffer",
      max_items = 10,
      opts = {
        get_bufnrs = function()
          local bufs = {}
          for _, win in ipairs(vim.api.nvim_list_wins()) do
            bufs[vim.api.nvim_win_get_buf(win)] = true
          end
          return vim.tbl_keys(bufs)
        end,
      },
    },
  },
}

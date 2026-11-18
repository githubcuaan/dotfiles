return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    {
      "antosha417/nvim-lsp-file-operations",
      config = function()
        -- Some 0.13 development builds report 0.13 but lack vim.fs.mkdir.
        if not vim.fs.mkdir then
          vim.fs.mkdir = function(path, opts)
            local flags = opts and opts.parents and "p" or ""
            if vim.fn.mkdir(path, flags) ~= 1 and vim.fn.isdirectory(path) ~= 1 then
              error("Unable to create directory: " .. path)
            end
          end
        end
        require("lsp-file-operations").setup()
      end,
    },
    { "folke/lazydev.nvim", opts = {} },
  },
  init = function()
    -- Register LspInfo command eagerly so it's available immediately
    require("dnhfan.plugins.configs.lsp.core.nvim-lspconfig-command")
  end,
  config = function()
    require("dnhfan.plugins.configs.lsp.core.nvim-lspconfig-setup")
  end,
}

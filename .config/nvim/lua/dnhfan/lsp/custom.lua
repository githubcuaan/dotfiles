local utils = require("dnhfan.core.utils")

--  Định nghĩa cấu hình riêng (Overrides) cho từng server đặc thù
local custom_configs = {
  eslint = require("dnhfan.lsp.eslint"),
  vtsls = require("dnhfan.lsp.vtsls"),
  pyright = {
    root_markers = {
      "pyrightconfig.json",
      "pyproject.toml",
      "setup.py",
      "setup.cfg",
      "requirements.txt",
      "Pipfile",
      ".git",
      ".venv",
    },
  },
}

-- Duyệt danh sách, gộp config
for _, server in ipairs(utils.lsp_servers) do
  local config = custom_configs[server] or {}
  vim.lsp.config(server, config)
  vim.lsp.enable(server)
end

vim.lsp.config("laravel_lsp", {
  cmd = { "laravel-lsp" },
  filetypes = { "php", "blade" },
  root_markers = { "artisan" },
})
vim.lsp.enable("laravel_lsp")

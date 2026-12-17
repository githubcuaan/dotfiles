return {
  dir = "/home/andev/dev/projects/personal/opvi",
  name = "opvi.nvim",
  cmd = {
    "OpviConnect",
    "OpviAsk",
    "OpviDisconnect",
  },
  dependencies = {
    "folke/snacks.nvim",
  },
  opts = {
    tmux = {
    },
    lualine = {
      fg = '#585858', -- xám mặc định, dùng chung mọi trạng thái
      max_width = 20, -- 0 = không cắt
      connected = '󰚩',
      idle = '󱚧',
    },
  },
  keys = {
    {
      "<leader>ca",
      function()
        require("opvi").ask("@this: ")
      end,
      mode = { "n", "x" },
      desc = "Ask OpenCode (selection/line)",
    },
    {
      "<leader>cb",
      function()
        require("opvi").ask("@buffer: ")
      end,
      desc = "Ask OpenCode (buffer)",
    },
    {
      "<leader>cs",
      function()
        require("opvi").ask_session()
      end,
      desc = "Ask Opencode w session picker",
    }
  },
}

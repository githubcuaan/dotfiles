return {
  "potamides/pantran.nvim",
  cmd = "Pantran",
  keys = {
    {
      "<leader>tp",
      function()
        return require("pantran").motion_translate()
      end,
      mode = { "n", "x" },
      expr = true,
      desc = "Translate motion or selection",
    },
    {
      "<leader>tpp",
      function()
        return require("pantran").motion_translate() .. "_"
      end,
      expr = true,
      desc = "Translate current line",
    },
  },
  opts = {
    default_engine = "google",
    ui = {
      width_percentage = 0.8,
      height_percentage = 0.5,
    },
    engines = {
      google = {
        default_target = "vi",
        fallback = {
          default_target = "vi",
        },
      },
    },
  },
}

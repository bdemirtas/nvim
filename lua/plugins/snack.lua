return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      layout = {
        preset = "dropdown",
      },
      win = {
        input = {
          keys = {
            ["<C-j>"] = { "list_down", mode = { "i", "n" } },
            ["<C-k>"] = { "list_up", mode = { "i", "n" } },
          },
        },
      },
      sources = {
        explorer = {
          layout = {
            layout = {
              width = 0.20,
            },
          },
        },
        diagnostics = {
          layout = {
            preview = false,
            layout = {
              box = "vertical",
              { win = "list", height = 0.9 },
              { win = "input", height = 1 },
            },
          },
          focus = "list",
          auto_close = true,
        },
      },
    },
  },
}

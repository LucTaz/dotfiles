return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        files = { hidden = false, ignored = false },
        grep = { hidden = false, ignored = false },
        explorer = { hidden = true, ignored = false },
      },
      win = {
        input = {
          keys = {
            ["<Esc>"] = "", -- unbind default key and use Q
          },
        },
        list = {
          keys = {
            ["<Esc>"] = "", -- unbind default key and use Q
          },
        },
        preview = {
          keys = {
            ["<Esc>"] = "", -- unbind default key and use Q
          },
        },
      },
    },
  },
}

--- ~/.config/nvim/lua/plugins/telescope.lua
return {
  "nvim-telescope/telescope.nvim",
  opts = {
    defaults = {
      -- Show hidden files but respect .gitignore
      file_ignore_patterns = {
        "%.git/",
        "node_modules/",
        "%.cache/",
        "__pycache__/",
        "%.pyc$",
        "%.pyo$",
        "%.DS_Store$",
        "%.min%.js$",
        "%.min%.css$",
      },
      -- Additional ripgrep arguments for live_grep
      vimgrep_arguments = {
        "rg",
        "--color=never",
        "--no-heading",
        "--with-filename",
        "--line-number",
        "--column",
        "--smart-case",
        "--hidden", -- Search hidden files
        "--glob=!.git/*", -- But exclude .git directory
      },
    },
    pickers = {
      find_files = {
        hidden = true, -- Show hidden files
        -- Respect .gitignore when in git repo
        find_command = {
          "rg",
          "--files",
          "--hidden",
          "--glob=!.git/*",
          "--glob=!node_modules/*",
          "--glob=!__pycache__/*",
          "--glob=!*.pyc",
          "--glob=!.DS_Store",
        },
      },
      live_grep = {
        additional_args = function()
          return { "--hidden", "--glob=!.git/*" }
        end,
      },
      grep_string = {
        additional_args = function()
          return { "--hidden", "--glob=!.git/*" }
        end,
      },
    },
  },
}

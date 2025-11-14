return {
  -- Add github theme
  {
    "projekt0n/github-nvim-theme",
    name = "github-theme",
    lazy = false,
    priority = 1000,
    config = function()
      require("github-theme").setup({
        -- Optional: add your config here
        -- options = {
        --   transparent = false,
        --   styles = {
        --     comments = "italic",
        --     keywords = "bold",
        --   },
        -- },
      })
    end,
  },

  -- Configure LazyVim to use github theme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "github_dark_dimmed",
    },
  },
}

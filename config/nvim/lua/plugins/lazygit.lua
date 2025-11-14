return {
  -- Disable LazyVim's default git integrations
  { "NeogitOrg/neogit", enabled = false },
  { "sindrets/diffview.nvim", enabled = false },

  -- Enable LazyGit
  {
    "kdheepak/lazygit.nvim",
    cmd = {
      "LazyGit",
      "LazyGitConfig",
      "LazyGitCurrentFile",
      "LazyGitFilter",
      "LazyGitFilterCurrentFile",
    },
    keys = {
      { "<leader>gg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
    },
  },
}

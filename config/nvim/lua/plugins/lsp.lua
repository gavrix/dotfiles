return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        vtsls = {
          settings = {
            typescript = {
              -- Use local TypeScript from node_modules
              tsdk = "node_modules/typescript/lib",
              tsserver = {
                maxTsServerMemory = 8192,
              },
            },
            vtsls = {
              -- Auto-use workspace TypeScript version
              autoUseWorkspaceTsdk = true,
            },
          },
        },
      },
    },
  },
}

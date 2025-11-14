-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- Start server only if not already running
local server_addr = "/tmp/nvim-server.sock"
if vim.fn.filereadable(server_addr) == 0 then
  vim.fn.serverstart(server_addr)
end

-- lua/plugins/toggleterm.lua
return {
  -- toggleterm.nvim
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      local toggleterm = require("toggleterm")

      toggleterm.setup({
        size = 15,
        direction = "horizontal", -- options: "horizontal", "vertical", "float"
        open_mapping = [[<C-\>]], -- optional: key to toggle
        start_in_insert = true,
        insert_mappings = true,
        persist_size = true,
      })

      -- Import Terminal correctly
      local Terminal = require("toggleterm.terminal").Terminal

      -- Create :TermHere command to open terminal in current file's directory
      vim.api.nvim_create_user_command("Tehe", function()
        Terminal:new({
          dir = vim.fn.expand("%:p:h"), -- current file directory
        }):toggle()
      end, {})
    end,
  },
}

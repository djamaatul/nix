{

  plugins.claude-code = {
    enable = true;
    settings = {
      command = "CLAUDE_CODE_DISABLE_ALTERNATE_SCREEN=1 claude -c || claude";
      window = {
        position = "float";
        float = {
          width = "80%";
          height = "80%";
          row = "center";
          col = "center";
          relative = "editor";
          border = "single";
        };
      };
      keymaps = {
        window_navigation = false;
      };
    };
  };

  # extraConfigLua = ''
  #   vim.api.nvim_create_autocmd("TermOpen", {
  #     pattern = "*",
  #     callback = function()
  #       local bufname = vim.api.nvim_buf_get_name(0)
  #       if bufname:match("claude") then
  #         local bufnr = vim.api.nvim_get_current_buf()
  #
  #         vim.bo[bufnr].scrollback = 100000
  #         vim.wo.scrolloff = 0
  #
  #         vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], {
  #           buffer = bufnr,
  #           silent = true,
  #           desc = "Exit terminal mode to normal mode"
  #         })
  #
  #         vim.keymap.set("n", "<Esc>", "<cmd>ClaudeCode<CR>", {
  #           buffer = bufnr,
  #           silent = true,
  #           desc = "Toggle ClaudeCode window"
  #         })
  #       end
  #     end,
  #   })
  # '';
}

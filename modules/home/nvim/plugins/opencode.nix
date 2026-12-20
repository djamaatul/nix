{
  plugins.opencode = {
    enable = true;
    settings = {
      auto_reload = true;
    };
  };

  extraConfigLua = ''
    local Terminal = require("toggleterm.terminal").Terminal

    local port = 40000 + (vim.fn.getpid() % 10000)

    vim.g.opencode_opts = {
      port = port
    }

    OpenCodeTerm = Terminal:new({
        cmd = "opencode",
        direction = "float",
        close_on_exit = false,
        hidden = true,
        size = 20,
        float_opts = {
          border = "rounded",
          winblend = 0,
          highlights = {
            border = "Normal",
            background = "Normal",
          },
        },
        on_open = function(term)
          pcall(vim.keymap.del, "t", "<c-n>", { buffer = term.bufnr })
          pcall(vim.keymap.del, "n", "<c-n>", { buffer = term.bufnr })
          -- pcall(vim.keymap.del, "t", "<Esc>", { buffer = term.bufnr })
        end,
     })
  '';

  keymaps = [
    {
      mode = [ "n" "t" ];
      key = "<c-o>";
      action = "<cmd>lua OpenCodeTerm:toggle()<CR>";
    }
  ];
}

{
  # Floating terminal for the Antigravity CLI (`agy`), provided by
  # the `google-antigravity-cli` package in modules/home/core.nix.
  extraConfigLua = ''
    local Terminal = require("toggleterm.terminal").Terminal

    AntigravityTerm = Terminal:new({
      cmd = "agy -c || agy",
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
    })
  '';

  keymaps = [
    {
      mode = [ "n" "t" ];
      key = "<c-a>";
      options.silent = true;
      action = "<cmd>lua AntigravityTerm:toggle()<CR>";
    }
  ];
}

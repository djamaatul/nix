{ variables, pkgs, inputs, ... }: {
  home.stateVersion = "25.11";
  home.sessionVariables = variables;

  nixpkgs.overlays = with inputs; [
    opencode.overlays.default
    claude-code.overlays.default
    antigravity-nix.overlays.default
  ];
  home.packages = with pkgs; [
    neofetch
    pkgs.nerd-fonts.fira-code
    fzf
    lua
    lazygit
    curl
    ranger
    ripgrep
    opencode
    claude-code
    google-antigravity-cli
  ];

  fonts.fontconfig.enable = true;

  imports = [
    ./alacritty.nix
    ./fish.nix
    ./nvim
  ];
}

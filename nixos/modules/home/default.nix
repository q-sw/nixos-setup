{ ... }:

{
  imports = [
    ./desktop
    ./terminal
    ./shell
    ./common
    ./neovim
    ./packages/antigravity
    ./packages/cli
    ./packages/quicknote
  ];

  home.username = "qsw";
  home.homeDirectory = "/home/qsw";
  home.stateVersion = "24.11";

  programs.home-manager.enable = true;
}

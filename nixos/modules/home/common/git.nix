{ ... }:

{
  programs.git = {
    enable = true;
    userName = "q-sw";
    userEmail = "quentin.swiech@gmail.com";

    extraConfig = {
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      core.editor = "nvim";
    };
  };
}

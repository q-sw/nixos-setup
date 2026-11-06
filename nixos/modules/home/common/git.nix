{ ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "q-sw";
        email = "quentin.swiech@gmail.com";
      };
      init = {
        defaultBranch = "main";
      };
      pull = {
        rebase = true;
      };
      push = {
        autoSetupRemote = true;
      };
      core = {
        editor = "nvim";
      };
    };
  };
}

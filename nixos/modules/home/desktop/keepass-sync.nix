{ config, inputs, ... }:

{
  imports = [
    inputs.keepass-sync.homeManagerModules.default
  ];

  services.keepass-sync = {
    enable = true;
    bucket = "qsw-main-keepass-vault";
    localPath = "${config.home.homeDirectory}/Documents/Passwords.kdbx";
    object = "Passwords.kdbx";
    serviceAccountKeyFile = "${config.home.homeDirectory}/.config/keepass-sync/gcp-service-account.json";
    passwordCommand = "secret-tool lookup service keepass-sync user master";
    interval = "5m";
    notify = true;
  };
}

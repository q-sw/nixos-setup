{ pkgs, ... }:

{
  programs.firefox = {
    enable = true;
    configPath = ".mozilla/firefox";
    nativeMessagingHosts = [ pkgs.keepassxc ];

    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      ExtensionSettings = {
        # uBlock Origin
        "uBlock0@raymondhill.net" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          installation_mode = "force_installed";
        };
        # KeePassXC-Browser (intégration native avec KeePassXC)
        "keepassxc-browser@keepassxc.org" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/keepassxc-browser/latest.xpi";
          installation_mode = "force_installed";
        };
      };
    };

    profiles.default = {
      id = 0;
      name = "default";
      isDefault = true;
      bookmarks = {
        force = true;
        settings = [
          {
            name = "Bookmarks Toolbar";
            toolbar = true;
            bookmarks = [
              {
                name = "General";
                bookmarks = [
                  {
                    name = "Gmail";
                    url = "https://mail.google.com";
                    keyword = "gmail";
                  }
                  {
                    name = "Calendar";
                    url = "https://calendar.google.com";
                    keyword = "calendar";
                  }
                  {
                    name = "Drive";
                    url = "https://drive.google.com";
                    keyword = "drive";
                  }
                ];
              }
              {
                name = "Entertainment";
                bookmarks = [
                  {
                    name = "YouTube";
                    url = "https://youtube.com";
                    keyword = "yt";
                  }
                ];
              }
              {
                name = "AI";
                bookmarks = [
                  {
                    name = "Gemini";
                    url = "https://gemini.google.com";
                    keyword = "gem";
                  }
                ];
              }
              {
                name = "Learning";
                bookmarks = [
                  {
                    name = "Nix Dev";
                    url = "https://nix.dev";
                  }
                  {
                    name = "Zero to Nix";
                    url = "https://zero-to-nix.com/";
                  }
                ];
              }
              {
                name = "Development";
                bookmarks = [
                  {
                    name = "GitHub";
                    url = "https://github.com/q-sw";
                    keyword = "github";
                  }
                  {
                    name = "GCP Console";
                    url = "https://console.cloud.google.com";
                    keyword = "gcp";
                  }
                  {
                    name = "NixOS Search";
                    url = "https://search.nixos.org";
                  }
                  {
                    name = "Nix Docs";
                    url = "https://nixos.org/learn.html";
                    keyword = "nix-docs";
                  }
                  {
                    name = "Kubernetes dev";
                    url = "https://www.kubernetes.dev/docs/onboarding/";
                  }
                ];
              }
            ];
          }
        ];
      };
      settings = {
        "browser.toolbars.bookmarks.visibility" = "always";
        "extensions.autoDisableScopes" = 0;
        "extensions.enabledScopes" = 15;
        "browser.aboutwelcome.enabled" = false;
        "browser.shell.checkDefaultBrowser" = false;
        "signon.rememberSignons" = false;
        "browser.translations.enable" = false;
      };
    };
  };
}

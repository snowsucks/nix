{ pkgs, inputs, ... }:
{
  home.stateVersion = "26.11";
  imports = [ inputs.nixvim.homeModules.nixvim ];

  programs.git = {
    enable = true;
    settings.user = {
      name = "snowsucks";
      email = "317636024+snowsucks@users.noreply.github.com";
    };
  };

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    historySubstringSearch.enable = true;
  };

  programs.fzf.enable = true;
  programs.eza = {
    enable = true;
    extraOptions = [
      "--group-directories-first"
    ];
  };

  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    imports = [ ./nixvim ];
  };

  home.packages = with pkgs; [
    kitty
    yazi
    fastfetch
    tree
    ripgrep
    fd

    gcc
    gnumake

    hyprpaper
    hypridle
    fuzzel
    swaynotificationcenter
    libnotify
    brightnessctl

    imv
    mpv
    vesktop

    noto-fonts
    nerd-fonts.jetbrains-mono
  ];

  fonts.fontconfig.enable = true;

  # for eyes

  home.pointerCursor = {
    enable = true;
    package = pkgs.apple-cursor;
    name = "macOS";
    size = 24;
    gtk.enable = true;
  };

  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
  };

  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
    gtk-theme = "adw-gtk3-dark";
  };
}

{ pkgs, inputs, ... }:
{
  home.stateVersion = "26.11";
  imports = [
    inputs.nixvim.homeModules.nixvim
    ./zsh
  ];

  programs.git = {
    enable = true;
    settings.user = {
      name = "snowsucks";
      email = "317636024+snowsucks@users.noreply.github.com";
    };
  };

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    PAGER = "less";
    LESS = "-R -F -i -M";
  };

  programs.fzf.enable = true;
  programs.eza = {
    enable = true;
    git = true;
    extraOptions = [
      "--group-directories-first"
    ];
  };

  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    imports = [ ./nixvim ];
  };

  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };
    themeFile = "gruvbox-dark";
  };

  home.packages = with pkgs; [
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

{
  config,
  lib,
  pkgs,
  ...
}:

# an unqualified declaration writer wrote this

{
  imports = [ ./hardware-configuration.nix ];

  # boot
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # system
  networking.hostName = "thinkpad";
  networking.networkmanager.enable = true;
  time.timeZone = "Europe/London";

  # nix
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nix.settings.auto-optimise-store = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };
  nixpkgs.config.allowUnfree = true;

  # user
  users.users.snow = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.zsh;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAkeUN6cncTrOFTLy7IB69hG+hFj7yndGu8iwfJu41Yz arch"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMPaudtzTpA+XDCzPTsjC1MSJR1JdXLWkY9ZE46o7bdj windows"
    ];
  };

  programs.zsh = {
    enable = true;
    enableGlobalCompInit = false;
    promptInit = "";
  };

  # desktop
  services.displayManager.ly.enable = true;
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };
  programs.hyprlock.enable = true;
  programs.waybar.enable = true;
  programs.dconf.enable = true;
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # stuh
  programs.firefox.enable = true;
  programs.steam.enable = true;
  programs.git.enable = true;

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
    pinentryPackage = pkgs.pinentry-curses;
  };

  # sshhhhh!!!
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  environment.systemPackages = with pkgs; [
    wget
    vim
  ];

  system.stateVersion = "26.05";

}

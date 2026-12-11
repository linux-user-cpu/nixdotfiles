{ config, pkgs, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "snowflake";

  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Yerevan";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "hy_AM";
    LC_IDENTIFICATION = "hy_AM";
    LC_MEASUREMENT = "hy_AM";
    LC_MONETARY = "hy_AM";
    LC_NAME = "hy_AM";
    LC_NUMERIC = "hy_AM";
    LC_PAPER = "hy_AM";
    LC_TELEPHONE = "hy_AM";
    LC_TIME = "hy_AM";
  };

  services.xserver.enable = true;

  services.displayManager.sddm = {
    enable = true;
    wayland.enable = false;
  };
  services.libinput.enable = true;
  services.xserver.desktopManager.cinnamon.enable = true;

  programs.wayfire = {
    enable = true;
    plugins = with pkgs.wayfirePlugins; [
      wayfire-plugins-extra
      wcm
      wf-shell
    ];
  };

  security.polkit.enable = true;
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-wlr ];
  };

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.printing.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  users.users."me" = {
    isNormalUser = true;
    description = "Tigranchik";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.zsh;
  };

  programs.firefox.enable = true;
  programs.zsh.enable = true;
  programs.mango.enable = true;
  fonts.packages = with pkgs; [
    meslo-lgs-nf
  ];

  nixpkgs.config.allowUnfree = true;

  environment.shellAliases = {
    ll = "ls -la";
    update = "sudo nixos-rebuild switch --flake /etc/nixos#snowflake";
    conf = "sudo hx /etc/nixos/configuration.nix";
    home = "sudo hx /etc/nixos/home.nix";
    flake = "sudo hx /etc/nixos/flake.nix";
  };

  # system.copySystemConfiguration = true;

  system.stateVersion = "26.11";
}

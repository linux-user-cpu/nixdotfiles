{ config, pkgs, inputs, ... }:

{
  home.username = "me";
  home.homeDirectory = "/home/me";
  home.stateVersion = "26.11";
  home.packages = with pkgs; [
    inputs.fetch.packages.${pkgs.stdenv.hostPlatform.system}.default
    thunderbird
    fastfetch
    viber
    discord
    telegram-desktop
    steam
    spotify
    fuzzel
    wl-clipboard
    grim
    slurp
    swaybg
    mako
    git
    qemu
    swaybg
    kitty
    waybar
  ];

  wayland.windowManager.hyprland = {
    xwayland.enable = true;
    enable = true;
  };
  
  programs.helix = {
    enable = true;
    defaultEditor = true;
  };
  programs.home-manager.enable = true;
  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      font-size = 12;
      background-opacity = 0.80;
    };
  };

  xdg.configFile."wf-shell.ini".text = ''
    [panel]
    position = top
    widgets_left = menu spacing4 launchers window-list
    widgets_right = tray volume network battery clock
  '';

  wayland.windowManager.wayfire = {
    enable = true;
    systemd.enable = true;

    settings = {
      core = {
        plugins = "alpha animate autostart command cube decoration expo fast-switcher foreign-toplevel grid move place resize scale switcher vswitch wrot";
        vwidth = 3;
        vheight = 3;
        close_top_view = "<super> KEY_Q";
      };

      animate = {
        open_animation = "fire";
        close_animation = "fire";
        duration = 400;
        fire_color = "#ff5500";
        fire_particles = 2000;
      };

      input = {
        xkb_layout = "us";
      };

      command = {
        binding_terminal = "<super> KEY_ENTER";
        command_terminal = "ghostty";
        binding_launcher = "<super> KEY_SPACE";
        command_launcher = "fuzzel";

        # Full screen screenshot (copies to clipboard AND saves to ~/Pictures)
        binding_screenshot_full = "KEY_PRINT";
        command_screenshot_full = "sh -c 'mkdir -p ~/Pictures && FILE=~/Pictures/screenshot-$(date +%Y%m%d-%H%M%S).png && grim \"$FILE\" && wl-copy < \"$FILE\"'";

        # Region selection screenshot (drag to select, copies to clipboard AND saves to ~/Pictures)
        binding_screenshot_area = "<super> <shift> KEY_S";
        command_screenshot_area = "sh -c 'mkdir -p ~/Pictures && FILE=~/Pictures/screenshot-$(date +%Y%m%d-%H%M%S).png && grim -g \"$(slurp)\" \"$FILE\" && wl-copy < \"$FILE\"'";
      };

      scale = {
        toggle = "<super> KEY_V";
      };

      autostart = {
        wallpaper = "swaybg -i /home/me/Downloads/23970582.jpg -m fill";
        notifications = "mako";
        panel = "wf-panel";
      };
    };
  };

  xdg.configFile."mango/config.conf".text = ''
    bind=SUPER,Return,spawn,ghostty
    bind=SUPER,space,spawn,wofi --show drun
    bind=SUPER,r,reload_config
    bind=SUPER,q,killclient
  '';
  xdg.configFile."mango/autostart.sh" = {
    executable = true;
    text = ''
      #!/bin/sh
      swaybg -i /home/me/Downloads/23970582.jpg -m fill &
    '';
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    plugins = [
      {
        name = "powerlevel10k";
        src = pkgs.zsh-powerlevel10k;
        file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
      }
    ];

    initContent = ''
      [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
    '';
  };
}

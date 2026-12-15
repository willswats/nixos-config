{ pkgs
, globals
, ...
}:

{
  imports = [
    ../modules/environments/niri/home.nix
    # ../modules/environments/sway/home.nix
    # ../modules/environments/hyprland/home.nix
    ../modules/theme/fonts/home.nix
    ../modules/theme/cursor/home.nix
    ../modules/theme/gtk/home.nix
    ../modules/theme/qt/home.nix
    ../modules/theme/catppuccin/home.nix
    ../modules/development/fish/home.nix
    ../modules/development/git/home.nix
    ../modules/development/fzf/home.nix
    ../modules/development/lazygit/home.nix
    ../modules/development/node/home.nix
    ../modules/development/rust/home.nix
    ../modules/development/dotnet/home.nix
    ../modules/development/python/home.nix
    ../modules/development/direnv/home.nix
    # ../modules/development/unity/home.nix
    ../modules/editors/helix/home.nix
    ../modules/editors/vscode/home.nix
    ../modules/utilities/firefox/home.nix
    ../modules/utilities/chromium/home.nix
    ../modules/utilities/mpv/home.nix
    ../modules/utilities/gimp/home.nix
    ../modules/utilities/krita/home.nix
    ../modules/utilities/kdenlive/home.nix
    ../modules/utilities/proton-vpn/home.nix
    ../modules/utilities/kitty/home.nix
    ../modules/utilities/bottom/home.nix
    ../modules/utilities/pcmanfm/home.nix
    ../modules/utilities/yazi/home.nix
    ../modules/utilities/bluetuith/home.nix
    ../modules/utilities/gnome-keyring/home.nix
    ../modules/utilities/onlyoffice/home.nix
    ../modules/utilities/zathura/home.nix
    # ../modules/utilities/hakuneko/home.nix
    ../modules/utilities/beets/home.nix
    ../modules/utilities/f3d/home.nix
    ../modules/servers/mpd/home.nix
  ];

  programs.home-manager.enable = true;

  services.network-manager-applet.enable = true;

  home = {
    username = globals.user;
    homeDirectory = globals.directories.home;
    stateVersion = "23.05";

    packages = with pkgs; [
      # Utilities
      ## GUI
      waypaper
      pavucontrol
      obs-studio
      gpu-screen-recorder-gtk
      deluge
      popsicle
      gnome-disk-utility
      mission-center
      baobab
      gpu-viewer
      moonlight-qt
      pear-desktop
      freetube
      pixelorama
      # zotero TODO: cant build - https://github.com/NixOS/nixpkgs/issues/568692
      equibop
      teams-for-linux
      qalculate-gtk
      godot_4
      warp
      turntable
      easyeffects
      euphonica
      blender
      tenacity
      mediasynclite
      chatterino2
      drawy
      proton-authenticator
      ## CLI
      wl-clipboard
      swaybg
      wev
      wget
      killall
      ffmpeg
      mkvtoolnix-cli
      ouch
      zip
      unrar-free
      nsz
      appimage-run
      steam-run
      trash-cli
      yt-dlp
      spotdl
      mp3gain
      vulkan-tools
      woeusb
      lynx
      scooter
      live-server
      license-cli
      streamlink
      twitch-hls-client
      scarlett2
      # Infosec
      nmap
      nikto
      gobuster
      exiftool
      busybox
    ];
  };

  # Use `xdg-mime query filetype` to find a file's MIME type
  # Use `nix-store --query $(which firefox)` (replacing `firefox`) to find the location of the `.desktop` file and it's name
  xdg.mimeApps.enable = true;
  xdg.configFile."mimeapps.list".force = true;
}

{ config, pkgs, lib, ... }:

{
  imports = [
    ../../modules/home/terminal.nix
    ../../modules/home/desktop.nix
    ../../modules/home/sway
    ../../modules/home/japanese-input.nix
  ];

  home.username = "ttakahashi";
  home.homeDirectory = "/home/ttakahashi";
  home.stateVersion = "26.05";

  programs.git.settings.user = {
    name = "Toya Takahashi";
    email = "ttakahashi@nvidia.com";
  };

  home.sessionPath = [ "$HOME/dev/ngc-cli" ];
  home.sessionVariables.ISAAC_ROS_WS = "${config.home.homeDirectory}/dev/workspaces/isaac/";

  programs.kitty.extraConfig = ''
    env LD_LIBRARY_PATH
    env LIBGL_DRIVERS_PATH
    env GBM_BACKENDS_PATH
    env LIBVA_DRIVERS_PATH
    env __EGL_VENDOR_LIBRARY_FILENAMES
  '';

  # Avoid input-method focus loops with Ubuntu's Sway 1.9.
  i18n.inputMethod.fcitx5.settings.addons.waylandim.globalSection.PersistentVirtualKeyboard = true;

  xdg.configFile."sway/config".text = lib.mkAfter ''
    # Center the Dell above the laptop
    output eDP-1 scale 2 position 760 1440
    output "Dell Inc. DELL C3422WE 81YX1H3" mode 3440x1440 scale 1 position 0 0
  '';

  home.packages = with pkgs; [
    bitwarden-cli
    ffmpeg
    imagemagick
    obsidian
    remmina
    texlive.combined.scheme-medium
    vlc
  ];
}

{ config, pkgs, ... }:
let
  violentmonkey = "{aecec67f-0d10-4fa7-b7c7-609a2db280cf}";
in
{
  services.xserver.enable = true;
  services.xserver.windowManager.i3.enable = true;
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  programs.firefox = {
    enable = true;
    policies.ExtensionSettings = pkgs.lib.genAttrs [
      "{446900e4-71c2-419f-a6a7-df9c091e268b}"
      violentmonkey
      "treestyletab@piro.sakura.ne.jp"
    ] (id: {
      installation_mode = "normal_installed";
      install_url = "https://addons.mozilla.org/firefox/downloads/latest/${id}/latest.xpi";
    });
  };

  systemd.user.services.firefox-userscripts = {
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    unitConfig.ConditionUser = "rsk";
    path = [ config.programs.firefox.finalPackage pkgs.coreutils pkgs.jq ];
    serviceConfig.ExecStart = "${pkgs.bash}/bin/bash ${../cfgz/ff/install-userscripts} --on-login ${../cfgz/ff/4chan-theme.user.js} ${violentmonkey}";
  };

  environment.systemPackages = with pkgs; [
    # wm
    i3blocks
    pulseaudio

    nemo

    # apps
    vscodium
    thunderbird
    tor-browser
    moonlight-qt
    alacritty
    # broken surf
    audacious
    picard
    signal-desktop

    # gonna kms bro
    zoom-us
  ];
}

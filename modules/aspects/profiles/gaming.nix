{
  den.aspects.profiles.gaming.nixos = {pkgs, ...}: {
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };
    programs.steam = {
      enable = true;
      remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
      dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
      localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
      protontricks.enable = true;
      extraPackages = with pkgs; [
        # Workaround xorg cursor issue
        kdePackages.breeze
        pkgsi686Linux.gperftools
        pkgsi686Linux.SDL2
      ];
    };

    programs.gamemode.enable = true;
    programs.gamescope.enable = true;
    programs.gamescope.package = pkgs.unstable.gamescope;

    environment.systemPackages = with pkgs; [
      heroic

      steamcmd
      lsfg-vk
      lsfg-vk-ui

      # fixes cursor in steam
      # (pkgs.runCommandLocal "breeze-cursor-default-theme" {} ''
      #   mkdir -p $out/share/icons
      #   ln -s ${pkgs.kdePackages.breeze}/share/icons/breeze_cursors $out/share/icons/default
      # '')
      xsettingsd
      xrdb

      r2modman
      prismlauncher
      (lutris.override
        {
          extraLibraries = pkgs:
            with pkgs; [
              # sth here fixed gstreamer
              libgudev
              libvdpau
              libwebp
              libvpx
              openal
              gst_all_1.gstreamer
              gst_all_1.gst-plugins-base
              gst_all_1.gst-plugins-good
              gst_all_1.gst-plugins-ugly
              gst_all_1.gst-plugins-bad
              gst_all_1.gst-libav
              # libadwaita
              # gtk4
            ];
        })
    ];
  };

  # den.aspects.profiles.gaming.homeManager = {
  #   pkgs,
  #   osConfig,
  #   ...
  # }: {
  #   home.packages = with pkgs; [
  #     # sth
  #   ];
  #   # fixes cursor in steam
  #   # home.file.".icons/default".source = "${pkgs.kdePackages.breeze}/share/icons/breeze_cursors";
  # };
}

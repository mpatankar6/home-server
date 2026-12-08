{
  services.radarr.settings.auth.required = "DisabledForLocalAddresses";
  services.sonarr.settings.auth.required = "DisabledForLocalAddresses";
  services.radarr.settings.server.allowedhosts = "radarr.mihirpatankar.com";
  services.sonarr.settings.server.allowedhosts = "sonarr.mihirpatankar.com";
  nixarr = {
    enable = true;
    mediaDir = "/data/media";
    stateDir = "/data/media/.state/nixarr";

    jellyfin.enable = true;

    vpn = {
      enable = true;
      wgConf = "/data/.secret/vpn/wg.conf";
    };

    transmission = {
      enable = true;
      vpn.enable = true;
      peerPort = 50005;
      extraSettings = {
        rpc-host-whitelist-enabled = false;
      };
    };

    sonarr = {
      enable = true;
      settings-sync = {
        transmission.enable = true;
      };
    };

    radarr = {
      enable = true;
      settings-sync = {
        transmission.enable = true;
      };
    };
  };
}

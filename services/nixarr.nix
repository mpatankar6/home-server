{
  services.prowlarr.settings.auth.required = "DisabledForLocalAddresses";
  services.radarr.settings.auth.required = "DisabledForLocalAddresses";
  services.sonarr.settings.auth.required = "DisabledForLocalAddresses";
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

    prowlarr = {
      enable = true;
      settings-sync = {
        enable-nixarr-apps = true;
        indexers = [
          {
            sort_name = "cinemaz";
            name = "CinemaZ";
            fields = {
              username.secret = "/data/.secret/cinemaz-username";
              password.secret = "/data/.secret/cinemaz-password";
              pid.secret = "/data/.secret/cinemaz-pid";
            };
          }
        ];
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

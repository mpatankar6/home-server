{ pkgs, ...}:

let
  mkProxy = port: {
    useACMEHost = "mihirpatankar.com";
    extraConfig = ''
      reverse_proxy localhost:${toString port}
    '';
  };
in
{
  services.caddy = {
    enable = true;
    virtualHosts = {
      "adguard.mihirpatankar.com" = mkProxy 3000;
      "transmission.mihirpatankar.com" = mkProxy 9091;
      "prowlarr.mihirpatankar.com" = mkProxy 9696;
      "radarr.mihirpatankar.com" = mkProxy 7878;
      "sonarr.mihirpatankar.com" = mkProxy 8989;
      "jellyfin.mihirpatankar.com" = mkProxy 8096;
    };
  };
  networking.firewall.allowedTCPPorts = [
    80
    443
  ];
  security.acme = {
    acceptTerms = true;
    defaults.email = "acme@mihirpatankar.com";
    certs."mihirpatankar.com" = {
      domain = "*.mihirpatankar.com";
      dnsProvider = "cloudflare";
      environmentFile = "/etc/caddy/cloudflare.env";
    };
  };
}

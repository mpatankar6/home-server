{ config, ... }:

let
  certDir = config.security.acme.certs."mihirpatankar.com".directory;
in
{
  services.soju = {
    enable = true;
    hostName = "irc.mihirpatankar.com";
    tlsCertificate = "${certDir}/fullchain.pem";
    tlsCertificateKey = "${certDir}/key.pem";
  };
  systemd.services.soju.serviceConfig.SupplementaryGroups = [ "caddy" ];
  security.acme.certs."mihirpatankar.com".reloadServices = [ "soju" ];
  networking.firewall.allowedTCPPorts = [ 6697 ];
}

{ pkgs, ... }:

{
  imports = [
    ./services
    ./hardware-configuration.nix
  ];
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    trusted-users = [
      "root"
      "mihir"
    ];
  };

  boot.loader = {
    efi.canTouchEfiVariables = true;
    systemd-boot.enable = true;
  };

  networking = {
    hostName = "nixos-server";
    networkmanager.enable = true;
  };

  # Needed for Jellyfin hardware transcoding
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [ intel-media-driver ];
  };

  services = {
    logind.settings.Login.HandleLidSwitch = "ignore";
    openssh.enable = true;
  };

  # Limit battery charge so it doesn't blow up
  systemd.services.battery-charge-threshold = {
    description = "Cap battery charge at 60%";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = pkgs.writeShellScript "battery-charge-threshold" ''
        echo 50 > /sys/class/power_supply/BAT0/charge_control_start_threshold
        echo 60 > /sys/class/power_supply/BAT0/charge_control_end_threshold
        # Dell only honors the thresholds in Custom mode (default is Adaptive)
        echo Custom > /sys/class/power_supply/BAT0/charge_types
      '';
    };
  };

  # Repo for syncing the Obsidian Notes vault across machines
  # Use `git clone mihir@192.168.1.90:/srv/git/notes.git ~/Documents/Notes`
  systemd.tmpfiles.rules = [ "d /srv/git 0755 mihir users -" ];
  system.activationScripts.notesGitRepo = ''
    if [ ! -e /srv/git/notes.git ]; then
      ${pkgs.git}/bin/git init --bare -b main /srv/git/notes.git
      chown -R mihir:users /srv/git/notes.git
    fi
  '';

  users.users.mihir = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    packages = with pkgs; [
      btop
      dig
      fastfetch
      gh
      git
      lsof
      nh
    ];
  };

  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
    configure.customRC = ''
      colorscheme vim
      set laststatus=1
    '';
  };

  security.sudo.wheelNeedsPassword = false;
  time.timeZone = "America/New_York";
  system.stateVersion = "25.11";
}

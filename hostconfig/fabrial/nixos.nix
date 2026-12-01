{ pkgs, config, ... }:
{
  wsl.enable = true;
  wsl.defaultUser = "boyerq";

  boot.kernelModules = [ "vhci_hcd" ];

  security.pki.certificateFiles = [
    ./zscaler.crt
    ./alstom.crt
  ];

  fileSystems."/home/boyerq" = {
    device = "/home/btrfs";
    fsType = "btrfs";
    options = [
      "loop"
      "compress-force=zstd"
    ];
    noCheck = true;
  };

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    dockerSocket.enable = true;
    defaultNetwork.settings.dns_enabled = true;
  };

  services.xserver = {
    enable = true;

    windowManager.i3 = {
      enable = true;

      extraPackages = with pkgs; [
        rofi
        polybar
      ];
    };
  };

  services.displayManager.defaultSession = "none+i3";

  services.nixseparatedebuginfod2.enable = true;
  environment.enableDebugInfo = true;

  virtualisation.libvirtd = {
    enable = true;
    nss.enable = true;
  };

  users.users.boyerq = {
    extraGroups = [
      "podman"
      "libvirtd"
    ];
  };

  traxys.wm = "niri";

  system.stateVersion = "26.05";
}


{ config, pkgs, lib, modulesPath, ... }:

{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  fileSystems = {
    "/" = {
      fsType = "ext4";
      device = "/dev/disk/by-uuid/aa36f668-727a-4c5c-b440-27e6f559f1ee";
    };

    "/boot" = {
      fsType = "vfat";
      options = [
        # "dmask=0077"
        # "fmask=0077"
        "umask=0077"
      ];
      device = "/dev/disk/by-uuid/F7E6-1FFA";
    };
  };

  swapDevices = [{
    device = "/dev/disk/by-uuid/1ceaaf0e-37c0-475a-a6c5-9163586e789f";
  }];

  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}

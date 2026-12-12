{

  hardware = {
    enableRedistributableFirmware = true;
    # enableAllHardware = true;
    firmwareCompression = "zstd";
  };

  imports = [
    ./cpu
    ./gpu
    ./ram
    ./ssd
  ];
}

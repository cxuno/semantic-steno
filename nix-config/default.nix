{ qmk-firmware, ... }:
{
  imports = [
    ./qmk.nix
    ./plover.nix
  ];

  # Enable Plover Module
  services.steno.plover.enable = true;

  _module.args.stenoQmkFirmware = qmk-firmware;
}

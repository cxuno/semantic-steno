{ pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.qmk
  ];
}

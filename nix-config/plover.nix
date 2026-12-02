{ config, lib, pkgs, ... }:

let
  cfg = config.services.steno.plover;
in
{
  options.services.steno.plover = {
    enable = lib.mkEnableOption "Plover stenography software";

    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.plover;
      defaultText = lib.literalExpression "pkgs.plover";
      description = "Plover package to install and run.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      cfg.package
    ];

    users.users.cx1.extraGroups = [
      "dialout"
    ];

    # Start Plover automatically when the user session starts
    systemd.user.services.plover = {
      description = "Plover Stenography Engine";

      wantedBy = [ "default.target" ];

      serviceConfig = {
        Type = "simple";
        ExecStart = "${lib.getExe cfg.package} -g none";
        Restart = "on-failure";
        RestartSec = 3;
      };
    };
  };
}

{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.throne = {
    package = pkgs.unstable.throne;
    enable = true;
    tunMode.enable = true;
  };

  # Adapt the NixOS 26.05 wrapper to the newer Throne core.
  security.wrappers.throne-core =
    lib.mkIf (config.programs.throne.enable && config.programs.throne.tunMode.enable)
      {
        source = lib.mkForce "${config.programs.throne.package}/share/throne/ThroneCore";
        program = "ThroneCore";
      };
}

{
  pkgs,
  lib,
  inputs,
  user,
  ...
}:
let
  homeManagerExe = lib.getExe inputs.home-manager.packages.${pkgs.stdenv.hostPlatform.system}.default;
  gitExe = lib.getExe pkgs.git;
in
{
  home.sessionVariables = {
    SHELL = "fish";
  };

  programs.fish = {
    enable = true;

    shellInit = ''
      set -U fish_greeting
    '';

    functions = {
      clear = ''
        command clear $argv
        and printf '\e[3J'
      '';

      fish_user_key_bindings = ''
        bind ctrl-l 'clear; commandline -f repaint'
      '';
    };

    shellAliases = {
      # Basic
      c = "clear";

      # Config
      snc = "cd /nixos-config";
      suhmd = "cd /nixos-config/features/users/${user}/home-manager";
      swuhm = "${gitExe} -C /nixos-config add /nixos-config/features/users/${user} /nixos-config/features/modules/home-manager; ${homeManagerExe} switch -b backup --flake /nixos-config#${user}";
    };
  };
}

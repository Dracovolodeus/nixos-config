{ pkgs, ... }:
{
  programs.opencode = {
    enable = true;

    package = let
      desktop = pkgs.opencode-desktop;
    in
    pkgs.symlinkJoin {
      pname = "opencode-desktop-autoscroll";
      inherit (desktop) version meta;
      paths = [ desktop ];
      nativeBuildInputs = [ pkgs.makeWrapper ];

      postBuild = ''
      wrapProgram "$out/bin/opencode-desktop" \
      --add-flags --enable-blink-features=MiddleClickAutoscroll
      '';
    };

    mutableSettings = true;

    settings = {
      autoupdate = false;
    };
  };
}

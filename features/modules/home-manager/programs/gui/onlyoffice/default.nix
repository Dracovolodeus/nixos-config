{ pkgs, ... }: {
  home.packages = [
    (pkgs.buildFHSEnv (pkgs.onlyoffice-desktopeditors.args // {
      runScript = "/bin/onlyoffice-desktopeditors --system-title-bar";
    }))
  ];
}

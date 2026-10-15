{ pkgs, ... }: {
  programs.lutris = {
    enable = true;
    package = pkgs.lutris;
    extraPackages = [ pkgs.umu-launcher ];
  };
}

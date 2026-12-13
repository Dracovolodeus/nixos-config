{ pkgs, ... }: {
  home.packages = with pkgs; [
    rustc
    cargo
  ];
  home.sessionVariables.RUST_SRC_PATH = "${pkgs.rustPlatform.rustLibSrc}";
}

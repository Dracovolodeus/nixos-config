{ pkgs, ... }: {
  home.packages = [
    (pkgs.pkgsCuda.comfyui.override {
      extraPackages = ps: [
        ps.gguf
        ps.protobuf
        ps.comfyui-manager
      ];
    })
  ];
}

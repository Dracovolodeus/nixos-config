{ pkgs, ... }: {
  home.packages = [
    (pkgs.comfyui.override {
      extraPackages = ps: [
        ps.gguf
        ps.protobuf
        ps.comfyui-manager
      ];
    })
  ];
}

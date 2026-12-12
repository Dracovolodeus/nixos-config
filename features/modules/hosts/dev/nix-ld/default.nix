{ pkgs, ... }: {
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    # System and runtime
    glibc
    dbus.lib
    glib
    libffi
    cups

    # Networking and security
    krb5
    libssh2
    libxcrypt
    libsecret
    nspr
    nss

    # Compression and data formats
    brotli
    libyaml
    expat

    # Mathematics
    gmp
    mpfr
    libmpc

    # Databases
    postgresql
    mariadb-connector-c
    sqlite

    # Graphics and Wayland
    libpciaccess
    libGL
    libgbm
    libepoxy
    wayland
    libxkbcommon

    # X11
    libx11
    libxdamage
    libxext
    libxau
    libxdmcp
    libxtst
    libxcomposite
    libxrandr
    libxcb
    libxfixes
    libxrender
    libxcursor
    libxi
    libxinerama
    libxxf86vm

    # GTK and accessibility
    gtk3
    gdk-pixbuf
    atk
    cairo

    # Fonts and text rendering
    fontconfig
    freetype
    pango
    harfbuzz

    # Audio
    alsa-lib
    libpulseaudio

    # SDL
    SDL2
    SDL2_mixer
    SDL2_image
    SDL2_ttf

    # Development
    pkg-config
  ];
}

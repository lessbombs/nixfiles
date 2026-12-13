{ pkgs, ... }:

{
  boot.loader = {
    systemd-boot = {
      enable = true;
      editor = false;
      configurationLimit = 10;
    };
    efi.canTouchEfiVariables = true;
    timeout = 1;
  };
  
  boot.kernelPackages = pkgs.linuxPackages_latest;

  services.flatpak.enable = true;

  services.udisks2.enable = true;

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc.lib
    zlib
    openssl
    curl
    icu
  ];

  environment.systemPackages = with pkgs; [
    git
    vim
    curl

    # archive
    zip
    unzipNLS
    gzip
    bzip2
    xz
    zstd
    p7zip
    unrar

    unstable.fishPlugins.pure
    fishPlugins.done

    warpinator
  ];

  # For a fresh 26.05 installation. On an existing machine, preserve the
  # original stateVersion from its old configuration instead of changing it.
  system.stateVersion = "26.05";
}

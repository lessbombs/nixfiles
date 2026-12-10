{ inputs, pkgs, ... }:
{ 
  home.packages = with pkgs; [
    unstable.readest
  ];

  programs.calibre = {
    enable = true;
    plugins = [ ]; 
  };
}

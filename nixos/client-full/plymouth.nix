{ pkgs, ... }:

{
  boot = {
    plymouth = {
      enable = true;
      theme = "breeze";
      font = "${pkgs.my.mplus-fonts}/share/fonts/truetype/MPLUSU-SemiBold.ttf";
    };

    # Enable "Silent boot"
    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "splash"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];
  };
}

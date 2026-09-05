{
  flake.modules.nixos.dualsense =
    { ... }:
    {
      boot.extraModprobeConfig = ''
        options bluetooth disable_ertm=1
      '';

      services.udev.extraRules = ''
        # USB
        ACTION=="add|change", KERNEL=="event[0-9]*", ATTRS{name}=="Sony Interactive Entertainment DualSense Wireless Controller Touchpad", ENV{LIBINPUT_IGNORE_DEVICE}="1"
        # Bluetooth
        ACTION=="add|change", KERNEL=="event[0-9]*", ATTRS{name}=="DualSense Wireless Controller Touchpad", ENV{LIBINPUT_IGNORE_DEVICE}="1"
      '';
    };
}

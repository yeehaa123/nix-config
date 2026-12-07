{ config, pkgs, lib, ... }:

{
  # Remote access: reach this machine over SSH + tmux from anywhere
  # via Tailscale, without exposing port 22 to the internet.
  services.tailscale.enable = true;

  # Key-only SSH: also close the PAM keyboard-interactive password path
  services.openssh.settings.KbdInteractiveAuthentication = false;

  # Stay reachable with the lid closed while on AC power
  services.logind.lidSwitchExternalPower = lib.mkForce "ignore";
}

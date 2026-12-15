{ pkgs, ... }:

# Wi-Fi hotspot support for the Noctalia "Share WiFi" plugin (conqazht/share-wifi).
#
# The plugin shells out to: create_ap, nmcli, iw, ip and pkexec.
#   - create_ap  -> linux-wifi-hotspot (its wrapper already pulls in hostapd,
#                   dnsmasq, iptables, iw, iproute2, ...)
#   - nmcli      -> already there via networking.networkmanager.enable
#   - pkexec     -> security.polkit (setuid wrapper in /run/wrappers/bin)
#
# It keeps your normal Wi-Fi connected by creating a virtual `ap0` interface on
# top of the physical card, so the adapter must support AP + managed on the same
# channel. Check with:  iw list | grep -A6 "valid interface combinations"

{
  environment.systemPackages = with pkgs; [
    linux-wifi-hotspot   # provides create_ap (+ wihotspot GUI)
    iw
    iproute2
  ];

  # pkexec needs polkit. Authorisation: calmchy is in `wheel`, so the prompt
  # asks for the admin (own) password.
  security.polkit.enable = true;

  # Let hotspot clients reach DHCP/DNS served by dnsmasq on the AP interface.
  networking.firewall.trustedInterfaces = [ "ap0" ];
}
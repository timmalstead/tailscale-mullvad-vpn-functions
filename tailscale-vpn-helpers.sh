# these functions make use the tailscale cli and should work with mac and linux, and possibly with windows

vpn() {
  tailscale exit-node list | grep mullvad | grep -i "$1"
}

vpn_set() {
  tailscale set --exit-node=$(vpn "$1" | awk '{print $2}') && echo "vpn set to $1"
}

vpn_unset() {
  tailscale set --exit-node="" && echo "vpn exit node unset"
}

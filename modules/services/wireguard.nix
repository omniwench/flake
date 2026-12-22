{
  flake.modules.nixos.wireguard =
    { config, ... }:
    {
      # WireGuard credentials
      sops.secrets.ivpn_wireguard_private_key = {
        owner = "systemd-network";
        group = "systemd-network";
        mode = "0400";
      };

      sops.secrets.ivpn_wireguard_preshared_key = {
        owner = "systemd-network";
        group = "systemd-network";
        mode = "0400";
      };

      # Keep NetworkManager responsible for Wi-Fi.
      networking.networkmanager.unmanaged = [ "wg0" ];

      # Only manage the WireGuard interface with networkd.
      systemd.network.enable = true;
      systemd.network.wait-online.enable = false;

      systemd.network.netdevs."50-wg0" = {
        netdevConfig = {
          Kind = "wireguard";
          Name = "wg0";
        };

        wireguardConfig = {
          PrivateKeyFile = config.sops.secrets.ivpn_wireguard_private_key.path;

          RouteTable = 1000;
        };

        wireguardPeers = [
          {
            PublicKey = "q+wbp7GjiTszp5G16rNpGCqxkL0qSY3CH4pcgD6UsVQ=";

            PresharedKeyFile = config.sops.secrets.ivpn_wireguard_preshared_key.path;

            AllowedIPs = [
              "0.0.0.0/0"
              "::/0"
            ];

            Endpoint = "146.70.78.75:2049";
          }
        ];
      };

      systemd.network.networks."50-wg0" = {
        matchConfig.Name = "wg0";

        address = [
          "172.16.133.199/32"
          "fd00:4956:504e:ffff::ac10:85c7/128"
        ];

        routingPolicyRules = [
          {
            User = "deluge";
            Table = 1000;
            Priority = 30001;
            Family = "both";
          }
        ];
      };

      # DNS requests from Deluge use IVPN DNS.
      # Desktop DNS remains unchanged.
      networking.nftables.enable = true;

      networking.nftables.tables.deluge-dns = {
        family = "ip";
        content = ''
          chain output {
            type nat hook output priority dstnat; policy accept;

            meta skuid 83 udp dport 53 dnat to 10.0.254.4
            meta skuid 83 tcp dport 53 dnat to 10.0.254.4
          }
        '';
      };

      # Kill switch: Deluge cannot communicate outside wg0.
      networking.nftables.tables.deluge-vpn = {
        family = "inet";
        content = ''
          chain output {
            type filter hook output priority filter; policy accept;

            meta skuid 83 oifname "lo" accept
            meta skuid 83 oifname "wg0" accept
            meta skuid 83 drop
          }
        '';
      };
    };
}

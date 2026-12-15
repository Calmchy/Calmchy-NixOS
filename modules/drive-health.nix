{ pkgs, ... }:
let
  plugins = builtins.fetchGit {
    url = "https://github.com/noctalia-dev/community-plugins";
    ref = "main";
    rev = "801760aa45d330ca3941ee7c497dbec42eaf7b20";
  };
in
{
  systemd.services.noctalia-drive-health = {
    path = with pkgs; [ bash coreutils gnused util-linux smartmontools ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.bash}/bin/sh ${plugins}/drive-health/scripts/collect_raw.sh --output /run/noctalia-drive-health/raw.json";
      Group = "users";
      RuntimeDirectory = "noctalia-drive-health";
      RuntimeDirectoryMode = "0750";
      RuntimeDirectoryPreserve = "yes";
      UMask = "0027";
      PrivateTmp = true;
      PrivateNetwork = true;
      ProtectSystem = "strict";
      ProtectHome = true;
    };
  };

  systemd.timers.noctalia-drive-health = {
    wantedBy = [ "timers.target" ];
    timerConfig = { OnBootSec = "20s"; OnUnitActiveSec = "15min"; };
  };
}

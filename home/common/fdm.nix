{ ... }:

{
  systemd.user.services.fdm = {
    Unit = {
      Description = "Free Download Manager (tray)";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Service = {
      # Give noctalia a few seconds to start so the tray exists when FDM registers its icon.
      ExecStartPre = "/run/current-system/sw/bin/sleep 5";
      ExecStart = "/run/current-system/sw/bin/freedownloadmanager --hidden";
      Restart = "on-failure";
      RestartSec = 5;
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
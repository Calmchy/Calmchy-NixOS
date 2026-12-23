{ config, ... }:

{
  services.mpd = {
    enable = true;
    musicDirectory = "/home/shared/Music";
    extraConfig = ''
      audio_output {
        type "pipewire"
        name "PipeWire"
      }

      audio_output {
        type   "fifo"
        name   "my_fifo"
        path   "/tmp/mpd.fifo"
        format "44100:16:2"
      }
    '';
  };

  # lets media keys and the Noctalia bar control mpd
  services.mpd-mpris.enable = true;
}

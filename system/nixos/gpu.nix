{ config, pkgs, ... }:

{
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.open = true;

  services.ollama = {
    enable = true;
    package = pkgs.ollama-cuda;
    host = "0.0.0.0";
    openFirewall = false;
    environmentVariables.OLLAMA_NO_CLOUD = "1";
  };

  networking.firewall.extraCommands = ''
    iptables -w -A nixos-fw -i enp0s31f6 -s 192.168.1.0/24 \
      -p tcp --dport ${toString config.services.ollama.port} -j nixos-fw-accept
  '';
}

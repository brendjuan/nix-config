{ pkgs, ... }:

{
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.open = true;

  services.ollama = {
    enable = true;
    package = pkgs.ollama-cuda;
    host = "127.0.0.1";
    openFirewall = false;
    environmentVariables.OLLAMA_NO_CLOUD = "1";
  };
}

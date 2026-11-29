{ ... }:
let
  volumeName = "windows-9c919b4a-8275-49a6-a4c9-97a0e38365f5";
in
{
  services.podman.volumes.${volumeName} = { };

  services.podman.containers.windows = {
    image = "docker.io/dockurr/windows";
    autoStart = false;

    devices = [
      "/dev/kvm:/dev/kvm"
      "/dev/net/tun:/dev/net/tun"
    ];
    addCapabilities = [ "NET_ADMIN" ];

    environment = {
      VERSION = "11";
      DISK_SIZE = "256G";
      RAM_SIZE = "8G";
      CPU_CORES = "4";
      LANGUAGE = "Chinese";
    };

    ports = [
      "8006:8006"
      "3389:3389/tcp"
      "3389:3389/udp"
    ];

    volumes = [ "${volumeName}.volume:/storage" ];
    extraConfig.Service.TimeoutStopSec = 120;
  };
}
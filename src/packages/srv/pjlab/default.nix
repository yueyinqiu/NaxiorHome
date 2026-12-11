{ ... }:
{
  services.podman.containers.pjlab = {
    image = "docker.io/hagb/docker-atrust";
    autoStart = false;

    extraPodmanArgs = [
      "--dns=114.114.114.114"
    ];

    devices = [ "/dev/net/tun:/dev/net/tun" ];
    addCapabilities = [ "NET_ADMIN" ];

    ports = [
      "127.0.0.1:20165:5901"
      "127.0.0.1:18906:1080"
    ];

    environment = {
      PASSWORD = "1";
      FAKE_HWADDR = "BE:D3:BD:24:71:D8";
      PING_ADDR_URL = "https://h.pjlab.org.cn";
    };

    extraConfig.Container = {
      HostName = "pjlab-atrust";
      Sysctl = "net.ipv4.conf.default.route_localnet=1";
    };

    extraConfig.Service.TimeoutStopSec = 30;
  };
}

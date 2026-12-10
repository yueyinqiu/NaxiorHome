{ lib, ... }:
{
  # atrust 容器，原先是 to-pjlab 的 podman-compose 配置，
  # 这里改写成 quadlet 形式的 systemd user service。
  # 启动: systemctl --user start podman-pjlab-atrust
  services.podman.containers.pjlab-atrust = {
    image = "docker.io/hagb/docker-atrust";
    autoStart = false;

    # pasta 带参数的网卡绑定没法直接放进 Network=（quadlet 会按逗号拆分），
    # 所以走 PodmanArgs。注意 wlp2s0 是硬编码的无线网卡名。
    extraPodmanArgs = [
      "--network=pasta:--outbound-if4,wlp2s0,--ipv4-only"
      "--dns=114.114.114.114"
    ];

    devices = [ "/dev/net/tun:/dev/net/tun" ];
    addCapabilities = [ "NET_ADMIN" ];

    ports = [
      "127.0.0.1:52495:5901"
      "127.0.0.1:59553:1080"
    ];

    environment = {
      PASSWORD = "1";
      FAKE_HWADDR = "BE:D3:BD:24:71:D8";
      PING_ADDR = "h.pjlab.org.cn";
    };

    extraConfig.Container = {
      HostName = "pjlab-atrust";
      Sysctl = "net.ipv4.conf.default.route_localnet=1";
    };

    extraConfig.Service.TimeoutStopSec = 30;
  };

  home.packages = [
    (lib.getExe' # placeholder
      null
      "true")
  ];
}

{ pkgs, config, ... }: {
  my.packages.podman = config.services.podman.package;
  my.packages.podman-compose = pkgs.podman-compose;

  services.podman.enable = true;

  xdg.configFile."systemd/user/podman-user-wait-network-online.service.d/99-wait-nm.conf".text = ''
    [Service]
    ExecStart=
    ExecStart=${pkgs.networkmanager}/bin/nm-online -q
  '';

  home.packages = [
    config.my.packages.podman-compose
  ];

}

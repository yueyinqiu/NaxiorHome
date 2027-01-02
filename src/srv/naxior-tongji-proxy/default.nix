{ config, lib, pkgs, ... }: {
  xdg.configFile."naxior-tongji-proxy/env.example".text = ''
    ET_NETWORK_SECRET="XXXXXX"
    ET_PEERS="p1,p2,p3"
  '';
  
  home-manager-mihomo-manager.instances.naxior-tongji-proxy = {
    port = 58657;
    configuration = ./proxy;
  };

  systemd.user.services.naxior-tongji-proxy-easytier = {
    Unit = {
      Description = "EasyTier network for naxior";
    };
    Install = {
      WantedBy = [ "default.target" ];
    };
    Service = {
      EnvironmentFile = "${config.xdg.configHome}/naxior-tongji-proxy/env";
      ExecStartPre = [ "${pkgs.networkmanager}/bin/nm-online -q" ];
      ExecStart = lib.hm.strings.escapeSystemdExecArgs [
        "${config.my.packages.easytier}/bin/easytier-core"
        "-c"
        ./configuration.toml
      ];
      Restart = "on-failure";
    };
  };
}

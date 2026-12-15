{
  services.shisho = {
    enable = true;
    port = 8722;
    basePath = "/shisho";
  };

  services.nginx = {
    enable = true;
    recommendedProxySettings = true;
    virtualHosts."heitor.local" = {
      default = true;
      locations."/shisho" = {
        proxyPass = "http://127.0.0.1:8722";
        extraConfig = ''
          allow 192.168.1.0/24;
          allow 127.0.0.1;
          deny all;
          client_max_body_size 1g;
          proxy_request_buffering off;
          proxy_read_timeout 600s;
        '';
      };
    };
  };

  networking.firewall.allowedTCPPorts = [ 80 ];
}

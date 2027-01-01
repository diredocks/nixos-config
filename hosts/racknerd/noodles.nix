{
  config,
  inputs,
  ...
}: let
  settings = config.age.secrets."noodles-server.toml";
  serverKey = config.age.secrets."noodles-server.key";
  psk = config.age.secrets."noodles-psk";
in {
  imports = [inputs.noodles.nixosModules.default];

  services.noodles.server = {
    enable = true;
    settingsFile = settings.path;
    settings = ''
      key_file = "${serverKey.path}"
      psk_file = "${psk.path}"
    '';
  };

  systemd.services.noodles-server.restartTriggers = [
    "${settings.file}"
    "${serverKey.file}"
    "${psk.file}"
  ];

  networking.firewall.allowedUDPPorts = [19132];

  environment.systemPackages = [config.services.noodles.server.package];
}

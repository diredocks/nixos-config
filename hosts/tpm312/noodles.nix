{
  config,
  inputs,
  ...
}: let
  settings = config.age.secrets."noodles-client.toml";
  clientKey = config.age.secrets."noodles-client.key";
  psk = config.age.secrets."noodles-psk";
in {
  imports = [inputs.noodles.nixosModules.default];

  services.noodles.client = {
    enable = true;
    settingsFile = settings.path;
    settings = ''
      key_file = "${clientKey.path}"
      psk_file = "${psk.path}"
    '';
  };

  systemd.services.noodles-client.restartTriggers = [
    "${settings.file}"
    "${clientKey.file}"
    "${psk.file}"
  ];

  environment.systemPackages = [config.services.noodles.client.package];
}

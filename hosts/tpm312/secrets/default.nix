# Overrides for this directory's auto-discovered secrets.
{
  config,
  LT,
  ...
}: {
  age.secrets."immich.env".owner = LT.user;
  age.secrets."cloudflare-dns.key".group = config.services.nginx.group;

  age.secrets."noodles-client.toml" = {
    owner = "noodles";
    group = "noodles";
    mode = "0400";
  };

  age.secrets."noodles-client.key" = {
    owner = "noodles";
    group = "noodles";
    mode = "0400";
  };

  age.secrets."noodles-psk" = {
    owner = "noodles";
    group = "noodles";
    mode = "0400";
  };
}

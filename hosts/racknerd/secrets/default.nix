# Overrides for this directory's auto-discovered secrets.
{LT, ...}: {
  age.secrets."infini.key".owner = LT.user;

  age.secrets."noodles-server.toml" = {
    owner = "noodles";
    group = "noodles";
    mode = "0400";
  };

  age.secrets."noodles-server.key" = {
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

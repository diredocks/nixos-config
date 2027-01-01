{LT, ...}: {
  # Root daemon and the user's nix client both read the included nix.conf token.
  age.secrets."nix-access-tokens".owner = LT.user;
}

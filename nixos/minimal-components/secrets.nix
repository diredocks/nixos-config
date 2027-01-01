{
  lib,
  LT,
  ...
}: let
  override = LT.this.secretsPath + "/default.nix";
in {
  imports = lib.optional (builtins.pathExists override) override;

  # Files in `secrets/` are shared by all hosts; host-specific wins.
  age.secrets =
    LT.secrets.mk LT.sharedSecretsPath
    // LT.secrets.mk LT.this.secretsPath;
}

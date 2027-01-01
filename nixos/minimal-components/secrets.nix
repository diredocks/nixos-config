{
  lib,
  LT,
  ...
}: let
  override = LT.this.secretsPath + "/default.nix";
  sharedOverride = LT.sharedSecretsPath + "/default.nix";
in {
  imports =
    lib.optional (builtins.pathExists override) override
    ++ lib.optional (builtins.pathExists sharedOverride) sharedOverride;

  # Files in `secrets/` are shared by all hosts; host-specific wins.
  age.secrets =
    LT.secrets.mk LT.sharedSecretsPath
    // LT.secrets.mk LT.this.secretsPath;
}

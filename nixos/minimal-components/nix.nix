{
  inputs,
  outputs,
  lib,
  config,
  pkgs,
  LT,
  ...
}: {
  nix = let
    # flake-parts is build infrastructure, not a user-facing input; keep it out
    # of the system flake registry/nix-path so the system closure stays unchanged.
    flakeInputs = lib.filterAttrs (n: v: n != "flake-parts" && lib.isType "flake" v) inputs;
  in {
    settings = {
      experimental-features = ["nix-command" "flakes"];
      flake-registry = "";
      auto-optimise-store = true;
      trusted-users = LT.this.trustedUsers;
      substituters = [
        "https://mirror.sjtu.edu.cn/nix-channels/store?priority=1"
      ];
      extra-substituters = [
        "https://cache.numtide.com?priority=10"
        "https://inputactions.cachix.org?priority=10"
        "https://gaokun3.cachix.org?priority=10"
      ];
      extra-trusted-public-keys = [
        "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
        "inputactions.cachix.org-1:yBGhAqTOv0V08lrOTBwMAkU7V/9a0i2UPvsvCu39CjE="
        "gaokun3.cachix.org-1:ikL6EofK55QEwKucrUo44SPKewscvAMJr7ibBxJtIsI="
      ];
    };
    # GitHub token from the shared `nix-access-tokens` secret.
    extraOptions = ''
      !include ${config.age.secrets."nix-access-tokens".path}
    '';

    channel.enable = false;

    registry = lib.mapAttrs (_: flake: {inherit flake;}) flakeInputs;
    nixPath = lib.mapAttrsToList (n: _: "${n}=flake:${n}") flakeInputs;
  };
  nixpkgs = {
    config = {
      allowUnfree = true;
    };
    overlays = [
      outputs.overlays.additions
      outputs.overlays.modifications
    ];
  };
}

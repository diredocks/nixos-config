# Rewrite agenix-rules.nix from hosts/*/host.nix + hosts/*/secrets/.
rules:
  @{ nix eval --raw .#agenixRules; echo; } > agenix-rules.nix

# Create or edit a secret, e.g. `secrets/foo` or `hosts/tpm312/secrets/foo`.
edit path:
  #!/usr/bin/env bash
  set -Eeuo pipefail
  path={{quote(path)}}
  path=${path#./}
  base=${path##*/}

  if ! [[ $path =~ ^secrets/[^/]+$ || ($path =~ ^hosts/[^/]+/secrets/[^/]+$ && -f ${path%/secrets/*}/host.nix) ]]; then
    echo "error: path must be 'secrets/<file>' or 'hosts/<host>/secrets/<file>'" >&2
    exit 1
  fi

  if [[ $base == .* || $base == *.nix || $base == *.md ]]; then
    echo "error: '$path' is ignored by secret discovery (dotfile, .nix or .md)" >&2
    exit 1
  fi

  if [[ ! -s $path ]]; then
    # A placeholder seeds the rules entry, but `agenix -e` chokes on empty files.
    mkdir -p -- "${path%/*}"
    : > "$path"
    git add -N -- "$path"
    just secrets rules
    rm -f -- "$path"
  fi

  nix run .#agenix -- -e "$path"

check:
  nix run .#agenix -- -c

# Re-encrypt every secret with the current rules.
rekey: rules
  nix run .#agenix -- -r

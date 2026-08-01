{ pkgs, inputs, ... }:
let
  # Locked snapshot of nixcfg. The pi-agent image is built from it on demand
  # through the linux builder and tagged by snapshot hash, so a
  # `nix flake update nixcfg` makes the next launch rebuild automatically.
  nixcfg = inputs.nixcfg;

  # `pi`: run the agent in a throwaway docker container, mirroring the
  # ephemeral nspawn setup on the nixos hosts. Only the caller's cwd is
  # mounted; everything else dies with the session.
  launcher = pkgs.writeShellScriptBin "pi" ''
    set -euo pipefail
    tag=$(basename ${nixcfg} | cut -c1-8)
    if ! docker image inspect "pi-agent:$tag" >/dev/null 2>&1; then
      echo "building pi-agent image (first run after an update takes a while)..." >&2
      out=$(nix build --no-link --print-out-paths "path:${nixcfg}#packages.aarch64-linux.pi-agent-image")
      docker load < "$out"
      docker tag pi-agent:latest "pi-agent:$tag"
    fi
    exec docker run --rm -it \
      -e TERM="''${TERM:-xterm-256color}" \
      -v "$PWD:/workspace" \
      "pi-agent:$tag" pi "$@"
  '';
in
{
  # Managed NixOS build VM so this mac can build the aarch64-linux image.
  nix.linux-builder.enable = true;

  environment.systemPackages = [ launcher ];
}

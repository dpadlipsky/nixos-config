{ lib, fetchurl, antigravity-hub }:

# nixpkgs' build of the Antigravity app (antigravity-hub), pinned to the
# release written by antigravity-update (packages/updaters) instead of
# whatever version nixpkgs-unstable happens to carry.
let
  pin = lib.importJSON ./antigravity.json;
in
antigravity-hub.overrideAttrs (old: {
  inherit (pin) version;
  src = fetchurl pin.sources.linux-x64;
  # Upstream 2.42.0 renamed the unpacked binary from `antigravity` to
  # `antigravity-app`; nixpkgs-unstable's postFixup still wraps the old name.
  postFixup = builtins.replaceStrings
    [ "$out/share/antigravity/antigravity " ]
    [ "$out/share/antigravity/antigravity-app " ]
    old.postFixup;
})

{
    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    };

    outputs = { nixpkgs, ...}:
    {
        packages = builtins.mapAttrs (system: pkgs: {
            default = pkgs.callPackage ./default.nix { };
        }) nixpkgs.legacyPackages;
    };
}

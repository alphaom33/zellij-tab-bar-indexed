{ pkgs ? import <nixpkgs> }:
pkgs.pkgsCross.wasm32-wasip1.callPackage (
    {
        rustPlatform,
        lld
    }:
    rustPlatform.buildRustPackage {
        name = "zellij-compact-bar";

        nativeBuildInputs = with pkgs; [
            pkg-config
            lld
        ];

        buildInputs = with pkgs; [
            openssl
            sqlite
        ];

        src = ./.;

        cargoLock = {
            lockFile = ./Cargo.lock;
        };	

        env.RUSTFLAGS = "-C linker=wasm-ld";
    }
) { }

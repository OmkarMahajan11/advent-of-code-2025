{
  description = "Rust project flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    rust-overlay.url = "github:oxalica/rust-overlay";
  };

  outputs = { self, nixpkgs, flake-utils, rust-overlay }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ rust-overlay.overlays.default ];
        };

        rust = pkgs.rust-bin.stable.latest.default.override {
           extensions = [ "rust-src" ];
        };
      in {
        devShells.default = pkgs.mkShell {
          buildInputs = [
            rust
            pkgs.cargo
            pkgs.rust-analyzer
            pkgs.clippy
            pkgs.rustfmt
            pkgs.cargo-generate
            pkgs.just
          ];

          shellHook = ''
            export RUST_SRC_PATH=$(rustc --print sysroot)/lib/rustlib/src/rust
            export PS1="\[\033[1;34m\](nix-dev)\[\033[0m\] \[\033[1;32m\]\u@\h\[\033[0m\]:\w\$ "
            export STARSHIP_SHELL="bash"
            eval "$(starship init bash)"
            echo "Rust dev environment ready 🚀"
          '';
        };
      });
}

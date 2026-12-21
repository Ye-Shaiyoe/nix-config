{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  packages = with pkgs; [
    rustup
    pkg-config
  ];
}

# setelah itu jalankan:
# rustup default stable

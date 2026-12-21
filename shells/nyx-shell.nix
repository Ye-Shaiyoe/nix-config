{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  packages = with pkgs; [
    rustup
    binutils
    gcc_multi
    gdb
  ];
}

# setelah itu jalankan:
# rustup default stable

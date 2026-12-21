{ pkgs ? import <nixpkgs> {} }:

let
  phpEnv = pkgs.php83.withExtensions ({ enabled, all }:
    enabled ++ (with all; [
      bcmath
      curl
      gd
      intl
      mbstring
      pdo_mysql
      pdo_sqlite
      sqlite3
      xml
      zip
    ])
  );
in
pkgs.mkShellNoCC {
  packages = with pkgs; [
    phpEnv
    phpEnv.packages.composer
    nodejs
    sqlite
    unzip
  ];
}

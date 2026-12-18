{ ... }:

{
  programs.bash = {
    enable = true;
    enableCompletion = true;
    shellAliases = {
      rebuild = "sudo nixos-rebuild switch --flake ~/Projects/nix-config#nixosbtw";
      rebuild-test = "sudo nixos-rebuild test --flake ~/Projects/nix-config#nixosbtw";
      nix-update = "nix flake update --flake ~/Projects/nix-config";
      nyxara-shell = "nix develop ~/Projects/nix-config#nyxara-os";
    };
  };
}

{
  flake.modules.nixos.common = {
    environment.shellAliases = {
      # general purpose
      cls = "clear";
      ".." = "cd ..";

      # other software
      gl = "git pull";

      # nix-related
      nrs = "nixos-rebuild switch --sudo -L --flake ~/nixos-config"; # with sudo flag only activation runs as sudo
      nfu = "nix flake update --flake ~/nixos-config"; # update the inputs of the current flake
      nrsr = "sudo nixos-rebuild switch --rollback"; # rollback
      nfl = "nix flake lock";
      nfc = "nix flake check"; # checking a config before building/rebuilding
    };
  };
}

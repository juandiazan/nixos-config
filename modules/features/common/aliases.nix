{
  flake.modules.nixos.common = {
    environment.shellAliases = {
      # general purpose
      cls = "clear";
      ".." = "cd ..";

      # other software
      gl = "git pull";

      # nix-related
      nfc = "nix flake check"; # checking a config before building/rebuilding
      nhs = "nh os switch"; # replaces nixos-rebuild switch --flake <path>
      nhsu = "nh os switch --update"; # replaces 'nix flake update --flake <path>' and also rebuilds
      nhsr = "nh os rollback"; # replaces nixos-rebuild switch --rollback
      nfl = "nix flake lock";
      nhssv = "nh os switch --hostname nixos-server --build-host juani@nixos-server --target-host juani@nixos-server --ask"; # rebuilds on the server
    };
  };
}

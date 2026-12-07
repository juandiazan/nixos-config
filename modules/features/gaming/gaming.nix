{
  flake.modules.nixos.gaming = {
    programs = {
      steam.enable = true;
      gamescope.enable = true; # fix for old games on fulllscreen
    };
  };

  flake.modules.homeManager.gaming = {
    programs = {
      prismlauncher.enable = true;
    };
  };
}

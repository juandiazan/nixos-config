{
  flake.modules.homeManager.packages = {
    programs.git = {
      enable = true;
      settings = {
        user = {
          name = "Juan Diaz";
          email = "juanignaciodiazpuig998@gmail.com";
        };
        init.defaultBranch = "main";
        credential.helper = ["cache --timeout 21600"];
      };
    };
    programs.git-credential-oauth.enable = true;
  };
}

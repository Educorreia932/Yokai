{ user, pkgs, ... }:

{
  home-manager.users.${user} = {
    programs.direnv = {
      enable = true;
      enableZshIntegration = true;
      nix-direnv = {
        enable = true;
        package = pkgs.nix-direnv;
      };
      config = {
        global = {
          hide_env_diff = true;
          log_filter = "^$";
        };
      };
    };
  };
}

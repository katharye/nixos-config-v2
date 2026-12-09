{ inputs, ... }:
{
  imports = [ inputs.dsh-nix.homeManagerModules.dsh ];

  programs.dsh = {
    enable = true;
    profiles.web = {
      plugins = [
        "@deepseek-ai/dsh-base"
        "@deepseek-ai/dsh-web-app"
      ];
    };
  # Optional: pin pnpm spec hashes, patch cordis.yml, or seed settings.yaml
  };
}

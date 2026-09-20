{ config, pkgs, ...}: {
  programs = {
    nushell = {
      enable = true;
      configFile.source = ./config.nu;
    };
    carapace.enable = true;
    carapace.enableNushellIntegration = true;

    bash = {
      enable = true;
      initExtra = ''
        # Include .profile if it exists
        [[ -f ~/.profile ]] && . ~/.profile

        # Launch Nushell only for interactive sessions
        if [[ $- == *i* ]] && command -v nu >/dev/null 2>&1; then
            exec nu
        fi
      '';
    };

    starship = { 
      enable = true;
    };

    vim.enable = true;
    direnv.enable = true;

    tmux = {
      enable = true;
      shell = "${pkgs.nushell}/bin/nu";
      terminal = "tmux-256color";
      historyLimit = 10000;
      mouse = true;
      baseIndex = 1;
      escapeTime = 0;

      plugins = with pkgs.tmuxPlugins; [
        sensible
        {
          plugin = catppuccin;
          extraConfig = ''
            set -g @catppuccin_flavor "mocha"
            set -g @catppuccin_window_default_text "#W"
            set -g @catppuccin_window_current_text "#W"
          '';
        }
      ];
    };
  };

}

{
  pkgs,
  ...
}:
{
  imports = [
    ./alacritty.nix
    ./bat.nix
    ./firefox.nix
    ./lazyvim.nix
    ./git.nix
    ./ssh.nix
    ./starship.nix
    ./zellij.nix
    ./ai.nix
  ];

  home.sessionVariables = {
    COLORTERM = "truecolor";
    EDITOR = "nvim";
  };

  home.packages = with pkgs; [
    bolt-launcher
    carapace
    devenv
    fzf
    lm_sensors
    nix-index
    p7zip
    virt-manager
    virt-viewer
    runelite
    kubectl
  ];

  xdg.enable = true;

  programs.command-not-found.enable = false;

  programs.lsd = {
    enable = true;
  };

  # direnv 2.38.2 in nixpkgs 27.05 no longer ships vendor_conf.d/direnv.fish;
  # HM fish is needed so programs.direnv can inject its fish hook.
  programs.fish.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.skim.enable = true;

  systemd.user.services.nix-index = {
    Unit.Description = "Nix-index indexes all files in nixpkgs";
    Service.ExecStart = "${pkgs.nix-index}/bin/nix-index";
  };

  systemd.user.timers.nix-index = {
    Unit.Description = "Nix-index indexes all files in nixpkgs";
    Timer = {
      OnCalendar = "*-*-* 4:00:00";
      Unit = "nix-index.service";
    };
    Install.WantedBy = [ "timers.target" ];
  };

  home.stateVersion = "25.05";
}

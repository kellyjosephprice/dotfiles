{ config, lib, pkgs, ... }:

{
  imports = [
    ./modules/chromium.nix
    ./modules/git.nix
    ./modules/kitty.nix
    ./modules/neovim.nix
    ./modules/paperwm-hotkeys.nix
    ./modules/shell.nix
    ./modules/tmux.nix
    ./modules/xdg.nix
  ];

  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "kelly";
  home.homeDirectory = "/home/kelly";
  home.stateVersion = "26.05";

  # Unfree packages (claude-code, discord, ...) are allowed system-wide via
  # nixpkgs.config.allowUnfree in hosts/common.nix. home-manager
  # shares that same pkgs instance (home-manager.useGlobalPkgs = true in
  # flake.nix), so no separate allowUnfreePredicate is needed here.

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = [
    # # Adds the 'hello' command to your environment. It prints a friendly
    # # "Hello, world!" when run.
    # pkgs.hello

    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')

    # Shared by every machine. Machine-only apps live in home/hosts/.
    pkgs.alacritty
    pkgs.bc
    pkgs.bitwarden-cli
    pkgs.claude-code
    pkgs.gnomeExtensions.tailscale-status
    pkgs.gnumake
    pkgs.google-antigravity-cli
    pkgs.inotify-tools
    pkgs.nodejs
    pkgs.tree
    pkgs.units
    pkgs.wl-clipboard
  ];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/kelly/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    EDITOR = "nvim";
    SHELL = "zsh";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}

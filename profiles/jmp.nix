{ pkgs, ... }: {
  home.packages = with pkgs; [
    fd
    ripgrep
    shellcheck
    d2
    htop
    jq
    moreutils
    nmap
    gh
    ffmpeg

    yt-dlp

    bun
    nodejs
    lima
    opentofu
    terraform
    awscli2

    cmake
    dfu-util
    ninja
    platformio
  ];

  home.sessionPath = [
    "$HOME/bin"
    "$HOME/.local/bin"
  ];

  programs.zsh.profileExtra = ''
    export PATH="$PATH:$HOME/Library/Application Support/JetBrains/Toolbox/scripts"
  '';

  programs.git.settings = {
    user = {
      name = "Jim Pudar";
      email = "jim@pudar.com";
    };
    init.defaultBranch = "main";
    pull.rebase = true;
    push.autoSetupRemote = true;
  };

  programs.rootcell = {
    enable = true;
    projectDir = "projects/rootcell";
  };
}

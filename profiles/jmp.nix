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

    yt-dlp

    bun
    nodejs
    lima
    opentofu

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

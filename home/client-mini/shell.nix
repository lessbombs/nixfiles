{ pkgs, config, ... }:

{
  # todo: research home.shell options

  programs.bash = {
    enable = true;
    enableCompletion = true;
    shellAliases = {
      rebuild = "sudo nixos-rebuild switch --flake .";
      flake-check = "nix flake check";
      please = "sudo";

      ls = "eza -al --color=always --group-directories-first --icons=always";
      la = "eza -a --color=always --group-directories-first --icons=always";
      ll = "eza -l --color=always --group-directories-first --icons=always";
      lt = "eza -aT --color=always --group-directories-first --icons=always";
      "l." = "eza -a | grep -e '^\\.'";

      tarnow = "tar -acf";
      untar = "tar -zxvf";
      wget = "wget -c";
      psmem = "ps auxf | sort -nr -k 4";
      psmem10 = "ps auxf | sort -nr -k 4 | head -10";

      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";
      "....." = "cd ../../../..";
      "......" = "cd ../../../../..";

      dir = "dir --color=auto";
      vdir = "vdir --color=auto";
      grep = "grep --color=auto";
      fgrep = "fgrep --color=auto";
      egrep = "egrep --color=auto";
      jctl = "journalctl -p 3 -xb";
    };
  };

  programs.fish = {
    enable = true;
    shellAliases = config.programs.bash.shellAliases;
    shellInit = "set --universal pure_symbol_prompt ''";
    interactiveShellInit = ''
      if test "$fish_key_bindings" = fish_vi_key_bindings
        bind -Minsert ! __history_previous_command
        bind -Minsert '$' __history_previous_command_arguments
      else
        bind ! __history_previous_command
        bind '$' __history_previous_command_arguments
      end
    '';

    functions = {
      fish_greeting = "fastfetch";

      __history_previous_command = ''
        switch (commandline -t)
          case "!"
            commandline -t $history[1]
            commandline -f repaint
          case "*"
            commandline -i "!"
        end
      '';

      __history_previous_command_arguments = ''
        switch (commandline -t)
          case "!"
            commandline -t ""
            commandline -f history-token-search-backward
          case "*"
            commandline -i '$'
        end
      '';

      history = "builtin history --show-time='%F %T ' $argv";

      backup = ''
        if test (count $argv) -ne 1
          echo "Usage: backup FILENAME" >&2
          return 2
        end
        command cp -- "$argv[1]" "$argv[1].bak"
      '';

      copy = ''
        if test (count $argv) -eq 2; and test -d "$argv[1]"
          set -l from (string replace -r "/+$" "" -- "$argv[1]")
          command cp -r -- "$from" "$argv[2]"
        else
          command cp $argv
        end
      '';
    };

  };

  # todo: nushell

  programs.ghostty = {
    enable = true;
    systemd.enable = true;
    enableFishIntegration = true;
    enableBashIntegration = true;
    # todo: ghostty settings
    # todo: sonokai andromeda theming
  };

  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "main";
    };
  };

  home.packages = with pkgs; [
    eza
    fastfetch
    fzf
    wget
  ];
}

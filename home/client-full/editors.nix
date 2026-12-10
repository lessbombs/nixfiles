{
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    nil
    nixfmt
    nerd-fonts.hack
  ];

  programs.vscodium = {
    enable = true;
    mutableExtensionsDir = false;

    profiles.default = {
      extensions = with pkgs.vscode-marketplace-release; [
        activitywatch.aw-watcher-vscode
        openai.chatgpt
        openai.codex-audio
        jnoortheen.nix-ide
        sainnhe.sonokai 
      ];

      userSettings = {
        "editor.rulers" = [
          80
          120
        ];
        "workbench.editor.enablePreview" = false;
        "workbench.colorTheme" = "Sonokai Andromeda";
        "nix.enableLanguageServer" = true;
        "nix.serverPath" = "nil";
        "git.enableCommitSigning" = true;
        "editor.fontFamily" = "Hack Nerd Font";
        "nix.formatterPath" = "nixfmt";

        "nix.serverSettings" = {
          nil = {
            formatting.command = [ "nixfmt" ];
            diagnostics.ignored = [ "unused-variable" ];
          };
        };

        "editor.fontLigatures" = false;
        "terminal.integrated.customGlyphs" = false;
        "terminal.integrated.fontFamily" = "Hack Nerd Font";
      };
    };
  };

  # helix
}

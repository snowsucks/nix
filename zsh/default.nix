{ ... }:
{
  programs.zsh = {
    enable = true;
    defaultKeymap = "emacs";

    history = {
      size = 100000;
      extended = true;
      ignoreAllDups = true;
    };

    setOptions = [
      "AUTO_PUSHD"
      "PUSHD_IGNORE_DUPS"
      "PUSHD_SILENT"
      "INTERACTIVE_COMMENTS"
      "NO_BEEP"
      "NO_FLOW_CONTROL"
      "COMPLETE_IN_WORD"
      "ALWAYS_TO_END"
      "HIST_REDUCE_BLANKS"
      "HIST_VERIFY"
    ];

    autosuggestion = {
      enable = true;
      strategy = [
        "history"
        "completion"
      ];
    };
    syntaxHighlighting.enable = true;
    historySubstringSearch = {
      enable = true;
      searchUpKey = [
        "^[[A"
        "^[OA"
      ];
      searchDownKey = [
        "^[[B"
        "^[OB"
      ];
    };

    localVariables = {
      ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE = 40;
      ZSH_AUTOSUGGEST_MANUAL_REBIND = 1;
      HISTORY_SUBSTRING_SEARCH_ENSURE_UNIQUE = 1;
      HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_FOUND = "fg=green,bold";
      HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_NOT_FOUND = "fg=red,bold";
    };

    shellAliases = {
      grep = "grep --color=auto";
      ".." = "cd ..";
      "..." = "cd ../..";
      v = "nvim";
    };

    initContent = builtins.readFile ./init.zsh;
  };
}

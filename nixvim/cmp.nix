{
  plugins.blink-cmp = {
    enable = true;
    settings = {
      keymap.preset = "super-tab";
      sources = {
        default = [
          "lsp"
          "path"
          "snippets"
          "buffer"
        ];
      };
      cmdline = {
        enabled = true;
        keymap.preset = "inherit";
        completion.menu.auto_show = true;
      };
    };
  };
}

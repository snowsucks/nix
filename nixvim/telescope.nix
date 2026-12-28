{
  plugins.telescope = {
    enable = true;

    settings.defaults = {
      border = {
		/*nixfmt:disable*/
        prompt = [ 1 1 1 1 ];
        results = [ 1 1 1 1 ];
        preview = [ 1 1 1 1 ];
		/*nixfmt:enable*/
      };
      borderchars = {
		/*nixfmt:disable*/
        prompt = [ " " " " "─" "│" "│" " " "─" "└" ];
        results = [ "─" " " " " "│" "┌" "─" " " "│" ];
        preview = [ "─" "│" "─" "│" "┬" "┐" "┘" "┴" ];
		/*nixfmt:enable*/
      };
    };

    keymaps = {
	  /*nixfmt:disable*/
      "<leader>ff" = { action = "find_files"; options.desc = "Telescope find files"; };
      "<leader>fg" = { action = "live_grep"; options.desc = "Telescope live grep"; };
      "<leader>fb" = { action = "buffers"; options.desc = "Telescope buffers"; };
      "<leader>fh" = { action = "help_tags"; options.desc = "Telescope help tags"; };
	  /*nixfmt:enable*/
    };
  };

  # unugly borders
  highlightOverride = {
    TelescopePromptBorder.link = "FloatBorder";
    TelescopeResultsBorder.link = "FloatBorder";
    TelescopePreviewBorder.link = "FloatBorder";
  };
}

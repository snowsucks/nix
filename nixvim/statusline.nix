{
  plugins.lualine = {
    enable = true;
    settings = {
      options = {
        theme = "auto";
        icons_enabled = false;
        section_separators = "";
        component_separators = {
          left = "::";
          right = "::";
        };
      };
      sections = {
        lualine_a = [ "mode" ];
        lualine_b = [
          "branch"
          "diagnostics"
        ];
        lualine_c = [ "filename" ];
        lualine_x = [
          "encoding"
          "fileformat"
          "filetype"
        ];
        lualine_y = [ "progress" ];
        lualine_z = [ "location" ];
      };
    };
  };
}

{
  luaLoader.enable = true;
  colorschemes.gruvbox.enable = true;

  viAlias = true;
  vimAlias = true;

  globals = {
    loaded_ruby_provider = 0;
    loaded_perl_provider = 0;
    loaded_python_provider = 0;
  };

  opts = {
    updatetime = 100;

    number = true;
    relativenumber = true;
    cursorline = true;
    showmode = false;

    signcolumn = "yes:1";
    winborder = "single";

    tabstop = 4;
    softtabstop = 4;
    shiftwidth = 4;
    smarttab = true;

    wrap = false;
    hlsearch = false;
    scrolloff = 8;
  };
}

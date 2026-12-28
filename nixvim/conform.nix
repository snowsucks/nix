{ pkgs, ... }:
{
  extraPackages = with pkgs; [
    nixfmt
  ];

  plugins.conform-nvim = {
    enable = true;
    settings = {
      format_on_save = {
        timeout_ms = 500;
        lsp_fallback = true;
      };
      formatters_by_ft = {
        nix = [ "nixfmt" ];
        go = [
          "goimports"
          "gofumpt"
        ];
      };
    };
  };
}

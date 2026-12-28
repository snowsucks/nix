let
  nmap = key: action: desc: {
    mode = "n";
    inherit key action;
    options = { inherit desc; };
  };

  lspMap = key: lspBufAction: {
    mode = "n";
    inherit key lspBufAction;
  };
in
{

  globals.mapleader = " ";

  # cur buf and only on lspattach
  lsp.keymaps = [
    (lspMap "gd" "definition")
    (lspMap "K" "hover")
    (lspMap "<leader>rn" "rename")
    (lspMap "<leader>ca" "code_action")
  ];

  keymaps = [
    (nmap "<leader>e" { __raw = "vim.diagnostic.open_float"; } "Show diagnostic")

    # C-hjkl window movement
    (nmap "<C-k>" "<C-w>k" "Go to upper window")
    (nmap "<C-l>" "<C-w>l" "Go to right window")
    (nmap "<C-h>" "<C-w>h" "Go to left window")
    (nmap "<C-j>" "<C-w>j" "Go to lower window")

    # buffer stuffs
    (nmap "<S-l>" "<Cmd>BufferLineCycleNext<CR>" "Next buffer")
    (nmap "<S-h>" "<Cmd>BufferLineCyclePrev<CR>" "Prev buffer")
    (nmap "<leader>bd" "<Cmd>bdelete<CR>" "Delete buffer")
    (nmap "<leader>bo" "<Cmd>BufferLineCloseOthers<CR>" "Close other buffers")
    (nmap "<leader>bp" "<Cmd>BufferLinePick<CR>" "Pick buffer")

    # split binds
    (nmap "<leader>sv" "<C-w>v" "Split window vertically")
    (nmap "<leader>sh" "<C-w>s" "Split window horizontally")
    (nmap "<leader>sc" "<C-w>c" "Close current split")
    (nmap "<leader>se" "<C-w>=" "Equalize split sizes")

    (nmap "<C-Up>" "<Cmd>resize +2<CR>" "Increase split height")
    (nmap "<C-Down>" "<Cmd>resize -2<CR>" "Decrease split height")
    (nmap "<C-Left>" "<Cmd>vertical resize -2<CR>" "Decrease split width")
    (nmap "<C-Right>" "<Cmd>vertical resize +2<CR>" "Increase split width")
  ];
}

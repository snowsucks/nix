let
  mapb = mode: key: action: { inherit mode key action; };
in
{
  keymaps = [
    # all stolen from primeagen

    # J/K move lines in vis mode
    (mapb "v" "J" ":m '>+1<CR>gv=gv")
    (mapb "v" "K" ":m '<-2<CR>gv=gv")

    # J keep cursor pos
    (mapb "n" "J" "mzJ`z")

    # half page jump w/ cursor in middle
    (mapb "n" "<C-d>" "<C-d>zz")
    (mapb "n" "<C-u>" "<C-u>zz")

    # search terms in middle
    (mapb "n" "n" "nzzzv")
    (mapb "n" "N" "Nzzzv")

    # leader y to yank to system cb
    (mapb [ "n" "v" ] "<leader>y" ''"+y'')
    (mapb "n" "<leader>Y" ''"+Y'')

    (mapb "n" "Q" "<nop>")

    # start replacing word currently on
    (mapb "n" "<leader>rw" '':%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>'')
  ];
}

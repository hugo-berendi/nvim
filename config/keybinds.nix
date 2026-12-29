let
  map = mode: key: action: desc: { inherit mode key action desc; };
in
{
  vim = {
    keymaps = [
      (map "n" "<leader>w" ":w<CR>" "Save file")
      (map "n" "<leader>q" ":q<CR>" "Quit")
      (map "n" "<leader>x" ":x<CR>" "Save and quit")
      (map "n" "<leader>bn" ":bnext<CR>" "Next buffer")
      (map "n" "<leader>bp" ":bprevious<CR>" "Previous buffer")
      (map "n" "<C-h>" "<C-w>h" "Move to left window")
      (map "n" "<C-j>" "<C-w>j" "Move to bottom window")
      (map "n" "<C-k>" "<C-w>k" "Move to top window")
      (map "n" "<C-l>" "<C-w>l" "Move to right window")
      (map "n" "<C-Up>" ":resize +2<CR>" "Increase window height")
      (map "n" "<C-Down>" ":resize -2<CR>" "Decrease window height")
      (map "n" "<C-Left>" ":vertical resize -2<CR>" "Decrease window width")
      (map "n" "<C-Right>" ":vertical resize +2<CR>" "Increase window width")
      (map "n" "<leader>nh" ":nohl<CR>" "Clear search highlights")
      (map "n" "<A-j>" ":m .+1<CR>==" "Move line down")
      (map "n" "<A-k>" ":m .-2<CR>==" "Move line up")
      (map "n" "<leader>e" ":lua MiniFiles.open()<CR>" "Open file explorer")
      (map "x" "<" "<gv" "Indent left and reselect")
      (map "x" ">" ">gv" "Indent right and reselect")
      (map "x" "<A-j>" ":m '>+1<CR>gv=gv" "Move selection down")
      (map "x" "<A-k>" ":m '<-2<CR>gv=gv" "Move selection up")
      (map "i" "jk" "<ESC>" "Exit insert mode")
      (map "i" "kj" "<ESC>" "Exit insert mode")
      (map "i" "<C-h>" "<Left>" "Move cursor left")
      (map "i" "<C-j>" "<Down>" "Move cursor down")
      (map "i" "<C-k>" "<Up>" "Move cursor up")
      (map "i" "<C-l>" "<Right>" "Move cursor right")
      (map "c" "<C-j>" "<Down>" "Next command")
      (map "c" "<C-k>" "<Up>" "Previous command")
      (map "t" "<ESC>" "<C-\\><C-n>" "Exit terminal mode")
      (map "t" "<C-h>" "<C-\\><C-n><C-w>h" "Terminal left window")
      (map "t" "<C-j>" "<C-\\><C-n><C-w>j" "Terminal down window")
      (map "t" "<C-k>" "<C-\\><C-n><C-w>k" "Terminal up window")
      (map "t" "<C-l>" "<C-\\><C-n><C-w>l" "Terminal right window")
      (map "n" "<leader>sf" "<cmd>lua Snacks.picker.files()<cr>" "Find files with Snacks")
      (map "n" "<leader>sg" "<cmd>lua Snacks.picker.grep()<cr>" "Search with Snacks")
    ];

    binds.whichKey.setupOpts.spec = [
      { "@1" = "<leader>a"; group = "Avante AI"; }
      { "@1" = "<leader>b"; group = "Buffer"; }
      { "@1" = "<leader>f"; group = "Telescope"; }
      { "@1" = "<leader>g"; group = "Git"; }
      { "@1" = "<leader>s"; group = "Snacks"; }
    ];
  };
}

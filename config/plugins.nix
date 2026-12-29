{ pkgs, ... }:
{
  vim = {
    startPlugins = [ pkgs.vimPlugins.mini-nvim ];
    extraPackages = [ pkgs.fd pkgs.ripgrep ];

    binds.whichKey.enable = true;

    utility = {
      snacks-nvim = {
        enable = true;
        setupOpts = {
          bigfile.enabled = true;
          picker.enabled = true;
          quickfile.enabled = true;
        };
      };
    };

    # Configure mini.nvim modules via Lua
    luaConfigRC.mini-config = ''
      -- Mini.nvim configuration
      require('mini.ai').setup() -- Better text objects
      require('mini.align').setup() -- Text alignment
      require('mini.animate').setup() -- Smooth animations
      require('mini.bracketed').setup() -- Bracket navigation
      require('mini.comment').setup() -- Smart commenting
      require('mini.cursorword').setup() -- Highlight word under cursor
      require('mini.extra').setup() -- Extra modules
      require('mini.files').setup() -- File explorer
      require('mini.hipatterns').setup() -- Highlight patterns
      require('mini.indentscope').setup() -- Indent guides with scope
      require('mini.jump').setup() -- Jump to any location
      require('mini.jump2d').setup() -- 2D jumping
      require('mini.misc').setup() -- Miscellaneous utilities
      require('mini.move').setup() -- Move text around
      require('mini.operators').setup() -- Additional operators
      require('mini.pairs').setup() -- Auto pairs
      require('mini.pick').setup() -- Picker (fuzzy finder)
      require('mini.splitjoin').setup() -- Split/join constructs
      require('mini.starter').setup() -- Start screen
      require('mini.surround').setup() -- Surround actions
      require('mini.trailspace').setup() -- Trailing whitespace
    '';

    terminal.toggleterm = {
      enable = true;
      mappings.open = "<C-t>";
      setupOpts.enable_winbar = true;
    };

    telescope.enable = true;
  };
}

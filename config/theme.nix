{
  vim = {
    theme = {
      enable = true;
      default = "rose-pine";
      themes.rose-pine = {
        enable = true;
        setupOpts.style = "moon";
      };
    };

    ui = {
      borders = {
        enable = true;
        globalStyle = "rounded";
      };
      noice.enable = true;
    };

    statusline.lualine = {
      enable = true;
      setupOpts.options = {
        theme = "rose-pine";
        globalstatus = true;
        refresh = {
          statusline = 1000;
          tabline = 1000;
          winbar = 1000;
        };
      };
    };

    tabline.nvimBufferline = {
      enable = true;
      mappings = {
        cycleNext = "<Tab>";
        cyclePrevious = "<S-Tab>";
        closeCurrent = "<leader>bd";
      };
    };
  };
}

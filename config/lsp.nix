{
  vim = {
    lsp = {
      enable = true;
      formatOnSave = true;
      lspkind.enable = true;
      lightbulb.enable = true;
      trouble.enable = true;
      lspSignature.enable = true;
    };

    treesitter = {
      enable = true;
      fold = true;
      indent.enable = true;
      addDefaultGrammars = true;
    };

    languages = {
      enableTreesitter = true;
      enableFormat = true;

      nix = {
        enable = true;
        lsp.servers = [ "nixd" ];
        format.type = [ "nixfmt" ];
      };
      lua.enable = true;
      typescript.enable = true;
      python = {
        enable = true;
        lsp.servers = [ "pyright" ];
      };
      rust.enable = true;
      go.enable = true;
      html.enable = true;
      css.enable = true;
      json = {
        enable = true;
        format.type = [ "prettier" ];
      };
      yaml.enable = true;
      markdown = {
        enable = true;
        format.type = [ "prettier" ];
      };
      bash.enable = true;
      toml.enable = true;
      docker.enable = true;
    };

    formatter.conform-nvim.enable = true;
  };
}

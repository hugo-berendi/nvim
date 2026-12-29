{
  vim = {
    viAlias = true;
    vimAlias = true;
    syntaxHighlighting = true;
    undoFile.enable = true;

    options = {
      number = true;
      relativenumber = true;
      clipboard = "unnamedplus";
      autoindent = true;
      tabstop = 2;
      shiftwidth = 2;
      expandtab = true;
      wrapscan = true;
      incsearch = true;
      ignorecase = true;
      smartcase = true;
      wrap = true;
      spell = false;
    };

    globals = {
      mapleader = " ";
      maplocalleader = ",";
      editorconfig = true;
    };
  };
}

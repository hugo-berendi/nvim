{ lib, pkgs, ... }:
{
  vim = {
    extraPackages = [ pkgs.curl ];

    assistant.avante-nvim = {
      enable = true;
      setupOpts = {
        provider = "ollama";
        auto_suggestions_provider = "ollama";
        providers.ollama = {
          endpoint = "http://127.0.0.1:11434";
          model = "codellama:7b-instruct";
          disable_tools = true;
        };
        behaviour = {
          auto_set_keymaps = false;
          auto_suggestions = true;
        };
        mappings.suggestion = {
          accept = "<M-l>";
          next = "<M-]>";
          prev = "<M-[>";
          dismiss = "<C-]>";
        };
      };
    };

    autocomplete.nvim-cmp = {
      enable = true;
      mappings = {
        scrollDocsUp = "<C-u>";
        scrollDocsDown = "<C-d>";
      };
    };
    snippets.luasnip.enable = true;

    luaConfigRC.ai-keymaps = lib.nvim.dag.entryAfter [ "mappings" ] ''
      vim.keymap.set({ 'n', 'x' }, '<leader>aa', '<cmd>AvanteAsk<cr>', { desc = 'Ask Avante AI' })
      vim.keymap.set('n', '<leader>ae', '<cmd>AvanteEdit<cr>', { desc = 'Edit line with Avante AI' })
      vim.keymap.set('x', '<leader>ae', '<Plug>(AvanteEdit)', { desc = 'Edit selection with Avante AI' })
      vim.keymap.set('n', '<leader>ac', '<cmd>AvanteChat<cr>', { desc = 'Open Avante chat' })
      vim.keymap.set('n', '<leader>at', '<cmd>Avante toggle<cr>', { desc = 'Toggle Avante panel' })
      vim.keymap.set('n', '<leader>af', '<cmd>AvanteFocus<cr>', { desc = 'Focus Avante panel' })
      vim.keymap.set('n', '<leader>ar', '<cmd>AvanteRefresh<cr>', { desc = 'Refresh Avante' })
      vim.keymap.set('n', '<leader>ag', '<cmd>AvanteAsk Generate unit tests for this function<cr>', { desc = 'Generate tests with AI' })
      vim.keymap.set('n', '<leader>ad', '<cmd>AvanteAsk Add documentation for this code<cr>', { desc = 'Generate documentation with AI' })
      vim.keymap.set('n', '<leader>ao', '<cmd>AvanteAsk Optimize this code for better performance<cr>', { desc = 'Optimize code with AI' })
      vim.keymap.set('n', '<leader>ax', '<cmd>AvanteAsk Explain what this code does<cr>', { desc = 'Explain code with AI' })
    '';
  };
}

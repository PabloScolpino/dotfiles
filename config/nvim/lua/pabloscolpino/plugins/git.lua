return {
  {
    'tpope/vim-fugitive',
    cmd = { "Git", "Gdiff", "Gvdiff", "Gstatus", "Gcommit" },
    keys = {
      { "<leader>s",  "<Cmd>Git<CR>",        desc = 'Show git status' },
      { "<leader>gd", "<Cmd>Gdiff<CR>",      desc = 'Show git diff of current buffer' },
      { "<leader>gc", "<Cmd>Git commit<CR>", desc = 'Start git commit' }
    }
  },
  {
    'airblade/vim-gitgutter',
    event = { 'BufReadPost', 'BufNewFile' },
    keys = {
      { "<Leader>gh", "<Cmd>GitGutterLineHighlightsToggle<CR>", desc = "Toggle git diff line highlight" },
      { "<Leader>gj", "<Cmd>GitGutterFold<CR>",                 desc = "Fold git diff block" },
    }
  },
  { 'f-person/git-blame.nvim' },
  {
    'ThePrimeagen/git-worktree.nvim',
    dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" },
    keys = {
      {
        "<leader>wt",
        function() require("telescope").extensions.git_worktree.git_worktrees() end,
        desc = "Switch git worktree",
      },
      {
        "<leader>wn",
        function() require("telescope").extensions.git_worktree.create_git_worktree() end,
        desc = "Create git worktree",
      },
      {
        "<leader>ws",
        function()
          local path = vim.fn.input("Worktree path: ", "", "dir")
          if path ~= "" then
            require("git-worktree").switch_worktree(vim.fs.normalize(vim.fn.fnamemodify(path, ":p")))
          end
        end,
        desc = "Switch to worktree by path",
      },
    },
    config = function()
      require("git-worktree").setup()
      require("telescope").load_extension("git_worktree")
    end,
  },
}

require('which-key').add({
  { "<leader>g",  group = "git" },
  { "<leader>gb", "<Cmd>Telescope git_branches<CR>", desc = "Branches" },
  { "<leader>gg", "<Cmd>Telescope git_commits<CR>",  desc = "LazyGit" },
  { "<leader>gl", "<Cmd>LazyGit<CR>",                desc = "Commits" },
  { "<leader>gs", "<Cmd>Telescope git_status<CR>",   desc = "Status" },
})

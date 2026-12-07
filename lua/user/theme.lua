-- Configure Catppuccin theme (only if available)
local has_catppuccin, catppuccin = pcall(require, "catppuccin")
if has_catppuccin then
  local setup_ok, _ = pcall(catppuccin.setup, {
    flavour = "mocha", -- latte, frappe, macchiato, mocha
    transparent_background = false,
    term_colors = true,
    integrations = {
      cmp = true,
      nvimtree = true,
      telescope = true,
      treesitter = true,
      which_key = true,
    },
  })

  if not setup_ok then
    print("Error setting up catppuccin theme. Using default configuration.")
  end
end

-- Configure gruvbox theme (only if available)
local has_gruvbox, gruvbox = pcall(require, "gruvbox")
if has_gruvbox then
  local setup_ok, _ = pcall(gruvbox.setup, {
      terminal_colors = true, -- add neovim terminal colors
      undercurl = true,
      underline = true,
      bold = true,
      italic = {
        strings = true,
        emphasis = true,
        comments = true,
        operators = false,
        folds = true,
      },
      strikethrough = true,
      invert_selection = false,
      invert_signs = false,
      invert_tabline = false,
      inverse = true, -- invert background for search, diffs, statuslines and errors
      contrast = "hard", -- can be "hard", "soft" or empty string
      palette_overrides = {},
      overrides = {},
      dim_inactive = false,
      transparent_mode = false,
    integrations = {
      cmp = true,
      nvimtree = true,
      telescope = true,
      treesitter = true,
      which_key = true,
    },
  })

  if not setup_ok then
    print("Error setting up gruvbox theme. Using default configuration.")
  end
end

-- Set the colorscheme with error handling
local colorscheme_ok, _ = pcall(vim.cmd, [[colorscheme gruvbox]])
if not colorscheme_ok then
  print("Warning: gruvbox theme not found. Falling back to default theme.")
  return
end

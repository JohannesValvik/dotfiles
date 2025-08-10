return {
  "lervag/vimtex",
  lazy = false,
  config = function()
    vim.g.vimtex_view_method = "zathura"
    vim.g.vimtex_compiler_method = "latexmk"
    vim.g.vimtex_quickfix_mode = 0
    vim.g.vimtex_compiler_latexmk = {
      continuous = 1,
      callback = 1,
      executable = "latexmk",
      options = { "-pdf", "-interaction=nonstopmode", "-synctex=1" },
    }

    -- Custom command to open the PDF in a vertical terminal split using zathura
    vim.api.nvim_create_user_command('ViewPdfSplit', function()
      local pdf = vim.fn.expand('%:r') .. '.pdf'  -- get current filename with .pdf extension
      vim.cmd('vsplit')                            -- open vertical split
      vim.cmd('terminal zathura ' .. pdf)         -- open zathura in terminal inside split
    end, {})
  end,
}


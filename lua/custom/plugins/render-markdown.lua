-- Render markdown inside the buffer (headings, tables, checkboxes, code blocks)
-- instead of previewing it in a browser. No node/browser required.
-- https://github.com/MeanderingProgrammer/render-markdown.nvim
return {
  'MeanderingProgrammer/render-markdown.nvim',
  ft = { 'markdown' },
  dependencies = {
    'nvim-treesitter/nvim-treesitter', -- markdown & markdown_inline parsers
    'nvim-tree/nvim-web-devicons', -- icons for code block languages
  },
  opts = {},
  keys = {
    {
      '<leader>mr',
      function()
        require('render-markdown').buf_toggle()
      end,
      ft = 'markdown',
      desc = '[M]arkdown [R]ender toggle',
    },
  },
}

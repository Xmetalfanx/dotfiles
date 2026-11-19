return {
  'stevearc/conform.nvim',
  opts = {

  formatters = {
      shfmt = {
        prepend_args = { "-ln", "bash" },
      },
    },
  },
}

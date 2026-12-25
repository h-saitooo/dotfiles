return {
  "romgrk/barbar.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  -- keys を書くと遅延ロードになるため、起動時からバッファ一覧を表示させる
  lazy = false,
  init = function()
    -- 自動 setup を止め、下の opts で setup する
    vim.g.barbar_auto_setup = false
  end,
  opts = {
    animation = false,
    -- ツリーの幅だけタブの開始位置を右へずらす
    sidebar_filetypes = {
      NvimTree = { text = "Explorer", align = "center" },
    },
  },
  keys = {
    { "<S-h>", "<cmd>BufferPrevious<cr>", desc = "Previous buffer" },
    { "<S-l>", "<cmd>BufferNext<cr>", desc = "Next buffer" },
    -- :bdelete はウィンドウごと閉じてしまうので、レイアウトを保つ BufferClose を使う
    { "<leader>x", "<cmd>BufferClose<cr>", desc = "Close buffer" },
  },
}

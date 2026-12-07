-- LaTeX: VimTeX + Skim (macOS) / Zathura (Linux)
--   \ll  連続コンパイル開始/停止（latexmk -pvc。保存のたびに自動ビルド）
--   \lv  カーソル位置を PDF で表示（forward search）
--   \le  エラー一覧 / \lk 停止 / \lc 中間ファイル削除
--   Skim: Cmd+Shift+クリック / Zathura: Ctrl+クリック → Nvim の該当行へ（inverse search）
return {
  {
    "lervag/vimtex",
    lazy = false, -- VimTeX は遅延読み込みしてはいけない
    init = function()
      if vim.fn.has("mac") == 1 then
        vim.g.vimtex_view_method = "skim"
      elseif vim.env.WAYLAND_DISPLAY then
        -- Wayland (Hyprland など) では xdotool が使えないので simple 版
        -- inverse search は Zathura 上で Ctrl+クリック（設定は VimTeX が自動で渡す）
        vim.g.vimtex_view_method = "zathura_simple"
      else
        vim.g.vimtex_view_method = "zathura" -- X11 (要 xdotool)
      end
      -- 以下の skim_* は macOS 以外では無視される
      vim.g.vimtex_view_skim_sync = 1 -- ビルド後に自動で現在行へ移動
      vim.g.vimtex_view_skim_activate = 0 -- Skim を前面に出さず、Nvim にフォーカスを残す
      vim.g.vimtex_view_skim_reading_bar = 1 -- 現在行をハイライト
      vim.g.vimtex_quickfix_open_on_warning = 0 -- 警告だけならquickfixを開かない
    end,
  },
}

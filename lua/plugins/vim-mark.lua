return {
  {
    "inkarkat/vim-mark",
    dependencies = { "inkarkat/vim-ingo-library" },
    event = "VeryLazy",
    init = function()
      -- 关闭插件自带的 <Leader>m / <Leader>r / <Leader>n 映射以及对 * / # 的覆盖，
      -- 只保留 <Plug> 目标，避免和 LazyVim 默认键位冲突
      vim.g.mw_no_mappings = 1

      -- 默认即原来的 6 色（Cyan/Green/Yellow/Red/Magenta/Blue）
      --   extended： 18色
      --   maximum：  使用所有可用色，可能是27, 58, 甚至 77
      --   rainbow：  使用maximum的配色，但按照彩虹颜色和蜿蜒的饱和度/亮度排序
      --   tailwind： 使用 https://tailwindcss.com/docs/colors 的颜色，首先按色调排序，其次按饱和度/亮度排序
      vim.g.mwDefaultHighlightingPalette = "extended"
      -- vim.g.mwDefaultHighlightingNum = 9
      -- vim.g.mwHistAdd = '/@'
      -- vim.g.mwAutoLoadMarks = 0
      -- vim.g.mwAutoSaveMarks = 1
      -- vim.g.mwDirectGroupJumpMappingNum = 9
      -- vim.g.mwMaxMatchPriority = -10
    end,
    config = function()
      require("which-key").add({
        { "<localleader>m", group = "vim-mark" },
      })
    end,
    keys = {
      { "<localleader>mm", "<Plug>MarkSet", mode = { "n", "x" }, desc = "标记词/选区" },
      { "<localleader>mr", "<Plug>MarkRegex", mode = { "n", "x" }, desc = "正则标记" },
      { "<localleader>mn", "<Plug>MarkPartialWord", desc = "标记词/选区（不要求全词匹配）" },
      { "<localleader>mc", "<Plug>MarkClear", desc = "清除光标处标记" },
      { "<localleader>mM", "<Plug>MarkToggle", desc = "开关全部标记" },
      { "<localleader>mC", "<Plug>MarkConfirmAllClear", desc = "清除全部标记" },
      -- 搜索类
      { "<localleader>*", "<Plug>MarkSearchCurrentNext", desc = "下一个同类标记" },
      { "<localleader>#", "<Plug>MarkSearchCurrentPrev", desc = "上一个同类标记" },
      { "<localleader>/", "<Plug>MarkSearchAnyNext", desc = "下一个任意标记" },
      { "<localleader>?", "<Plug>MarkSearchAnyPrev", desc = "上一个任意标记" },
    },
  },
}

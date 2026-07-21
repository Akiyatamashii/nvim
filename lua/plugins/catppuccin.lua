return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    
    -- 配色主題應該比一般 UI 插件更早載入
    priority = 1000, 

    -- 啟動 Neovim 時立刻載入
    lazy = false,

    opts = {
        flavour = "mocha",
        transparent_background = true,
        
        float = {
            transparent = true,
        },

        term_colors = true,
    },
    
    config = function(_, opts)
      require("catppuccin").setup(opts)

      vim.cmd.colorscheme("catppuccin-nvim")
    end,
  },
}

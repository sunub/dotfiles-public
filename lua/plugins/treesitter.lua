return {
  { "nvim-treesitter/playground", cmd = "TSPlaygroundToggle" },

  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    -- init 함수를 사용하여 플러그인 로드 전/후로 안전하게 MDX 언어를 등록합니다.
    init = function()
      vim.treesitter.language.register("markdown", "mdx")
    end,
    opts = function(_, opts)
      -- 1. 하이라이트 활성화 (가장 중요)
      opts.highlight = { enable = true }

      -- 2. 기존 파서 목록에 React/TypeScript 관련 파서 추가
      opts.ensure_installed = opts.ensure_installed or {}
      if type(opts.ensure_installed) == "table" then
        vim.list_extend(opts.ensure_installed, {
          "astro",
          "cmake",
          "cpp",
          "css",
          "fish",
          "gitignore",
          "go",
          "graphql",
          "http",
          "java",
          "php",
          "rust",
          "scss",
          "sql",
          "svelte",
          "javascript",
          "typescript",
          "tsx", -- TSX 색상 적용을 위한 필수 파서
        })
      end

      -- 3. 부가 기능 설정 (Linter 및 Playground)
      opts.query_linter = {
        enable = true,
        use_virtual_text = true,
        lint_events = { "BufWrite", "CursorHold" },
      }

      opts.playground = {
        enable = true,
        disable = {},
        updatetime = 25,
        persist_queries = true,
        keybindings = {
          toggle_query_editor = "o",
          toggle_hl_groups = "i",
          toggle_injected_languages = "t",
          toggle_anonymous_nodes = "a",
          toggle_language_display = "I",
          focus_language = "f",
          unfocus_language = "F",
          update = "R",
          goto_node = "<cr>",
          show_help = "?",
        },
      }
    end,
    -- ★ 주의: config 함수는 의도적으로 삭제했습니다. (LazyVim이 내부적으로 알아서 안전하게 setup 하도록 위임)
  },
}

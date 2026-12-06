-- oxfmt 설정 파일이 있으면 oxfmt, 없으면 prettierd(없으면 prettier)를 쓴다.
-- 파일 타입마다 새 테이블을 만들어 conform이 테이블을 공유하지 않게 한다.
local function web_formatters()
  return { "oxfmt", "prettierd", "prettier", stop_after_first = true }
end

return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "isort", "black" },
        javascript = web_formatters(),
        javascriptreact = web_formatters(),
        typescript = web_formatters(),
        typescriptreact = web_formatters(),
        vue = web_formatters(),
        svelte = web_formatters(),
        json = web_formatters(),
        jsonc = web_formatters(),
        css = web_formatters(),
        scss = web_formatters(),
        less = web_formatters(),
        html = web_formatters(),
        yaml = web_formatters(),
        sh = { "shfmt" },
        kotlin = { "ktlint" },
        java = { "google-java-format" },
        c = { "clang_format" },
        cpp = { "clang_format" },
      },
      formatters = {
        -- oxfmt 설정 파일이 있는 프로젝트에서만 oxfmt를 쓰고, 없으면 prettierd/prettier로 넘어간다.
        -- conform 기본값은 vite.config.*(Vite+)도 oxfmt 설정으로 보기 때문에,
        -- 일반 Vite 프로젝트에서 .prettierrc를 무시하고 oxfmt가 실행된다.
        oxfmt = {
          require_cwd = true,
          cwd = function(self, ctx)
            return require("conform.util").root_file({
              ".oxfmtrc.json",
              ".oxfmtrc.jsonc",
              "oxfmt.config.ts",
              "oxfmt.config.mts",
            })(self, ctx)
          end,
        },
      },
    },
  },
}

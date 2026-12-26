-- Use the system-installed `jdtls` (/usr/bin/jdtls from pacman) instead of Mason's
-- broken jdtls snapshot download, while keeping Mason's java-debug-adapter,
-- java-test, and vscode-spring-boot-tools bundles working.

---@type LazySpec
return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    optional = true,
    opts = function(_, opts)
      if opts.ensure_installed then
        opts.ensure_installed = vim.tbl_filter(function(pkg) return pkg ~= "jdtls" end, opts.ensure_installed)
      end
    end,
  },
  {
    "mason-org/mason-lspconfig.nvim",
    optional = true,
    opts = function(_, opts)
      if opts.ensure_installed then
        opts.ensure_installed = vim.tbl_filter(function(pkg) return pkg ~= "jdtls" end, opts.ensure_installed)
      end
    end,
  },
  {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
      local root_dir = vim.fs.root(0, { ".git", "mvnw", "gradlew", "pom.xml", "build.gradle", "build.gradle.kts" })
        or vim.fn.expand "%:p:h"
      if root_dir == "" then root_dir = vim.fn.getcwd() end

      local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")
      local workspace_dir = vim.fn.stdpath "data" .. "/site/java/workspace-root/" .. project_name
      local config_dir = vim.fn.stdpath "cache" .. "/jdtls/config"
      vim.fn.mkdir(workspace_dir, "p")
      vim.fn.mkdir(config_dir, "p")

      local cmd = {
        "jdtls",
        "-configuration",
        config_dir,
        "-data",
        workspace_dir,
      }

      -- Attach lombok agent automatically if present on the system
      for _, lombok in ipairs {
        "/usr/share/java/lombok/lombok.jar",
        vim.fn.expand "~/.local/share/java/lombok.jar",
      } do
        if vim.uv.fs_stat(lombok) then
          table.insert(cmd, "--jvm-arg=-javaagent:" .. lombok)
          break
        end
      end

      opts.cmd = cmd
      opts.root_dir = root_dir

      -- Resolve Mason bundle paths reliably (astrocommunity expands $MASON before mason loads)
      local mason_share = vim.fn.stdpath "data" .. "/mason/share"
      local excluded_jars = {
        ["com.microsoft.java.test.runner-jar-with-dependencies.jar"] = true,
        ["jacocoagent.jar"] = true,
      }
      local bundles = {}
      local seen = {}
      local function add_bundle(path)
        if
          path
          and path ~= ""
          and not seen[path]
          and not excluded_jars[vim.fn.fnamemodify(path, ":t")]
          and vim.uv.fs_stat(path)
        then
          seen[path] = true
          table.insert(bundles, path)
        end
      end

      -- Keep any valid bundles already added (e.g. from spring-boot.nvim)
      if opts.init_options and opts.init_options.bundles then
        for _, path in ipairs(opts.init_options.bundles) do
          add_bundle(path)
        end
      end

      add_bundle(mason_share .. "/java-debug-adapter/com.microsoft.java.debug.plugin.jar")
      for _, jar in ipairs(vim.fn.glob(mason_share .. "/java-test/*.jar", false, true)) do
        add_bundle(jar)
      end

      opts.init_options = opts.init_options or {}
      opts.init_options.bundles = bundles

      return opts
    end,
  },
}

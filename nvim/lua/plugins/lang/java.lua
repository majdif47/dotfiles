return {
  -- Java is handled by nvim-jdtls (more capable than plain lspconfig for Java)
  {
    "mfussenegger/nvim-jdtls",
    ft = { "java" },
    dependencies = { "mason-org/mason.nvim" },
    config = function()
      local jdtls_setup = function()
        local home = vim.fn.expand("$HOME")
        local jdtls = require("jdtls")
        local mason_pkg = vim.fn.stdpath("data") .. "/mason/packages"
        local jdtls_path = mason_pkg .. "/jdtls"
        local launcher = vim.fn.glob(jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar")
        local config_dir = jdtls_path .. "/config_linux"
        local root_markers = { ".git", "mvnw", "gradlew", "pom.xml", "build.gradle" }
        local root_dir = require("jdtls.setup").find_root(root_markers) or vim.fn.getcwd()
        local project_name = vim.fn.fnamemodify(root_dir, ":p:h:t")
        local workspace_dir = home .. "/.cache/jdtls/workspace/" .. project_name

        local bundles = {}
        local debug_path = mason_pkg .. "/java-debug-adapter/extension/server/"
        local debug_bundle = vim.fn.glob(debug_path .. "com.microsoft.java.debug.plugin-*.jar")
        if debug_bundle ~= "" then table.insert(bundles, debug_bundle) end
        local test_path = mason_pkg .. "/java-test/extension/server/"
        vim.list_extend(bundles, vim.split(vim.fn.glob(test_path .. "*.jar"), "\n", { trimempty = true }))

        if launcher == "" then
          vim.notify("jdtls launcher jar not found. Run :MasonInstall jdtls", vim.log.levels.WARN)
          return
        end

        local config = {
          cmd = {
            "java",
            "-Declipse.application=org.eclipse.jdt.ls.core.id1",
            "-Dosgi.bundles.defaultStartLevel=4",
            "-Declipse.product=org.eclipse.jdt.ls.core.product",
            "-Dlog.protocol=true",
            "-Dlog.level=ALL",
            "-Xmx1G",
            "--add-modules=ALL-SYSTEM",
            "--add-opens", "java.base/java.util=ALL-UNNAMED",
            "--add-opens", "java.base/java.lang=ALL-UNNAMED",
            "-jar", launcher,
            "-configuration", config_dir,
            "-data", workspace_dir,
          },
          root_dir = root_dir,
          settings = {
            java = {
              eclipse  = { downloadSources = true },
              configuration = { updateBuildConfiguration = "interactive" },
              maven    = { downloadSources = true },
              implementationsCodeLens = { enabled = true },
              referencesCodeLens = { enabled = true },
              references = { includeDecompiledSources = true },
              format = { enabled = true },
              completion = {
                favoriteStaticMembers = {
                  "org.junit.jupiter.api.Assertions.*",
                  "java.util.Objects.requireNonNull",
                  "org.mockito.Mockito.*",
                },
              },
              inlayHints = { parameterNames = { enabled = "all" } },
            },
          },
          init_options = { bundles = bundles },
          capabilities = vim.lsp.protocol.make_client_capabilities(),
        }
        jdtls.start_or_attach(config)
      end

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "java",
        callback = jdtls_setup,
      })
    end,
  },
}

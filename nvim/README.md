# Neovim Setup Guide

A from-scratch lazy.nvim configuration tailored for Go, Rust, TypeScript/React,
Java, Python, Lua, Markdown, and Flutter/Dart development. Theme is
Catppuccin Mocha. Built on Neovim 0.12.

This document is the single-source reference for every plugin, keybinding,
language tool, and customization in this setup.

---

## Quick start

```sh
nvim                      # opens the dashboard
nvim path/to/file         # opens the file
nvim ~/path/to/project    # opens a directory (neo-tree shows the tree)
```

First launch will pull plugins via `lazy.nvim`, install LSPs/formatters via
Mason, and compile treesitter parsers. Fidget shows progress in the bottom
right.

---

## Directory structure

```
~/.config/nvim/
├── init.lua                  -- entry point
├── lazy-lock.json            -- pinned plugin commits (auto-managed)
├── README.md                 -- this file
├── lsp/                      -- per-server overrides (Neovim 0.11+ pattern)
│   ├── lua_ls.lua
│   └── pyright.lua
└── lua/
    ├── config/               -- core neovim configuration
    │   ├── options.lua       -- vim options (numbers, indent, undo, ...)
    │   ├── keymaps.lua       -- non-LSP keymaps
    │   ├── autocmds.lua      -- highlight on yank, restore cursor, ...
    │   └── lazy.lua          -- lazy.nvim bootstrap + setup
    └── plugins/              -- one file per plugin or category
        ├── colorscheme.lua   -- catppuccin
        ├── snacks.lua        -- dashboard, indent, notifier, lazygit, terminal
        ├── noice.lua         -- popup cmdline, lsp UI
        ├── ui.lua            -- lualine, bufferline, dressing
        ├── eyecandy.lua      -- smear-cursor, mini.animate, flash, rainbow
        ├── editor.lua        -- neo-tree, telescope, treesitter, mini.*, gitsigns,
        │                        which-key, trouble, todo-comments
        ├── lsp.lua           -- mason, lspconfig, mason-tool-installer, fidget
        ├── coding.lua        -- blink.cmp + LuaSnip
        ├── formatting.lua    -- conform.nvim + nvim-lint
        ├── outline.lua       -- aerial.nvim symbol outline
        ├── grug-far.lua      -- project-wide find & replace
        ├── undotree.lua      -- visual undo history tree
        ├── refactoring.lua   -- extract function, inline var, debug prints
        └── lang/             -- per-language plugin modules
            ├── actions.lua   -- actions-preview.nvim (floating code-action diff)
            ├── web.lua       -- typescript-tools, ts-autotag, package-info
            ├── go.lua        -- go.nvim
            ├── rust.lua      -- rustaceanvim, crates.nvim
            ├── flutter.lua   -- flutter-tools.nvim
            ├── java.lua      -- nvim-jdtls
            └── markdown.lua  -- render-markdown, markdown-preview
```

---

## How loading works

1. `init.lua` sets the leader to `<space>` and requires the four `config/*` modules.
2. `config/lazy.lua` bootstraps `lazy.nvim` and tells it to import every spec
   under `lua/plugins/` and `lua/plugins/lang/`.
3. Each plugin file returns either a single spec table or a list of specs.
4. Plugins load lazily on event (`BufReadPre`, `VeryLazy`, `InsertEnter`, …),
   command (`:Telescope`, `:Mason`, …), filetype, or keymap.
5. The dashboard (snacks) is shown when nvim starts with no file argument.

---

## Keybindings

### Leader

`<leader>` is `<space>`. Press `<space>` and pause for the **which-key** popup
that lists every available key under the prefix.

### Groups

| Prefix          | Group                       |
| --------------- | --------------------------- |
| `<leader>b`     | buffer                      |
| `<leader>c`     | code (LSP, format, etc.)    |
| `<leader>d`     | diagnostics / quickfix      |
| `<leader>f`     | find / file (telescope)     |
| `<leader>g`     | git                         |
| `<leader>gh`    | git hunks (gitsigns)        |
| `<leader>l`     | lsp                         |
| `<leader>q`     | quit / session              |
| `<leader>r`     | refactor                    |
| `<leader>s`     | search / scratch            |
| `<leader>u`     | ui / toggle                 |
| `<leader>w`     | windows                     |
| `<leader><tab>` | tabs (real vim tabpages)    |

### Files & buffers

| Key              | Action                                       |
| ---------------- | -------------------------------------------- |
| `<C-s>`          | save                                         |
| `<leader>fn`     | new file                                     |
| `<leader>x`      | close current buffer (window stays open)     |
| `<leader>X`      | force-close (discard unsaved changes)        |
| `<leader>bd`     | same as `<leader>x`                          |
| `<leader>bo`     | close other buffers                          |
| `<leader>bp`     | toggle pin on current buffer                 |
| `<Tab>`          | next buffer                                  |
| `<S-Tab>`        | previous buffer                              |
| `<S-h>` / `<S-l>` | also prev / next buffer                     |
| `<leader>\``     | toggle to last buffer                        |

### Windows

| Key                                   | Action          |
| ------------------------------------- | --------------- |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>`       | move between windows |
| `<C-Up>` `<C-Down>` `<C-Left>` `<C-Right>` | resize window |
| `<leader>\|`                          | vertical split  |
| `<leader>-`                           | horizontal split |

### File explorer (neo-tree)

| Key           | Action                              |
| ------------- | ----------------------------------- |
| `<leader>e`   | open and focus the tree             |
| `<leader>E`   | reveal current file in the tree     |
| `<leader>ge`  | git status view                     |
| `<C-h>`       | from editor → tree (window left)    |
| `<C-l>`       | from tree → editor (window right)   |
| `q`           | (inside tree) close                 |
| `Y`           | yank node path to clipboard         |

### Telescope (fuzzy finding)

| Key                 | Action                          |
| ------------------- | ------------------------------- |
| `<leader><space>`   | find files                      |
| `<leader>ff`        | find files                      |
| `<leader>fg`        | live grep                       |
| `<leader>fb`        | buffers                         |
| `<leader>fr`        | recent files                    |
| `<leader>fh`        | help pages                      |
| `<leader>fk`        | keymaps                         |
| `<leader>fc`        | commands                        |
| `<leader>fd`        | diagnostics                     |
| `<leader>fs`        | document symbols                |
| `<leader>fS`        | workspace symbols               |
| `<leader>fp`        | resume last picker              |
| `<leader>/`         | fuzzy search in current buffer  |
| `<leader>gc`        | git commits                     |
| `<leader>gs`        | git status                      |

### LSP (active when an LSP attaches)

| Key                | Action                                  |
| ------------------ | --------------------------------------- |
| `K`                | hover documentation                     |
| `gra`              | code actions (default vim)              |
| `<leader>ca`       | code actions with floating diff preview |
| `<leader>cr` / `grn` | rename                                |
| `grr`              | references                              |
| `grd`              | go to definition                        |
| `gri`              | implementations                         |
| `grt`              | type definition                         |
| `grD`              | declaration                             |
| `gO` / `<leader>fs` | document symbols                       |
| `]d` / `[d`        | next / previous diagnostic              |
| `<leader>cd`       | line diagnostics in float               |
| `<leader>cf`       | format buffer                           |
| `<leader>uF`       | toggle format-on-save                   |
| `<leader>uh`       | toggle inlay hints                      |

### Diagnostics / Trouble

| Key            | Action                         |
| -------------- | ------------------------------ |
| `<leader>dd`   | Trouble: workspace diagnostics |
| `<leader>dD`   | Trouble: buffer diagnostics    |
| `<leader>dL`   | Trouble: location list         |
| `<leader>dQ`   | Trouble: quickfix list         |
| `<leader>dt`   | Trouble: TODO comments         |

### Git

| Key                   | Action                                   |
| --------------------- | ---------------------------------------- |
| `<leader>gg`          | lazygit popup                            |
| `<leader>gB`          | open current line on GitHub in browser   |
| `<leader>gf`          | lazygit log filtered to current file     |
| `<leader>gl`          | lazygit log                              |
| `]h` / `[h`           | next / previous git hunk                 |
| `<leader>ghs`         | stage hunk                               |
| `<leader>ghr`         | reset hunk                               |
| `<leader>ghp`         | preview hunk                             |
| `<leader>ghb`         | blame line (full)                        |
| `<leader>ghS`         | stage entire buffer                      |
| `<leader>ghd`         | diff this file                           |

### Editing

| Key                | Action                                   |
| ------------------ | ---------------------------------------- |
| `gcc`              | toggle line comment                      |
| `gc{motion}`       | toggle comment over motion               |
| `saiw"`            | surround inner word with `"`             |
| `sd"`              | delete surrounding `"`                   |
| `sr"'`             | replace `"` with `'`                     |
| `<C-space>`        | start / expand treesitter selection      |
| `<bs>`             | shrink treesitter selection              |
| `<A-j>` / `<A-k>`  | move current line down / up              |
| `s` (normal)       | flash jump to any visible 2-char match   |
| `S`                | flash jump to a treesitter node          |
| `]]` / `[[`        | next / previous reference of word        |

### Refactoring (mostly visual mode)

| Key            | Action                                     |
| -------------- | ------------------------------------------ |
| `<leader>cR`   | refactor menu (vim.ui.select picker)       |
| `<leader>re`   | extract function (visual)                  |
| `<leader>rf`   | extract function to a new file (visual)    |
| `<leader>rv`   | extract variable (visual)                  |
| `<leader>ri`   | inline variable                            |
| `<leader>rb`   | extract block                              |
| `<leader>rB`   | extract block to a new file                |
| `<leader>rp`   | insert language-aware debug `printf`       |
| `<leader>rP`   | insert print of variable under cursor      |
| `<leader>rc`   | clean up all debug prints                  |

### Search & replace (project-wide)

| Key             | Action                                   |
| --------------- | ---------------------------------------- |
| `<leader>sr`    | open grug-far buffer                     |
| `<leader>sw`    | search/replace word under cursor         |
| `<leader>sf`    | search/replace in current file only      |
| `<leader>sR`    | search/replace visual selection          |
| `<localleader>r` | inside grug-far: apply the replacement  |

### Outline (aerial)

| Key            | Action                       |
| -------------- | ---------------------------- |
| `<leader>o`    | toggle right-side outline    |
| `<leader>O`    | floating symbol nav popup    |

### Snacks utility

| Key            | Action                                   |
| -------------- | ---------------------------------------- |
| `<C-/>`        | floating terminal toggle                 |
| `<leader>z`    | zen mode (focus on current buffer)       |
| `<leader>uD`   | dim mode (highlight only current scope)  |
| `<leader>.`    | open scratch buffer (per-cwd, persistent)|
| `<leader>S`    | pick a scratch buffer                    |
| `<leader>n`    | notification history                     |
| `<leader>un`   | dismiss visible notifications            |
| `<leader>uu`   | undo tree (jiaoshijie/undotree)          |

### Toggles

| Key            | Toggle                                 |
| -------------- | -------------------------------------- |
| `<leader>uw`   | line wrap                              |
| `<leader>us`   | spell check                            |
| `<leader>ul`   | line numbers                           |
| `<leader>uL`   | relative line numbers                  |
| `<leader>ud`   | LSP diagnostics                        |
| `<leader>uc`   | conceal level                          |
| `<leader>uT`   | treesitter highlighting                |
| `<leader>uh`   | inlay hints                            |
| `<leader>ug`   | indent guides                          |
| `<leader>uD`   | dim                                    |
| `<leader>uF`   | format on save                         |

---

## Languages

Each language gets: LSP, formatter, linter, treesitter parser, plus
language-specific helpers where useful.

### TypeScript / JavaScript / React / Tailwind / HTML / CSS

| Tool                | Source                                |
| ------------------- | ------------------------------------- |
| LSP                 | `typescript-tools.nvim` (richer than ts_ls) |
| Web LSPs            | `html-lsp`, `cssls`, `tailwindcss`, `emmet-ls`, `eslint` |
| Formatter           | `prettier` / `prettierd`              |
| Auto-close JSX tags | `nvim-ts-autotag`                     |
| Package versions    | `package-info.nvim` (live in `package.json`) |

### Go

| Tool         | Source                              |
| ------------ | ----------------------------------- |
| LSP          | `gopls`                             |
| Formatters   | `gofumpt`, `goimports` (auto on save) |
| Linter       | `golangci-lint`                     |
| Debugger     | `delve` (via Mason)                 |
| Helpers      | `go.nvim` (`:GoFillStruct`, `:GoIfErr`, `:GoAddTag`, `:GoCmt`, …) |

### Rust

| Tool                   | Source                              |
| ---------------------- | ----------------------------------- |
| LSP wrapper            | `rustaceanvim` (no manual lspconfig) |
| LSP                    | `rust-analyzer` (Mason or system)   |
| Formatter              | `rustfmt`                           |
| Cargo.toml versions    | `crates.nvim`                       |
| Notable keys           | `<leader>cR` Rust code action, `<leader>cE` explain rustc error |
| Required system pkg    | `rust-src` (`pacman -S rust-src`)   |

### Java

| Tool             | Source                                        |
| ---------------- | --------------------------------------------- |
| LSP              | `nvim-jdtls` (handles JDTLS lifecycle itself) |
| Debug bundles    | `java-debug-adapter`, `java-test`             |
| Formatter        | `google-java-format`                          |

Workspaces are stored under `~/.cache/jdtls/workspace/<project-name>`.

### Flutter / Dart

| Tool          | Source                |
| ------------- | --------------------- |
| LSP + tooling | `flutter-tools.nvim`  |
| Formatter     | LSP-based (dart fmt)  |

Commands: `<leader>Ff` flutter command palette · `<leader>FR` hot restart ·
`<leader>Fd` device picker · `<leader>Fe` emulators · `<leader>Fo` outline.
Requires the Flutter SDK on PATH.

### Python

| Tool        | Source                              |
| ----------- | ----------------------------------- |
| LSP         | `pyright` (types only — diag noise off) |
| Lint + format | `ruff` (LSP)                      |
| Debugger    | `debugpy` (via Mason)               |

### Lua

| Tool      | Source                  |
| --------- | ----------------------- |
| LSP       | `lua_ls`                |
| Formatter | `stylua`                |

### Markdown

| Tool             | Source                                |
| ---------------- | ------------------------------------- |
| LSP              | `marksman`                            |
| Lint             | `markdownlint-cli2`                   |
| Formatter        | `prettier`                            |
| Inline rendering | `render-markdown.nvim` (icons, tables, headings) |
| Browser preview  | `markdown-preview.nvim` (`<leader>cp`) |

### Bash / Shell

| Tool      | Source                  |
| --------- | ----------------------- |
| LSP       | `bash-language-server`  |
| Lint      | `shellcheck`            |
| Formatter | `shfmt`                 |

---

## Mason packages installed (`ensure_installed`)

LSPs (via `mason-lspconfig`):
`lua_ls`, `ts_ls`, `html`, `cssls`, `tailwindcss`, `emmet_ls`, `eslint`,
`gopls`, `rust_analyzer`, `jdtls`, `pyright`, `ruff`, `marksman`, `bashls`,
`jsonls`, `yamlls`, `dockerls`, `prismals`.

Tools (via `mason-tool-installer`):
`stylua`, `shfmt`, `shellcheck`, `prettier`, `prettierd`, `gofumpt`,
`goimports`, `golangci-lint`, `delve`, `rustfmt`, `google-java-format`,
`java-debug-adapter`, `java-test`, `black`, `isort`, `debugpy`,
`markdownlint-cli2`, `markdown-toc`.

---

## Treesitter

Branch: `main` (modern API; requires `tree-sitter` CLI on PATH).
Parsers are installed under `~/.local/share/nvim/site/parser/`.

Auto-installed: `bash, c, cpp, css, dart, dockerfile, gitcommit, gitignore,
go, gomod, gosum, html, java, javascript, jsdoc, json, json5, kotlin, lua,
luadoc, luap, make, markdown, markdown_inline, python, query, regex, rust,
scss, sql, swift, toml, tsx, typescript, vim, vimdoc, xml, yaml`.

Markdown buffers are excluded from `snacks.scope`, `snacks.indent`, and
`nvim-highlight-colors` because the `markdown_inline` injection trips
treesitter walks in those plugins.

---

## Completion (blink.cmp)

| Key                          | Action                              |
| ---------------------------- | ----------------------------------- |
| `<C-Space>`                  | trigger completion                  |
| `<C-n>` / `<Down>`           | next item                           |
| `<C-p>` / `<Up>`             | previous item                       |
| `<CR>`                       | accept (auto-brackets enabled)      |
| `<C-y>`                      | also accept                         |
| `<C-e>`                      | hide menu                           |
| `<C-b>` / `<C-f>`            | scroll documentation                |
| `<Tab>` / `<S-Tab>`          | snippet jump forward / backward     |

Sources: LSP, path, snippets (LuaSnip + friendly-snippets), buffer.
Ghost text on, signature help on.

---

## System dependencies

Required:

- `gcc` (compile treesitter parsers if needed; you have it)
- `git`
- `make`
- `unzip`
- `npm` (for npm-based LSPs/formatters)
- `pip` (for pip-based tooling)
- `tree-sitter` CLI (main-branch parsers)
- `ripgrep` (`rg`) for telescope live grep
- `fd` for telescope file finding
- `lazygit` for the git popup

Recommended:

- `delta` (syntax-highlighted diffs in the code-action preview)
- `rust-src` (Rust standard library source, fixes "can't load standard library")
- `wireless-regdb` (cosmetic, silences a kernel warning)

Language SDKs (install whichever you use):

- `nodejs` (you're on 25.x)
- `go`
- `rust` + `cargo`
- `jdk-openjdk` or similar
- `python` (3.14)
- `flutter` (only if you do mobile dev — not in pacman, install via AUR)

---

## Customization recipes

### Add a new plugin

Create `lua/plugins/<name>.lua` returning a lazy spec:

```lua
return {
  {
    "author/plugin-name",
    event = "VeryLazy",
    opts = {},
    keys = {
      { "<leader>X", "<cmd>SomeCommand<cr>", desc = "Do thing" },
    },
  },
}
```

Restart nvim — lazy auto-installs it.

### Change the colorscheme

Edit `lua/plugins/colorscheme.lua`, swap `flavour = "mocha"` for `latte`,
`frappe`, or `macchiato`. Or change the plugin entirely (replace catppuccin
with `folke/tokyonight.nvim`, `rose-pine/neovim`, etc.); update
`vim.cmd.colorscheme(...)` accordingly.

### Override an LSP server's settings

Drop a file at `lsp/<server-name>.lua` returning a partial config:

```lua
-- lsp/gopls.lua
return {
  settings = {
    gopls = {
      gofumpt = true,
      staticcheck = true,
    },
  },
}
```

Neovim 0.11+ auto-merges these with the defaults supplied by
`nvim-lspconfig`.

### Add a keymap

Append to `lua/config/keymaps.lua`:

```lua
map("n", "<leader>X", "<cmd>SomeThing<cr>", { desc = "Do thing" })
```

### Add an autocmd

Append to `lua/config/autocmds.lua`:

```lua
vim.api.nvim_create_autocmd("BufWritePost", {
  group = augroup("my_group"),
  pattern = "*.go",
  callback = function() ... end,
})
```

### Replace the dashboard art

Edit `lua/plugins/snacks.lua`, find `dashboard.preset.header = [[ ... ]]`,
paste your own ASCII / Arabic / whatever. The dashboard reads it on every
fresh start.

### Add a per-language plugin

Drop a new file at `lua/plugins/lang/<lang>.lua`. lazy auto-imports it
because of the `{ import = "plugins.lang" }` line in `config/lazy.lua`.

---

## Local patches (carry these forward if plugins reinstall)

- `~/.local/share/nvim/lazy/nvim-treesitter/lua/nvim-treesitter/query_predicates.lua`
  has 6 added guards `if type(node) == "table" then node = node[1] end` after
  every `local node = match[...]` line. This is needed for the Neovim 0.11+
  match-as-list API on the (now archived) `master` branch. We've since moved
  to the `main` branch, so this patch should no longer be applied — leaving
  this note in case master is ever pinned again.

---

## Troubleshooting

### LSP doesn't attach

1. `:LspInfo` — does the server appear?
2. `:Mason` — is it installed (green check)?
3. `:checkhealth lsp` — runtime issues
4. Make sure project root has the right marker (`go.mod`, `Cargo.toml`,
   `package.json`, …). `lspconfig` uses these to detect the workspace.

### Mason install fails for an npm package

You're missing `npm`. `! sudo pacman -S npm`, then `:MasonToolsInstall`.

### Treesitter "Invalid node type X" errors

```vim
:TSUpdate
```

If that doesn't help, delete `~/.local/share/nvim/site/parser/` and reinstall.

### Plugin won't update because of dirty git tree

```vim
:Lazy
```

…then press `x` on the offending plugin to remove it, then `I` to reinstall.
Or `rm -rf ~/.local/share/nvim/lazy/<plugin-name>` and restart nvim.

### Format on save makes the wrong thing

`<leader>uF` toggles format-on-save off for the current session. Persistent
override per filetype goes in `lua/plugins/formatting.lua` under
`formatters_by_ft`.

### Keys feel laggy

Animation. We disabled `snacks.scroll` and `mini.animate.scroll`. If page
up/down still feels slow, check `eyecandy.lua` and reduce / disable
`mini.animate` durations or the `smear-cursor` damping.

### Reset everything (nuclear option)

```sh
rm -rf ~/.local/share/nvim ~/.local/state/nvim ~/.cache/nvim
nvim                                # re-bootstraps everything
```

(Your config in `~/.config/nvim` survives. Backup of pre-this-config NvChad
lives in `~/.config/nvim.bak.nvchad`.)

---

## Reference cards

### Movement (vanilla vim, just so you don't forget)

| Key       | Action                       |
| --------- | ---------------------------- |
| `gg`      | first line                   |
| `G`       | last line                    |
| `42G`     | line 42                      |
| `42%`     | 42% through file             |
| `H/M/L`   | top / mid / bottom of screen |
| `''`      | last position                |
| `<C-o>`   | jump back                    |
| `<C-i>`   | jump forward                 |
| `<C-d>`   | half page down (centered)    |
| `<C-u>`   | half page up (centered)      |
| `<C-f>`   | full page down               |
| `<C-b>`   | full page up                 |
| `Ctrl+e`  | scroll one line down         |
| `Ctrl+y`  | scroll one line up           |
| `*` / `#` | search word forward / back   |
| `n` / `N` | repeat last search           |

### Visual mode shortcuts

| Key       | Action                      |
| --------- | --------------------------- |
| `vif`     | inside function             |
| `vaf`     | around function             |
| `vic`     | inside class                |
| `vac`     | around class                |
| `vii`     | inner indent scope (snacks) |
| `vai`     | full indent scope (snacks)  |
| `<` / `>` | indent left / right (keeps selection) |

---

## File backups

- Pre-this-config: `~/.config/nvim.bak.nvchad`
- Test files for verifying language tooling: `~/nvim-test/`

---

That's the whole tour. Tweak away.

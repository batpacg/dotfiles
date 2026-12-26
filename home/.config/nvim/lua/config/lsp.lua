-- Documentation for LSP configuration:
-- https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md
-- Documentation for NoneLS configuration:
-- https://github.com/nvimtools/none-ls.nvim/blob/main/doc/BUILTINS.md

-- local lspconfig = require "lspconfig"
local nonels = require "null-ls"
local blink_cmp = require "blink.cmp"

-- = LSP Config ================================================================

local LspConfig = {}

LspConfig.default = {
  capabilities = blink_cmp.get_lsp_capabilities(),
}

LspConfig.default.capabilities.textDocument.completion.completionItem.snippetSupport =
  true

LspConfig.servers = {
  ["vhdl_ls"] = {},

  ["tinymist"] = {
    settings = {
      formatterMode = "typstyle",
      formatterProseWrap = "fill",
      formatterPrintWidth = 80,
      formatterIndentSize = 2,
    },
  },

  ["lua_ls"] = {},

  ["html"] = { filetypes = { "html" } },
  ["emmet_ls"] = {
    filetypes = {
      "css",
      "eruby",
      "html",
      "javascript",
      "javascriptreact",
      "less",
      "sass",
      "scss",
      "svelte",
      "pug",
      "typescriptreact",
      "vue",
      "xml",
    },
  },
  ["tsc"] = {},
  ["tailwindcss"] = {},
  ["cssls"] = {},

  ["clangd"] = {
    cmd = {
      "clangd",
      "--enable-config",
      "--fallback-style=llvm",
    },
  },

  ["bashls"] = {},
  ["shellcheck"] = {},

  ["pyright"] = {},
  ["ruff"] = {
    init_options = {
      settings = { lint = { enable = false }, lineLength = 80 },
    },
  },

  ["tombi"] = {},
}

vim.lsp.config("*", {
  capabilities = LspConfig.default.capabilities,
})

for server_name, server_opts in pairs(LspConfig.servers) do
  if server_opts ~= {} then
    vim.lsp.config(server_name, server_opts)
  end
  vim.lsp.enable(server_name)
end

vim.diagnostic.config { float = { border = "single", source = true } }

-- = None LS ===================================================================

local NoneLS = {}

NoneLS.formatters = {
  ["prettierd"] = {
    disabled_filetypes = { "html", "markdown" },
    env = {
      PRETTIERD_DEFAULT_CONFIG = vim.fn.expand "~/.config/nvim/utils/.prettierrc.json",
    },
  },

  ["stylua"] = {},

  ["djlint"] = {
    extra_args = {
      "--indent",
      "2",
      "--max-line-length",
      "80",
      "--no-indent-inner-html",
    },
  },

  ["shfmt"] = { extra_args = { "-ci", "-sr" } },
}

local nonels_sources = {}

for name, opts in pairs(NoneLS.formatters) do
  if opts == {} then
    table.insert(nonels_sources, nonels.builtins.formatting[name])
  else
    table.insert(nonels_sources, nonels.builtins.formatting[name].with(opts))
  end
end

nonels.setup { sources = nonels_sources }

-- = Keymaps ===================================================================

vim.api.nvim_create_autocmd("LspAttach", {
  desc = "LSP Attach",
  callback = function(args)
    -- local client = assert(vim.lsp.get_client_by_id(event.data.client_id))
    -- client.server_capabilities.semanticTokensProvider = nil

    vim.keymap.set(
      { "n" },
      "<LocalLeader>r",
      "<cmd>lua vim.lsp.buf.rename()<CR>",
      { buffer = args.buf }
    )

    vim.keymap.set(
      { "n" },
      "<LocalLeader>a",
      "<cmd>lua vim.lsp.buf.code_action()<CR>",
      { buffer = args.buf }
    )

    vim.keymap.set(
      { "n" },
      "<LocalLeader>l",
      "<cmd>lua vim.diagnostic.open_float()<CR>",
      { buffer = args.buf }
    )

    vim.keymap.set(
      { "n" },
      "<LocalLeader>.",
      "<cmd>lua vim.diagnostic.goto_next()<CR>",
      { buffer = args.buf }
    )

    vim.keymap.set(
      { "n" },
      "<LocalLeader>,",
      "<cmd>lua vim.diagnostic.goto_prev()<CR>",
      { buffer = args.buf }
    )

    vim.keymap.set({ "n" }, "K", function()
      vim.lsp.buf.hover { border = "single" }
    end, { buffer = args.buf })

    vim.keymap.set({ "n" }, "<LocalLeader>k", function()
      vim.lsp.buf.hover { border = "single" }
    end, { buffer = args.buf })

    vim.keymap.set({ "i" }, "<C-s>", function()
      vim.lsp.buf.signature_help { border = "single" }
    end, { buffer = args.buf })

    vim.keymap.set({ "n", "v", "x" }, "<LocalLeader>f", function()
      vim.lsp.buf.format { async = false }
    end, { buffer = args.buf })

    vim.keymap.set({ "n" }, "<Leader>tL", ":LspStop<CR>")
  end,
})

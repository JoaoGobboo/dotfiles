call plug#begin('~/.local/share/nvim/plugged')
  Plug 'preservim/nerdtree'
  Plug 'ryanoasis/vim-devicons'
  Plug 'williamboman/mason.nvim'
  Plug 'williamboman/mason-lspconfig.nvim'
  Plug 'neovim/nvim-lspconfig'
  Plug 'stevearc/conform.nvim'
  " Autocomplete (nvim-cmp + sources + snippets)
  Plug 'hrsh7th/nvim-cmp'
  Plug 'hrsh7th/cmp-nvim-lsp'
  Plug 'hrsh7th/cmp-buffer'
  Plug 'hrsh7th/cmp-path'
  Plug 'hrsh7th/cmp-cmdline'
  Plug 'L3MON4D3/LuaSnip'
  Plug 'saadparwaiz1/cmp_luasnip'
  Plug 'rafamadriz/friendly-snippets'
call plug#end()

" Contagem de linhas
set number
set relativenumber

" Auto-reload de arquivos alterados fora do nvim
set autoread
augroup AutoReload
  autocmd!
  autocmd FocusGained,BufEnter,CursorHold,CursorHoldI *
        \ if mode() !~ '\v(c|r.?|!|t)' && getcmdwintype() == '' | checktime | endif
  autocmd FileChangedShellPost *
        \ echohl WarningMsg | echo "Arquivo recarregado do disco" | echohl None
augroup END

" Ctrl+N: foca no NerdTree (abre se preciso). Dentro dele, fecha.
function! NERDTreeFocusOrClose()
  if g:NERDTree.IsOpen()
    if &filetype ==# 'nerdtree'
      NERDTreeClose
    else
      NERDTreeFocus
    endif
  else
    NERDTree
  endif
endfunction
nnoremap <C-n> :call NERDTreeFocusOrClose()<CR>

" Sair do modo de insercao
inoremap <C-i> <Esc>

" Formatar o arquivo atual
nnoremap <leader>f :lua require("conform").format({ async = true, lsp_fallback = true })<CR>

" Navegação estilo WASD
nnoremap w k
nnoremap a h
nnoremap s j
nnoremap d l

" Fechar o Neovim se o NerdTree for a última janela aberta
autocmd BufEnter * if tabpagenr('$') == 1 && winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif

" Navegacao estilo WASD dentro do NerdTree
autocmd FileType nerdtree nnoremap <buffer> w k
autocmd FileType nerdtree nnoremap <buffer> a h
autocmd FileType nerdtree nnoremap <buffer> s j
autocmd FileType nerdtree nnoremap <buffer> d l

" LSP (Mason detecta a linguagem automaticamente)
if isdirectory(expand('~/.local/share/nvim/plugged/mason.nvim'))
lua << EOF
require("mason").setup()

local capabilities = vim.lsp.protocol.make_client_capabilities()
local ok_cmp, cmp_lsp = pcall(require, "cmp_nvim_lsp")
if ok_cmp then
  capabilities = cmp_lsp.default_capabilities(capabilities)
end

require("mason-lspconfig").setup({
  automatic_installation = true,
  handlers = {
    function(server_name)
      require("lspconfig")[server_name].setup({
        capabilities = capabilities,
      })
    end,
  },
})
EOF
endif

" Autocomplete (nvim-cmp)
if isdirectory(expand('~/.local/share/nvim/plugged/nvim-cmp'))
lua << EOF
local cmp = require("cmp")
local luasnip = require("luasnip")
require("luasnip.loaders.from_vscode").lazy_load()

cmp.setup({
  snippet = {
    expand = function(args) luasnip.lsp_expand(args.body) end,
  },
  window = {
    completion = cmp.config.window.bordered(),
    documentation = cmp.config.window.bordered(),
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<C-e>"] = cmp.mapping.abort(),
    ["<CR>"] = cmp.mapping.confirm({ select = false }),
    ["<Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.confirm({ select = true })
      elseif luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()
      else
        fallback()
      end
    end, { "i", "s" }),
    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { "i", "s" }),
    ["<Down>"] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Select }),
    ["<Up>"]   = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Select }),
  }),
  sources = cmp.config.sources({
    { name = "nvim_lsp" },
    { name = "luasnip" },
  }, {
    { name = "buffer" },
    { name = "path" },
  }),
  experimental = { ghost_text = true },
})

cmp.setup.cmdline({ "/", "?" }, {
  mapping = cmp.mapping.preset.cmdline(),
  sources = { { name = "buffer" } },
})

cmp.setup.cmdline(":", {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
})
EOF
endif

" Formatacao
if isdirectory(expand('~/.local/share/nvim/plugged/conform.nvim'))
lua << EOF
require("conform").setup({
  formatters_by_ft = {
    css = { "prettier" },
    html = { "prettier" },
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    json = { "prettier" },
    markdown = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },
    yaml = { "prettier" },
  },
  format_on_save = {
    timeout_ms = 500,
    lsp_fallback = true,
  },
})
EOF
endif

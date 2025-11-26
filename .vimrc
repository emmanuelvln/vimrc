" ~/.vimrc

" set the runtime path to include Vundle and initialize
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()
" alternatively, pass a path where Vundle should install plugins
"call vundle#begin('~/some/path/here')

" let Vundle manage Vundle, required
Plugin 'VundleVim/Vundle.vim'

" https://github.com/tpope/vim-sensible
Plugin 'tpope/vim-sensible'
" https://github.com/vim-airline/vim-airline
Plugin 'vim-airline/vim-airline'
" https://github.com/vim-airline/vim-airline-themes
Plugin 'vim-airline/vim-airline-themes'

Plugin 'neoclide/coc.nvim'

Plugin 'chclouse/tiger-vim' "tiger coloration

au User AirlineAfterInit  :let g:airline_section_z = airline#section#create(['%3p%% %l:%v'])
let g:airline_theme='bubblegum'

" All of your Plugins must be added before the following line
call vundle#end()            " required
filetype plugin indent on    " required
" To ignore plugin indent changes, instead use:
"filetype plugin on

runtime! plugin/sensible.vim

set encoding=utf-8 fileencodings=

syntax enable
colorscheme monokai

" Basics
filetype on " Enable file type detection

" Indentation
set autoindent
set tabstop=2 " Tab size
set shiftwidth=2 " Indent size
set expandtab " Use spaces instead of tabs

set incsearch " Highlight matches while typing search query
" set hlsearch " Highlight previous search matches
set ignorecase " Ignore case when searching
set smartcase " Case sensitive search if the query contains upper case letters
set hlsearch " highlight search results

" Interface
set number " Show line numbers
" set relativenumber " Show line numbers relatively to cursor position
set cc=80 " Highlight column 80
" set nowrap " Disable line wrapping
set wildmenu " Better tab completion while typing commands
set scrolloff=10 " Always keep 10 line visible above or under the cursor

" File
set autoread " Re-read file when it has been changed outside of vim
set autowrite " Automatically write file on some commands (like :make, :next...)

" Miscellaneaous
" set list " Enable listchars
" set listchars=tab:»\ ,trail:·,eol:$ " Indicators for invisible character
set cursorline

autocmd Filetype make setlocal noexpandtab
autocmd Filetype c setlocal noexpandtab

" per .git vim configs
" just `git config vim.settings "expandtab sw=4 sts=4"` in a git repository
" change syntax settings for this repository
let git_settings = system("git config --get vim.settings")
if strlen(git_settings)
	exe "set" git_settings
endif

noremap <Up> <Nop>
noremap <Down> <Nop>
noremap <Left> <Nop>
noremap <Right> <Nop>

" Remove newbie crutches in Command Mode
cnoremap <Down> <Nop>
cnoremap <Left> <Nop>
cnoremap <Right> <Nop>
cnoremap <Up> <Nop>

" Remove newbie crutches in Insert Mode
inoremap <Down> <Nop>
inoremap <Left> <Nop>
inoremap <Right> <Nop>
inoremap <Up> <Nop>

" Remove newbie crutches in Normal Mode
nnoremap <Down> <Nop>
nnoremap <Left> <Nop>
nnoremap <Right> <Nop>
nnoremap <Up> <Nop>

" Remove newbie crutches in Visual Mode
vnoremap <Down> <Nop>
vnoremap <Left> <Nop>
vnoremap <Right> <Nop>
vnoremap <Up> <Nop>

" ===== Autocompletion =====

" Additional things to do by hand (for now)
" - run in shell `cd ~/.vim/bundle/coc.nvim && npm ci`
" - run ":CocInstall coc-clangd" for C/C++ support
" - run ":CocConfig" and add `{"diagnostic.refreshOnInsertMode": true}`
"   for a better working linter


set wildmenu  " vim command autocompletion and suggestions (using tab)

" autocomplete list options
set completeopt=longest,menuone,popuphidden
set completepopup=highlight:Pmenu,border:off

" ----- coc.nvim -----

" always show sign column (warnings/errors), prevents shifting
set signcolumn=yes

" faster time to trigger CursorHold and other coc actions
set updatetime=300

" use tab and enter for completion menu
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm()
                              \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"
function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

" use ctrl+space to force trigger completion (like vscode)
inoremap <silent><expr> <c-@> coc#refresh()

" highlight the symbol and its references when holding cursor
autocmd CursorHold * silent call CocActionAsync('highlight')

" shortcuts

nmap <F2> <Plug>(coc-rename)  " rename current symbol

" format selected code
xmap <F4>  <Plug>(coc-format-selected)
nmap <F4>  <Plug>(coc-format-selected)

" use K to show documentation in preview window
nnoremap <silent> K :call ShowDocumentation()<CR>
function! ShowDocumentation()
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('doHover')
  else
    call feedkeys('K', 'in')
  endif
endfunction

" ===== Airline =====
" show opened buffers in tab line
let g:airline#extensions#tabline#enabled = 1
" use ascii symnols for status bar
let g:airline_symbols_ascii = 1
" map unicode symbols
let g:airline_left_sep = ''
let g:airline_left_sep = ''
let g:airline_right_sep = ''
let g:airline_right_sep = ''
let g:airline_symbols = {}
let g:airline_symbols.colnr = ' | c'
let g:airline_symbols.crypt = '🔒'
let g:airline_symbols.linenr = '☰'
let g:airline_symbols.linenr = ' | '
let g:airline_symbols.maxlinenr = ''
let g:airline_symbols.maxlinenr = '㏑'
let g:airline_symbols.branch = '⎇'
let g:airline_symbols.paste = 'ρ'
let g:airline_symbols.paste = 'Þ'
let g:airline_symbols.paste = '∥'
let g:airline_symbols.spell = 'Ꞩ'
let g:airline_symbols.notexists = 'Ɇ'
let g:airline_symbols.whitespace = 'Ξ'

" ===== Language specific =====
" recognize anything in my .Postponed directory as a news article, and anything
" at all with a .txt extension as being human-language text [this clobbers the
" `help' filetype, but that doesn't seem to prevent help from working
" properly]:
augroup filetype
  autocmd BufNewFile,BufRead */.Postponed/* set filetype=mail
  autocmd BufNewFile,BufRead *.txt set filetype=human
augroup END
autocmd FileType mail set formatoptions+=t textwidth=72  " enable wrapping in mail
autocmd FileType human set formatoptions-=t textwidth=0  " disable wrapping in txt
" for C-like  programming where comments have explicit end
" characters, if starting a new line in the middle of a comment automatically
" insert the comment leader characters:
autocmd FileType c,cpp,java set formatoptions+=ro
" EPITA block comment style
autocmd FileType c,cpp set comments=sl:/*,mb:**,ex:*/"
" two space indentation for some files
autocmd FileType vim,lua,yaml,python set shiftwidth=2 softtabstop=2
" ensure normal tabs in assembly files
" and set to NASM syntax highlighting
autocmd FileType asm set noexpandtab shiftwidth=8 softtabstop=0 syntax=nasm
" 68000k ASM specific options
autocmd FileType asm set syntax=asm68k
autocmd FileType asm map <F6> :!a68k % -o%:r.hex -s -n -rmal<CR>
autocmd FileType asm map <F7> :silent exec "!d68k %:r.hex &"<CR>

autocmd FileType ada setlocal shiftwidth=3 softtabstop=3 tabstop=3 expandtab

" Coc
"autocomplete list options
set completeopt=longest,menuone,popuphidden
set completepopup=highlight:Pmenu,border:off

"always show sign column (warnings/errors), prevents shifting
set signcolumn=yes

"faster time to trigger CursorHold and other coc actions
set updatetime=300

"use tab and enter for completion menu
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm()
                              \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"
function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

"use ctrl+space to force trigger completion (like vscode)
inoremap <silent><expr> <c-@> coc#refresh()

"highlight the symbol and its references when holding cursor
autocmd CursorHold * silent call CocActionAsync('highlight')

"shortcuts

nmap <F2> <Plug>(coc-rename)  " rename current symbol

"format selected code
xmap <F4>  <Plug>(coc-format-selected)
nmap <F4>  <Plug>(coc-format-selected)

"use K to show documentation in preview window
nnoremap <silent> K :call ShowDocumentation()<CR>
function! ShowDocumentation()
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('doHover')
  else
    call feedkeys('K', 'in')
  endif
endfunction

filetype plugin indent on
syntax on

" without background=dark, vim assumes light and picks unreadable contrasts.
set background=dark

" base value, ftplugin overrides it per language (python gets 4, pep8).
set expandtab
set shiftwidth=2
set softtabstop=2
set tabstop=2
set autoindent

set number
set backspace=indent,eol,start

set ignorecase
set smartcase
set incsearch
set hlsearch

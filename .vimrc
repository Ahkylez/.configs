" Isaic Cruse's .vimrc started on Nov 2026

"" Defualt vim values, reccomended from :help defualts
unlet! skip_defaults_vim
source $VIMRUNTIME/defaults.vim

"" Basic customizations

set clipboard=unnamed,unnamedplus
set number
set relativenumber



" Leader
"" prefixes keypress for mapping
let mapleader = ","
let maplocalleader = "\\"

" Mappings

"" Moving Lines up and down. 
nnoremap <leader>- ddp
nnoremap <leader>_ ddkP

"" Quickly open vimrc and update 
nnoremap <leader>ev :vsplit $MYVIMRC<cr>
nnoremap <leader>sv :source $MYVIMRC<cr>

"" Make word uppercase
nnoremap <leader><c-u> viwU<esc>

"" Surround the word with qoutes
nnoremap <leader>" viw<esc>a"<esc>bi"<esc>lel
nnoremap <leader>' viw<esc>a'<esc>bi'<esc>lel

"" Visual mode qoutes
vnoremap <leader>" <esc>`<i"<esc>`>2li"<esc>

"" Quickly go to normal mode
inoremap jk <esc>
inoremap <esc> <nop>
inoremap <Up> <Nop>
inoremap <Down> <Nop>
inoremap <Left> <Nop>
inoremap <Right> <Nop>

"" Copy all
nnoremap <leader>ca maggvGy`a


" Abbreviations
iabbrev @@ isaiccruse28@gmail.com
iabbrev sig Isaic Cruse
iabbrev today@ <C-R>=strftime("%Y-%m-%d")<CR>

"" Autocommands

augroup filetype_md
	autocmd!
	autocmd BufNewFile,BufRead *.md setlocal textwidth=80
	autocmd BufNewFile,BufRead *.md setlocal nonumber 
	autocmd BufNewFile,BufRead *.md setlocal norelativenumber 
	autocmd BufNewFile,BufRead *.md setlocal spell 
augroup END


"" C setup following Timothy Unkerts tutorials on YT
augroup filetype_c
  	autocmd!
  	autocmd Filetype c setlocal tabstop=4 shiftwidth=4 softtabstop=4 autoindent smartindent expandtab 
	autocmd Filetype c nnoremap <buffer> <Leader>cc :setlocal colorcolumn=80<CR> 
	autocmd Filetype c nnoremap <buffer> <Leader>ncc :setlocal colorcolumn=-80<CR> 
augroup END

augroup gitcommit
	autocmd!
	autocmd FileType gitcommit setlocal spell 
augroup END

augroup boilerplate
	autocmd!
	autocmd BufNewFile *.html :0read ~/Documents/Boilerplate/standard.html 
	autocmd BufNewFile *.tex :0read ~/Documents/Boilerplate/standard.tex
augroup END




autocmd FileType python :iabbrev <buffer> iff if:<left>
autocmd FileType plaintex :inoreabbrev <buffer> mk $$<Left>

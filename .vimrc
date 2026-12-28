
set nocompatible

set rtp+=/opt/homebrew/opt/fzf

" Other solutions for mapping keys
" https://stackoverflow.com/questions/6467634/create-a-command-shortcut-for-nerdtree-in-vim-editor

":nmap <F6> :w<CR>:!ruby %<CR>
":nmap ,t :w\|:!ruby %<CR>
:nmap ,t :w\|:!ruby %<CR>
:nmap ,t :w\|:!groovy %<CR>
:nmap ,b :w\|:!bash %<CR>

"This is from a vim.org tip to help break people from the habit of hitting
"escape when unneeded
"nmap <Esc> :execute 'wq! ' . bufname(bufnr('%')) . '.p0wned'<CR>

" vim -b : edit binary using xxd-format!
	augroup Binary
	  au!
	  au BufReadPre  *.mpp let &bin=1
	  au BufReadPost *.mpp if &bin | %!xxd
	  au BufReadPost *.mpp set ft=xxd | endif
	  au BufWritePre *.mpp if &bin | %!xxd -r
	  au BufWritePre *.mpp endif
	  au BufWritePost *.mpp if &bin | %!xxd
	  au BufWritePost *.mpp set nomod | endif
	augroup END
"

"Set encoding
"The console (on Windows) might be cp850 or cp437
"To reload the file with a different encoding use
":e ++enc=cp850
"To see the current encoding use the following
":echo &encoding
set encoding=utf-8

set nowrap
set winwidth=40

au BufRead text set textwidth=70
au BufRead text set nowrap
au BufRead xml set nowrap

set wildmenu
set wildmode=longest,full

"Try to show at least three lines and two columns of context when scolling
set scrolloff=3
set sidescrolloff=2

filetype plugin indent on

" The following is really nice for editing paragraphs, but not for coding
" Automatic formatting of paragraphs
"set formatoptions+=a " :he fo-a

syntax on
set incsearch " hightlight as you type
set showcmd   " show command we are typing
set showmatch " show matching brackets

set backspace=2 " :help 'backspace'
set ai
"set smartindent " :help 'si' --- I kept fighting with the cursor, so I turned this off
set cindent
set tabstop=2
set softtabstop=2
set shiftwidth=2
set expandtab

" Tell vim to remember certain things when we exit
" "  '10  :  marks will be remembered for up to 10 previously edited files
" "  "100 :  will save up to 100 lines for each register
" "  :20  :  up to 20 lines of command-line history will be remembered
" "  %    :  saves and restores the buffer list
" "  n... :  where to save the viminfo files
set viminfo='10,\"100,:20,%,n~/.viminfo


"http://vim.wikia.com/wiki/Restore_cursor_to_file_position_in_previous_editing_session
function! ResCur()
  if line("'\"") <= line("$")
    normal! g`"
    return 1
  endif
endfunction

augroup resCur
  autocmd!
  autocmd BufWinEnter * call ResCur()
augroup END


" statusline format markers:
"   %t File name (tail) of file in the buffer
"   %m Modified flag, text is " [+]"; " [-]" if 'modifiable' is off.
"   %r Readonly flag, text is " [RO]".
"   %y Type of file in the buffer, e.g., " [vim]".
"   %= Separation point between left and right aligned items.
"   %l Line number.
"   %L Number of lines in buffer.
"   %c Column number.
"   %P percentage through buffer
set statusline=%t\ %m%r%y%=(%l/%L,%c)\ (%P)
set laststatus=2 " Show statusline always


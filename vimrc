" Tecla Leader a barra espaciadora
let mapleader = " "

" Que quede más histórico de comandos
set history=1000

" Reducir lag de la tecla escape
set timeoutlen=500
set ttimeoutlen=10

" Mejorar el color de fondo del terminal
let &t_ut=''

" No hacer backup de ficheros
set nobackup
set nowritebackup
set noswapfile

" Indentado
set autoindent
set expandtab
set shiftwidth=4
set softtabstop=4

" Codificación
set encoding=utf-8

" Margen al hacer scroll
set scrolloff=8

" Numeros de linea relativos
set number relativenumber
set nu rnu

" Señalar paréntesis de cierre
set showmatch
set wildmenu
set nohlsearch

"Vim-Plug plugins
call plug#begin()

Plug 'sainnhe/sonokai'
Plug 'vim-airline/vim-airline'
Plug 'vim-fuzzbox/fuzzbox.vim'
Plug 'Valloric/YouCompleteMe', { 'do': './install.py --java-completer' }
Plug 'preservim/nerdtree'
Plug 'tmsvg/pear-tree'
Plug 'preservim/tagbar'
Plug 'kkvh/vim-docker-tools'
"Plug 'chrisbra/csv.vim'
Plug 'ddoyaguez/vim-php-echoify'

call plug#end()

if has('termguicolors')
    set termguicolors
endif

"Colores

let g:sonokai_style='andromeda'
let g:sonokai_better_performance=1

colorscheme sonokai

" Mapeado del FuzzySearch (FuzzBox)
nnoremap <silent> <leader>fb :FuzzyBuffers<CR>
nnoremap <silent> <leader>fc :FuzzyCommands<CR>
nnoremap <silent> <leader>ff :FuzzyFiles<CR>
nnoremap <silent> <leader>fg :FuzzyGrep<CR>
nnoremap <silent> <leader>fh :FuzzyHelp<CR>
nnoremap <silent> <leader>fi :FuzzyInBuffer<CR>
nnoremap <silent> <leader>fm :FuzzyMru<CR>
nnoremap <silent> <leader>fp :FuzzyPrevious<CR>
nnoremap <silent> <leader>fq :FuzzyQuickfix<CR>
nnoremap <silent> <leader>fr :FuzzyMruCwd<CR>

let g:fuzzbox_mappings = 1

" Mapeado de NerdTree
nnoremap <silent> <leader>nt :NERDTree<CR>

" Mostrar la hora en la barra de estado
" set statusline+=%{strftime('%H:%M')}
let g:airline_section_y = '%{strftime("%H:%M")}'

" Recargar el plugin actual
nnoremap <leader>r :source %<CR>

" Mostrar la tagbar
nnoremap <leader>t :TagbarToggle<CR>

" Hacer mas corto el update time
set updatetime=500

" Configuración específica de vim-airline y tagbar
let g:airline_statusline_ontop = 0
let g:airline_skip_empty_sections = 1

" Docker tools
if has('unix') && filereadable('/proc/sys/kernel/osrelease') && (readfile('/proc/sys/kernel/osrelease')[0] =~? 'microsoft\|wsl')
    autocmd VimEnter * let g:dockertools_docker_cmd = 'docker'
else
    autocmd VimEnter * let g:dockertools_docker_cmd = 'podman'
endif

" Forzar actualización de airline
autocmd VimEnter * call airline#load_theme() | call airline#update_statusline()

" Generar numeros aleatorios
nnoremap <leader>u :r!base64 /dev/urandom \| head -c 10<CR>

" Configuracion del portapapeles
" Forzar a Vim a usar el registro + por defecto
set clipboard=unnamedplus

" Solo WSL: Detectar cuando copias algo en Vim y enviarlo automáticamente a Windows
if has('unix') && filereadable('/proc/sys/kernel/osrelease') && (readfile('/proc/sys/kernel/osrelease')[0] =~? 'microsoft\|wsl')
    if executable('win32yank.exe')
        augroup WSLClipboard
            autocmd!
            autocmd TextYankPost * if v:event.regname == '+' || v:event.regname == '' | call system('win32yank.exe -i --crlf', v:event.regcontents) | endif
        augroup END
    endif
endif

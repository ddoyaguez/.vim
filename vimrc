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
Plug 'tpope/vim-fugitive'
Plug 'xuyuanp/nerdtree-git-plugin'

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
nnoremap <silent> <leader>nt :NERDTreeToggle<CR>

" Mostrar la hora en la barra de estado
" set statusline+=%{strftime('%H:%M')}
let g:airline_section_y = '%{strftime("%H:%M")}'

"Cambiar el icono de la rama
let g:airline_symbols = {}
let g:airline_symbols.branch = 'git branch:'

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

" Abrir NerdTree solo cuando abro un directorio
" autocmd StdinReadPre * let s:std_in=1
" autocmd VimEnter * if argc() == 1 && isdirectory(argv()[0]) && !exists('s:std_in') | execute 'NERDTree' argv()[0] | wincmd p | enew | execute 'cd '.argv()[0] | endif
" Desactiva el explorador de archivos nativo (netrw) para evitar conflictos
set laststatus=2
let g:loaded_netrw = 1
let g:loaded_netrwPlugin = 1

" Abre NERDTree a la izquierda cuando ejecutas 'vim .' sin dejar paneles extra ni pausas
let g:NERDTreeHijackNetrw = 1
autocmd StdinReadPre * let s:std_in=1
autocmd VimEnter * if argc() == 1 && isdirectory(argv()[0]) && !exists('s:std_in') | execute 'cd' argv()[0] | silent! enew | execute 'NERDTree' argv()[0] | wincmd p | call feedkeys("\<Esc>") | endif

" Cerrar NerdTree automáticamente si es lo único que queda
autocmd BufEnter * if tabpagenr('$') == 1 && winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif

" Desactiva los pitidos y parpadeos de alerta de Vim
set noerrorbells visualbell t_vb=

" Muestra tus remaps del vimrc en una ventana rápida de solo lectura
" Función para mostrar los remaps en un panel inferior con nombre personalizado
function! MostrarMisAtajos()
  " Si la ventana ya está abierta, cierra o enfócala (opcional: aquí la cerramos si ya existe)
  let l:bufnr = bufnr('Mis_Atajos')
  if l:bufnr != -1 && bufwinnr(l:bufnr) != -1
    execute bufwinnr(l:bufnr) . 'wincmd c'
    return
  endif

  " Lee tu vimrc y filtra solo las líneas de mapeos (ignorando espacios iniciales)
  let l:lineas = readfile(expand('~/.vim/vimrc'))
  let l:remaps = filter(l:lineas, 'v:val =~# "^\\s*\\([nvxsoilc]\\?nore\\)\\?map\\>"')

  " Abre un panel inferior de 10 líneas de alto (igual que Quickfix)
  botright 10new

  " Asigna el nombre libre al búfer (puedes usar espacios escapados si quieres)
  silent file Mis\ Atajos

  " Configura el búfer como temporal, de solo lectura y sin basura visual
  setlocal buftype=nofile bufhidden=wipe noswapfile nobuflisted
  setlocal nonumber norelativenumber nowrap cursorline

  " Inserta los remaps limpios y bloquea la edición
  call setline(1, l:remaps)
  setlocal nomodifiable readonly

  " Mapea 'q' y 'Esc' exclusivamente dentro de esta ventana para cerrarla al instante
  nnoremap <buffer> <silent> q :close<CR>
  nnoremap <buffer> <silent> <Esc> :close<CR>
endfunction

" Atajo para abrir o cerrar el panel de ayuda de remaps
nnoremap <silent> <leader>m :call MostrarMisAtajos()<CR>

" Busca y carga un archivo .local.vim desde el directorio del archivo actual hacia arriba
function! CargarConfigLocal()
  " Ignora búferes especiales (como NERDTree o ventanas flotantes)
  if &buftype !=# ''
    return
  endif

  " Busca el archivo hacia arriba (; indica búsqueda ascendente en Vim)
  let l:archivo_local = findfile('.local.vim', expand('%:p:h') . ';')

  if !empty(l:archivo_local)
    silent! execute 'source ' . fnameescape(l:archivo_local)
  endif
endfunction

" Ejecuta la comprobación al abrir o cambiar entre archivos
autocmd BufEnter * call CargarConfigLocal()

" Alterna entre números relativos híbridos y absolutos con <leader>n
nnoremap <silent> <leader>nr :set number relativenumber!<CR>

" Cambia automáticamente a números absolutos en modo Insertar y relativos en Normal
augroup NumerosAutomaticos
  autocmd!
  autocmd BufEnter,FocusGained,InsertLeave,WinEnter * if &nu && mode() != "i" | set rnu | endif
  autocmd BufLeave,FocusLost,InsertEnter,WinLeave   * if &nu                  | set nornu | endif
augroup END

function! OpenGitStatusPanel()
  " Guardamos ruta del directorio actual
  let l:dir = shellescape(expand('%:p:h'))

  " Abre un panel vertical a la izquierda de 35 columnas
  topleft 25vnew

  " Configura el buffer para que sea temporal y no pida guardar
  setlocal buftype=nofile bufhidden=wipe noswapfile nobuflisted nowrap
  setlocal filetype=gitstatus

  " Ejecuta git status -s dentro de la carpeta del proyecto actual
  let l:cmd = 'git -C ' . shellescape(expand('%:p:h')) . ' status -s'
  silent execute 'read !' . l:cmd

  " Elimina la primera línea en blanco generada por :read
  silent 1delete _

  " Bloquea la edición del texto y asigna 'q' para cerrar el panel
  setlocal nomodifiable
  nnoremap <buffer> <silent> q :close<CR>

  " Mostrar el historial de cambios
  belowright new
  "setlocal buftype=nofile bufhidden=wipe noswapfile nobuflisted nowrap
  setlocal buftype=nofile bufhidden=wipe noswapfile nobuflisted
  setlocal filetype=git

  " Ejecuta git log con gráfico (limitado a 30 commits para no saturar)
  silent execute 'read !git -C ' . l:dir . ' log --graph --oneline --all -n 30'
  silent 1delete _

  setlocal nomodifiable
  nnoremap <buffer> <silent> q :close<CR>
endfunction

" Crea el comando :GitPanel
command! GitPanel call OpenGitStatusPanel()

" Atajo de teclado
nnoremap <silent> <leader>gs :GitPanel<CR>

" Limpiar trailing
nnoremap <silent> <leader>ct :%s/\s\+$//e<CR>

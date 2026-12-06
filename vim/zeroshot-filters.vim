" ZeroShot Vim / Neovim Visual-Mode Filter Mappings
" Source from ~/.vimrc or ~/.config/nvim/init.vim
" Requires `zs` CLI: curl -fsSL https://zeroshot.now/install.sh | ZEROSHOT_CLI_ONLY=1 sh

" Polish selection in place (removes AI slop, restores crisp human cadence)
vnoremap <leader>zp :!zs -l polish<CR>

" Soften harsh feedback / code reviews diplomatically
vnoremap <leader>zd :!zs -l diplomat<CR>

" Cut 40-60% bloat without losing numbers, dates, or commitments
vnoremap <leader>zc :!zs -l concise<CR>

" Turn rough notes into constructive, blame-free PR review comments
vnoremap <leader>zr :!zs -l code-reviewer<CR>

" Translate dense technical or legal jargon into plain English
vnoremap <leader>ze :!zs -l plainenglish<CR>

" $0 100% offline rewrite via local Ollama (llama3.2)
vnoremap <leader>zo :!zs --local --model llama3.2 -l polish<CR>

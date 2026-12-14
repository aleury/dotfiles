function ucm --wraps ucm --description 'ucm with LSP formatting enabled (Neovim formats .u files on save)'
    # --lsp-format is experimental in ucm 2.0.2 and has no environment-variable equivalent.
    # To skip it once, run: command ucm
    command ucm --lsp-format $argv
end

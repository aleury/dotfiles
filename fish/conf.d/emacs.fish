if not contains "$HOME/.config/emacs/bin" $PATH
    set -gx PATH "$HOME/.config/emacs/bin" $PATH
end

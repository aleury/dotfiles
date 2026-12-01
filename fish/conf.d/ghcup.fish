if not contains "$HOME/.ghcup/bin" $PATH
    set -gx PATH "$HOME/.ghcup/bin" $PATH
end

if not contains "$HOME/.cabal/bin" $PATH
    set -gx PATH "$HOME/.cabal/bin" $PATH
end

# Runs before the other conf.d files, so they ca find Homebrew's tools.
# Skipped in Nix dev shells, where it would put Homebrew ahead of Nix.
if not set -q IN_NIX_SHELL
    /opt/homebrew/bin/brew shellenv | source
    fish_add_path --global --move --path "$HOME/.nix-profile/bin"
end

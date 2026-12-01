#!/usr/bin/env fish

set DOTFILES_DIR $PWD

function main
    echo "Dotfiles Setup"
    echo "=============="
    echo ""

    setup_fish
    setup_ghostty
    setup_starship
    install_brew_packages

    echo ""
    echo "✨ All done! Run 'exec fish' to reload."
end

function setup_symlink
    set tool_name $argv[1]
    set source_path $argv[2]
    set target_path $argv[3]

    echo "Setting up $tool_name..."

    # Check existing
    if test -e $target_path
        if test -L $target_path
            set link_target (readlink $target_path)
            if test "$link_target" = "$source_path"
                echo "  ✓ Already linked correctly"
                return 0
            end
        end

        # Backup existing
        set backup_path "$target_path.backup."$(date +%Y%m%d%H%M%S)
        echo "  Backing up to $backup_path"
        mv $target_path $backup_path
    end

    # Create symlink
    ln -s $source_path $target_path
    echo "  ✓ Linked $target_path"
end

function setup_fish
    setup_symlink "Fish shell" "$DOTFILES_DIR/fish" "$HOME/.config/fish"
end

function setup_ghostty
    setup_symlink "Ghostty" "$DOTFILES_DIR/ghostty" "$HOME/.config/ghostty"
end

function setup_starship
    setup_symlink "Starship" "$DOTFILES_DIR/starship.toml" "$HOME/.config/starship.toml"
end

function install_brew_packages
    echo "📦 Installing Homebrew packages..."

    if not type -q brew
        echo "  ❌ Homebrew not found!"
        return 1
    end

    brew bundle --file="$DOTFILES_DIR/Brewfile"
end

main

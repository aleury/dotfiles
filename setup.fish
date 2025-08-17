#!/usr/bin/env fish

set DOTFILES_DIR $PWD

function main
    echo "Dotfiles Setup"
    echo "=============="
    echo ""


    setup_fish
    install_brew_packages

    # Reload Fish to get new PATH
    echo "🔄 Reloading Fish configuration..."
    source $DOTFILES_DIR/fish/config.fish

    configure_tools

    echo ""
    echo "✨ All done! Run 'exec fish' to reload."
end

function setup_fish
    echo "Setting up Fish shell..."

    set fish_config_path $HOME/.config/fish
    set fish_source_path "$DOTFILES_DIR/fish"

    # Check existing
    if test -e $fish_config_path
        if test -L $fish_config_path
            set link_target (readlink $fish_config_path)
            if test "$link_target" = "$fish_source_path"
                echo "  ✓ Already linked correctly"
                return 0
            end
        end

        # Backup existing
        set backup_path "$fish_config_path.backup."$(date +%Y%m%d%H%M%S)
        echo "Backing up to $backup_path"
        mv $fish_config_path $backup_path
    end

    # Create symlink
    # mkdir -p ~/.config/fish
    ln -s $fish_source_path $fish_config_path
    echo "  ✓ Linked $fish_config_path"
end

function install_brew_packages
    echo "📦 Installing Homebrew packages..."

    if not type -q brew
        echo "  ❌ Homebrew not found!"
        return 1
    end

    brew bundle --file="$DOTFILES_DIR/Brewfile"
end

function configure_tools
    echo "🔧 Configuring tools..."

    # mise
    if type -q mise
        echo "  Setting up mise..."
        mise activate fish > $DOTFILES_DIR/fish/conf.d/mise.fish
    end

    # uv
    if type -q uv
        echo "  Setting up uv..."
        uv generate-shell-completion fish > $DOTFILES_DIR/fish/conf.d/uv.fish
    end

    # Add more tool configs here
end

main

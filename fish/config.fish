# ===== Environment Variables =====
set -gx EDITOR "zed"
set -gx ERL_FLAGS "-kernel shell_history enabled"
set -gx LESS "-R"
set -gx CLICOLOR 1

# ===== Path Configuration =====
fish_add_path "$HOME/.local/bin"

if test -d "/usr/local/go"
    set -gx GOPATH "$HOME/go"
    fish_add_path "/usr/local/go/bin"
    fish_add_path "$GOPATH/bin"
end

# ===== Tool Initializations =====
# Claude Code
# fish_add_path "$HOME/.claude/local"

# Google Cloud SDK
if test -f "$HOME/google-cloud-sdk/path.fish.inc"
    source "$HOME/google-cloud-sdk/path.fish.inc"
end
if test -f "$HOME/google-cloud-sdk/completion.fish.inc"
    source "$HOME/google-cloud-sdk/completion.fish.inc"
end

# ===== Functions =====
function mkcd
    mkdir -p $argv[1]; and cd $argv[1]
end

function reload
    source $HOME/.config/fish/config.fish
    echo "Fish config reloaded!"
end

function efish
   echo "editing config.fish"
   nvim $HOME/.config/fish/config.fish
end

function fetch_latest_dump
    set dump_dir "$HOME/code/backups/"
    set dump_src "gs://coherentpath-stg-sql-bak/sql/"

    # Create dump directory if it doesn't exist
    mkdir -p $dump_dir

    set latest_dump (PYTHONWARNINGS="ignore::DeprecationWarning" gcloud storage ls $dump_src | tail -n 1)

    echo "Fetching latest dump: $latest_dump"

     PYTHONWARNINGS="ignore::DeprecationWarning" gcloud storage cp $latest_dump $dump_dir
end

function import_latest_dump
    set dump_dir "$HOME/code/backups"

    # Find latest file
    set latest_dump (ls -t $dump_dir/*.db.gz 2>/dev/null 2>/dev/null | head -1)
    if test -z "$latest_dump"
        echo "Error: No dump files found in $dump_dir"
        return 1
    end

    echo "Found latest dump: $latest_dump"
    echo "Modified: "(date -r "$latest_dump" "+%Y-%m-%d %H:%M:%S")
    echo "Size: "(ls -lh "$latest_dump" | awk '{print $5}')

    # Ask for confirmation
    read -l -P "Import this dump? [y/N] " confirm
    if test "$confirm" != "y" -a "$confirm" != "Y"
        echo "Import cancelled"
        return 0
    end

    # Run the importdb command
    echo "Importing database..."
    ./manage.py importdb "$latest_dump"

    if test $status -eq 0
        echo "✓ Database import completed successfully!"

        echo "Running migrations..."
        ./manage.py migrate
    else
        echo "✗ Database import failed!"
        return 1
    end
end


if status is-interactive
    # Commands to run in interactive sessions can go here
    set -g fish_greeting

    # System commands
    alias cat='bat -pP'
    abbr --add c 'clear'

    # Directory navigation
    abbr --add .. 'cd ..'
    abbr --add ... 'cd ../..'
    abbr --add .... 'cd ../../..'

    # Docker shortcuts
    abbr --add dc 'docker compose'
    abbr --add dcu 'docker compose up -d'
    abbr --add dcd 'docker compose down'

    # Git
    alias glo 'git log --pretty=format:"%Cred%h%Creset \
    -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset" \
    --abbrev-commit'

    abbr --add ga 'git add'
    abbr --add gc 'git commit'
    abbr --add gd 'git diff'
    abbr --add gs 'git status'
    abbr --add gp 'git pull'
    abbr --add gpp 'git push'
    abbr --add gco 'git checkout'
    abbr --add gcm 'git checkout main'

    # Projects
    abbr --add mlth 'cd ~/code/monolith'
    abbr --add mlth2 'cd ~/code/monolith2'
    abbr --add llama 'cd ~/code/llama'
    abbr --add nemo 'cd ~/code/nemo'

    # Prompt
    if type -q starship
        starship init fish | source
    end
end

# Added by git-ai installer on Fri Jul 31 19:03:21 EDT 2026
fish_add_path -g "$HOME/.git-ai/bin"


# Added by Antigravity CLI installer
set -gx PATH "$HOME/.local/bin" $PATH

if status is-interactive
    # Commands to run in interactive sessions can go here
end

# alias c="cat ~/.a | xclip -selection clipboard"
alias c="cat ~/.a | wl-copy"
alias nv="nvim ."

# Yazi wrapper: changes working directory on exit (use `y` to launch)
function y
    set tmp (mktemp -t "yazi-cwd.XXXXXX")
    yazi $argv --cwd-file="$tmp"
    if set cwd (command cat -- "$tmp"); and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
        builtin cd -- "$cwd"
    end
    rm -f -- "$tmp"
end

if type -q starship
    starship init fish | source
end

if type -q zoxide
    zoxide init fish | source
end

# ASDF configuration code
if test -z $ASDF_DATA_DIR
    set _asdf_shims "$HOME/.asdf/shims"
else
    set _asdf_shims "$ASDF_DATA_DIR/shims"
end

# Do not use fish_add_path (added in Fish 3.2) because it
# potentially changes the order of items in PATH
if not contains $_asdf_shims $PATH
    set -gx --prepend PATH $_asdf_shims
end
set --erase _asdf_shims

set -Ux ERG_PATH ~/.local/share/nvim/mason/packages/pylyzer

# Added by Antigravity CLI installer
set -gx PATH "/home/jorge/.local/bin" $PATH

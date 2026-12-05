for function_dir in "$__fish_config_dir/functions/navigation" "$__fish_config_dir/functions/util"
    if not contains -- "$function_dir" $fish_function_path
        set -gp fish_function_path "$function_dir"
    end
end

fish_add_path --path --append "$HOME/.local/bin"

if type -q zoxide
    zoxide init fish | source
end

if status is-interactive
    alias clear='printf "\033c"'
    alias fg="fish_greeting"
    alias quit=exit
    alias q=exit
end

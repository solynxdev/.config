function r --description 'Reload the Lunara Fish palette when available'
    set -l palette $__fish_config_dir/conf.d/99-lunara.fish
    if test -r "$palette"
        source "$palette" $argv
    end
end

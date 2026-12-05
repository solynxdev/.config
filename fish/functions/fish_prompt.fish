function fish_prompt
    set -l last_status $status
    set -l cols (tput cols)
    set -l pwd_text (prompt_pwd)
    set -l git_text ""
    set -l right_text "$last_status :: $CMD_DURATION"ms

    # git branch and dirty status
    if command git rev-parse --is-inside-work-tree >/dev/null 2>&1
        set git_text (command git branch --show-current 2>/dev/null)

        if test (count (command git status --porcelain 2>/dev/null)) -gt 0
            set git_text "$git_text*"
        end
    end

    # left section
    set_color $fish_color_comment
    echo -n "╭─ "

    set_color $fish_color_param
    echo -n "$pwd_text"

    set -l left_text "╭─ $pwd_text"

    if test -n "$git_text"
        set_color $fish_color_cwd
        echo -n " $git_text"
        set left_text "$left_text $git_text"
    end

    # calculate separator
    set -l used (string length --visible "$left_text")
    set -l right_width (string length --visible "$right_text")
    set -l fill (math "max(1, $cols - $used - $right_width - 6)")

    set_color $fish_color_comment
    echo -n " "
    printf '%s' (string repeat -n $fill '─')
    echo -n " "

    # right section
    if test $last_status -ne 0
        set_color $fish_color_error
    else
        set_color $fish_color_cwd
    end

    echo -n "$last_status"

    set_color $fish_color_comment
    echo -n " :: "
    echo -n "$CMD_DURATION"
    echo -n "ms ─╮"
    echo

    # bottom section
    set_color $fish_color_comment
    echo -n "╰─ "

    set_color $fish_color_cwd
    echo -n "❯ "

    set_color normal
end

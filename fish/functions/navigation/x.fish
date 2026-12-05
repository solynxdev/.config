function x --description 'Change directory and list its contents'
    if functions -q z
        z $argv
    else
        cd $argv
    end
    and ls
end

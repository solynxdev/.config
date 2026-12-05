function rls --wraps='ps -eo comm=,rss= | awk \'{rss[$1] += $2} END {for (name in rss) printf "%.2f MiB  %s\\n", rss[name] / 1024, name}\' | sort -rn | head -n 20' --description 'alias rls ps -eo comm=,rss= | awk \'{rss[$1] += $2} END {for (name in rss) printf "%.2f MiB  %s\\n", rss[name] / 1024, name}\' | sort -rn | head -n 20'
    ps -eo comm=,rss= | awk '{rss[$1] += $2} END {for (name in rss) printf "%.2f MiB  %s\n", rss[name] / 1024, name}' | sort -rn | head -n 20 $argv
end

function fish_greeting --description 'Print ASCII art when the shell starts'
    # Paste your ASCII art here. Single quotes keep it as-is,
    # just don't use a single quote inside the art itself.
    set -l art '
    ⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
    ⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⠟⣋⣋⠍⠽⠒⢂⡐⢐⡈⠅⠉⠫⠍⡛⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿
    ⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠋⠁⡔⠿⡜⢋⣩⣠⡁⠆⢜⢙⣫⣦⠪⢒⡃⢄⢔⢝⢿⣿⣿⣿⣿⣿⣿⣿⣿
    ⣿⣿⣿⣿⣿⣿⣿⣿⠋⢠⢠⢞⠂⡐⠐⠿⣟⣿⣿⠒⠀⢙⠳⣠⡔⡢⡀⡺⠐⠄⠀⠹⣿⣿⣿⣿⣿⣿⣿
    ⣿⣿⣿⣿⣿⣿⡏⠐⠰⢷⠦⢀⠊⡺⢻⠆⠜⢖⡡⣖⣿⣮⣳⠸⠟⣚⡋⢘⣍⠗⡀⠠⡙⢿⣿⣿⣿⣿⣿
    ⣿⣿⣿⣿⡿⠟⢀⣽⡁⢗⠈⠌⢅⠌⣼⣫⢲⣝⠸⣯⣿⠏⡀⠐⠛⠈⡹⢠⣦⡺⡤⡌⠑⠘⣿⣿⣿⣿⣿
    ⣿⡿⢛⣥⣶⢃⣼⣶⡟⠐⢣⢲⣿⢮⠧⢪⣧⣜⡮⠘⡿⣷⣧⡈⠐⠘⠅⣾⣿⣎⢧⣣⡭⠄⢺⣝⠹⢿⣿
    ⣟⣴⣿⣿⣿⡼⡺⢫⣴⣷⣯⣴⡹⡗⡃⢪⡽⡾⢑⢆⢿⣷⣯⣿⣄⠙⣠⣿⣿⣿⣿⣣⡃⣓⢸⣿⣿⣦⡻
    ⣿⣿⣿⣿⣿⣿⣶⢸⣿⡿⣏⢙⠓⠲⢩⣞⣶⢨⣎⠴⠵⡾⢾⣿⣿⣷⣶⣜⢿⣿⣿⣿⡇⠊⢸⣿⣿⣿⣿
    ⣿⣿⣿⣿⣿⢨⣽⣿⣿⣾⣿⣝⡠⠤⠨⣿⡻⠗⢅⣀⢀⣼⣾⣾⣟⣿⣿⣿⣿⣿⣿⣿⢵⡧⣸⣿⣿⣿⣿
    ⣿⣿⣿⣿⣿⣏⣿⣿⣿⣿⣿⣛⡷⢧⡓⢽⡊⢙⢜⣽⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⢰⣿⣿⣿⣿⣿
    ⣿⣿⣿⣿⣿⣿⡟⠟⣻⣻⣽⢇⢟⣷⣷⡄⢴⣾⣏⣚⢄⡾⢻⠿⣿⣿⣿⣿⣿⣿⣿⡿⣡⣾⣿⣿⣿⣿⣿
    ⣿⣿⣿⣿⣿⣿⣿⣮⡻⣏⣞⣽⣿⣿⣿⣿⣷⣿⣿⣟⢯⣺⣝⢾⣽⣿⣿⣿⣿⡿⢟⣽⣿⣿⣿⣿⣿⣿⣿
    ⣮⡻⣿⣿⣿⣿⣿⣿⣭⣷⡝⢻⢿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣽⣿⣿⣿⠿⣟⣯⣾⣿⣿⣿⣿⣿⣿⣿⠟⣱
    ⣿⣷⣮⡙⡿⣿⣿⡿⣿⣿⣿⣿⣿⣦⣿⣭⣿⣿⣿⡿⣿⣯⣭⣽⣷⣾⣿⣿⣿⣿⣿⣿⣿⣿⡿⠛⣥⣾⣿
    ⣿⣿⣿⣿⣿⣦⣍⣛⡿⢿⣿⣟⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠿⢟⣫⣵⣾⣿⣿⣿⣿
    ⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣶⣯⣍⣽⣟⣛⢛⣛⣛⣿⡟⢛⣛⣛⣛⣛⣋⣭⣷⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿
    ⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿'

    # Gradient colors from top to bottom (hex RGB or named colors).
    set -l palette 5eead4 60a5fa a78bfa f472b6

    set -l lines (string split \n -- "$art")
    set -l total (count $lines)
    set -l colors (count $palette)
    set -l denom (math "$total - 1")
    test $denom -lt 1
    and set denom 1

    for i in (seq $total)
        set -l idx (math "1 + floor(($i - 1) * ($colors - 1) / $denom)")
        set -l color (set_color $palette[$idx])
        printf '%s%s%s\n' "$color" "$lines[$i]" (set_color normal)
    end

    echo
end

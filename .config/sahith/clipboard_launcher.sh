#!/usr/bin/env bash

# Kill rofi if already running
pkill -x rofi 2>/dev/null

# Get clipboard history
mapfile -t entries < <(cliphist list)

if [ ${#entries[@]} -eq 0 ]; then
    notify-send "Clipboard" "History is empty"
    exit 0
fi

# Build menu safely (ID + preview text)
menu=""
for entry in "${entries[@]}"; do
    id="${entry%% *}"
    preview="${entry#* }"
    preview="${preview:0:80}"   # Limit preview length
    menu+="$id  $preview\n"
done

menu+="CLEAR_HISTORY"

# Show rofi menu
selection=$(printf "%b" "$menu" | rofi -dmenu -i -p "Clipboard")

# Exit if nothing selected
[ -z "$selection" ] && exit 0

# Clear history option
if [[ "$selection" == "CLEAR_HISTORY" ]]; then
    cliphist wipe
    notify-send "Clipboard" "History cleared"
    exit 0
fi

# Extract selected ID
selected_id="${selection%% *}"

# Secondary action menu
action=$(printf "Copy\nDelete\nCancel" | rofi -dmenu -p "Action")

case "$action" in
    Copy)
        cliphist decode "$selected_id" | wl-copy
        notify-send "Clipboard" "Copied to clipboard"
        ;;
    Delete)
        cliphist delete "$selected_id"
        notify-send "Clipboard" "Entry deleted"
        ;;
    *)
        exit 0
        ;;
esac
#!/usr/bin/env bash

pkill -x rofi 2>/dev/null

mapfile -t entries < <(cliphist list)

[ ${#entries[@]} -eq 0 ] && exit 0

menu=""
declare -A id_map

for i in "${!entries[@]}"; do
    real_id="${entries[$i]%% *}"
    preview="${entries[$i]#* }"
    preview="${preview:0:80}"

    index=$((i+1))
    id_map[$index]="$real_id"

    menu+="$index  $preview\n"
done

menu+="0  Clear History"

selection=$(printf "%b" "$menu" | rofi -dmenu -i -p "Clipboard")

[ -z "$selection" ] && exit 0

chosen_index="${selection%% *}"

# Clear history
if [[ "$chosen_index" == "0" ]]; then
    cliphist wipe
    exit 0
fi

real_id="${id_map[$chosen_index]}"

# Secondary menu
action=$(printf "Copy\nDelete\nCancel" | rofi -dmenu -p "Action")

case "$action" in
    Copy)
        cliphist decode "$real_id" | wl-copy
        ;;
    Delete)
        cliphist delete "$real_id"
        ;;
    *)
        exit 0
        ;;
esac

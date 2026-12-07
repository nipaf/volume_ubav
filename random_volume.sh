#!/bin/bash
# macOS: random system volume, continuous status in Terminal.
printf 'Random Volume | 10–80%% | Ctrl+C to stop\n'
trap 'printf "\nStopped.\n"; exit 0' INT TERM
while true; do
    current=$(/usr/bin/osascript -e 'output volume of (get volume settings)') || exit 1
    target=$((10 + RANDOM % 71))
    printf '\n[%s] %s%% -> %s%%\n' "$(date +%H:%M:%S)" "$current" "$target"
    /usr/bin/osascript - "$current" "$target" <<'APPLESCRIPT' &
on run argv
    set initialVolume to (item 1 of argv) as integer
    set nextVolume to (item 2 of argv) as integer
    repeat with stepIndex from 1 to 50
        delay 0.2
        set newVolume to initialVolume + (nextVolume - initialVolume) * (stepIndex / 50)
        set volume output volume (round newVolume)
    end repeat
end run
APPLESCRIPT
    worker=$!
    trap 'kill "$worker" 2>/dev/null; printf "\nStopped.\n"; exit 0' INT TERM
    for ((i=0; i<10; i++)); do
        actual=$(/usr/bin/osascript -e 'output volume of (get volume settings)') || break
        printf '\r\033[KTransition: %s%% -> %s%% | %2ds / 10s' "$actual" "$target" "$i"
        sleep 1
    done
    wait "$worker" || exit 1
    trap 'printf "\nStopped.\n"; exit 0' INT TERM
    for ((i=15; i>0; i--)); do
        actual=$(/usr/bin/osascript -e 'output volume of (get volume settings)') || exit 1
        printf '\r\033[KHolding: %s%% | next transition in %2ds' "$actual" "$i"
        sleep 1
    done
    printf '\r\033[K'
done

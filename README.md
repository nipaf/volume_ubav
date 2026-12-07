# Random Volume

A lightweight Bash script for macOS that automatically varies system output volume to random levels in a continuous cycle.

## Requirements

- macOS
- Terminal
- No external dependencies

## Installation and Usage

Clone the repository and run the script:

```bash
git clone https://github.com/nipaf/volume_ubav.git
cd volume_ubav
chmod +x random_volume.sh
./random_volume.sh
```

Press `Ctrl+C` to stop the script.

## How It Works

- Randomly selects a target volume between 10% and 80%.
- Gradually adjusts the system volume over approximately 10 seconds.
- Maintains the selected volume for 15 seconds.
- Repeats the cycle indefinitely.
- Displays the current volume, target volume, and countdown in Terminal.

The script uses native macOS AppleScript through `osascript`. Stopping the script does not restore the original volume.

## Recommendation

I recommend playing nature sounds, such as gentle rain, ocean waves, or forest ambience, and wearing an eye mask to minimize distractions. Keep the maximum listening volume safe and comfortable.

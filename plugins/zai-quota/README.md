# Z.ai Quota Monitor

Displays your Z.ai GLM Coding Plan 5-hour token usage in the macOS status bar.

## Preview

```
[Z] 22%   ← Green (<50% used)
[Z] 55%   ← Yellow (50-75% used)
[Z] 85%   ← Red (>75% used)
```

## Requirements

- [SketchyBar](https://github.com/FelixKratz/SketchyBar) installed
- `curl` and `jq` (install via `brew install curl jq`)
- Z.ai API key (from your [Z.ai dashboard](https://z.ai))

## Installation

### 1. Copy the plugin script

```bash
# Copy to your SketchyBar plugins directory
cp zai-quota.sh ~/.config/sketchybar/plugins/

# Make it executable
chmod +x ~/.config/sketchybar/plugins/zai-quota.sh
```

### 2. Add to your sketchybarrc

Add these lines to your `~/.config/sketchybar/sketchybarrc`:

```bash
# Z.ai Quota Monitor
sketchybar --add item zai right \
           --set zai icon="Z" \
                   icon.font="SF Pro:Bold:14.0" \
                   icon.color=0xFF00FF00 \
                   label="?" \
                   label.padding_left=5 \
                   script="$PLUGIN_DIR/zai-quota.sh" \
                   update_freq=300
```

### 3. Reload SketchyBar

```bash
sketchybar --reload
```

### 4. Configure your API key

The plugin will show "set key" until you add your API key. Create the config file:

```bash
echo 'API_KEY=your_zai_api_key_here' > ~/.config/zai-quota/config
```

Get your API key from your [Z.ai dashboard](https://z.ai).

## Configuration

### Config File Location

```
~/.config/zai-quota/config
```

### Config Format

```
API_KEY=your_api_key_here
```

### Display Colors

- **Green**: <50% tokens used (plenty remaining)
- **Yellow**: 50-75% tokens used (moderate usage)
- **Red**: >75% tokens used (running low)

### Adjust Update Frequency

Change `update_freq=300` (5 minutes) to your preference:
- `60` = 1 minute (more real-time)
- `300` = 5 minutes (recommended)
- `900` = 15 minutes (conservative)

### Change Position

Replace `right` with `left` or `center` in the `--add item zai` line.

### Customize Icon

Replace `icon="Z"` with any character or Nerd Font icon:
```bash
icon=""  # Nerd Font icon
```

## Troubleshooting

| Status | Meaning | Fix |
|--------|---------|-----|
| `setup` | Config directory created | Add your API key to config file |
| `set key` | No API key found | Add `API_KEY=...` to config |
| `err` | API request failed | Check network connection |
| `n/a` | Could not parse response | Verify API key is valid |

## Files

```
~/.config/sketchybar/plugins/zai-quota.sh   # Plugin script
~/.config/zai-quota/config                   # Your API key
```

## Security Note

Your API key is stored in plain text. Ensure appropriate file permissions:

```bash
chmod 600 ~/.config/zai-quota/config
```

Do not commit this file to version control.

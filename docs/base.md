# SketchyBar Plugin Development

[SketchyBar](https://github.com/FelixKratz/SketchyBar) is a highly customizable macOS status bar replacement.

## Resources

- **Official Website**: https://felixkratz.github.io/SketchyBar/
- **GitHub Repository**: https://github.com/FelixKratz/SketchyBar
- **Configuration Docs**: https://felixkratz.github.io/SketchyBar/config/bar

## Plugin Examples

The [Share your plugins discussion](https://github.com/FelixKratz/SketchyBar/discussions/12) contains community-contributed plugins including:

- **Window Title** - Display current window title (with yabai integration)
- **Battery Status** - Battery level with charging indicator
- **Music Controls** - Track info and controls for Music.app
- **VPN Status** - Show connected VPN name
- **Mic Status** - Microphone mute/unmute toggle
- **Crypto Prices** - Bitcoin/Ethereum price tracking

## Plugin Structure

Plugins are typically shell scripts placed in `~/.config/sketchybar/plugins/` and configured in your `sketchybarrc`.

### Basic Plugin Template

```bash
#!/bin/bash

# Your plugin logic here
VALUE=$(some_command)

sketchybar --set $NAME label="$VALUE"
```

### Registering a Plugin

In your `sketchybarrc`:

```bash
sketchybar --add item myplugin right \
           --set myplugin script="$PLUGIN_DIR/myplugin.sh" \
                         update_freq=5
```

## Key Concepts

- **Items**: UI elements in the bar (icons, labels)
- **Scripts**: Executables that update item properties
- **Events**: Triggers that cause scripts to run (e.g., `front_app_switched`, `volume_change`)
- **Subscriptions**: Link items to events for reactive updates

## Useful Commands

```bash
# Query an item's current state
sketchybar --query item_name

# Set item properties
sketchybar --set item_name label="text" icon.color=0xFFFFFFFF

# Trigger a custom event
sketchybar --trigger my_custom_event

# Animate property changes
sketchybar --animate sin 10 --set item_name label.color.alpha=0
```

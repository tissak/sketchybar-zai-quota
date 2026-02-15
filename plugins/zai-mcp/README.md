# Z.ai MCP Usage Plugin

Displays your Z.ai GLM Coding Plan MCP (Model Context Protocol) usage percentage in SketchyBar.

## What it shows

- **Green**: 0-50% MCP usage (good)
- **Yellow**: 51-75% usage (warning)
- **Red**: 76-100% usage (critical)

The percentage reflects your monthly MCP tool usage limit.

## Installation

### 1. Install the plugin

```bash
# Copy to your SketchyBar plugins directory
cp zai-mcp.sh ~/.config/sketchybar/plugins/
chmod +x ~/.config/sketchybar/plugins/zai-mcp.sh
```

### 2. Configure API Key

This plugin shares the same configuration as the zai-quota plugin:

```bash
# Create config directory
mkdir -p ~/.config/zai-quota

# Add your Z.ai API key
echo 'API_KEY=your_api_key_here' > ~/.config/zai-quota/config
```

To get your API key:
1. Log in to [Z.ai](https://z.ai)
2. Open browser developer tools (F12)
3. Go to Network tab
4. Make any request on the Z.ai dashboard
5. Find the `Authorization: Bearer xxx` header - the `xxx` part is your API key

### 3. Add to SketchyBar config

Add to your `sketchybarrc`:

```bash
PLUGIN_DIR="$HOME/.config/sketchybar/plugins"

sketchybar --add item zai-mcp right \
           --set zai-mcp icon="MCP" icon.color=0xFF00FF00 \
                        label="?" label.color=0xFFFFFFFF \
                        script="$PLUGIN_DIR/zai-mcp.sh" \
                        update_freq=300
```

**Note:** The plugin checks MCP usage on a 5-minute interval (300 seconds). Adjust as needed.

## Status Messages

| Label | Meaning |
|-------|---------|
| `setup` | First run - config directory created |
| `set key` | API key not configured |
| `err` | API request failed |
| `n/a` | Could not parse API response |
| `N%` | Current MCP usage percentage |

## Testing

Run directly to test:

```bash
bash ~/.config/sketchybar/plugins/zai-mcp.sh
```

## Related

- [zai-quota](../zai-quota/) - Token usage monitoring

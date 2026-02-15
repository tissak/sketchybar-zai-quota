# Agent Guidelines for SketchyBar Plugins

This repository contains SketchyBar plugins and documentation for macOS status bar customization.

## Project Overview

- **Purpose**: Develop and maintain SketchyBar plugins
- **Primary Language**: Shell (Bash) for plugins, Markdown for documentation
- **Platform**: macOS only
- **Plugin Directory**: `plugins/`
- **Documentation**: `docs/`

## Build/Run Commands

```bash
sketchybar --reload                    # Reload configuration after changes
brew services restart sketchybar       # Restart SketchyBar completely
bash -x ~/.config/sketchybar/plugins/plugin.sh  # Debug plugin with trace
sketchybar --query item_name           # Query specific item
```

## Testing

No automated test framework. Manual testing:

```bash
bash -x plugins/your_plugin.sh         # Run with debug output
sketchybar --set test_item label="Test"  # Test command directly
```

## Code Style Guidelines

### Shell Scripts (Bash)

**Shebang & Headers:**
```bash
#!/bin/bash
# Description: Brief description
# Dependencies: jq, yabai (if needed)
```

**Naming Conventions:**
- Plugin files: `lowercase_with_underscores.sh`
- Variables: `UPPER_SNAKE_CASE` for constants, `lower_snake_case` for local
- SketchyBar items: `lowercase` (e.g., `battery`, `wifi_status`)

**Formatting:**
- 2-space indentation
- Max line length: 100 characters
- Quote all variable expansions: `"$variable"`
- Use `[[ ]]` for tests, not `[ ]`

**Error Handling:**
```bash
if ! command -v jq &>/dev/null; then
  sketchybar --set "$NAME" label="jq required"
  exit 1
fi
VALUE=$(some_command 2>/dev/null) || VALUE="N/A"
```

**Script Structure:**
```bash
#!/bin/bash
# --- Configuration ---
UPDATE_INTERVAL=5

# --- Helper Functions ---
get_value() { ... }

# --- Main Logic ---
main() {
  local value
  value=$(get_value)
  sketchybar --set "$NAME" label="$value"
}
main "$@"
```

## SketchyBar Plugin Patterns

### Event-Driven Updates

```bash
# In sketchybarrc
sketchybar --add item myplugin right \
           --set myplugin script="$PLUGIN_DIR/myplugin.sh" \
           --subscribe myplugin space_change windows_on_space

# In plugin script
case "$SENDER" in
  "space_change") ;;  # Handle space change
  "forced") ;;        # Initial load or refresh
esac
```

### Interval Updates

```bash
sketchybar --add item myplugin right \
           --set myplugin script="$PLUGIN_DIR/myplugin.sh" update_freq=10
```

### Click Handlers

```bash
sketchybar --add item myplugin right \
           --set myplugin click_script="$PLUGIN_DIR/myplugin_click.sh"
```

### Common Properties

```bash
sketchybar --set "$NAME" icon="icon" icon.color="0xFFFFFFFF" \
  label="text" label.color="0xFFFFFFFF" label.padding_left=5 drawing=on
```

## File Organization

```
sketchybar-zai/
├── AGENTS.md           # This file
├── docs/
│   ├── base.md         # SketchyBar fundamentals
│   └── plugins/        # Plugin-specific docs
├── plugins/            # Plugin scripts
└── config/             # Configuration examples
```

## Dependencies

| Tool | Purpose | Install |
|------|---------|---------|
| `jq` | JSON parsing | `brew install jq` |
| `yabai` | Window manager | `brew install koekeishiya/formulae/yabai` |

## Debugging

1. Debug output: `echo "debug: $VAR" >> /tmp/sketchybar_debug.log`
2. Check Console.app for SketchyBar messages
3. Validate JSON: Pipe output through `jq .`

## Security

- Never hardcode API keys in scripts
- Use environment variables for sensitive data
- Add to `.gitignore`: `.env`, `*_secrets.sh`, `api_keys.conf`

## Commit Guidelines

- Prefix: `feat:`, `fix:`, `docs:`, `refactor:`
- Reference plugin: `feat(battery): add low-power warning`

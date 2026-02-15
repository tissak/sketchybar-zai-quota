# Z.ai Quota Monitor Plugin

A SketchyBar plugin to display Z.ai GLM Coding Plan token usage at a glance.

## Decisions

- **Metric**: 5h window percentage remaining
- **Auth**: API endpoint with Bearer token
- **Click action**: None - glance-only display

## Display

```
[Z] 75%   ← Green (>50% remaining)
[Z] 35%   ← Yellow (25-50% remaining)
[Z] 15%   ← Red (<25% remaining)
```

## API

**Endpoint**: `GET https://api.z.ai/api/monitor/usage/quota/limit`

**Auth**: `Authorization: Bearer YOUR_API_KEY`

**Response**:
```json
{
  "data": {
    "limits": [
      {
        "type": "token_5h",
        "used": 12345678,
        "total": 40000000,
        "percentage": 30.86
      }
    ]
  }
}
```

## File Structure

```
plugins/zai-quota/
├── idea.md           # This file
├── zai-quota.sh      # Main plugin script
└── README.md         # Installation docs
```

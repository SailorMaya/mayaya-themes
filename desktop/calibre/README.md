# Calibre

Calibre 7+ has built-in palette support, so no stylesheet is needed.

**Easiest:** *Preferences → Look & feel → Main interface → Color palette: Dark*, then **Change dark colors** and enter the colours below.

| Role | Colour | Role | Colour |
|---|---|---|---|
| Window | `#1e1e1e` | WindowText | `#eeeeee` |
| Base | `#121212` | AlternateBase | `#1a1a1a` |
| Button | `#2a2a2a` | ButtonText | `#eeeeee` |
| Highlight | `#eec1eb` | HighlightedText | `#121212` |
| Accent | `#eec1eb` | Text | `#eeeeee` |
| Link | `#eec1eb` | LinkVisited | `#d9a6d5` |
| ToolTipBase | `#1e1e1e` | ToolTipText | `#eec1eb` |
| PlaceholderText | `#8a8a8a` | BrightText | `#ffffff` |
| Text / ButtonText disabled | `#7f7f7f` | HighlightedText disabled | `#555555` |

**Or edit the config directly** while Calibre is closed. Merge [`mayaya-palette.json`](mayaya-palette.json) into `~/.config/calibre/gui.json`, and set:

```json
"color_palette": "dark",
"dark_palette_name": "Mayaya"
```

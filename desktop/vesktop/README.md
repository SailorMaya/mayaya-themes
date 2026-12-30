# Vesktop / Vencord (Discord)

Two flavours of [midnight](https://github.com/refact0r/midnight-discord) by refact0r, in the mayaya colours:

| File | Look |
|---|---|
| `midnight-mayaya.theme.css` | panels `#1e1e1e` on a `#121212` background |
| `midnight-mayaya-dark.theme.css` | darker: panels `#121212`, gaps `#0c0c0c` |

Both have pink hover and active states, pink panel borders, pill buttons and search bars, and the Figtree font. The window buttons are hidden, which suits tiling window managers like Hyprland; remove the `.winButtons` rule if you want them.

**Install:** copy the file(s) to `~/.config/vesktop/themes/` (or Vencord's themes folder), then turn them on in *Settings → Themes*. The base midnight CSS is loaded from refact0r's site, so updates to midnight come in automatically.

Discord renames its CSS classes now and then. If a button or search bar loses its pill shape after a Discord update, the class names in the "pill" rules need updating.

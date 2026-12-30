# MayaYa themes

<img src="assets/banner.png" alt="MayaYa themes">

One look across desktop apps and self-hosted web apps, taken from my website [MayaYa.moe](https://mayaya.moe): near-black greys, a soft pink accent, **dark text on pink**, white on hover, and rounded pill-shaped buttons.

<img src="assets/palette.png" width="700" alt="Palette: #121212 background, #1E1E1E cards, #2A2A2A buttons, #EEC1EB accent, #D9A6D5 second accent, #EEEEEE text">

<img src="screenshots/mayaya-moe.png" alt="The MayaYa.moe home page: dark background, pink pill navigation bar">

*[MayaYa.moe](https://mayaya.moe), where the look comes from.*

## Screenshots

**HyDE (Hyprland):** kitty, waybar and a GTK file manager
<img src="screenshots/hyde.png" alt="HyDE desktop with the Mayaya theme: kitty terminal and a file manager with pink folders">

**Unraid**
<img src="screenshots/unraid-dashboard.png" alt="Unraid dashboard with the mayaya theme">

| Home Assistant | Sonarr |
|---|---|
| <img src="screenshots/ha-overview.png" alt="Home Assistant overview dashboard"> | <img src="screenshots/sonarr.png" alt="Sonarr calendar (entries blurred)"> |
| **Audiobookshelf** | **Authelia** |
| <img src="screenshots/abs-app.png" alt="Audiobookshelf"> | <img src="screenshots/authelia.png" alt="Authelia sign-in page"> |
| **Jellyfin** (login page) | |
| <img src="screenshots/jellyfin.png" alt="Jellyfin login page with pink pill buttons"> | |

## What's included

**Desktop**

| App | Folder |
|---|---|
| Vesktop / Vencord (Discord): two flavours of midnight | [`desktop/vesktop`](desktop/vesktop) |
| HyDE (Hyprland): Hyprland, kitty, rofi, waybar, Kvantum, GTK, a wallpaper | [`desktop/hyde`](desktop/hyde) |
| Calibre: built-in colour palette | [`desktop/calibre`](desktop/calibre) |

**Self-hosted**

| App | Folder |
|---|---|
| qBittorrent WebUI (build script for its alternative WebUI) | [`qbittorrent`](qbittorrent) |
| Unraid web GUI, including the login page and dashboard charts | [`server/unraid`](server#unraid) |
| Home Assistant | [`server/home-assistant`](server#home-assistant) |
| Sonarr and Radarr | [`server/sonarr-radarr`](server#sonarr--radarr) |
| Jellyfin (on top of Monochromic) | [`server/jellyfin`](server#jellyfin) |
| FileBrowser Quantum | [`server/filebrowser`](server#filebrowser-quantum) |
| Navidrome, Audiobookshelf, Immich, Authelia, SearXNG (injected by a reverse proxy) | [`server`](server#apps-themed-through-a-reverse-proxy) |

Each folder's README explains how to install that theme. The server themes are all explained in [`server/README.md`](server/README.md).

## The look, in short

- **Backgrounds:** `#121212` for pages, `#1e1e1e` for cards and panels, `#2a2a2a` for buttons and inputs
- **Accent:** `#EEC1EB`. Anything filled with pink gets dark `#121212` text, and turns white on hover.
- **Shapes:** pill buttons, tabs and search boxes, and cards with roughly 12–16 px corners
- **Kept as they are:** warning, error and success colours (orange, red, green), so problems still stand out

## Credits

- Vesktop themes: based on [midnight](https://github.com/refact0r/midnight-discord) by refact0r (MIT), which they load at runtime.
- Jellyfin: builds on [Monochromic](https://github.com/CTalvio/Monochromic) by CTalvio, which it imports.
- Kvantum: recoloured from elkrien's Catppuccin theme ([catppuccin/kvantum](https://github.com/catppuccin/kvantum), MIT).
- GTK: a script recolours your installed Rosé Pine GTK theme; Rosé Pine's files aren't included here.
- qBittorrent: a script builds the themed WebUI from qBittorrent's own source. The resulting WebUI is GPL, like qBittorrent.

Made by [SailorMaya](https://github.com/SailorMaya) together with [Claude](https://claude.com/claude-code) (Anthropic), which wrote much of the code.

## License

[MIT](LICENSE) for everything in this repo. The third-party projects above keep their own licenses.

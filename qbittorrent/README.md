# qBittorrent WebUI

A mayaya-themed qBittorrent WebUI, used through qBittorrent's **alternative WebUI** setting. It's always dark, with pink selected and hovered rows (dark text), pill buttons and inputs, a pink pieces bar, pink icons and a themed login page.

qBittorrent's WebUI code is GPL-licensed, so this folder doesn't contain a modified copy. Instead, `build-webui.sh` builds one from the official source of **your** qBittorrent version:

```sh
./build-webui.sh 5.3.1 ./mayaya-webui      # use your version (Help → About)
```

Then:

1. Copy `mayaya-webui/` somewhere qBittorrent can read it. In Docker, that's a folder inside the container's `/config`.
2. In qBittorrent: *Tools → Options → WebUI → Use alternative WebUI*, and set *Files location* to that folder.

To go back, untick *Use alternative WebUI*.

**After every qBittorrent upgrade, rebuild it** with the new version number. An alternative WebUI from an older version can break the WebUI of a newer qBittorrent.

What the script changes:

- appends `mayaya-style.css` to `private/css/style.css`, and `mayaya-login.css` to `public/css/login.css`
- sets the pieces bar's "have" colour to pink (`piecesbar.js`)
- recolours the blue SVG icons (`#1e90ff`, `#4169e1`, `#6495ed`) to pink. Status icons keep their green, red and orange.

The two CSS files are this project's own (MIT). The WebUI you build is a modified qBittorrent WebUI and falls under qBittorrent's GPL.

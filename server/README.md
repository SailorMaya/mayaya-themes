# Server and web apps

| App | File | How it's applied |
|---|---|---|
| [Unraid](#unraid) | `unraid/` | User Script at array start |
| [Home Assistant](#home-assistant) | `home-assistant/mayaya.yaml` | HA theme |
| [Sonarr / Radarr](#sonarr--radarr) | `sonarr-radarr/90-mayaya-theme` | linuxserver container init script |
| [Jellyfin](#jellyfin) | `jellyfin/mayaya.css` (+ optional `login-sso.css`) | Custom CSS (on top of Monochromic) |
| [FileBrowser Quantum](#filebrowser-quantum) | `filebrowser/mayaya.css` | `customCSS` setting |
| [Navidrome](#apps-themed-through-a-reverse-proxy) | `navidrome/mayaya.css` | reverse proxy |
| [Audiobookshelf](#apps-themed-through-a-reverse-proxy) | `audiobookshelf/mayaya.css` | reverse proxy |
| [Immich](#apps-themed-through-a-reverse-proxy) | `immich/mayaya.css` | reverse proxy |
| [Authelia](#apps-themed-through-a-reverse-proxy) | `authelia/mayaya.css` | reverse proxy |
| [SearXNG](#apps-themed-through-a-reverse-proxy) | `searxng/mayaya.css` | reverse proxy |

They were made for these versions: Unraid 7.4, Home Assistant 2026.12, Sonarr/Radarr v4, Jellyfin 12, FileBrowser Quantum, Navidrome 0.65, Audiobookshelf v3, Immich v4, Authelia 4.39 and SearXNG (late 2026). Web apps change their markup between versions, so some rules may need a nudge after an upgrade.

## Unraid

Themes the whole web GUI: pink accents, pill buttons and tabs, a dark header with a pink → white Unraid wordmark, pink dashboard charts, and a themed login page. Warning colours (orange and red states) are deliberately kept.

1. Copy `mayaya-unraid.css` and `mayaya-login.css` to `/boot/config/mayaya-theme/` on the flash drive.
2. In the **User Scripts** plugin, add a script with the contents of `mayaya-theme.sh`, set it to *At Startup of Array*, and run it once.
3. Hard-refresh the browser.

Unraid's web GUI lives in RAM, so the script applies the theme again at every boot. It's safe to run any time, for example after editing the CSS. To undo it, delete the script and reboot.

## Home Assistant

1. Make sure `configuration.yaml` loads themes:

   ```yaml
   frontend:
     themes: !include_dir_merge_named themes
   ```

2. Copy `mayaya.yaml` into your `themes/` folder, then run the action **Home Assistant Core Integration: Reload themes** (`frontend.reload_themes`).
3. Pick **mayaya** in your profile. To make it the default for everyone, use the action `frontend.set_theme` with `name: mayaya`.

Dark mode gets the full look; light mode keeps Home Assistant's light colours with pink accents. The login page can't be themed.

## Sonarr / Radarr

For the [linuxserver.io](https://www.linuxserver.io/) images: they run scripts from `/custom-cont-init.d` at every container start.

1. Put `90-mayaya-theme` in a folder on the host, for example `appdata/arr-theme/`, and make it executable and owned by root.
2. Map that folder to `/custom-cont-init.d` (read-only is fine) in the Sonarr and/or Radarr container.
3. Restart the container.

The script writes the CSS into the app's UI folder and links it from `index.html`. To change the look, edit the CSS inside the script and restart the container.

## Jellyfin

This builds on the [Monochromic](https://github.com/CTalvio/Monochromic) theme by CTalvio, which it imports. Paste the contents of `jellyfin/mayaya.css` into *Dashboard → Branding → Custom CSS code*, or host the file and `@import` it.

It sets Monochromic's accent to pink, and adds dark text on pink, the site's dark greys, and pink sliders, chapter markers and switches. It also overrides Jellyfin 12's MUI colour variables.

The login page keeps the normal username/password form, with a pink **Sign In** pill and pill inputs.

**Optional: single sign-on only.** If you log in through SSO (for example the Jellyfin SSO plugin, with a button in *Branding → Login disclaimer*), paste `jellyfin/login-sso.css` below `mayaya.css` as well. It hides the password form, the user tiles and the Forgot Password / Change Server buttons, and shows only your SSO button and Quick Connect as matching pink pills.

## FileBrowser Quantum

Add this to FileBrowser's `config.yaml` and restart the container:

```yaml
frontend:
  styling:
    customCSS: /path/inside/container/mayaya.css
    darkBackground: "#121212"
```

## Apps themed through a reverse proxy

Navidrome, Audiobookshelf, Immich, Authelia and SearXNG have no custom-CSS setting, or only an admin-only one. These themes are injected by the reverse proxy instead: nginx adds a `<link>` to each page, and serves the CSS from a folder.

Example for nginx or [SWAG](https://github.com/linuxserver/docker-swag), inside the app's `server { }` block:

```nginx
location / {
    # ... your usual proxy settings ...

    # inject the theme: nginx can only rewrite uncompressed responses
    proxy_set_header Accept-Encoding "";
    sub_filter '</head>' '<link rel="stylesheet" href="/mayaya-theme/navidrome.css?v=1"></head>';
    sub_filter_once on;
}

# serve the CSS files (put the .css files from this repo in that folder)
location ^~ /mayaya-theme/ {
    alias /config/mayaya-theme/;
}
```

Use the right file name for each app, and bump `?v=` after editing a CSS file, so browsers and CDNs fetch the new one.

Notes per app:

- **Navidrome:** apply the injection to `location /` only. Leave `/rest` (the Subsonic API) and `/share` alone. The CSS works on top of any Navidrome theme, but looks best with *Dark*.
- **Audiobookshelf:** recolours all three ABS themes (dark, black, light). An OIDC login button gets the pink pill too.
- **Immich:** dark mode only. The pink scale replaces Immich's blue, and the big flower on the login page is hidden.
- **Authelia:** Authelia's Content Security Policy only allows same-origin stylesheets, so the CSS must be served from the Authelia domain itself, as in the example. An external `@import` won't work. The `/mayaya-theme/` location must not require login.
- **SearXNG:** set `ui: default_theme: simple` and `theme_args: simple_style: dark` in `settings.yml`. The CSS includes an optional round logo for the front page and the results page: put your own image at `/mayaya-theme/logo.png` and remove the comment around those two blocks.

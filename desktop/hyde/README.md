# HyDE (Hyprland)

A theme for [HyDE](https://github.com/HyDE-Project/HyDE)'s theme switcher: Hyprland borders (pink → white gradient), kitty, rofi, waybar and Kvantum in the mayaya colours, plus a GTK theme and a dark wallpaper with a soft pink glow.

## Install

1. Copy the theme into HyDE's themes folder:

   ```sh
   cp -r Mayaya ~/.config/hyde/themes/
   ```

2. Make the GTK theme. It's a recolour of the Rosé Pine GTK theme, so install HyDE's **Rosé Pine** theme first, then run:

   ```sh
   ./make-gtk-theme.sh            # reads ~/.local/share/themes/Rose-Pine, writes ~/.local/share/themes/Mayaya
   ```

3. The theme uses the **Tela-circle-pink** icon theme. Install it, or change `$ICON_THEME` in `Mayaya/hypr.theme`.

4. Build HyDE's thumbnails for it, then pick it in the theme switcher:

   ```sh
   ~/.local/lib/hyde/wallpaper/cache.sh commence -t Mayaya
   ```

Add your own wallpapers to `Mayaya/wallpapers/`; only `mayaya_glow.jpg` is included.

## Credits

- Kvantum theme: recoloured from elkrien's Catppuccin Kvantum theme ([catppuccin/kvantum](https://github.com/catppuccin/kvantum), MIT).
- GTK theme: made by the script from the Rosé Pine GTK theme, which isn't included here.

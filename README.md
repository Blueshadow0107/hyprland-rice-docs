# Hyprland Rice Documentation

> A personalized Hyprland setup based on [JaKooLit's Hyprland-Dots](https://github.com/JaKooLit/Hyprland-Dots)

## Overview

This is a dual-monitor Hyprland configuration featuring a glass-morphism aesthetic with Japanese Kanji workspace numbering, shared across a laptop and external monitor setup.

---

## Hardware Setup

| Component | Details |
|-----------|---------|
| **Laptop Display** | eDP-1 @ 1920x1080@144Hz |
| **External Monitor** | HDMI-A-1 @ 1920x1080@60Hz |
| **Monitor Layout** | Laptop (left) + HDMI (right), positioned side by side |

---

## Core Applications

| Role | Application |
|------|-------------|
| **Terminal** | kitty |
| **File Manager** | nautilus (was thunar - changed for compatibility) |
| **Browser** | Brave (🦁 lion icon in waybar) |
| **Editor** | VS Code: (󰜌 icon in waybar drawer) |
| **Launcher** | rofi (with filebrowser modi) |
| **Lock Screen** | hyprlock |
| **Notifications** | swaync |

---

## Waybar Configuration

### Layout
- **Position**: Top
- **Style**: Crystal Clear Glass (`Crystal Clear Glass.css`)
- **Config**: `[TOP] Default Laptop`

### Left Island
| Module | Description |
|--------|-------------|
| `custom/cava_mviz` | Audio visualizer |
| `custom/playerctl` | Media player info |
| `hyprland/window` | Current window title |

### Center Island
| Module | Description |
|--------|-------------|
| `group/app_drawer` | **App launcher drawer**: Menu → File Manager → Terminal → Brave (🦁) → VS Code: (󰜌) |
| `group/notify` | Notifications + dot update |
| `hyprland/workspaces#rw` | **Kanji workspaces**: 一, 二, 三, 四, 五, 六 |
| `clock` | Time (24H format) |
| `custom/weather` | Weather widget |
| `idle_inhibitor` | Screen idle toggle |
| `custom/hint` | Keybind hints |

### Right Island
| Module | Description |
|--------|-------------|
| `tray` | System tray |
| `custom/openwhispr` | Voice dictation |
| `network#speed` | Network speed indicator |
| `group/laptop` | Backlight + battery |
| `group/mobo_drawer` | CPU, power profile, memory, disk |
| `group/audio` | Volume + microphone |
| `custom/nightlight` | Hyprsunset toggle |
| `group/status` | Power menu, lock, keyboard state |

### Workspace Configuration
```json
"hyprland/workspaces#rw": {
    "all-outputs": true,           // Shared across both monitors
    "persistent-workspaces": {
        "*": [1, 2, 3, 4, 5, 6]   // 6 default workspaces
    },
    "format-icons": {
        "1": "一", "2": "二", "3": "三",
        "4": "四", "5": "五", "6": "六"
    },
    "format": "{icon} {windows}"   // Shows Kanji + window icons
}
```

---

## Window Management

### Layout
- **Default**: Dwindle (auto-splitting tiled layout)
- **Gaps**: 2px inner, 4px outer
- **Rounding**: 10px corner radius
- **Borders**: 2px width, colored by wallust theme

### Opacity & Blur
| Setting | Value |
|---------|-------|
| Active window opacity | 0.95 |
| Inactive window opacity | 0.85 |
| Fullscreen opacity | 1.0 |
| Blur size | 8 |
| Blur passes | 4 |
| Xray | Enabled |

### Shadows
- Enabled with 3px range
- Colors sourced from wallust theme

---

## Animations

### Bezier Curves
| Name | Curve | Use Case |
|------|-------|----------|
| `wind` | 0.05, 0.9, 0.1, 1.05 | General window animations |
| `winIn` | 0.1, 1.1, 0.1, 1.1 | Window open |
| `winOut` | 0.3, -0.3, 0, 1 | Window close |
| `overshot` | 0.05, 0.9, 0.1, 1.05 | Workspaces |
| `smoothOut` | 0.5, 0, 0.99, 0.99 | Fades |

### Animation Config
```
windows: 1, 6, wind, slide
windowsIn: 1, 5, winIn, slide
windowsOut: 1, 3, smoothOut, slide
windowsMove: 1, 5, wind, slide
workspaces: 1, 5, overshot
workspacesIn: 1, 5, winIn, slide
workspacesOut: 1, 5, winOut, slide
```

---

## Keybinds (Essentials)

| Keybind | Action |
|---------|--------|
| `SUPER + Return` | Open terminal (kitty) |
| `SUPER + E` | Open file manager (nautilus) |
| `SUPER + D` | App launcher (rofi) |
| `SUPER + B` | Open default browser |
| `SUPER + S` | Web search (rofi) |
| `SUPER + 1-6` | Switch to workspace 一-六 |
| `SUPER + SHIFT + 1-6` | Move window to workspace 一-六 |
| `SUPER + Arrow keys` | Focus window |
| `SUPER + SHIFT + Arrow keys` | Move window |
| `SUPER + TAB` | Next workspace |
| `SUPER + SHIFT + TAB` | Previous workspace |
| `SUPER + Mouse drag` | Move/resize window |
| `SUPER + SHIFT + F` | Fullscreen |
| `SUPER + SPACE` | Toggle floating |
| `SUPER + H` | Keybind cheat sheet |
| `SUPER + T` | Global theme switcher (wallust) |
| `SUPER ALT + R` | Refresh bar and menus |

---

## Theming

### Color Scheme
- **Engine**: [wallust](https://codeberg.org/explosion-mental/wallust) - dynamic theming from wallpaper
- **Sourced from**: `$HOME/.config/hypr/wallust/wallust-hyprland.conf`
- **Border colors**: Pulled from generated palette ($color12 active, $color10 inactive)

### Waybar Theme
- **Current**: `Crystal Clear Glass.css`
- **Features**: Transparent background, blur support, clean typography

---

## File Structure

```
~/.config/hypr/
├── hyprland.conf              # Main entry point
├── monitors.conf              # Dual monitor setup
├── workspaces.conf            # 6 shared workspaces
├── hyprlock.conf              # Lock screen config
├── hypridle.conf              # Idle management
├── configs/                   # Default configs
│   ├── Keybinds.conf
│   ├── SystemSettings.conf
│   ├── WindowRules.conf
│   └── Startup_Apps.conf
├── UserConfigs/               # User overrides (preserved on updates)
│   ├── 01-UserDefaults.conf   # App defaults (kitty, nautilus)
│   ├── UserDecorations.conf   # Borders, gaps, blur
│   ├── UserAnimations.conf    # Animation curves
│   ├── UserKeybinds.conf      # Custom keybinds
│   └── UserSettings.conf      # Main settings
├── scripts/                   # Helper scripts
└── wallust/                   # Dynamic theming

~/.config/waybar/
├── config -> configs/[TOP] Default Laptop
├── style.css -> style/Crystal Clear Glass.css
├── configs/                   # Layout presets
├── style/                     # Theme CSS files
├── Modules                    # Standard modules
├── ModulesCustom              # Custom modules (browser, file manager, etc)
├── ModulesGroups              # Module groups (app_drawer, etc)
└── ModulesWorkspaces          # Workspace styles (#rw with Kanji)
```

---

## Workspace Philosophy

The workspace setup uses a **shared pool model**:
- 6 workspaces shared across both monitors
- Odd-numbered workspaces tend to live on the laptop
- Even-numbered workspaces tend to live on HDMI
- But any workspace can be moved to either monitor
- Workspaces display on both waybars with Kanji numbers

---

## Wallpapers

| Category | Count | Description |
|----------|-------|-------------|
| **Purple/Space/Cosmic** | ~90 | Nebulas, galaxies, purple gradients, cyberpunk neon |
| **Dark Blue/Ocean** | ~35 | Deep ocean, night beaches, blue abstract, underwater |
| **General Collection** | ~145 | Anime, nature, landscapes, lofi aesthetic |
| **Total** | **270** | All high-res (1920x1080+) |

### Wallpaper Themes
- **Cosmic Nebula** - Purple/blue/pink nebulas, star fields
- **Cyberpunk Neon** - Cityscapes with purple/pink neon glow
- **Synthwave** - Purple gradients, retro sunsets
- **Dark Abstract** - Fluid gradients, smoke, liquid art
- **Space Art** - Astronauts, planets, sci-fi digital art
- **Deep Ocean** - Underwater scenes, night beaches, blue tones
- **Fantasy Magic** - Crystals, portals, mystical energy
- **Lofi Aesthetic** - Cozy rooms, city views with purple tones

### Wallpaper Scripts
- `~/Projects/hyprland-rice-docs/download-purple-wallpapers.sh` - Download purple/space themed
- `~/Projects/hyprland-rice-docs/download-blue-ocean-wallpapers.sh` - Download blue/ocean themed

---

## Recent Modifications

1. **Waybar app drawer**: Added VS Code: icon (󰜌)
2. **Browser icon**: Changed to lion emoji (🦁) for Brave
3. **File manager**: Fixed to use nautilus directly
4. **Workspaces**: Changed to Kanji numbering (一, 二, 三, 四, 五, 六)
5. **Workspace count**: Limited to 6 shared workspaces
6. **Wallpapers**: Expanded to 270 total (added 35 dark blue/ocean themes)

---

## What Else Can I Customize?

Here's a list of potential customizations for your setup:

### 🎨 Visual Customization

| Feature | File to Edit | What You Can Change |
|---------|--------------|---------------------|
| **Window borders** | `UserConfigs/UserDecorations.conf` | Border size (currently 2px), colors, remove entirely |
| **Corner rounding** | `UserConfigs/UserDecorations.conf` | Change from 10px to 0 (sharp) or 20+ (super round) |
| **Gaps** | `UserConfigs/UserDecorations.conf` | Inner/outer gaps between windows |
| **Opacity** | `UserConfigs/UserDecorations.conf` | Make windows more/less transparent |
| **Blur strength** | `UserConfigs/UserDecorations.conf` | More/less blur on transparent windows |
| **Shadows** | `UserConfigs/UserDecorations.conf` | Enable/disable, change shadow size/color |
| **Animations** | `UserConfigs/UserAnimations.conf` | Speed, style (slide/fade), bezier curves |
| **Waybar style** | `style/*.css` files | 50+ themes available! Run `SUPER+CTRL+B` to switch |
| **Waybar position** | `waybar/configs/[TOP] Default Laptop` | Move to bottom, left, right |
| **Waybar modules** | `Modules`, `ModulesCustom` | Add/remove widgets, rearrange layout |
| **Lock screen** | `hyprlock.conf` | Colors, layout, clock style |

### ⌨️ Input & Keybinds

| Feature | File to Edit | Ideas |
|---------|--------------|-------|
| **Custom keybinds** | `UserConfigs/UserKeybinds.conf` | Add app shortcuts, media keys, macros |
| **Mouse gestures** | `configs/SystemSettings.conf` | 3-finger swipe, edge swipes |
| **Touchpad** | `UserConfigs/Laptops.conf` | Sensitivity, natural scroll, tap to click |

### 🖥️ Display & Monitors

| Feature | File to Edit | Ideas |
|---------|--------------|-------|
| **Monitor layout** | `monitors.conf` | Change positions, scaling, refresh rates |
| **Workspace assignment** | `workspaces.conf` | Pin specific apps to workspaces |
| **Night light** | Use `SUPER+N` or config | Adjust warmth, schedule |
| **Resolution/Hz** | `monitors.conf` | Force specific refresh rates |

### 🪟 Window Behavior

| Feature | File to Edit | Ideas |
|---------|--------------|-------|
| **Window rules** | `UserConfigs/WindowRules.conf` | Float certain apps, set transparency per app |
| **Layout mode** | `SUPER+ALT+L` | Switch between Dwindle and Master layout |
| **Auto-start apps** | `UserConfigs/Startup_Apps.conf` | Apps that launch on login |
| **Special workspace** | `SUPER+U` | Scratchpad for quick access windows |

### 🔊 Audio & Media

| Feature | File to Edit | Ideas |
|---------|--------------|-------|
| **Media controls** | Already bound to XF86 keys | Play/pause, next/prev with keyboard |
| **Volume step** | `scripts/Volume.sh` | Change how much volume changes per keypress |
| **Cava visualizer** | `waybar/ModulesCustom` | Customize the audio visualizer in waybar |

### 🔔 Notifications

| Feature | File to Edit | Ideas |
|---------|--------------|-------|
| **Notification style** | `swaync/` config | Change appearance, position |
| **Do Not Disturb** | `SUPER+SHIFT+E` → toggle | Silence notifications |

### 🎭 Rofi Themes

| Feature | How to Access | Options |
|---------|---------------|---------|
| **Change rofi style** | `SUPER+CTRL+R` | 14+ different styles (fullscreen, vertical, minimal, etc.) |
| **Wallpaper selector** | `SUPER+W` | Grid view of all wallpapers |
| **Emoji picker** | `SUPER+.` | Custom emoji selection |

### 🌈 Dynamic Theming

| Feature | Command/Location | What It Does |
|---------|------------------|--------------|
| **Theme switcher** | `SUPER+T` | Switch between light/dark themes |
| **Random wallpaper** | `CTRL+ALT+W` | Changes wallpaper + regenerates colors |
| **Wallust templates** | `~/.config/wallust/templates/` | Customize how colors are applied to apps |

### 🔒 Security & Privacy

| Feature | File | Ideas |
|---------|------|-------|
| **Lock screen** | `hyprlock.conf` | Auto-lock after idle, custom background |
| **Idle management** | `hypridle.conf` | Screen dim, lock, suspend timing |

### 🎮 Gaming

| Feature | Command | Effect |
|---------|---------|--------|
| **Game mode** | `SUPER+SHIFT+G` | Disables animations, reduces latency |
| **Opacity toggle** | `SUPER+CTRL+O` | Makes active window opaque for visibility |

### 🛠️ Advanced

| Feature | File/Tool | Description |
|---------|-----------|-------------|
| **Animation presets** | `animations/*.conf` | Try ML4W fast, HYDE minimal, END-4 styles |
| **Layout switching** | `SUPER+ALT+V` | Master vs Dwindle tiling layouts |
| **Waybar layouts** | `SUPER+ALT+B` | Different bar arrangements (vertical, minimal, etc.) |
| **Monitor profiles** | `Monitor_Profiles/` | Save/load different monitor setups |
| **Video wallpapers** | `UserScripts/WallpaperSelect.sh` | Use mp4/webm as live wallpaper |

### 📝 Quick Customization Ideas

1. **Change to a different waybar theme** → `SUPER+CTRL+B`
2. **Try a different animation style** → `SUPER+SHIFT+A`
3. **Switch tiling layout** → `SUPER+ALT+L`
4. **Change rofi style** → `SUPER+CTRL+R`
5. **Adjust gaps live** → `SUPER+SHIFT+G` then manually edit file
6. **Add a new keybind** → Edit `UserConfigs/UserKeybinds.conf`
7. **Change wallpaper transition** → Edit `UserScripts/WallpaperRandom.sh`

---

## Credits

- **Base config**: [JaKooLit/Hyprland-Dots](https://github.com/JaKooLit/Hyprland-Dots)
- **Window manager**: [Hyprland](https://hyprland.org/)
- **Theming**: [wallust](https://codeberg.org/explosion-mental/wallust)

return {
  hypr_config = {
    general = {
      col = {
        active_border   = { colors = {"rgb(ebdbb2)", "rgb(d65d0e)"}, angle = 30 },
        inactive_border = "rgba(595959aa)",
      },
      no_focus_fallback = true,  -- no wrapping basically

      resize_on_border = true,  -- resize by clicking and dargging
      border_size = 2,
      layout = 'monocle'
    },

    decoration = { rounding = 5, rounding_power = 2 },

    input = {
      kb_options = "lv3:caps_switch_capslock_with_ctrl"  -- Ctrl + CapsLock for CapsLock
    },

    binds = {
      scroll_event_delay = 0  -- ms to wait until passing the next scroll to bind
    },

    dwindle = { force_split = 2, preserve_split = true },

    render = { cm_enabled = true, cm_auto_hdr = 0 },

    misc = { disable_hyprland_logo = true }
  },
  monitor_config = {
    ["DP-1"] = {
      id = 0,
      position = "0x0",
      layout = "monocle",
    },
    ["DP-2"] = {
      id = 1,
      position = "auto-right",
      layout = "dwindle",
    },
  },
  startup_cmds = {
    --- the commented lines should only be enabled if NOT using uwsm ---
    -- "systemctl --user start hyprpolkitagent",

    ---- wallpaper, idling and status bar
    -- "hyprpaper", "hypridle", "waybar",

    -- wifi applet
    "nm-applet --indicator", "blueman-applet",

    -- input stuff
    "wl-paste --type text --watch cliphist store",
    "wl-paste --type image --watch cliphist store",
    "fcitx5 -dr",
  },
  main_mod     = "SUPER",
  alt_mod      = "SUPER + SHIFT",
  alt_mod2     = "SUPER + ALT",
  launcher     = "rofi-launcher.sh",
  powermenu    = "qs -c powermenu",
  terminal     = "uwsm app -- alacritty",
  file_manager = "uwsm app -- thunar",
  browser      = "uwsm app -- brave-origin"
}

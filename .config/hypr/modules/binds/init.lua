local CONFIG = require("config")
local main_mod = CONFIG["main_mod"]
local alt_mod = CONFIG["alt_mod"]


-- shutdown app and hyprland
hl.bind(main_mod .. " + q", hl.dsp.window.close())
hl.bind(main_mod .. " + m", hl.dsp.exec_cmd(CONFIG['powermenu']))


-- apps and stuff
hl.bind(main_mod .. " + RETURN", hl.dsp.exec_cmd(CONFIG["terminal"]))
hl.bind(main_mod .. " + f", hl.dsp.exec_cmd(CONFIG["file_manager"]))
hl.bind(main_mod .. " + l", hl.dsp.exec_cmd(CONFIG["launcher"]))
hl.bind(main_mod .. " + b", hl.dsp.exec_cmd(CONFIG["browser"]))
hl.bind(
  main_mod .. " + y",
  hl.dsp.exec_cmd(CONFIG["browser"] .. " --profile-directory=Music --app=https://music.youtube.com/")
)


-- screenshot
hl.bind(alt_mod  .. " + s", hl.dsp.exec_cmd("grimblast -nf copy area"))
-- view cliphist
hl.bind(main_mod .. " + v", hl.dsp.exec_cmd("rofi-cliphist.sh"))


-- screen brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("adjust-brightness.sh up"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("adjust-brightness.sh down"))


require("modules.binds.audio")  -- audio controls

require("modules.binds.layouts")  -- navigation

require("modules.binds.zoom")  -- zoom with scroll wheel

require("modules.binds.hjkl_mode")


-- misc
-- hl.bind(main_mod .. " + W", hl.dsp.exec_cmd("systemctl --user reload waybar"))
---- hides waybar
hl.bind(main_mod .. " + W", hl.dsp.exec_cmd("systemctl --user kill --signal=SIGUSR1 waybar.service"))
hl.bind(main_mod .. " + D", hl.dsp.exec_cmd("wayscriber --daemon-toggle"))
-- hl.bind(alt_mod .. " + P", hl.dsp.exec_cmd("hyprpicker -a"))

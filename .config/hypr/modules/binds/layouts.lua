local CONFIG = require("config")
local main_mod = CONFIG["main_mod"]

hl.bind(main_mod .. " + SHIFT + v", hl.dsp.window.float({ action = "toggle" }))
hl.bind(main_mod .. " + J", hl.dsp.layout("togglesplit"))

-- Move focus
hl.bind(main_mod .. "+ Tab", hl.dsp.layout("cyclenext"))
hl.bind(main_mod .. "+ SHIFT + Tab", hl.dsp.layout("cycleprev"))
hl.bind(main_mod .. "+ ALT + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(main_mod .. "+ ALT + right", hl.dsp.focus({ direction = "right" }))
hl.bind(main_mod .. "+ ALT + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(main_mod .. "+ ALT + down",  hl.dsp.focus({ direction = "down" }))
hl.bind(main_mod .. "+ ALT + h",     hl.dsp.focus({ direction = "left" }))
hl.bind(main_mod .. "+ ALT + l",     hl.dsp.focus({ direction = "right" }))
hl.bind(main_mod .. "+ ALT + k",     hl.dsp.focus({ direction = "up" }))
hl.bind(main_mod .. "+ ALT + j",     hl.dsp.focus({ direction = "down" }))

-- navigating workspaces
-- indexes workspace relatively
local total_workspaces = 10
local function get_workspace_idx(index)
  local logical_monitor = CONFIG["monitor_config"][hl.get_active_monitor().name]
  return tostring(logical_monitor.id * total_workspaces + index)
end
for i = 1, total_workspaces do
  local key = tostring(i % 10)

  hl.bind(main_mod .. " + " .. key, function()
    hl.dispatch(hl.dsp.focus({ workspace = get_workspace_idx(i) }))
  end)

  hl.bind(main_mod .. " + SHIFT + " .. key, function()
    hl.dispatch(hl.dsp.window.move({ workspace = get_workspace_idx(i) }))
  end)
end


-- Move/resize windows with clik and drag
hl.bind(main_mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(main_mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })


-- special workspaces
hl.bind(main_mod .. " + T",         hl.dsp.workspace.toggle_special("Terminal"))
hl.bind(main_mod .. " + SHIFT + T", hl.dsp.window.move({ workspace = "special:Terminal" }))

hl.bind(main_mod .. " + C",         hl.dsp.workspace.toggle_special("Chats"))
hl.bind(main_mod .. " + SHIFT + C", hl.dsp.window.move({ workspace = "special:Chats" }))

hl.bind(main_mod .. " + O",         hl.dsp.workspace.toggle_special("Overlay"))
hl.bind(main_mod .. " + SHIFT + O", hl.dsp.window.move({ workspace = "special:Overlay" }))

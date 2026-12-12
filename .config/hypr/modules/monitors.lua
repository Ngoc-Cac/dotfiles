local monitor_layouts = require("config")["monitor_config"]

for output, config in pairs(monitor_layouts) do
  hl.monitor({ output = output, position = config.position })
end

hl.monitor({
  output = "desc:LG Electronics LG ULTRAGEAR",
  bitdepth = 10,
  cm = "srgb",
})
hl.monitor({
  output = "desc:HKM U280-Pro",
  mode = "3840x2160@150",
  bitdepth = 10,
  cm = "srgb",
  -- scale = 1,
  scale = 1.25,
})


local wrksp_per_mons = 10
-- assign workspaces relatively to monitors
local function assign_rel_wrksp(monitor)
  local config = monitor_layouts[monitor.name]

  if not config then return end

  for i = 1, wrksp_per_mons do
    hl.workspace_rule({
      workspace = tostring(config.id * wrksp_per_mons + i),
      monitor = monitor.name,
      default = (i == 1),
      layout = config.layout,
    })
  end
end

for _, monitor in ipairs(hl.get_monitors()) do assign_rel_wrksp(monitor) end

-- assign workspaces when monitor is (re-)attached mid-session
hl.on("monitor.added", assign_rel_wrksp)

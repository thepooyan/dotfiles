o.rebind("SUPER + E", "Toggle scratchpad 3", hl.dsp.workspace.toggle_special("scratchpad3"))

local function toggle_scratchpad(monitor_name, scratchpad_name)
    local monitor = hl.get_monitor(monitor_name)
    if not monitor then return end

    local special = monitor.active_special_workspace

    if special ~= nil and special.name == "special:" .. scratchpad_name then
        monitor:set_special_workspace(nil)
    else
        hl.dispatch(hl.dsp.focus({ monitor = monitor_name }))
        monitor:set_special_workspace(scratchpad_name)
        hl.dispatch(hl.dsp.focus({ workspace = "special:" .. scratchpad_name }))
    end
end

hl.unbind("SUPER + S")
hl.bind("SUPER + S", function()
    toggle_scratchpad("HDMI-A-1", "scratchpad2")
end)

hl.unbind("SUPER + A")
hl.bind("SUPER + A", function()
    toggle_scratchpad("eDP-1", "scratchpad1")
end)

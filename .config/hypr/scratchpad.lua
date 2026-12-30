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

o.rebind("SUPER + A", "Toggle scratchpad 1",function() toggle_scratchpad("eDP-1", "scratchpad1") end)
o.rebind("SUPER + SHIFT + A", "Move window to scratchpad 1", hl.dsp.window.move({ workspace = "special:scratchpad1" }))

o.rebind("SUPER + S", "Toggle scratchpad 2", function() toggle_scratchpad("HDMI-A-1", "scratchpad2") end)
o.rebind("SUPER + SHIFT + S", "Move window to scratchpad 2", hl.dsp.window.move({ workspace = "special:scratchpad2" }))

o.rebind("SUPER + E", "Toggle scratchpad 3", hl.dsp.workspace.toggle_special("scratchpad3"))
o.rebind("SUPER + SHIFT + E", "Move window to scratchpad 3", hl.dsp.window.move({ workspace = "special:scratchpad3" }))

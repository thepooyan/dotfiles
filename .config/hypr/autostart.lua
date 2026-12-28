-- Extra autostart processes.
-- o.launch_on_start("my-service")

hl.exec_cmd("sleep 2 && hyprctl dispatch workspace 5 && hyprctl dispatch focusmonitor 1 && hyprctl dispatch workspace 5")

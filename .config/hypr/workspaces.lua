local first_monitor = "eDP-1"
local second_monitor = "HDMI-A-1"

hl.workspace_rule({ workspace = "1", monitor = first_monitor })
hl.workspace_rule({ workspace = "2", monitor = first_monitor })
hl.workspace_rule({ workspace = "3", monitor = first_monitor })
hl.workspace_rule({ workspace = "4", monitor = first_monitor })
hl.workspace_rule({ workspace = "5", monitor = first_monitor })

hl.workspace_rule({ workspace = "6", monitor = second_monitor })
hl.workspace_rule({ workspace = "7", monitor = second_monitor })
hl.workspace_rule({ workspace = "8", monitor = second_monitor })
hl.workspace_rule({ workspace = "9", monitor = second_monitor })
hl.workspace_rule({ workspace = "10", monitor = second_monitor })

hl.workspace_rule({ workspace = "11", monitor = first_monitor })
hl.workspace_rule({ workspace = "12", monitor = first_monitor, default = true })
hl.workspace_rule({ workspace = "13", monitor = first_monitor })

hl.workspace_rule({ workspace = "21", monitor = second_monitor })
hl.workspace_rule({ workspace = "22", monitor = second_monitor, default = true })
hl.workspace_rule({ workspace = "23", monitor = second_monitor })

hl.workspace_rule({ workspace = "31", monitor = second_monitor })
hl.workspace_rule({ workspace = "32", monitor = second_monitor })
hl.workspace_rule({ workspace = "33", monitor = second_monitor })

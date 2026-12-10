-- Laptop panel: native resolution at 120 Hz with a readable scale.
-- Station's Displays tab writes its own managed block below this; keep this line
-- outside that block so the panel never falls back to 60 Hz or scale 1.
hl.monitor({ output = "eDP-1", mode = "2880x1800@120", position = "0x0", scale = 2 })

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- List current monitors and supported resolutions with: hyprctl monitors all

-- local omarchy_gdk_scale = 1
-- local omarchy_monitor_scale = 1
--
-- hl.env("GDK_SCALE", tostring(omarchy_gdk_scale))
-- hl.monitor({ output = "", mode = "preferred", position = "auto", scale = omarchy_monitor_scale })

-- Configure a specific monitor.
-- hl.monitor({ output = "DP-2", mode = "2560x1440@144", position = "0x0", scale = 1 })

-- Portrait/rotated secondary monitor (transform: 1 = 90°, 3 = 270°).
-- hl.monitor({ output = "DP-2", mode = "preferred", position = "auto", scale = 1, transform = 1 })

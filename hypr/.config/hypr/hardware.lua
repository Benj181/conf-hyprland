-- ~/.config/hypr/hardware.lua
-- Everything specific to this machine (europa).
--
-- europa: RTX 5070 Ti (nvidia-open), DP-3 LG UltraGear (2560x1440, 180Hz).
--
-- At home (main branch) DP-3 is an MSI MPG271QX OLED (360Hz) with an ASUS
-- VG27AQM1A on DP-2. Lines marked "OLED:" below are what that setup needs.

hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("GBM_BACKEND", "nvidia-drm")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")

-- OLED: legacy (non-atomic) KMS. With atomic commits the OLED often stays on
-- "no signal" after waking from DPMS (aquamarine #240). Read only at startup.
-- The LG wakes fine with atomic KMS, which gives smoother frame pacing.
-- hl.env("AQ_NO_ATOMIC", "1")

hl.config({
    -- OLED: required with AQ_NO_ATOMIC.
    -- cursor = {
    --     no_hardware_cursors = true,
    -- },
    render = {
        cm_auto_hdr    = 0,
        -- Fullscreen windows tagged content = "game" (windowrules.lua) skip
        -- compositing. OLED: untested together with AQ_NO_ATOMIC; set 0 there
        -- if games flicker or go black.
        direct_scanout = 2,
    },
})

hl.monitor({ output = "DP-3", mode = "2560x1440@180.06", position = "0x0", scale = 1 })

-- OLED:
-- hl.monitor({ output = "DP-3", mode = "2560x1440@360", position = "0x0",     scale = 1 })
-- hl.monitor({ output = "DP-2", mode = "2560x1440@240", position = "-2560x0", scale = 1 })
-- hl.workspace_rule({ workspace = "1",  monitor = "DP-2", default = true })

hl.workspace_rule({ workspace = "2",  monitor = "DP-3", default = true })
hl.workspace_rule({ workspace = "10", monitor = "DP-3" })   -- games, see windowrules.lua

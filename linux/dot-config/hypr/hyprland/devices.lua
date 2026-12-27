hl.monitor({
	output = "desc:TRG ZQ25F240L EJ0R97Q6FVAP9",
	mode = "2560x1440@240",
	position = "auto",
    scale = "1.25",
    vrr = 2,
    bitdepth = 10,
    cm = "dcip3",
    supports_wide_color = true
})
hl.monitor({
	output = "desc:XMD Mi TV 0x00000001",
	mode = "3840x2160@60",
	position = "auto",
	mirror = "desc:TRG ZQ25F240L EJ0R97Q6FVAP9",
})
hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		accel_profile = "flat",
		follow_mouse = 1,

		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = true,
		},
	},
    render = {
        direct_scanout = 1
    }
})
hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

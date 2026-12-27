-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("easeOutQuart", { type = "bezier", points = { { 0.25, 1 }, { 0.5, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })

-- Default springs
hl.curve("smoothSpring", { type = "spring", mass = 1,   stiffness = 80,  dampening = 20 })
-- Snappier spring for window repositioning (consume/expel): responds immediately, no oscillation
hl.curve("snapSpring",   { type = "spring", mass = 0.7, stiffness = 160, dampening = 22 })

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 4.5, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 5.0, spring = "smoothSpring" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 4.5, spring = "snapSpring"  })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.5, spring = "smoothSpring", style = "popin 94%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3.0, spring = "smoothSpring", style = "popin 90%" })

hl.animation({ leaf = "fade", enabled = true, speed = 3.5, bezier = "almostLinear" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 2.5, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 2.0, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 2.5, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 2.0, bezier = "almostLinear" })

hl.animation({ leaf = "layers", enabled = true, speed = 4.0, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 2.5, bezier = "easeOutQuart", style = "fade" })

hl.animation({ leaf = "workspaces", enabled = true, speed = 3.5, bezier = "easeInOutCubic", style = "slidefade 15%" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 3.2, bezier = "easeOutQuint", style = "slidefade 15%" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 2.8, bezier = "easeOutQuart", style = "slidefade 15%" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 6.0, bezier = "easeOutQuint" })

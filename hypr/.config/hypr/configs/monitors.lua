---@module 'hl'

-- Fallback rules (preferred / highrr / highres) for any unspecified monitor
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.monitor({ output = "", mode = "highrr", position = "auto", scale = 1 })
hl.monitor({ output = "", mode = "highres", position = "auto", scale = 1 })

-- KTC H34S18S ultrawide (native res, custom scale)
hl.monitor({
	output = "DP-2",
	mode = "3440x1440@165",
	position = "0x0",
	scale = 1.67,
})

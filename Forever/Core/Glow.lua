local addonName, TT = ...

local function GetLCG()
	return LibStub and LibStub("LibCustomGlow-1.0", true)
end

local glowHandlers = {
	none = {
		show = function(frame, LCG) end,
		hide = function(frame, LCG) end,
	},
	button = {
		show = function(frame, LCG)
			local s = TTDB.glowSettings.button
			LCG.ButtonGlow_Start(frame, { s.r, s.g, s.b, 1 }, s.frequency)
		end,
		hide = function(frame, LCG)
			LCG.ButtonGlow_Stop(frame)
		end,
	},
	pixel = {
		show = function(frame, LCG)
			local s = TTDB.glowSettings.pixel
			LCG.PixelGlow_Start(frame, { s.r, s.g, s.b, 1 }, s.lines, s.frequency, nil, s.thickness)
		end,
		hide = function(frame, LCG)
			LCG.PixelGlow_Stop(frame)
		end,
	},
	autocast = {
		show = function(frame, LCG)
			local s = TTDB.glowSettings.autocast
			LCG.AutoCastGlow_Start(frame, { s.r, s.g, s.b, 1 }, s.particles, s.frequency)
		end,
		hide = function(frame, LCG)
			LCG.AutoCastGlow_Stop(frame)
		end,
	},
}

function TT.showReadyGlow(frame)
	local LCG = GetLCG()
	if not LCG then
		return
	end
	local handler = glowHandlers[TTDB.glowType] or glowHandlers.none
	handler.show(frame, LCG)
end

function TT.hideReadyGlow(frame)
	local LCG = GetLCG()
	if not LCG then
		return
	end
	local handler = glowHandlers[TTDB.glowType] or glowHandlers.none
	handler.hide(frame, LCG)
end

local function cancelGlowTimer(frame)
	if frame._ttGlowTimer then
		frame._ttGlowTimer:Cancel()
		frame._ttGlowTimer = nil
	end
end

function TT.stopReadyGlow(frame)
	cancelGlowTimer(frame)
	frame._ttReadyGlow = false
	TT.hideReadyGlow(frame)
end

function TT.startReadyGlow(frame, duration)
	if duration and frame._ttReadyGlow and not frame._ttGlowTimer then
		return
	end
	cancelGlowTimer(frame)
	frame._ttReadyGlow = true
	TT.showReadyGlow(frame)
	if duration then
		frame._ttGlowTimer = C_Timer.NewTimer(duration, function()
			TT.stopReadyGlow(frame)
		end)
	end
end

function TT.RefreshActiveGlows()
	for _, frame in ipairs({ TT.trinket1, TT.trinket2 }) do
		if frame._ttReadyGlow then
			TT.hideReadyGlow(frame)
			TT.showReadyGlow(frame)
		end
	end
end

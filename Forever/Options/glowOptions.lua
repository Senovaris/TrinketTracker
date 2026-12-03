local addonName, TT = ...
local glowPopup
local popupSliders = {}
local glowActive = false
local popupTitle

local function buildGlowPopup()
	for _, settings in ipairs(popupSliders) do
		settings:Hide()
		settings:SetParent(nil)
	end
	popupSliders = {}
	local type = TTDB.glowType
	local settings = TTDB.glowSettings[type]
	if not settings or type == "none" then
		if glowPopup then
			glowPopup:Hide()
		end
		return
	end
	popupTitle:SetText(type:sub(1, 1):upper() .. type:sub(2) .. " Glow Settings")
	local y = -30
	local function AddSlider(label, key, min, max, isFloat)
		local popupSlider = AursUI.CreateSlider(glowPopup, label, 15, y, min, max, function()
			return isFloat and math.floor(settings[key] * 100) or settings[key]
		end, function(val)
			settings[key] = isFloat and val / 100 or val
			if glowActive then
				for _, frame in ipairs({ TT.trinket1, TT.trinket2 }) do
					if frame:IsShown() then
						TT.hideReadyGlow(frame)
						TT.showReadyGlow(frame)
					end
				end
			end
		end)
		popupSlider:SetWidth(300)
		table.insert(popupSliders, popupSlider)
		y = y - 60
	end

	local colorSwatch = AursUI.CreateColorSwatch(glowPopup, 15, y, function()
		return settings.r, settings.g, settings.b
	end, function(r, g, b)
		settings.r, settings.g, settings.b = r, g, b
		if glowActive then
			for _, frame in ipairs({ TT.trinket1, TT.trinket2 }) do
				if frame:IsShown() then
					TT.hideReadyGlow(frame)
					TT.showReadyGlow(frame)
				end
			end
		end
	end)

	local colorLabel = glowPopup:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	colorLabel:SetPoint("LEFT", colorSwatch, "RIGHT", 8, 0)
	colorLabel:SetText("Color")
	colorLabel:SetTextColor(0.9, 0.9, 0.9, 1)
	table.insert(popupSliders, colorSwatch)
	table.insert(popupSliders, colorLabel)
	y = y - 55
	if type == "button" then
		AddSlider("Frequency", "frequency", 1, 100, true)
	elseif type == "pixel" then
		AddSlider("Lines", "lines", 1, 16, false)
		AddSlider("Thickness", "thickness", 1, 12, false)
		AddSlider("Frequency", "frequency", 1, 100, true)
	elseif type == "autocast" then
		AddSlider("Particles", "particles", 1, 40, false)
		AddSlider("Frequency", "frequency", 1, 100, true)
	end
	glowPopup:SetHeight(math.abs(y) + 20)
end

function TT.applyTestGlow()
	if not glowActive then
		return
	end
	for _, frame in ipairs({ TT.trinket1, TT.trinket2 }) do
		if frame:IsShown() then
			TT.startReadyGlow(frame)
		end
	end
end

local function stopTestGlow()
	if not glowActive then
		return
	end
	glowActive = false
	for _, frame in ipairs({ TT.trinket1, TT.trinket2 }) do
		TT.stopReadyGlow(frame)
	end
	glowPopup:Hide()
end

function TT.onGlowChanged()
	TT.RefreshActiveGlows()
	if glowActive then
		glowPopup:Show()
		buildGlowPopup()
	end
end

-- initialization function
function TT.InitGlowOptions(panel, layoutEngine, glowDropDown)
	-- Create popup frame
	glowPopup = CreateFrame("Frame", nil, panel, "BackdropTemplate")
	glowPopup:SetSize(335, 260)
	glowPopup:SetPoint("LEFT", panel, "RIGHT", 8, 0)
	glowPopup:SetBackdrop({
		bgFile = "Interface\\Buttons\\WHITE8x8",
		edgeFile = "Interface\\Buttons\\WHITE8x8",
		edgeSize = 2,
	})
	glowPopup:SetBackdropColor(0.05, 0.05, 0.05, 0.95)
	glowPopup:SetBackdropBorderColor(1, 0.4, 0, 0.6)
	glowPopup:SetFrameLevel(panel:GetFrameLevel() + 20)
	glowPopup:Hide()
	popupTitle = glowPopup:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	popupTitle:SetPoint("TOP", 0, -10)
	popupTitle:SetTextColor(1, 0.4, 0, 1)
	glowPopup:SetScript("OnShow", function()
		buildGlowPopup()
	end)
	local testGlowButtonRow = layoutEngine:Row({
		{
			type = "button",
			label = "Test Glow",
			width = 160,
			onClick = function()
				glowActive = not glowActive
				for _, frame in ipairs({ TT.trinket1, TT.trinket2 }) do
					if frame:IsShown() then
						if glowActive then
							TT.showReadyGlow(frame)
							frame._ttReadyGlow = true
						else
							TT.hideReadyGlow(frame)
							frame._ttReadyGlow = false
						end
					end
				end
				if glowActive then
					buildGlowPopup()
					glowPopup:Show()
				else
					glowPopup:Hide()
				end
			end,
		},
	})
	panel:HookScript("OnHide", stopTestGlow)
	testGlowButtonRow:ClearAllPoints()
	testGlowButtonRow:SetPoint("TOPLEFT", glowDropDown, "BOTTOMLEFT", 0, -8)
end

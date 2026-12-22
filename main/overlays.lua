local function HideAnim(self)
	self:GetAnimState():SetMultColour(0, 0, 0, 0)
end

local function HideBackground(self)
	self.bg:Hide()
end

local OVERLAYS = {
	rose_glasses_overlay = { widget = "widgets/roseglassesover", hide = HideAnim },
	goggles_overlay = { widget = "widgets/gogglesover", hide = HideBackground },
	scrap_monocle_overlay = { widget = "widgets/scrapmonocleover", hide = HideAnim },
	inspectacles_overlay = { widget = "widgets/inspectaclesover", hide = HideAnim },
	gardeneer_overlay = { widget = "widgets/nutrientsover", hide = HideBackground },
}

for option, overlay in pairs(OVERLAYS) do
	if GetModConfigData(option) == "remove" then
		AddClassPostConstruct(overlay.widget, overlay.hide)
	end
end

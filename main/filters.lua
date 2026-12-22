local function ColourCube(name)
	return "images/colour_cubes/" .. name .. ".tex"
end

local NO_FILTER = ColourCube("identity_colourcube")
local MOGGLES_DAY = ColourCube("mole_vision_off_cc")

local NO_FILTER_COLOURCUBES = {
	day = NO_FILTER,
	dusk = NO_FILTER,
	night = NO_FILTER,
	full_moon = NO_FILTER,
}
local REMINDER_COLOURCUBES = {
	day = MOGGLES_DAY,
	dusk = NO_FILTER,
	night = NO_FILTER,
	full_moon = MOGGLES_DAY,
}

local FILTER_COLOURCUBES = {
	none = NO_FILTER_COLOURCUBES,
	remind = REMINDER_COLOURCUBES,
}

local GLOBAL_FILTER = GetModConfigData("global_filter")
local MOGGLES_FILTER = GetModConfigData("moggles_filter")
local GHOST_FILTER = GetModConfigData("ghost_filter")

local CUSTOM_FILTERS = {
	[ColourCube("ghost_cc")] = GHOST_FILTER,
	[ColourCube("nightvision_fruit_cc")] = GetModConfigData("nightberry_filter"),
	[ColourCube("beaver_vision_cc")] = GetModConfigData("woodie_filter"),
}

local function GetFilter(self)
	if self.ghostvision then
		return GHOST_FILTER
	elseif self.overridecctable then
		return CUSTOM_FILTERS[self.overridecctable.night] or "keep"
	elseif self:HasNightVision() and not self.nonightvisioncc then
		return MOGGLES_FILTER
	end
	return "global"
end

AddComponentPostInit("playervision", function(self)
	local UpdateCCTable = self.UpdateCCTable
	function self:UpdateCCTable()
		local filter = GetFilter(self)
		if filter == "keep" then
			return UpdateCCTable(self)
		elseif filter == "global" then
			filter = GLOBAL_FILTER
		end

		local ghostvision, overridecctable, blendcctable, nonightvisioncc = self.ghostvision, self.overridecctable, self.blendcctable, self.nonightvisioncc
		self.ghostvision = false
		self.overridecctable = FILTER_COLOURCUBES[filter]
		self.blendcctable = nil
		self.nonightvisioncc = true
		UpdateCCTable(self)
		self.ghostvision, self.overridecctable, self.blendcctable, self.nonightvisioncc = ghostvision, overridecctable, blendcctable, nonightvisioncc
	end

	self:UpdateCCTable()
end)

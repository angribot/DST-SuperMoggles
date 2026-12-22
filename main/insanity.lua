if GetModConfigData("insanity_effects") == "remove" then
	-- Vanilla components/colourcube.lua:self:OnUpdate (768736): the fisheye intensity it sets is at most FISHEYE_INTENSITY_MAX, a local
	local FISHEYE_INTENSITY_MAX = 0.01

	AddComponentPostInit("colourcube", function(self)
		local PostProcessor__index = getmetatable(PostProcessor).__index
		local fisheye = 0

		local SetColourCubeLerp = PostProcessor__index.SetColourCubeLerp
		function PostProcessor__index:SetColourCubeLerp(index, lerp)
			SetColourCubeLerp(self, index, index == 0 and lerp or 0)
		end

		local SetOverlayBlend = PostProcessor__index.SetOverlayBlend
		function PostProcessor__index:SetOverlayBlend()
			SetOverlayBlend(self, 0)
		end

		local SetLunacyEnabled = PostProcessor__index.SetLunacyEnabled
		function PostProcessor__index:SetLunacyEnabled()
			SetLunacyEnabled(self, false)
		end

		local SetDistortionFishEyeIntensity = PostProcessor__index.SetDistortionFishEyeIntensity
		function PostProcessor__index:SetDistortionFishEyeIntensity(intensity)
			fisheye = -intensity / FISHEYE_INTENSITY_MAX
			SetDistortionFishEyeIntensity(self, intensity)
		end

		local SetDistortionFactor = PostProcessor__index.SetDistortionFactor
		function PostProcessor__index:SetDistortionFactor()
			SetDistortionFactor(self, 1 - fisheye)
		end

		local SetDistortionEffectTime = PostProcessor__index.SetDistortionEffectTime
		function PostProcessor__index:SetDistortionEffectTime()
			SetDistortionEffectTime(self, 0)
		end
	end)
end

if GetModConfigData("insanity_border") == "remove" then
	local PlayerHud = require("screens/playerhud")
	function PlayerHud:GoInsane()
		self:GoSane()
	end
end

local muted = {}
if GetModConfigData("insanity_sound") == "remove" then
	muted["dontstarve/sanity/sanity"] = true
	muted["dontstarve/sanity/gonecrazy_stinger"] = true
end
if GetModConfigData("enlightenment_sound") == "remove" then
	muted["turnoftides/sanity/lunacy_LP"] = true
	muted["dontstarve/sanity/lunacy_stinger"] = true
end

if next(muted) then
	local PlaySound = SoundEmitter.PlaySound
	function SoundEmitter:PlaySound(name, ...)
		if not muted[name] then
			return PlaySound(self, name, ...)
		end
	end
end

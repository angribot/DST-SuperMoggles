GLOBAL.setmetatable(env, {
	__index = function(t, k)
		return GLOBAL.rawget(GLOBAL, k)
	end,
})

if GetModConfigData("settings_version") == "new" then
	modimport("main/filters")
	modimport("main/insanity")
	modimport("main/overlays")
else
	modimport("main/legacy")
	modimport("main/migration")
end

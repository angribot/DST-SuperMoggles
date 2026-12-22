if Settings.last_asset_set ~= "FRONTEND" then
	return
end

local PopupDialogScreen = require("screens/redux/popupdialog")

local locale = LOC.GetLocaleCode()

local function zheng(zh, en)
	return (locale == "zh" or locale == "zht") and zh or en
end

local function RemoveOrKeep(remove)
	return remove and "remove" or "keep"
end

local function GlobalOrKeep(remove)
	return remove and "global" or "keep"
end

local MOGGLES_FILTERS = {
	[true] = "none",
	keep_on_day = "remind",
	[false] = "keep",
}

local function GetNewSettings()
	return {
		settings_version = "new",
		global_filter = GetModConfigData("autumn_cc_only") and "none" or "season",
		moggles_filter = MOGGLES_FILTERS[GetModConfigData("molehat_vision")],
		ghost_filter = GlobalOrKeep(GetModConfigData("ghost_vision")),
		nightberry_filter = GlobalOrKeep(GetModConfigData("ancientfruit_vision")),
		insanity_border = RemoveOrKeep(not GetModConfigData("keep_hud_ui")),
		insanity_sound = RemoveOrKeep(GetModConfigData("insane_noise")),
		enlightenment_sound = RemoveOrKeep(GetModConfigData("lunacy_noise")),
		rose_glasses_overlay = RemoveOrKeep(GetModConfigData("rose_vision")),
	}
end

local function Close()
	TheFrontEnd:PopScreen()
end

local function ShowPopup(text, buttons)
	local popup = PopupDialogScreen(modinfo.name, text, buttons)
	local OnDestroy = popup.OnDestroy
	function popup:OnDestroy()
		SetAutopaused(false)
		OnDestroy(self)
	end
	SetAutopaused(true)
	TheFrontEnd:PushScreen(popup)
end

local function ShowDone()
	ShowPopup(zheng("迁移完成，下次进入世界时生效。", "Done. Takes effect the next time you enter a world."), {
		{ text = zheng("好的", "OK"), cb = Close },
	})
end

local function Migrate()
	local settings = GetNewSettings()
	local client_config = not TheNet:GetIsServer()
	local options = KnownModIndex:LoadModConfigurationOptions(modname, client_config)
	for _, option in ipairs(options) do
		if settings[option.name] ~= nil then
			option.saved = settings[option.name]
		end
	end
	Close()
	KnownModIndex:SaveConfigurationOptions(ShowDone, modname, options, client_config)
end

local PROMPT_DELAY = 3
local RETRY_DELAY = 1

local function ShowPrompt(inst)
	if ThePlayer == nil or ThePlayer.HUD == nil or ThePlayer.HUD:HasInputFocus() then
		inst:DoTaskInTime(RETRY_DELAY, ShowPrompt)
		return
	end
	ShowPopup(zheng("旧设置将在 6.0 移除，是否迁移到新设置？", "The old settings will be removed in 6.0. Migrate to the new settings?"), {
		{ text = zheng("立即迁移", "Migrate"), cb = Migrate },
		{ text = zheng("以后再说", "Later"), cb = Close },
	})
end

AddPrefabPostInit("world", function(inst)
	local function OnPlayerActivated()
		inst:RemoveEventCallback("playeractivated", OnPlayerActivated)
		inst:DoTaskInTime(PROMPT_DELAY, ShowPrompt)
	end
	inst:ListenForEvent("playeractivated", OnPlayerActivated)
end)

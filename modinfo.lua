local function zheng(zh, en)
	local LOC = {
		zh = zh,
		zht = zh,
	}
	return LOC[locale] or en
end

version = "5.99.0"
author = zheng("秋一，秃妮", "Civi, Tony")
name = zheng("超级鼹鼠帽滤镜", "Super Moggles")
changelog = zheng(
	[[
- 新增【设置版本】，旧设置将在 6.0 移除
- 从主菜单进入世界时可以一键迁移旧设置
- 新设置【全局滤镜】可选当前季节或无滤镜
- 【季节滤镜全局为秋季】迁移后改为无滤镜，画面稍暗
- 新设置【鼹鼠帽滤镜】支持跟随全局滤镜
- 新设置【灵魂视觉滤镜】包括夜影万金油
- 新设置【夜莓滤镜】移除滤镜、覆盖层和循环音效
- 新设置【伍迪变身滤镜】
- 新设置【低理智与启蒙画面】可以保留原版效果
- 新设置【启蒙声音】包括进入启蒙时的提示音
- 新设置支持移除护目镜、视界扩展器、检查专用镜和高级耕作先驱帽的覆盖层
]],
	[[
- New setting: Settings Version; the old settings will be removed in 6.0
- Migrate the old settings in one click when entering a world from the main menu
- New setting: Global Filter, either the current season's or none
- Autumn CC Only migrates to no filter, which looks slightly darker
- New setting: Moggles Filter can follow the Global Filter
- New setting: Ghost Vision Filter includes Nightshade Nostrum
- New setting: Nightberry Filter removes the filter, overlay, and looping sound
- New setting: Woodie's Wereform Filter
- New setting: Insanity and Enlightenment Visuals can stay vanilla
- New setting: Enlightenment Sounds includes the sound when enlightenment starts
- New settings remove the overlays of goggles, the Horizon Expandinator, Inspectacles, and the Premier Gardeneer Hat
]]
)
description = zheng("版本: ", "Version: ")
	.. version
	.. zheng("\n\n更新内容:\n", "\n\nChangelog:\n")
	.. changelog
	.. "\n"
	.. zheng("“移除鼹鼠帽滤镜和其他一些阴间滤镜.”", '"Removes colorcubes for Moggles and Ghost Vision."')

api_version = 10
dst_compatible = true
client_only_mod = true

icon_atlas = "modicon.xml"
icon = "modicon.tex"

folder_name = folder_name or "workshop-"
if not folder_name:find("workshop-") then
	name = name .. " - DEV"
end

priority = -32768
local function AddTitle(title)
	return {
		name = title,
		options = { { description = "", data = false } },
		default = false,
	}
end

local KEEP = { description = zheng("不修改", "Keep"), data = "keep" }
local GLOBAL_FILTER = { description = zheng("全局设置", "Global Filter"), data = "global" }

local global_or_keep = { GLOBAL_FILTER, KEEP }
local remove_or_keep = {
	{ description = zheng("移除", "Remove"), data = "remove" },
	KEEP,
}

configuration_options = {
	{
		name = "settings_version",
		label = zheng("设置版本", "Settings Version"),
		hover = zheng("旧设置将在 6.0 移除", "The old settings will be removed in 6.0."),
		options = {
			{ description = zheng("旧设置", "Old"), data = "old" },
			{ description = zheng("新设置", "New"), data = "new" },
		},
		default = "old",
	},
	AddTitle(zheng("新设置：滤镜", "New: Filters")),
	{
		name = "global_filter",
		label = zheng("全局滤镜", "Global Filter"),
		hover = zheng("正常视觉下的滤镜", "The filter for normal vision."),
		options = {
			{ description = zheng("当前季节", "Current Season"), data = "season" },
			{ description = zheng("无滤镜", "No Filter"), data = "none" },
		},
		default = "season",
	},
	{
		name = "moggles_filter",
		label = zheng("鼹鼠帽滤镜", "Moggles Filter"),
		options = {
			{ description = zheng("无滤镜", "No Filter"), data = "none" },
			{
				description = zheng("白天提醒", "Daytime Reminder"),
				hover = zheng("无滤镜，但白天和满月保留白屏，提醒你摘下", "No filter, but day and full moon stay white to remind you to take them off."),
				data = "remind",
			},
			GLOBAL_FILTER,
			KEEP,
		},
		default = "none",
	},
	{
		name = "ghost_filter",
		label = zheng("灵魂视觉滤镜", "Ghost Vision Filter"),
		hover = zheng("包括夜影万金油", "Includes Nightshade Nostrum."),
		options = global_or_keep,
		default = "global",
	},
	{
		name = "nightberry_filter",
		label = zheng("夜莓滤镜", "Nightberry Filter"),
		hover = zheng("包括覆盖层和循环音效", "Includes its overlay and looping sound."),
		options = global_or_keep,
		default = "global",
	},
	{
		name = "woodie_filter",
		label = zheng("伍迪变身滤镜", "Woodie's Wereform Filter"),
		options = global_or_keep,
		default = "keep",
	},
	AddTitle(zheng("新设置：理智效果", "New: Sanity Effects")),
	{
		name = "insanity_effects",
		label = zheng("低理智与启蒙画面", "Insanity and Enlightenment Visuals"),
		hover = zheng("包括调色和画面扭曲", "Includes color filters and screen distortion."),
		options = remove_or_keep,
		default = "remove",
	},
	{
		name = "insanity_border",
		label = zheng("低理智边框", "Insanity Border"),
		options = remove_or_keep,
		default = "remove",
	},
	{
		name = "insanity_sound",
		label = zheng("低理智声音", "Insanity Sounds"),
		options = remove_or_keep,
		default = "remove",
	},
	{
		name = "enlightenment_sound",
		label = zheng("启蒙声音", "Enlightenment Sounds"),
		options = remove_or_keep,
		default = "remove",
	},
	AddTitle(zheng("新设置：装备覆盖层", "New: Gear Overlays")),
	{
		name = "rose_glasses_overlay",
		label = zheng("玫瑰色眼镜", "Rose-Colored Glasses"),
		options = remove_or_keep,
		default = "remove",
	},
	{
		name = "goggles_overlay",
		label = zheng("护目镜", "Goggles"),
		hover = zheng("包括沙漠护目镜、星象护目镜等，保留风暴效果", "Includes Desert Goggles, Astroggles, and others; storms still show."),
		options = remove_or_keep,
		default = "keep",
	},
	{
		name = "scrap_monocle_overlay",
		label = zheng("视界扩展器", "Horizon Expandinator"),
		options = remove_or_keep,
		default = "keep",
	},
	{
		name = "inspectacles_overlay",
		label = zheng("检查专用镜", "Inspectacles"),
		hover = zheng("保留方向提示", "The direction ping still shows."),
		options = remove_or_keep,
		default = "keep",
	},
	{
		name = "gardeneer_overlay",
		label = zheng("高级耕作先驱帽", "Premier Gardeneer Hat"),
		options = remove_or_keep,
		default = "keep",
	},
	AddTitle(zheng("旧设置", "Old Settings")),
	{
		name = "keep_hud_ui",
		label = zheng("保留低SAN的花纹UI", "Keep HUD UI at Low Sanity"),
		options = {
			{ description = zheng("保留", "Yes"), data = true },
			{ description = zheng("不保留", "No"), data = false },
		},
		default = false,
	},
	{
		name = "molehat_vision",
		label = zheng("移除鼹鼠帽滤镜", "Remove Molehat Vision"),
		options = {
			{ description = zheng("移除", "Yes"), data = true },
			{ description = zheng("保留白天滤镜", "Keep during days.\n"), data = "keep_on_day" },
			{ description = zheng("不移除", "no"), data = false },
		},
		default = true,
	},
	{
		name = "ghost_vision",
		label = zheng("移除灵魂滤镜", "Remove Ghost Vision"),
		options = {
			{ description = zheng("移除", "Yes"), data = true },
			{ description = zheng("不移除", "no"), data = false },
		},
		default = true,
	},
	{
		name = "insane_noise",
		label = zheng("移除低san声音", "Remove Low-sanity Noise"),
		hover = zheng("禁用该选项后，你需要重启游戏", "Restart game if you don't want to remove noise again."),
		options = {
			{ description = zheng("移除", "Yes"), data = true },
			{ description = zheng("不移除", "no"), data = false },
		},
		default = true,
	},
	{
		name = "lunacy_noise",
		label = zheng("移除月岛高启蒙声音", "Remove Lunacy Noise"),
		hover = zheng("禁用该选项后，你需要重启游戏", "Restart game if you don't want to remove noise again."),
		options = {
			{ description = zheng("移除", "Yes"), data = true },
			{ description = zheng("不移除", "no"), data = false },
		},
		default = true,
	},
	{
		name = "autumn_cc_only",
		label = zheng("季节滤镜全局为秋季", "Autumn CC Only"),
		options = {
			{ description = zheng("开启", "Yes"), data = true },
			{ description = zheng("关闭", "no"), data = false },
		},
		default = false,
	},
	{
		name = "rose_vision",
		label = zheng("移除玫瑰色眼镜滤镜覆盖层", "Remove overlay of Rose-Colored Glasses vision."),
		options = {
			{ description = zheng("移除", "Yes"), data = true },
			{ description = zheng("不移除", "no"), data = false },
		},
		default = true,
	},
	{
		name = "ancientfruit_vision",
		label = zheng("移除夜莓滤镜覆盖层", "Remove overlay of Nightberry vision."),
		options = {
			{ description = zheng("移除", "Yes"), data = true },
			{ description = zheng("不移除", "no"), data = false },
		},
		default = true,
	},
}

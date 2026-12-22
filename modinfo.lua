local function zheng(zh, en)
  local LOC = {
      zh = zh,
      zht = zh,
  }
  return LOC[locale] or en
end

version = "5.3.1"
author = zheng("秋一，秃妮", "Civi, Tony")
name = zheng("超级鼹鼠帽滤镜", "Super Moggles")
changelog = zheng([[
- 移除夜莓滤镜覆盖层。

最近更新：
- 移除玫瑰色眼镜滤镜覆盖层。
]], [[
- Remove overlay of Nightberry vision.

Recent changes:
- Remove overlay of Rose-Colored Glasses.
]])
description = zheng("版本: ", "Version: ") .. version ..
    zheng("\n\n更新内容:\n", "\n\nChangelog:\n") .. changelog .. "\n" ..
    zheng("“移除鼹鼠帽滤镜和其他一些阴间滤镜.”", "\"Removes colorcubes for Moggles and Ghost Vision.\"")
-- api_version = 10
dst_compatible = true
client_only_mod = true

icon_atlas = "modicon.xml"
icon = "modicon.tex"

folder_name = folder_name or "workshop-"
if not folder_name:find("workshop-") then
    name = name .. " - DEV"
end

priority = -32768
configuration_options =
{
  {
    name = "keep_hud_ui",
    label = zheng("保留低SAN的花纹UI", "Keep HUD UI at Low Sanity"),
    options = {
      {description = zheng("保留", "Yes"), data = true},
      {description = zheng("不保留", "No"), data = false}
    },
    default = false,
  },
  {
    name = "molehat_vision",
    label = zheng("移除鼹鼠帽滤镜", "Remove Molehat Vision"),
    options = {
      {description = zheng("移除", "Yes"), data = true},
      {description = zheng("保留白天滤镜", "Keep during days.\n"), data = "keep_on_day"},
      {description = zheng("不移除", "no"), data = false}
    },
    default = true,
  },
  {
    name = "ghost_vision",
    label = zheng("移除灵魂滤镜", "Remove Ghost Vision"),
    options = {
      {description = zheng("移除", "Yes"), data = true},
      {description = zheng("不移除", "no"), data = false}
    },
    default = true,
  },
  {
    name = "insane_noise",
    label = zheng("移除低san声音", "Remove Low-sanity Noise"),
    hover = zheng("禁用该选项后，你需要重启游戏", "Restart game if you don't want to remove noise again."),
    options = {
      {description = zheng("移除", "Yes"), data = true},
      {description = zheng("不移除", "no"), data = false}
    },
    default = true,
  },
  {
    name = "lunacy_noise",
    label = zheng("移除月岛高启蒙声音", "Remove Lunacy Noise"),
    hover = zheng("禁用该选项后，你需要重启游戏", "Restart game if you don't want to remove noise again."),
    options = {
      {description = zheng("移除", "Yes"), data = true},
      {description = zheng("不移除", "no"), data = false}
    },
    default = true,
  },
  {
    name = "autumn_cc_only",
    label = zheng("季节滤镜全局为秋季", "Autumn CC Only"),
    options = {
      {description = zheng("开启", "Yes"), data = true},
      {description = zheng("关闭", "no"), data = false}
    },
    default = false,
  },
  {
    name = "rose_vision",
    label = zheng("移除玫瑰色眼镜滤镜覆盖层", "Remove overlay of Rose-Colored Glasses vision."),
    options = {
      {description = zheng("移除", "Yes"), data = true},
      {description = zheng("不移除", "no"), data = false}
    },
    default = true,
  },
  {
    name = "ancientfruit_vision",
    label = zheng("移除夜莓滤镜覆盖层", "Remove overlay of Nightberry vision."),
    options = {
      {description = zheng("移除", "Yes"), data = true},
      {description = zheng("不移除", "no"), data = false}
    },
    default = true,
  },
}
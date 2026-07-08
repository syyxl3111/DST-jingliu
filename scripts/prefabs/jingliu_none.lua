local assets =
{
	Asset("ANIM", "anim/jingliu.zip"),
	Asset("ANIM", "anim/ghost_jingliu_build.zip"),
}

local skins =
{
	normal_skin = "jingliu",
	ghost_skin = "ghost_jingliu_build",
}

return CreatePrefabSkin("jingliu_none",
{
	base_prefab = "jingliu",
	type = "base",
	assets = assets,
	skins = skins,
	skin_tags = {"JINGLIU", "CHARACTER", "BASE"},
	build_name_override = "jingliu",
	rarity = "Character",
})

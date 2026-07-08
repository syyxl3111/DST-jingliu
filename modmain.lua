-- 读取mod配置并存储到TUNING中
TUNING.JINGLIU_SYZYGY_ATTACK_STACK_RATE = GetModConfigData("syzygy_attack_stack_rate") or 0.05
TUNING.JINGLIU_SYZYGY_KILL_STACK_RATE = GetModConfigData("syzygy_kill_stack_rate") or 1.0
TUNING.JINGLIU_MARA_DRAIN_RATE = GetModConfigData("mara_drain_rate") or 3

PrefabFiles = {
	"jingliu",
	"jingliu_none",
	"tanhua_elixir",
	"jingliu_sword_t1",
	"jingliu_sword_t2",
	"jingliu_sword_t3",
	"jingliu_sword_t4",
}

Assets = {
	Asset("IMAGE", "images/saveslot_portraits/jingliu.tex"),
	Asset("ATLAS", "images/saveslot_portraits/jingliu.xml"),
	Asset("IMAGE", "images/selectscreen_portraits/jingliu.tex"),
	Asset("ATLAS", "images/selectscreen_portraits/jingliu.xml"),
	Asset("IMAGE", "bigportraits/jingliu.tex"),
	Asset("ATLAS", "bigportraits/jingliu.xml"),
	Asset("IMAGE", "bigportraits/jingliu_none.tex"),
	Asset("ATLAS", "bigportraits/jingliu_none.xml"),
	Asset("IMAGE", "images/map_icons/jingliu.tex"),
	Asset("ATLAS", "images/map_icons/jingliu.xml"),
	Asset("IMAGE", "images/avatars/avatar_jingliu.tex"),
	Asset("ATLAS", "images/avatars/avatar_jingliu.xml"),
	Asset("IMAGE", "images/avatars/jingliu_ghost.tex"),
	Asset("ATLAS", "images/avatars/jingliu_ghost.xml"),
	Asset("IMAGE", "images/names_jingliu.tex"),
	Asset("ATLAS", "images/names_jingliu.xml"),
	Asset("ANIM", "anim/jingliu.zip"),
	-- 朔望槽UI资源
	Asset("IMAGE", "images/ui/syzygy_moon_0.tex"),
	Asset("ATLAS", "images/ui/syzygy_moon_0.xml"),
	Asset("IMAGE", "images/ui/syzygy_moon_1.tex"),
	Asset("ATLAS", "images/ui/syzygy_moon_1.xml"),
	Asset("IMAGE", "images/ui/syzygy_moon_2.tex"),
	Asset("ATLAS", "images/ui/syzygy_moon_2.xml"),
	Asset("IMAGE", "images/ui/syzygy_moon_3.tex"),
	Asset("ATLAS", "images/ui/syzygy_moon_3.xml"),
	-- 昙华醉梦饮资源
	Asset("ANIM", "anim/tanhua_elixir.zip"),
	Asset("IMAGE", "images/inventoryimages/tanhua_elixir.tex"),
	Asset("ATLAS", "images/inventoryimages/tanhua_elixir.xml"),
	-- T1武器资源
	Asset("ANIM", "anim/swap_jingliu_sword_t1.zip"),
	Asset("ANIM", "anim/jingliu_sword_t1_ground.zip"),
	Asset("IMAGE", "images/inventoryimages/jingliu_sword_t1.tex"),
	Asset("ATLAS", "images/inventoryimages/jingliu_sword_t1.xml"),
	-- T2武器资源
	Asset("ANIM", "anim/swap_jingliu_sword_t2.zip"),
	Asset("ANIM", "anim/jingliu_sword_t2_ground.zip"),
	Asset("IMAGE", "images/inventoryimages/jingliu_sword_t2.tex"),
	Asset("ATLAS", "images/inventoryimages/jingliu_sword_t2.xml"),
	-- T3武器资源
	Asset("ANIM", "anim/swap_jingliu_sword_t3.zip"),
	Asset("ANIM", "anim/jingliu_sword_t3_ground.zip"),
	Asset("IMAGE", "images/inventoryimages/jingliu_sword_t3.tex"),
	Asset("ATLAS", "images/inventoryimages/jingliu_sword_t3.xml"),
	-- T4武器资源
	Asset("ANIM", "anim/swap_jingliu_sword_t4.zip"),
	Asset("ANIM", "anim/jingliu_sword_t4_ground.zip"),
	Asset("IMAGE", "images/inventoryimages/jingliu_sword_t4.tex"),
	Asset("ATLAS", "images/inventoryimages/jingliu_sword_t4.xml"),
}

AddMinimapAtlas("images/map_icons/jingliu.xml")

local require = GLOBAL.require
local STRINGS = GLOBAL.STRINGS

-- The character select screen lines
STRINGS.CHARACTER_TITLES.jingliu = "剑首"
STRINGS.CHARACTER_NAMES.jingliu = "镜流"
STRINGS.CHARACTER_DESCRIPTIONS.jingliu = "*剑心：攻击力 1.2x\n*凌空御风：移速 1.2x\n*寒髓：自带隔热\n*理智极低"
STRINGS.CHARACTER_QUOTES.jingliu = "\"剑出，人归。\""
STRINGS.CHARACTER_SURVIVABILITY.jingliu = "黄泉路近，不过再历一次罢了"

-- Custom speech strings
STRINGS.CHARACTERS.JINGLIU = require "speech_jingliu"

-- The character's name as appears in-game
STRINGS.NAMES.JINGLIU = "镜流"
STRINGS.SKIN_NAMES.jingliu_none = "镜流"

-- The skins shown in the cycle view window on the character select screen.
-- A good place to see what you can put in here is in skinutils.lua, in the function GetSkinModes
local skin_modes = {
    { 
        type = "ghost_skin",
        anim_bank = "ghost",
        idle_anim = "idle", 
        scale = 0.75, 
        offset = { 0, -25 } 
    },
}

-- Add mod character to mod character list. Also specify a gender. Possible genders are MALE, FEMALE, ROBOT, NEUTRAL, and PLURAL.
AddModCharacter("jingliu", "FEMALE", skin_modes)

-- 昙华醉梦饮本地化字符串
STRINGS.NAMES.TANHUA_ELIXIR = "昙华醉梦饮"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TANHUA_ELIXIR = "一股神秘的力量..."
STRINGS.CHARACTERS.JINGLIU.DESCRIBE.TANHUA_ELIXIR = "昙华一现，梦醒时分。"
STRINGS.RECIPE_DESC.TANHUA_ELIXIR = "操控朔望之力的神秘药剂"

-- T1武器本地化字符串
STRINGS.NAMES.JINGLIU_SWORD_T1 = "支离剑·初式"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JINGLIU_SWORD_T1 = "一把锋利的剑。"
STRINGS.CHARACTERS.JINGLIU.DESCRIBE.JINGLIU_SWORD_T1 = "剑心所向，无往不利。"
STRINGS.RECIPE_DESC.JINGLIU_SWORD_T1 = "镜流的专属武器"

-- T2武器本地化字符串
STRINGS.NAMES.JINGLIU_SWORD_T2 = "支离剑·冰河之月"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JINGLIU_SWORD_T2 = "寒气逼人的剑刃。"
STRINGS.CHARACTERS.JINGLIU.DESCRIBE.JINGLIU_SWORD_T2 = "冰河倒悬，月华如霜。"
STRINGS.RECIPE_DESC.JINGLIU_SWORD_T2 = "攻击附带减速效果"

-- T3武器本地化字符串
STRINGS.NAMES.JINGLIU_SWORD_T3 = "支离剑·昙华落影"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JINGLIU_SWORD_T3 = "暗影与噩梦交织的剑。"
STRINGS.CHARACTERS.JINGLIU.DESCRIBE.JINGLIU_SWORD_T3 = "昙华一现，落影无痕。"
STRINGS.RECIPE_DESC.JINGLIU_SWORD_T3 = "攻击回复生命和理智"

-- T4武器本地化字符串
STRINGS.NAMES.JINGLIU_SWORD_T4 = "支离剑·极诣·万川归海"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JINGLIU_SWORD_T4 = "超越凡俗的神兵。"
STRINGS.CHARACTERS.JINGLIU.DESCRIBE.JINGLIU_SWORD_T4 = "剑出，万川归海；剑归，天地寂灭。"
STRINGS.RECIPE_DESC.JINGLIU_SWORD_T4 = "镜流的终极武器"

-- 添加昙华醉梦饮制作配方
local Ingredient = GLOBAL.Ingredient
local TECH = GLOBAL.TECH
local RECIPETABS = GLOBAL.RECIPETABS

AddRecipe2("tanhua_elixir",
	{Ingredient("moonglass", 3), Ingredient("nightmarefuel", 2), Ingredient("ice", 5)},
	TECH.NONE,
	{
		builder_tag = "jingliu",
		atlas = "images/inventoryimages/tanhua_elixir.xml",
		image = "tanhua_elixir.tex"
	},
	{"MAGIC", "CHARACTER"}
)

-- 添加T1武器制作配方
AddRecipe2("jingliu_sword_t1",
	{Ingredient("flint", 3), Ingredient("twigs", 1), Ingredient("ice", 1)},
	TECH.NONE,
	{
		builder_tag = "jingliu",
		atlas = "images/inventoryimages/jingliu_sword_t1.xml",
		image = "jingliu_sword_t1.tex"
	},
	{"CHARACTER", "FIGHT"}
)

-- 添加T2武器制作配方
AddRecipe2("jingliu_sword_t2",
	{Ingredient("jingliu_sword_t1", 1), Ingredient("ice", 5), Ingredient("moonglass", 5)},
	TECH.NONE,
	{
		builder_tag = "jingliu",
		atlas = "images/inventoryimages/jingliu_sword_t2.xml",
		image = "jingliu_sword_t2.tex"
	},
	{"CHARACTER", "FIGHT"}
)

-- 添加T3武器制作配方
AddRecipe2("jingliu_sword_t3",
	{Ingredient("jingliu_sword_t2", 1), Ingredient("thulecite", 4), Ingredient("nightmarefuel", 6)},
	TECH.NONE,
	{
		builder_tag = "jingliu",
		atlas = "images/inventoryimages/jingliu_sword_t3.xml",
		image = "jingliu_sword_t3.tex"
	},
	{"CHARACTER", "FIGHT"}
)

-- 添加T4武器制作配方
AddRecipe2("jingliu_sword_t4",
	{
		Ingredient("jingliu_sword_t3", 1),
		Ingredient("horrorfuel", 6),
		Ingredient("nightmarefuel", 4),
		Ingredient("ice", 10),
		Ingredient("redgem", 1),
		Ingredient("bluegem", 1),
		Ingredient("purplegem", 1),
		Ingredient("greengem", 1),
		Ingredient("orangegem", 1),
		Ingredient("yellowgem", 1)
	},
	TECH.NONE,
	{
		builder_tag = "jingliu",
		atlas = "images/inventoryimages/jingliu_sword_t4.xml",
		image = "jingliu_sword_t4.tex"
	},
	{"CHARACTER", "FIGHT"}
)

-- 添加朔望槽UI（修复版本）
AddClassPostConstruct("widgets/controls", function(self)
	if self.owner and self.owner.prefab == "jingliu" then
		local SyzygyBadge = require "widgets/syzygybadge"
		self.syzygybadge = self.top_root:AddChild(SyzygyBadge(self.owner))
		self.syzygybadge:SetPosition(760, -235, 0)
	end
end)

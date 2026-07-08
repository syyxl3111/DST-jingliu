local MakePlayerCharacter = require "prefabs/player_common"

local assets = {
    Asset("SCRIPT", "scripts/prefabs/player_common.lua"),
}

-- 镜流的基础属性（根据设计文档）
TUNING.JINGLIU_HEALTH = 175  -- 坚韧的剑首
TUNING.JINGLIU_HUNGER = 120  -- 代谢快，需频繁进食
TUNING.JINGLIU_SANITY = 80   -- 极低理智上限

-- 自定义初始物品
TUNING.GAMEMODE_STARTING_ITEMS.DEFAULT.JINGLIU = {
	"jingliu_sword_t1",
	"flint",
	"twigs",
}

local start_inv = {}
for k, v in pairs(TUNING.GAMEMODE_STARTING_ITEMS) do
    start_inv[string.lower(k)] = v.JINGLIU
end
local prefabs = FlattenTree(start_inv, true)

-- 复活时
local function onbecamehuman(inst)
	-- 凌空御风：移动速度 1.2x
	inst.components.locomotor:SetExternalSpeedMultiplier(inst, "jingliu_speed_mod", 1.2)
end

local function onbecameghost(inst)
	-- 移除移速加成
   inst.components.locomotor:RemoveExternalSpeedMultiplier(inst, "jingliu_speed_mod")
	-- 重置朔望槽状态
	if inst.components.syzygy then
		if inst.components.syzygy:IsTransformed() then
			inst.components.syzygy:EndTransform()
		end
		inst.components.syzygy:SetLayer(0)
	end
end

-- 加载或生成角色时
local function onload(inst)
    inst:ListenForEvent("ms_respawnedfromghost", onbecamehuman)
    inst:ListenForEvent("ms_becameghost", onbecameghost)

    if inst:HasTag("playerghost") then
        onbecameghost(inst)
    else
        onbecamehuman(inst)
    end
end

-- 客户端和服务端都会初始化
local common_postinit = function(inst)
	-- 小地图图标
	inst.MiniMapEntity:SetIcon("jingliu.tex")
end

-- 仅服务端初始化
local master_postinit = function(inst)
	-- 设置初始物品
    inst.starting_inventory = start_inv[TheNet:GetServerGameMode()] or start_inv.default

	-- 使用的音效
	inst.soundsname = "willow"

	-- 基础属性
	inst.components.health:SetMaxHealth(TUNING.JINGLIU_HEALTH)
	inst.components.hunger:SetMax(TUNING.JINGLIU_HUNGER)
	inst.components.sanity:SetMax(TUNING.JINGLIU_SANITY)

	-- 被动1：剑心 - 常态攻击倍率 1.5x（用户修正）
    inst.components.combat.damagemultiplier = 1.5

	-- 被动2：寒髓 - 自带 120 隔热值（Tier 1 隔热）
	inst.components.temperature.inherentinsulation = TUNING.INSULATION_MED

	-- 被动3：免疫猴子诅咒
	inst:AddTag("monkeyimmune")

	-- 角色标识tag（用于专属配方）
	inst:AddTag("jingliu")

	-- 饥饿速率标准
	inst.components.hunger.hungerrate = 1 * TUNING.WILSON_HUNGER_RATE

	-- 添加朔望槽组件
	inst:AddComponent("syzygy")

	-- 从TUNING获取配置的叠层概率
	local attack_stack_rate = TUNING.JINGLIU_SYZYGY_ATTACK_STACK_RATE
	local kill_stack_rate = TUNING.JINGLIU_SYZYGY_KILL_STACK_RATE

	-- 监听攻击事件：配置概率叠层 + 平A回1血
	inst:ListenForEvent("onhitother", function(inst, data)
		-- 平A回血
		if inst.components.health and not inst.components.health:IsDead() then
			inst.components.health:DoDelta(1, false, "jingliu_lifesteal")
		end

		-- 叠层逻辑（使用平A配置概率）
		if inst.components.syzygy and not inst.components.syzygy:IsTransformed() then
			if math.random() < attack_stack_rate then
				inst.components.syzygy:AddLayer(1)
			end
		end
	end)

	-- 监听击杀事件：配置概率叠层 + 击杀回10血
	inst:ListenForEvent("killed", function(inst, data)
		-- 击杀回血
		if inst.components.health and not inst.components.health:IsDead() then
			inst.components.health:DoDelta(10, false, "jingliu_kill_heal")
		end

		-- 叠层逻辑（使用击杀配置概率）
		if inst.components.syzygy and not inst.components.syzygy:IsTransformed() then
			if math.random() < kill_stack_rate then
				inst.components.syzygy:AddLayer(1)
			end
		end
	end)

	inst.OnLoad = onload
    inst.OnNewSpawn = onload

end

return MakePlayerCharacter("jingliu", prefabs, assets, common_postinit, master_postinit, prefabs)

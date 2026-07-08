local assets = {
    Asset("ANIM", "anim/swap_jingliu_sword_t4.zip"),
    Asset("ANIM", "anim/jingliu_sword_t4_ground.zip"),
    Asset("ATLAS", "images/inventoryimages/jingliu_sword_t4.xml"),
    Asset("IMAGE", "images/inventoryimages/jingliu_sword_t4.tex"),
}

local function onequip(inst, owner)
    owner.AnimState:OverrideSymbol("swap_object", "swap_jingliu_sword_t4", "swap_wuqi")
    owner.AnimState:Show("ARM_carry")
    owner.AnimState:Hide("ARM_normal")

    -- T4专属能力1：20%几率冰冻主目标 + 造成伤害1%的吸血
    inst._onhitother = function(owner, data)
        -- 冰冻效果（20%几率）
        if math.random() < 0.2 and data.target and data.target.components.freezable then
            data.target.components.freezable:AddColdness(1)
            data.target.components.freezable:SpawnShatterFX()
        end

        -- 吸血效果（造成伤害的1%）
        if owner.components.health and data.damage then
            local heal = data.damage * 0.01
            owner.components.health:DoDelta(heal, false, "jingliu_t4_lifesteal")
        end
    end
    owner:ListenForEvent("onhitother", inst._onhitother)

    -- T4专属能力2：免疫火焰伤害
    if owner.components.health then
        owner.components.health.fire_damage_scale = 0
    end

    -- T4专属能力3：免疫过热
    if owner.components.temperature then
        inst._old_maxtemp = owner.components.temperature.maxtemp
        owner.components.temperature.maxtemp = 40
    end
end

local function onunequip(inst, owner)
    owner.AnimState:Hide("ARM_carry")
    owner.AnimState:Show("ARM_normal")

    -- 移除事件监听
    if inst._onhitother then
        owner:RemoveEventCallback("onhitother", inst._onhitother)
        inst._onhitother = nil
    end

    -- 恢复火焰伤害
    if owner.components.health then
        owner.components.health.fire_damage_scale = 1
    end

    -- 恢复温度上限
    if owner.components.temperature and inst._old_maxtemp then
        owner.components.temperature.maxtemp = inst._old_maxtemp
        inst._old_maxtemp = nil
    end
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("jingliu_sword_t4_ground")
    inst.AnimState:SetBuild("jingliu_sword_t4_ground")
    inst.AnimState:PlayAnimation("idle")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")
    inst.components.inventoryitem.atlasname = "images/inventoryimages/jingliu_sword_t4.xml"
    inst.components.inventoryitem.imagename = "jingliu_sword_t4"

    inst:AddComponent("weapon")
    -- T4专属能力：64基础伤害 + 25位面伤害 = 89总伤害
    inst.components.weapon:SetDamage(64 + 25)

    -- T4武器无限耐久（不添加finiteuses组件）

    inst:AddComponent("equippable")
    inst.components.equippable:SetOnEquip(onequip)
    inst.components.equippable:SetOnUnequip(onunequip)

    MakeHauntableLaunch(inst)

    return inst
end

return Prefab("jingliu_sword_t4", fn, assets)

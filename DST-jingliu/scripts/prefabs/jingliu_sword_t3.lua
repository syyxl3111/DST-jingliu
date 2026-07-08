local assets = {
    Asset("ANIM", "anim/swap_jingliu_sword_t3.zip"),
    Asset("ANIM", "anim/jingliu_sword_t3_ground.zip"),
    Asset("ATLAS", "images/inventoryimages/jingliu_sword_t3.xml"),
    Asset("IMAGE", "images/inventoryimages/jingliu_sword_t3.tex"),
}

local function onequip(inst, owner)
    owner.AnimState:OverrideSymbol("swap_object", "swap_jingliu_sword_t3", "swap_wuqi")
    owner.AnimState:Show("ARM_carry")
    owner.AnimState:Hide("ARM_normal")

    -- T3专属能力：每次平A回复1血 + 1理智
    inst._onhitother = function(owner, data)
        if owner.components.health and not owner.components.health:IsDead() then
            owner.components.health:DoDelta(1, false, "jingliu_t3_lifesteal")
        end
        if owner.components.sanity then
            owner.components.sanity:DoDelta(1)
        end
    end
    owner:ListenForEvent("onhitother", inst._onhitother)
end

local function onunequip(inst, owner)
    owner.AnimState:Hide("ARM_carry")
    owner.AnimState:Show("ARM_normal")

    -- 移除事件监听
    if inst._onhitother then
        owner:RemoveEventCallback("onhitother", inst._onhitother)
        inst._onhitother = nil
    end
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("jingliu_sword_t3_ground")
    inst.AnimState:SetBuild("jingliu_sword_t3_ground")
    inst.AnimState:PlayAnimation("idle")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")
    inst.components.inventoryitem.atlasname = "images/inventoryimages/jingliu_sword_t3.xml"
    inst.components.inventoryitem.imagename = "jingliu_sword_t3"

    inst:AddComponent("weapon")
    inst.components.weapon:SetDamage(68)

    inst:AddComponent("finiteuses")
    inst.components.finiteuses:SetMaxUses(800)
    inst.components.finiteuses:SetUses(800)
    inst.components.finiteuses:SetOnFinished(inst.Remove)

    inst:AddComponent("equippable")
    inst.components.equippable:SetOnEquip(onequip)
    inst.components.equippable:SetOnUnequip(onunequip)

    MakeHauntableLaunch(inst)

    return inst
end

return Prefab("jingliu_sword_t3", fn, assets)

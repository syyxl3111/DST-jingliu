local assets = {
    Asset("ANIM", "anim/swap_jingliu_sword_t2.zip"),
    Asset("ANIM", "anim/jingliu_sword_t2_ground.zip"),
    Asset("ATLAS", "images/inventoryimages/jingliu_sword_t2.xml"),
    Asset("IMAGE", "images/inventoryimages/jingliu_sword_t2.tex"),
}

local function onequip(inst, owner)
    owner.AnimState:OverrideSymbol("swap_object", "swap_jingliu_sword_t2", "swap_wuqi")
    owner.AnimState:Show("ARM_carry")
    owner.AnimState:Hide("ARM_normal")

    -- T2专属能力：攻击时给敌人添加减速debuff
    inst._onhitother = function(owner, data)
        if data.target and data.target.components.locomotor then
            -- 添加减速debuff（30%减速），持续3秒
            data.target.components.locomotor:SetExternalSpeedMultiplier(data.target, "jingliu_t2_slow", 0.7)
            -- 3秒后移除
            data.target:DoTaskInTime(3, function()
                if data.target and data.target.components.locomotor then
                    data.target.components.locomotor:RemoveExternalSpeedMultiplier(data.target, "jingliu_t2_slow")
                end
            end)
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

    inst.AnimState:SetBank("jingliu_sword_t2_ground")
    inst.AnimState:SetBuild("jingliu_sword_t2_ground")
    inst.AnimState:PlayAnimation("idle")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")
    inst.components.inventoryitem.atlasname = "images/inventoryimages/jingliu_sword_t2.xml"
    inst.components.inventoryitem.imagename = "jingliu_sword_t2"

    inst:AddComponent("weapon")
    inst.components.weapon:SetDamage(51)

    inst:AddComponent("finiteuses")
    inst.components.finiteuses:SetMaxUses(450)
    inst.components.finiteuses:SetUses(450)
    inst.components.finiteuses:SetOnFinished(inst.Remove)

    inst:AddComponent("equippable")
    inst.components.equippable:SetOnEquip(onequip)
    inst.components.equippable:SetOnUnequip(onunequip)

    MakeHauntableLaunch(inst)

    return inst
end

return Prefab("jingliu_sword_t2", fn, assets)

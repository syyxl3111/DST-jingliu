local assets = {
    Asset("ANIM", "anim/tanhua_elixir.zip"),
    Asset("ATLAS", "images/inventoryimages/tanhua_elixir.xml"),
    Asset("IMAGE", "images/inventoryimages/tanhua_elixir.tex"),
}

local function oneaten(inst, eater)
    -- 检查是否是镜流
    if eater.prefab ~= "jingliu" then
        if eater.components.talker then
            eater.components.talker:Say("这不是我能使用的东西...")
        end
        return
    end

    -- 检查冷却
    if eater.tanhua_elixir_cooldown then
        if eater.components.talker then
            eater.components.talker:Say("冷却中...")
        end
        return
    end

    -- 检查朔望槽组件
    if not eater.components.syzygy then
        return
    end

    -- 触发转魄状态变化
    if eater.components.syzygy:IsTransformed() then
        eater.components.syzygy:EndTransform()
    else
        eater.components.syzygy:SetLayer(3)
    end

    -- 设置冷却
    eater.tanhua_elixir_cooldown = true
    eater:DoTaskInTime(60, function()
        eater.tanhua_elixir_cooldown = false
        if eater.components.talker then
            eater.components.talker:Say("昙华醉梦饮已冷却")
        end
    end)

    -- 减少使用次数
    if inst.components.finiteuses then
        inst.components.finiteuses:Use(1)

        -- 如果还有使用次数，返回物品（不删除）
        if inst.components.finiteuses:GetUses() > 0 then
            return inst
        end
    end

    -- 使用次数耗尽，物品会被自动删除
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("jingliu_drink")
    inst.AnimState:SetBuild("jingliu_drink")
    inst.AnimState:PlayAnimation("idle")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")
    inst.components.inventoryitem.atlasname = "images/inventoryimages/tanhua_elixir.xml"
    inst.components.inventoryitem.imagename = "tanhua_elixir"

    inst:AddComponent("edible")
    inst.components.edible.healthvalue = -20
    inst.components.edible.hungervalue = 0
    inst.components.edible.sanityvalue = -20
    inst.components.edible.foodtype = FOODTYPE.GOODIES
    inst.components.edible:SetOnEatenFn(oneaten)

    inst:AddComponent("finiteuses")
    inst.components.finiteuses:SetMaxUses(1)
    inst.components.finiteuses:SetUses(1)

    MakeHauntableLaunch(inst)

    return inst
end

return Prefab("tanhua_elixir", fn, assets)

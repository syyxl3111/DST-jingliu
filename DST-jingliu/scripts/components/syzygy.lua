local Syzygy = Class(function(self, inst)
    self.inst = inst
    self.current = 0  -- 当前层数 0-3
    self.max = 3      -- 最大层数
    self.is_transformed = false  -- 是否处于魔阴身状态
    self.drain_task = nil  -- 烧血任务
end)

-- 增加层数
function Syzygy:AddLayer(amount)
    if self.is_transformed then
        return  -- 变身状态下不能叠层
    end

    local old = self.current
    self.current = math.min(self.current + (amount or 1), self.max)

    if old ~= self.current then
        self.inst:PushEvent("syzygydelta", {old = old, new = self.current})

        -- 达到3层自动触发变身
        if self.current >= self.max then
            self:Transform()
        end
    end
end

-- 设置层数
function Syzygy:SetLayer(amount)
    local old = self.current
    self.current = math.clamp(amount or 0, 0, self.max)

    if old ~= self.current then
        self.inst:PushEvent("syzygydelta", {old = old, new = self.current})

        -- 达到3层自动触发变身
        if self.current >= self.max and not self.is_transformed then
            self:Transform()
        end
    end
end

-- 获取当前层数
function Syzygy:GetCurrent()
    return self.current
end

-- 触发变身（魔阴身）
function Syzygy:Transform()
    if self.is_transformed then
        return
    end

    self.is_transformed = true
    self.inst:PushEvent("syzygy_transform_start")

    -- 显示进入转魄状态台词
    if self.inst.components.talker then
        self.inst.components.talker:Say("月盈则亏，剑出必归。")
    end

    -- 设置3.2倍伤害（用户修正）
    if self.inst.components.combat then
        self.inst.components.combat.externaldamagemultipliers:SetModifier(self.inst, 3.2, "jingliu_mara")
    end

    -- 添加范围伤害（60%）
    self.old_onhitother = self.inst.components.combat.onhitotherfn
    self.inst.components.combat.onhitotherfn = function(inst, other, damage)
        -- 对周围敌人造成60%伤害（直接扣血，避免递归）
        local x, y, z = inst.Transform:GetWorldPosition()
        local ents = TheSim:FindEntities(x, y, z, 4, {"_combat"}, {"player", "wall", "INLIMBO"})
        for _, v in ipairs(ents) do
            if v ~= other and v.components.health and not v.components.health:IsDead() then
                v.components.health:DoDelta(-damage * 0.6, false, "jingliu_aoe")
            end
        end
    end

    -- 开始烧血：使用配置的扣血速率
    local drain_rate = TUNING.JINGLIU_MARA_DRAIN_RATE
    self.drain_task = self.inst:DoPeriodicTask(1, function()
        if self.inst.components.health and not self.inst.components.health:IsDead() then
            self.inst.components.health:DoDelta(-drain_rate, false, "mara_burn")

            -- 血量归零时强制退出变身
            if self.inst.components.health:GetPercent() <= 0 then
                self:EndTransform()
            end
        end
    end)

    -- 60秒后自动结束
    self.inst:DoTaskInTime(60, function()
        if self.is_transformed then
            self:EndTransform()
        end
    end)
end

-- 结束变身
function Syzygy:EndTransform()
    if not self.is_transformed then
        return
    end

    self.is_transformed = false
    self.inst:PushEvent("syzygy_transform_end")

    -- 显示退出转魄状态台词
    if self.inst.components.talker then
        self.inst.components.talker:Say("剑归鞘，心归寂。")
    end

    -- 移除伤害加成
    if self.inst.components.combat then
        self.inst.components.combat.externaldamagemultipliers:RemoveModifier(self.inst, "jingliu_mara")

        -- 恢复原始的onhitotherfn
        if self.old_onhitother then
            self.inst.components.combat.onhitotherfn = self.old_onhitother
            self.old_onhitother = nil
        end
    end

    -- 停止烧血
    if self.drain_task then
        self.drain_task:Cancel()
        self.drain_task = nil
    end

    -- 清空层数
    self:SetLayer(0)
end

-- 是否处于变身状态
function Syzygy:IsTransformed()
    return self.is_transformed
end

-- 保存/加载 - 不保存任何状态，确保死亡和重进游戏时重置
function Syzygy:OnSave()
    return nil  -- 不保存状态
end

function Syzygy:OnLoad(data)
    -- 不加载任何状态，保持初始状态（0层，未变身）
    -- 确保UI显示正确
    self.inst:DoTaskInTime(0, function()
        self.inst:PushEvent("syzygydelta", {old = 0, new = 0})
    end)
end

return Syzygy

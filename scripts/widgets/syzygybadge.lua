local Widget = require "widgets/widget"
local Image = require "widgets/image"

local SyzygyBadge = Class(Widget, function(self, owner)
    Widget._ctor(self, "SyzygyBadge")
    self.owner = owner

    -- 月相图标
    self.moon = self:AddChild(Image())
    self.moon:SetScale(0.14)  -- 用户指定大小

    -- 初始化为0层
    self:SetLayer(0)

    -- 监听层数变化
    self.inst:ListenForEvent("syzygydelta", function(owner, data)
        self:SetLayer(data.new)
    end, owner)

    -- 监听变身状态
    self.inst:ListenForEvent("syzygy_transform_start", function()
        self:OnTransformStart()
    end, owner)

    self.inst:ListenForEvent("syzygy_transform_end", function()
        self:OnTransformEnd()
    end, owner)
end)

-- 设置月相显示
function SyzygyBadge:SetLayer(layer)
    local atlas = "images/ui/syzygy_moon_" .. tostring(layer) .. ".xml"
    local tex = "syzygy_moon_" .. tostring(layer) .. ".tex"
    self.moon:SetTexture(atlas, tex)
end

-- 变身开始 - 持续显示满月，不变色
function SyzygyBadge:OnTransformStart()
    self:SetLayer(3)
end

-- 变身结束
function SyzygyBadge:OnTransformEnd()
    self:SetLayer(0)
end

return SyzygyBadge

-- 镜流（Jingliu）角色Mod
-- 项目代号：Eclipse

name = "镜流 (Jingliu)"
description = [[《崩坏：星穹铁道》镜流角色mod

核心机制：
• 转魄系统：朔望槽叠层，满层进入魔阴身爆发状态
• 魔阴身：伤害*3.2，每秒烧血，击杀和普攻回血
• 专属武器：支离剑4阶升级系统
• 专属物品：黑纱眼罩（夜视）、昙华醉梦饮（强制转魄）

属性：生命175 / 饥饿120 / 理智80
]]

author = "shiyi"
version = "1.0.0"
version_compatible = "1.0.0"
forumthread = ""

api_version = 10

-- 游戏兼容性设置
dst_compatible = true
dont_starve_compatible = false
reign_of_giants_compatible = false
shipwrecked_compatible = false
hamlet_compatible = false

-- MOD 类型设置
all_clients_require_mod = true
client_only_mod = false
server_only_mod = false

icon_atlas = "modicon.xml"
icon = "modicon.tex"

server_filter_tags = {"character", "jingliu"}

configuration_options = {
    {
        name = "syzygy_attack_stack_rate",
        label = "平A叠层概率",
        hover = "调整朔望槽的平A叠层概率",
        options = {
            {description = "极低 (0.1%)", data = 0.001},
            {description = "低 (1%)", data = 0.01},
            {description = "中 (5%)", data = 0.05},
            {description = "高 (10%)", data = 0.1},
            {description = "极高 (50%)", data = 0.5},
            {description = "必定 (100%)", data = 1.0},
        },
        default = 0.05,
    },
    {
        name = "syzygy_kill_stack_rate",
        label = "击杀叠层概率",
        hover = "调整朔望槽的击杀叠层概率",
        options = {
            {description = "极低 (0.1%)", data = 0.001},
            {description = "低 (1%)", data = 0.01},
            {description = "中 (5%)", data = 0.05},
            {description = "高 (10%)", data = 0.1},
            {description = "极高 (50%)", data = 0.5},
            {description = "必定 (100%)", data = 1.0},
        },
        default = 1.0,
    },
    {
        name = "mara_duration",
        label = "魔阴身持续时间",
        hover = "转魄状态（魔阴身）的持续时间",
        options = {
            {description = "30秒", data = 30},
            {description = "60秒（标准）", data = 60},
            {description = "90秒", data = 90},
        },
        default = 60,
    },
    {
        name = "mara_drain_rate",
        label = "魔阴身烧血速度",
        hover = "转魄状态下每秒扣除的生命值",
        options = {
            {description = "慢 (1血/秒)", data = 1},
            {description = "标准 (3血/秒)", data = 3},
            {description = "快 (5血/秒)", data = 5},
        },
        default = 3,
    },
}

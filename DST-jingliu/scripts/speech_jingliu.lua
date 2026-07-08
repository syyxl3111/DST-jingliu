-- 镜流语音文件
-- 风格：冷漠、高傲，带有古风修辞
return {
	ACTIONFAIL =
	{
		GENERIC = "做不到。",
		SHAVE = "无法剃除。",
		STORE = "已满。",
	},

	-- 状态提示
	ANNOUNCE_COLD = "寒意...不过如此。",
	ANNOUNCE_HOT = "这温度...令人不适。",
	ANNOUNCE_HUNGRY = "需要进食了。",
	ANNOUNCE_DUSK = "夜幕将至。",
	ANNOUNCE_ENTER_DARK = "黑暗...正合我意。",
	ANNOUNCE_ENTER_LIGHT = "光明...刺眼。",

	-- 战斗相关
	BATTLECRY =
	{
		GENERIC = "剑出！",
		PIG = "斩！",
		SPIDER = "孽畜。",
	},
	COMBAT_QUIT =
	{
		GENERIC = "逃了吗。",
		PIG = "不堪一击。",
	},

	-- 物品检查
	DESCRIBE =
	{
		-- 特殊物品
		NIGHTMAREFUEL = "闻起来...像旧时的记忆。苦涩，且混乱。",
		MOONROCKNUGGET = "虚伪的月亮碎片。它在嘲弄夜的纯粹。",
		PURPLEGEM = "暗影之石。蕴含着深渊的力量。",
		REDGEM = "炽热如业火。",
		BLUEGEM = "寒冰之心。与我同质。",
		GREENGEM = "生机...虚妄的温暖。",
		ORANGEGEM = "雷霆凝结。",
		YELLOWGEM = "光芒刺眼。",

		PLAYER =
		{
			GENERIC = "%s。",
			GHOST = "%s需要复活。",
			ATTACKER = "%s...找死？",
		},

		-- 猎犬
		HOUND = "孽犬。不过是剑下亡魂。",
		FIREHOUND = "业火之犬。焚身而来。",
		ICEHOUND = "冰霜之犬。倒是有几分寒意。",
		CLAYHOUND = "泥塑之犬。脆弱不堪。",
		MUTATEDHOUND = "扭曲的猎犬...已非生灵。",

		-- 季节BOSS
		DEERCLOPS = "独眼巨兽。值得一战。",
		BEARGER = "贪食的巨熊。愚蠢而笨重。",
		MOOSE = "雷鸣之兽。聒噪。",
		DRAGONFLY = "炎龙。让我见识你的业火。",

		-- 其他BOSS
		KLAUS = "圣诞魔物...可笑的存在。",
		ANTLION = "沙漠暴君。不过是困兽。",
		TOADSTOOL = "腐朽的菌王。死而不僵。",
		BEE_QUEEN = "蜂群之主。嗡鸣刺耳。",
		CRABKING = "海中霸主...也不过如此。",
		MALBATROSS = "海鸟巨兽。翱翔于浪涛之上。",

		-- 树木
		EVERGREEN =
		{
			GENERIC = "常青之树。",
			BURNING = "树在燃烧。",
			BURNT = "化为灰烬。",
			CHOPPED = "已被斩断。",
		},
		DECIDUOUSTREE =
		{
			GENERIC = "落叶之树。生死轮转。",
			BURNING = "火焰吞噬着它。",
			BURNT = "只剩焦炭。",
			CHOPPED = "树已倒。",
		},
		MARSH_TREE =
		{
			GENERIC = "沼泽之树。腐朽的气息。",
			BURNING = "沼木在燃。",
			BURNT = "归于虚无。",
			CHOPPED = "斩断了。",
		},
		MOON_TREE =
		{
			GENERIC = "月树...虚伪的月光。",
			BURNING = "虚假之光在燃烧。",
			BURNT = "月树已焚。",
			CHOPPED = "斩断虚妄。",
		},

		-- 木材资源
		LOG = "木材。",
		BOARDS = "木板。",
		LIVINGLOG = "活木...生命的残响。",
		CHARCOAL = "炭。火焰的遗骸。",

		-- 基础资源
		FLINT = "锋利的石头。",
		TWIGS = "树枝。",
		CUTGRASS = "草。",
		ROCKS = "石头。",
		NITRE = "硝石。爆裂之源。",
		GOLDNUGGET = "金块。世人追逐的虚妄。",
		CUTSTONE = "切割的石材。",
		MARBLE = "大理石。冰冷坚硬。",

		-- 冰与月亮
		ICE = "寒冰。与我同质。",
		MOONGLASS = "月光玻璃。脆弱的虚妄。",
		MOONROCKSEED = "月岩种子。虚假的生机。",

		-- 食物
		BERRIES = "果实。",
		BERRIES_COOKED = "烤过的浆果。",
		CARROT = "萝卜。",
		CARROT_COOKED = "熟萝卜。",
		MEAT = "生肉。",
		COOKEDMEAT = "熟肉。",
		MONSTERMEAT = "扭曲的血肉。让我想起了那些孽物。",
		COOKEDMONSTERMEAT = "烤过的孽肉。依旧令人作呕。",
		SMALLMEAT = "小块肉。",
		COOKEDSMALLMEAT = "熟肉块。",
		DRUMSTICK = "禽腿。",
		DRUMSTICK_COOKED = "烤禽腿。",
		FISH = "鱼。",
		FISH_COOKED = "熟鱼。",
		PONDFISH = "池鱼。",
		PONDFISH_COOKED = "烤池鱼。",

		-- 蔬菜
		PUMPKIN = "南瓜。",
		PUMPKIN_COOKED = "烤南瓜。",
		CORN = "玉米。",
		CORN_COOKED = "爆米花。",
		EGGPLANT = "茄子。",
		EGGPLANT_COOKED = "烤茄子。",

		-- 工具
		AXE = "斧。伐木之器。",
		PICKAXE = "镐。碎石之器。",
		SHOVEL = "铲。掘土之器。",
		HAMMER = "锤。破坏之器。",
		PITCHFORK = "草叉。翻土之用。",
		RAZOR = "剃刀。",
		TORCH = "火把。驱散黑暗。",
		LIGHTER = "打火机。永恒的火焰。",

		-- 武器
		SPEAR = "长矛。简陋的武器。",
		HAMBAT = "肉棒...可笑的武器。",
		TENTACLESPIKE = "触手尖刺。倒是锋利。",
		BATBAT = "蝙蝠棒。邪恶的气息。",
		NIGHTSWORD = "暗影剑。与我的剑相比...不过玩具。",
		RUINS_BAT = "铥矿棒。远古的力量。",

		-- 护甲
		ARMORWOOD = "木甲。聊胜于无。",
		ARMORMARBLE = "石甲。笨重。",
		ARMORGRASS = "草甲。脆弱。",
		ARMORSNURTLESHELL = "蜗牛甲。坚固。",
		ARMOR_SANITY = "暗影甲。侵蚀心智。",
		ARMORRUINS = "铥矿甲。远古的守护。",

		-- 帽子
		STRAWHAT = "草帽。遮阳之用。",
		TOPHAT = "礼帽。虚伪的优雅。",
		BEEFALOHAT = "牛帽。粗陋。",
		FEATHERHAT = "羽帽。轻盈。",
		WINTERHAT = "冬帽。御寒之物。",
		ICEHAT = "冰帽。寒意...舒适。",
		EYEBRELLAHAT = "眼球伞。诡异的造物。",

		-- 生物
		SPIDER = "蜘蛛。孽畜。",
		SPIDER_WARRIOR = "蜘蛛战士。稍强一些的孽畜。",
		SPIDER_HIDER = "洞穴蜘蛛。躲藏的懦夫。",
		SPIDER_SPITTER = "喷射蜘蛛。恶心的攻击方式。",
		SPIDERQUEEN = "蜘蛛女王。孽畜之首。",

		TALLBIRD = "高鸟。好战的禽类。",
		SMALLBIRD = "幼鸟。",
		TEENBIRD = "少年鸟。",

		BEEFALO = "牛。温顺...或许。",
		BABYBEEFALO = "幼牛。",

		PIGMAN = "猪人。愚蠢的生物。",
		PIGGUARD = "猪人守卫。稍有战力。",

		BUNNYMAN = "兔人。胆小如鼠。",

		TENTACLE = "触手。深渊的爪牙。",
		TENTACLE_PILLAR = "触手柱。",

		-- 结构
		CAMPFIRE = "篝火。温暖...虚妄的安全感。",
		FIREPIT = "火坑。",
		COLDFIRE = "冷火。寒冰之焰。",
		COLDFIREPIT = "冷火坑。",

		RESURRECTIONSTONE = "复活石。逆天改命之物。",
		RESURRECTIONSTATUE = "肉雕像。诡异的复活术。",

		TENT = "帐篷。休憩之所。",
		SIESTAHUT = "午睡小屋。",

		TREASURECHEST = "箱子。储物之用。",
		HOMESIGN = "木牌。",

		BIRDCAGE = "鸟笼。囚禁之笼。",
		BIRDCAGE_EMPTY = "空鸟笼。",

		MEATRACK = "晾肉架。",
		MEATRACK_ITEM = "晾肉架（物品）。",

		COOKPOT = "烹饪锅。",
		COOKPOT_EMPTY = "空锅。",

		CROCKPOT = "烹饪锅。烹饪之器。",
		CROCKPOT_EMPTY = "空锅。",

		FARM_SMALL = "农田。种植之地。",
		FARM_MEDIUM = "改良农田。",
		FARM_LARGE = "高级农田。",

		-- 科技
		RESEARCHLAB = "科学机器。探索知识之器。",
		RESEARCHLAB2 = "炼金引擎。更深的知识。",
		RESEARCHLAB3 = "暗影操纵器。禁忌的知识。",
		RESEARCHLAB4 = "灵子分解器。月之知识。",

		-- 其他
		ROPE = "绳索。",
		PAPYRUS = "纸莎草。记录之用。",
		BEESWAX = "蜂蜡。",
		SILK = "蛛丝。",
		SPIDERGLAND = "蜘蛛腺体。治疗之物。",
		HOUNDSTOOTH = "犬牙。猎犬的遗物。",
		STINGER = "毒刺。",
		HORN = "牛角。",
		FEATHER_CROW = "乌鸦羽毛。",
		FEATHER_ROBIN = "红雀羽毛。",
		FEATHER_ROBIN_WINTER = "雪雀羽毛。",

		MANDRAKE = "曼德拉草。尖叫的根茎。",
		MANDRAKE_COOKED = "熟曼德拉草。沉默了。",
		MANDRAKE_PLANTED = "曼德拉草（种植）。",

		LIGHTBULB = "荧光果。微弱的光。",
		LIGHTBULB_COOKED = "熟荧光果。光芒熄灭。",

		SPOILED_FOOD = "腐烂之物。",

		SEEDS = "种子。生命的起点。",
		SEEDS_COOKED = "烤种子。",

		ACORN = "橡果。",
		ACORN_COOKED = "烤橡果。",

		PINECONE = "松果。",
		PINECONE_COOKED = "烤松果。",

		TWIGGY_NUT = "多枝树种。",
		TWIGGY_NUT_COOKED = "烤多枝树种。",
	},

	DESCRIBE_GENERIC = "这是什么？",
	DESCRIBE_TOODARK = "太暗了。",

	-- 吃东西
	ANNOUNCE_EAT =
	{
		GENERIC = "嗯。",
		PAINFUL = "...难吃。",
		SPOILED = "腐败之物。",
	},
}

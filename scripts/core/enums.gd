## 游戏枚举定义
## 定义游戏中使用的所有枚举类型
extends Node

# 游戏状态枚举
enum GameState {
	MAIN_MENU,
	DEMON_SELECT,
	DIFFICULTY_SELECT,
	PLAYING,
	UPGRADE_SELECTION,
	PAUSED,
	VICTORY,
	DEFEAT
}

# 难度等级枚举
enum Difficulty {
	EASY,
	NORMAL,
	HARD
}

# 觉醒阶段枚举
enum AwakeningPhase {
	INITIAL,
	FIRST,
	SECOND,
	THIRD,
	FINAL
}

# 魔神类型枚举
enum DemonType {
	ABYSS_LORD,
	BLOOD_QUEEN,
	SHADOW_KING,
	DEATH_DUKE
}

# 魔物类型枚举
enum MonsterType {
	SKELETON_WARRIOR,
	SKELETON_ARCHER,
	CARRION,
	SPECTER,
	ZOMBIE,
	BAT,
	SKELETON_MAGE,
	BONE_DRAGON,
	VAMPIRE,
	BANSHEE,
	LICH,
	DEATH_KNIGHT,
	HELL_HOUND,
	NIGHTMARE,
	STONE_GOLEM,
	SHADOW_DEVIL,
	BONE_ARCHER,
	ZOMBIE_DOG,
	GHOUL,
	WRAITH
}

# 魔物稀有度枚举
enum MonsterRarity {
	COMMON,
	ELITE,
	EPIC,
	LEGENDARY
}

# 魔物角色类型枚举
enum MonsterRole {
	MELEE,
	RANGED,
	SUPPORT,
	SPECIAL
}

# 技能类型枚举
enum SkillType {
	SUMMON,
	BUFF,
	CONTROL,
	DAMAGE
}

# 词条等级枚举
enum AffixTier {
	TIER_1,
	TIER_2,
	TIER_3,
	TIER_4
}

# 升级选项类别枚举
enum UpgradeCategory {
	MONSTER_UNLOCK,
	MONSTER_UPGRADE,
	SUMMON_BOOST,
	GLOBAL_ATTRIBUTE
}

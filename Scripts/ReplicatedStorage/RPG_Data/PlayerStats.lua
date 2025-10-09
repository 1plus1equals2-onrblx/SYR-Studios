--[[
    Player Stats Module
    Defines player stat structures and calculations
]]

local PlayerStats = {}

-- Stat types
PlayerStats.StatTypes = {
    STRENGTH = "Strength",
    DEFENSE = "Defense",
    SPEED = "Speed",
    INTELLIGENCE = "Intelligence",
    VITALITY = "Vitality"
}

-- Default stat values
PlayerStats.DefaultStats = {
    Level = 1,
    Experience = 0,
    ExperienceToNext = 100,
    Gold = 100,
    
    -- Core stats
    Strength = 10,
    Defense = 10,
    Speed = 10,
    Intelligence = 10,
    Vitality = 10,
    
    -- Health and mana
    Health = 100,
    MaxHealth = 100,
    Mana = 50,
    MaxMana = 50,
    
    -- Combat stats
    Damage = 10,
    CriticalChance = 0.05,
    CriticalMultiplier = 1.5,
    DodgeChance = 0.02,
    BlockChance = 0.03,
    
    -- Experience sources
    ExperienceSources = {
        Combat = {
            KillEnemy = 50,
            KillBoss = 200,
            KillPlayer = 100
        },
        Quest = {
            CompleteQuest = 100,
            CompleteMainQuest = 300,
            CompleteSideQuest = 50
        },
        Exploration = {
            DiscoverArea = 25,
            FindTreasure = 75,
            CompleteDungeon = 150
        }
    }
}

-- Calculate stat bonuses
function PlayerStats.CalculateStatBonuses(baseStats, equipment)
    local bonuses = {}
    
    for statType, value in pairs(baseStats) do
        bonuses[statType] = value
    end
    
    -- Apply equipment bonuses
    if equipment then
        for slot, item in pairs(equipment) do
            if item and item.Stats then
                for statType, bonus in pairs(item.Stats) do
                    if bonuses[statType] then
                        bonuses[statType] = bonuses[statType] + bonus
                    end
                end
            end
        end
    end
    
    return bonuses
end

-- Calculate damage
function PlayerStats.CalculateDamage(strength, weaponDamage)
    local baseDamage = strength * 0.5
    local weaponBonus = weaponDamage or 0
    return math.floor(baseDamage + weaponBonus)
end

-- Calculate health
function PlayerStats.CalculateHealth(vitality, level)
    local baseHealth = 100
    local vitalityBonus = vitality * 2
    local levelBonus = level * 5
    return math.floor(baseHealth + vitalityBonus + levelBonus)
end

-- Calculate mana
function PlayerStats.CalculateMana(intelligence, level)
    local baseMana = 50
    local intelligenceBonus = intelligence * 1.5
    local levelBonus = level * 3
    return math.floor(baseMana + intelligenceBonus + levelBonus)
end

-- Calculate experience required for level
function PlayerStats.CalculateExpRequired(level)
    local baseExp = 100
    local multiplier = 1.5
    return math.floor(baseExp * (level ^ multiplier))
end

-- Get stat display name
function PlayerStats.GetStatDisplayName(statType)
    local displayNames = {
        [PlayerStats.StatTypes.STRENGTH] = "Strength",
        [PlayerStats.StatTypes.DEFENSE] = "Defense",
        [PlayerStats.StatTypes.SPEED] = "Speed",
        [PlayerStats.StatTypes.INTELLIGENCE] = "Intelligence",
        [PlayerStats.StatTypes.VITALITY] = "Vitality"
    }
    
    return displayNames[statType] or statType
end

-- Get stat description
function PlayerStats.GetStatDescription(statType)
    local descriptions = {
        [PlayerStats.StatTypes.STRENGTH] = "Increases physical damage dealt",
        [PlayerStats.StatTypes.DEFENSE] = "Reduces physical damage taken",
        [PlayerStats.StatTypes.SPEED] = "Increases movement speed and dodge chance",
        [PlayerStats.StatTypes.INTELLIGENCE] = "Increases mana and magical damage",
        [PlayerStats.StatTypes.VITALITY] = "Increases maximum health"
    }
    
    return descriptions[statType] or "No description available"
end

-- Validate stat value
function PlayerStats.ValidateStatValue(statType, value)
    local minValues = {
        [PlayerStats.StatTypes.STRENGTH] = 1,
        [PlayerStats.StatTypes.DEFENSE] = 1,
        [PlayerStats.StatTypes.SPEED] = 1,
        [PlayerStats.StatTypes.INTELLIGENCE] = 1,
        [PlayerStats.StatTypes.VITALITY] = 1
    }
    
    local maxValues = {
        [PlayerStats.StatTypes.STRENGTH] = 999,
        [PlayerStats.StatTypes.DEFENSE] = 999,
        [PlayerStats.StatTypes.SPEED] = 999,
        [PlayerStats.StatTypes.INTELLIGENCE] = 999,
        [PlayerStats.StatTypes.VITALITY] = 999
    }
    
    local minValue = minValues[statType] or 1
    local maxValue = maxValues[statType] or 999
    
    return math.max(minValue, math.min(maxValue, value))
end

-- Get stat color
function PlayerStats.GetStatColor(statType)
    local colors = {
        [PlayerStats.StatTypes.STRENGTH] = Color3.new(0.8, 0.2, 0.2), -- Red
        [PlayerStats.StatTypes.DEFENSE] = Color3.new(0.2, 0.2, 0.8), -- Blue
        [PlayerStats.StatTypes.SPEED] = Color3.new(0.2, 0.8, 0.2), -- Green
        [PlayerStats.StatTypes.INTELLIGENCE] = Color3.new(0.8, 0.8, 0.2), -- Yellow
        [PlayerStats.StatTypes.VITALITY] = Color3.new(0.8, 0.2, 0.8) -- Magenta
    }
    
    return colors[statType] or Color3.new(1, 1, 1)
end

return PlayerStats
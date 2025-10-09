--[[
    RPG Level System
    Enhanced leveling system with better progression
    Based on Evercyan's system but with improved balance
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Wait for shared data
local sharedData = ReplicatedStorage:WaitForChild("RPG_Data")
local playerStats = sharedData:WaitForChild("PlayerStats")

-- Level System Module
local LevelSystem = {}

-- Level settings
local LEVEL_SETTINGS = {
    MAX_LEVEL = 100,
    BASE_EXP_REQUIRED = 100,
    EXP_MULTIPLIER = 1.5,
    STAT_POINTS_PER_LEVEL = 5,
    HEALTH_PER_LEVEL = 10,
    MANA_PER_LEVEL = 5,
    SKILL_POINTS_PER_LEVEL = 1
}

-- Calculate experience required for level
function LevelSystem.GetExpRequired(level)
    if level <= 1 then return 0 end
    return math.floor(LEVEL_SETTINGS.BASE_EXP_REQUIRED * (level ^ LEVEL_SETTINGS.EXP_MULTIPLIER))
end

-- Add experience to player
function LevelSystem.AddExperience(player, amount)
    local playerData = _G.RPG_DataManager.GetPlayerData(player)
    if not playerData then return false end
    
    local oldLevel = playerData.Level
    playerData.Experience = playerData.Experience + amount
    
    -- Check for level ups
    local leveledUp = false
    while playerData.Experience >= playerData.ExperienceToNext and playerData.Level < LEVEL_SETTINGS.MAX_LEVEL do
        playerData.Experience = playerData.Experience - playerData.ExperienceToNext
        playerData.Level = playerData.Level + 1
        leveledUp = true
        
        -- Calculate new experience requirement
        playerData.ExperienceToNext = LevelSystem.GetExpRequired(playerData.Level + 1)
        
        -- Level up bonuses
        playerData.MaxHealth = playerData.MaxHealth + LEVEL_SETTINGS.HEALTH_PER_LEVEL
        playerData.Health = playerData.MaxHealth -- Full heal on level up
        playerData.MaxMana = playerData.MaxMana + LEVEL_SETTINGS.MANA_PER_LEVEL
        playerData.Mana = playerData.MaxMana -- Full mana on level up
        
        -- Add stat points
        playerData.Strength = playerData.Strength + LEVEL_SETTINGS.STAT_POINTS_PER_LEVEL
        playerData.Defense = playerData.Defense + LEVEL_SETTINGS.STAT_POINTS_PER_LEVEL
        playerData.Speed = playerData.Speed + LEVEL_SETTINGS.STAT_POINTS_PER_LEVEL
        playerData.Intelligence = playerData.Intelligence + LEVEL_SETTINGS.STAT_POINTS_PER_LEVEL
        playerData.Vitality = playerData.Vitality + LEVEL_SETTINGS.STAT_POINTS_PER_LEVEL
        
        -- Add skill points (if you have a skill system)
        if not playerData.SkillPoints then
            playerData.SkillPoints = 0
        end
        playerData.SkillPoints = playerData.SkillPoints + LEVEL_SETTINGS.SKILL_POINTS_PER_LEVEL
        
        print("🎉 " .. player.Name .. " leveled up to level " .. playerData.Level .. "!")
    end
    
    -- Update player data
    _G.RPG_DataManager.UpdatePlayerData(player, {
        Level = playerData.Level,
        Experience = playerData.Experience,
        ExperienceToNext = playerData.ExperienceToNext,
        MaxHealth = playerData.MaxHealth,
        Health = playerData.Health,
        MaxMana = playerData.Mana,
        Mana = playerData.Mana,
        Strength = playerData.Strength,
        Defense = playerData.Defense,
        Speed = playerData.Speed,
        Intelligence = playerData.Intelligence,
        Vitality = playerData.Vitality,
        SkillPoints = playerData.SkillPoints
    })
    
    -- Trigger level up event
    if leveledUp then
        LevelSystem.OnLevelUp(player, oldLevel, playerData.Level)
    end
    
    return leveledUp
end

-- Level up event handler
function LevelSystem.OnLevelUp(player, oldLevel, newLevel)
    -- This can be expanded to trigger special effects, notifications, etc.
    print("🌟 " .. player.Name .. " reached level " .. newLevel .. "!")
    
    -- You can add special rewards for certain levels
    if newLevel == 10 then
        LevelSystem.GiveLevelReward(player, "Level10Reward")
    elseif newLevel == 25 then
        LevelSystem.GiveLevelReward(player, "Level25Reward")
    elseif newLevel == 50 then
        LevelSystem.GiveLevelReward(player, "Level50Reward")
    elseif newLevel == 100 then
        LevelSystem.GiveLevelReward(player, "Level100Reward")
    end
end

-- Give level reward
function LevelSystem.GiveLevelReward(player, rewardType)
    local playerData = _G.RPG_DataManager.GetPlayerData(player)
    if not playerData then return end
    
    local rewards = {
        Level10Reward = {Gold = 1000, Item = "Health Potion"},
        Level25Reward = {Gold = 2500, Item = "Mana Potion"},
        Level50Reward = {Gold = 5000, Item = "Rare Weapon"},
        Level100Reward = {Gold = 10000, Item = "Legendary Armor"}
    }
    
    local reward = rewards[rewardType]
    if reward then
        -- Add gold
        _G.RPG_DataManager.AddGold(player, reward.Gold)
        
        -- Add item to inventory (if you have an inventory system)
        if playerData.Inventory then
            table.insert(playerData.Inventory, {
                Name = reward.Item,
                Quantity = 1,
                Rarity = "Rare"
            })
        end
        
        print("🎁 " .. player.Name .. " received a level reward: " .. reward.Gold .. " gold and " .. reward.Item .. "!")
    end
end

-- Get player level info
function LevelSystem.GetLevelInfo(player)
    local playerData = _G.RPG_DataManager.GetPlayerData(player)
    if not playerData then return nil end
    
    return {
        Level = playerData.Level,
        Experience = playerData.Experience,
        ExperienceToNext = playerData.ExperienceToNext,
        ExperienceProgress = playerData.Experience / playerData.ExperienceToNext,
        MaxLevel = LEVEL_SETTINGS.MAX_LEVEL
    }
end

-- Calculate total experience needed to reach level
function LevelSystem.GetTotalExpToLevel(level)
    local totalExp = 0
    for i = 1, level - 1 do
        totalExp = totalExp + LevelSystem.GetExpRequired(i + 1)
    end
    return totalExp
end

-- Get experience sources (for quests, combat, etc.)
function LevelSystem.GetExperienceSources()
    return {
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
        },
        Social = {
            HelpPlayer = 25,
            GuildActivity = 50,
            EventParticipation = 100
        }
    }
end

-- Add experience from source
function LevelSystem.AddExperienceFromSource(player, source, amount)
    local sources = LevelSystem.GetExperienceSources()
    local sourceData = sources[source]
    
    if sourceData and sourceData[amount] then
        local expAmount = sourceData[amount]
        return LevelSystem.AddExperience(player, expAmount)
    else
        -- Custom amount
        return LevelSystem.AddExperience(player, amount)
    end
end

-- Export the module
_G.RPG_LevelSystem = LevelSystem
return LevelSystem
--[[
    RPG Data Manager
    Handles all player data storage, loading, and saving
    Improved version of Evercyan's data system
]]

local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- DataStore setup
local DataStore = DataStoreService:GetDataStore("RPG_PlayerData_v2")

-- Wait for shared data
local sharedData = ReplicatedStorage:WaitForChild("RPG_Data")
local playerStats = sharedData:WaitForChild("PlayerStats")

-- Player data cache
local playerDataCache = {}

-- Default player data structure
local DEFAULT_DATA = {
    Level = 1,
    Experience = 0,
    ExperienceToNext = 100,
    Gold = 100,
    
    -- Stats
    Strength = 10,
    Defense = 10,
    Speed = 10,
    Intelligence = 10,
    Vitality = 10,
    
    -- Combat
    Health = 100,
    MaxHealth = 100,
    Mana = 50,
    MaxMana = 50,
    
    -- Inventory
    Inventory = {},
    Equipment = {
        Weapon = nil,
        Armor = nil,
        Accessory = nil
    },
    
    -- Progress
    QuestsCompleted = {},
    Achievements = {},
    PlayTime = 0,
    
    -- Settings
    Settings = {
        AutoSave = true,
        ShowDamageNumbers = true,
        SoundEnabled = true
    }
}

-- Data Manager Module
local DataManager = {}

-- Load player data
function DataManager.LoadPlayerData(player)
    local success, data = pcall(function()
        return DataStore:GetAsync(player.UserId)
    end)
    
    if success and data then
        -- Merge with default data to handle new fields
        local mergedData = DataManager.MergeWithDefaults(data)
        playerDataCache[player.UserId] = mergedData
        return mergedData
    else
        -- Create new player data
        local newData = DataManager.DeepCopy(DEFAULT_DATA)
        playerDataCache[player.UserId] = newData
        return newData
    end
end

-- Save player data
function DataManager.SavePlayerData(player)
    local data = playerDataCache[player.UserId]
    if not data then return false end
    
    local success, error = pcall(function()
        DataStore:SetAsync(player.UserId, data)
    end)
    
    if success then
        print("✅ Saved data for " .. player.Name)
        return true
    else
        warn("❌ Failed to save data for " .. player.Name .. ": " .. tostring(error))
        return false
    end
end

-- Get player data
function DataManager.GetPlayerData(player)
    return playerDataCache[player.UserId]
end

-- Update player data
function DataManager.UpdatePlayerData(player, updates)
    local data = playerDataCache[player.UserId]
    if not data then return false end
    
    for key, value in pairs(updates) do
        data[key] = value
    end
    
    -- Auto-save if enabled
    if data.Settings.AutoSave then
        DataManager.SavePlayerData(player)
    end
    
    return true
end

-- Add experience
function DataManager.AddExperience(player, amount)
    local data = playerDataCache[player.UserId]
    if not data then return false end
    
    data.Experience = data.Experience + amount
    
    -- Check for level up
    while data.Experience >= data.ExperienceToNext do
        data.Experience = data.Experience - data.ExperienceToNext
        data.Level = data.Level + 1
        
        -- Calculate new experience requirement
        data.ExperienceToNext = math.floor(100 * (data.Level ^ 1.5))
        
        -- Level up bonuses
        data.MaxHealth = data.MaxHealth + 10
        data.Health = data.MaxHealth -- Full heal on level up
        data.MaxMana = data.MaxMana + 5
        data.Mana = data.MaxMana -- Full mana on level up
        
        -- Stat points to distribute
        local statPoints = 5
        data.Strength = data.Strength + statPoints
        data.Defense = data.Defense + statPoints
        data.Speed = data.Speed + statPoints
        data.Intelligence = data.Intelligence + statPoints
        data.Vitality = data.Vitality + statPoints
        
        print("🎉 " .. player.Name .. " leveled up to level " .. data.Level .. "!")
    end
    
    return true
end

-- Add gold
function DataManager.AddGold(player, amount)
    local data = playerDataCache[player.UserId]
    if not data then return false end
    
    data.Gold = data.Gold + amount
    return true
end

-- Spend gold
function DataManager.SpendGold(player, amount)
    local data = playerDataCache[player.UserId]
    if not data then return false end
    
    if data.Gold >= amount then
        data.Gold = data.Gold - amount
        return true
    else
        return false
    end
end

-- Merge data with defaults (handles new fields)
function DataManager.MergeWithDefaults(data)
    local merged = DataManager.DeepCopy(DEFAULT_DATA)
    
    for key, value in pairs(data) do
        if merged[key] ~= nil then
            if type(value) == "table" and type(merged[key]) == "table" then
                merged[key] = DataManager.MergeWithDefaults(value)
            else
                merged[key] = value
            end
        end
    end
    
    return merged
end

-- Deep copy function
function DataManager.DeepCopy(original)
    local copy = {}
    for key, value in pairs(original) do
        if type(value) == "table" then
            copy[key] = DataManager.DeepCopy(value)
        else
            copy[key] = value
        end
    end
    return copy
end

-- Player events
Players.PlayerAdded:Connect(function(player)
    -- Load player data when they join
    DataManager.LoadPlayerData(player)
    print("📊 Loaded data for " .. player.Name)
end)

Players.PlayerRemoving:Connect(function(player)
    -- Save player data when they leave
    DataManager.SavePlayerData(player)
    playerDataCache[player.UserId] = nil
    print("💾 Saved data for " .. player.Name)
end)

-- Auto-save every 5 minutes
game:BindToClose(function()
    for _, player in pairs(Players:GetPlayers()) do
        DataManager.SavePlayerData(player)
    end
end)

-- Auto-save timer
spawn(function()
    while true do
        wait(300) -- 5 minutes
        for _, player in pairs(Players:GetPlayers()) do
            local data = playerDataCache[player.UserId]
            if data and data.Settings.AutoSave then
                DataManager.SavePlayerData(player)
            end
        end
    end
end)

-- Export the module
_G.RPG_DataManager = DataManager
return DataManager
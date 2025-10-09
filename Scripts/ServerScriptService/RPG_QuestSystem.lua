--[[
    RPG Quest System
    Enhanced quest system with objectives, rewards, and progression
    Based on Evercyan's system but with more features
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Wait for shared data
local sharedData = ReplicatedStorage:WaitForChild("RPG_Data")
local playerStats = sharedData:WaitForChild("PlayerStats")

-- Wait for remote events
local remoteEvents = ReplicatedStorage:WaitForChild("RPG_Events")
local questEvent = remoteEvents:WaitForChild("QuestEvent")

-- Quest System Module
local QuestSystem = {}

-- Quest database
local QUEST_DATABASE = {
    -- Tutorial Quests
    ["Tutorial_1"] = {
        Name = "Welcome to the Adventure!",
        Description = "Talk to the village elder to begin your journey.",
        Type = "Main",
        Level = 1,
        Objectives = {
            {Type = "TalkToNPC", Target = "Village Elder", Required = 1, Current = 0}
        },
        Rewards = {
            Gold = 50,
            Experience = 100,
            Items = {{Name = "Health Potion", Quantity = 3}}
        },
        Prerequisites = {},
        Repeatable = false
    },
    
    ["Tutorial_2"] = {
        Name = "First Steps",
        Description = "Defeat 5 slimes to prove your worth.",
        Type = "Main",
        Level = 1,
        Objectives = {
            {Type = "KillEnemy", Target = "Slime", Required = 5, Current = 0}
        },
        Rewards = {
            Gold = 100,
            Experience = 200,
            Items = {{Name = "Wooden Sword", Quantity = 1}}
        },
        Prerequisites = {"Tutorial_1"},
        Repeatable = false
    },
    
    -- Main Story Quests
    ["Main_1"] = {
        Name = "The Dark Forest",
        Description = "Explore the dark forest and find the ancient artifact.",
        Type = "Main",
        Level = 5,
        Objectives = {
            {Type = "ExploreArea", Target = "Dark Forest", Required = 1, Current = 0},
            {Type = "FindItem", Target = "Ancient Artifact", Required = 1, Current = 0}
        },
        Rewards = {
            Gold = 500,
            Experience = 1000,
            Items = {{Name = "Iron Sword", Quantity = 1}}
        },
        Prerequisites = {"Tutorial_2"},
        Repeatable = false
    },
    
    -- Side Quests
    ["Side_1"] = {
        Name = "Goblin Problem",
        Description = "Help the villagers by clearing out the goblin camp.",
        Type = "Side",
        Level = 3,
        Objectives = {
            {Type = "KillEnemy", Target = "Goblin", Required = 10, Current = 0},
            {Type = "KillEnemy", Target = "Goblin Chief", Required = 1, Current = 0}
        },
        Rewards = {
            Gold = 300,
            Experience = 500,
            Items = {{Name = "Leather Armor", Quantity = 1}}
        },
        Prerequisites = {},
        Repeatable = true
    },
    
    ["Side_2"] = {
        Name = "Lost Merchant",
        Description = "Find the lost merchant and return his goods.",
        Type = "Side",
        Level = 7,
        Objectives = {
            {Type = "FindNPC", Target = "Lost Merchant", Required = 1, Current = 0},
            {Type = "DeliverItem", Target = "Merchant Goods", Required = 1, Current = 0}
        },
        Rewards = {
            Gold = 750,
            Experience = 800,
            Items = {{Name = "Ring of Strength", Quantity = 1}}
        },
        Prerequisites = {},
        Repeatable = false
    }
}

-- Player quest states
local playerQuestStates = {}

-- Initialize player quest state
local function InitializePlayerQuests(player)
    playerQuestStates[player.UserId] = {
        ActiveQuests = {},
        CompletedQuests = {},
        AvailableQuests = {}
    }
end

-- Get quest info
function QuestSystem.GetQuestInfo(questId)
    return QUEST_DATABASE[questId]
end

-- Check if player can accept quest
function QuestSystem.CanAcceptQuest(player, questId)
    local quest = QuestSystem.GetQuestInfo(questId)
    if not quest then return false, "Quest not found" end
    
    local playerData = _G.RPG_DataManager.GetPlayerData(player)
    if not playerData then return false, "Player data not found" end
    
    -- Check level requirement
    if playerData.Level < quest.Level then
        return false, "Level too low! Need level " .. quest.Level
    end
    
    -- Check if already completed (for non-repeatable quests)
    if not quest.Repeatable and QuestSystem.IsQuestCompleted(player, questId) then
        return false, "Quest already completed"
    end
    
    -- Check if already active
    if QuestSystem.IsQuestActive(player, questId) then
        return false, "Quest already active"
    end
    
    -- Check prerequisites
    for _, prereq in pairs(quest.Prerequisites) do
        if not QuestSystem.IsQuestCompleted(player, prereq) then
            return false, "Prerequisites not met"
        end
    end
    
    return true, "Quest can be accepted"
end

-- Accept quest
function QuestSystem.AcceptQuest(player, questId)
    local canAccept, message = QuestSystem.CanAcceptQuest(player, questId)
    if not canAccept then return false, message end
    
    local quest = QuestSystem.GetQuestInfo(questId)
    local playerState = playerQuestStates[player.UserId]
    
    -- Add quest to active quests
    table.insert(playerState.ActiveQuests, {
        Id = questId,
        Objectives = quest.Objectives,
        StartTime = tick()
    })
    
    print("📜 " .. player.Name .. " accepted quest: " .. quest.Name)
    return true, "Quest accepted: " .. quest.Name
end

-- Complete quest
function QuestSystem.CompleteQuest(player, questId)
    local quest = QuestSystem.GetQuestInfo(questId)
    if not quest then return false, "Quest not found" end
    
    local playerState = playerQuestStates[player.UserId]
    local activeQuest = nil
    
    -- Find active quest
    for i, active in pairs(playerState.ActiveQuests) do
        if active.Id == questId then
            activeQuest = active
            break
        end
    end
    
    if not activeQuest then return false, "Quest not active" end
    
    -- Check if all objectives are completed
    for _, objective in pairs(activeQuest.Objectives) do
        if objective.Current < objective.Required then
            return false, "Not all objectives completed"
        end
    end
    
    -- Give rewards
    local playerData = _G.RPG_DataManager.GetPlayerData(player)
    if playerData then
        -- Give gold
        if quest.Rewards.Gold then
            _G.RPG_DataManager.AddGold(player, quest.Rewards.Gold)
        end
        
        -- Give experience
        if quest.Rewards.Experience then
            _G.RPG_LevelSystem.AddExperience(player, quest.Rewards.Experience)
        end
        
        -- Give items
        if quest.Rewards.Items then
            for _, item in pairs(quest.Rewards.Items) do
                for i = 1, item.Quantity do
                    table.insert(playerData.Inventory, {
                        Name = item.Name,
                        Quantity = 1,
                        Rarity = "Common"
                    })
                end
            end
        end
        
        -- Update player data
        _G.RPG_DataManager.UpdatePlayerData(player, {
            Inventory = playerData.Inventory
        })
    end
    
    -- Remove from active quests
    for i, active in pairs(playerState.ActiveQuests) do
        if active.Id == questId then
            table.remove(playerState.ActiveQuests, i)
            break
        end
    end
    
    -- Add to completed quests
    table.insert(playerState.CompletedQuests, {
        Id = questId,
        CompletionTime = tick()
    })
    
    print("✅ " .. player.Name .. " completed quest: " .. quest.Name)
    return true, "Quest completed: " .. quest.Name
end

-- Update quest objective
function QuestSystem.UpdateObjective(player, questId, objectiveType, target, amount)
    local playerState = playerQuestStates[player.UserId]
    if not playerState then return false end
    
    -- Find active quest
    for _, activeQuest in pairs(playerState.ActiveQuests) do
        if activeQuest.Id == questId then
            -- Find matching objective
            for _, objective in pairs(activeQuest.Objectives) do
                if objective.Type == objectiveType and objective.Target == target then
                    objective.Current = math.min(objective.Current + amount, objective.Required)
                    return true
                end
            end
        end
    end
    
    return false
end

-- Check if quest is active
function QuestSystem.IsQuestActive(player, questId)
    local playerState = playerQuestStates[player.UserId]
    if not playerState then return false end
    
    for _, activeQuest in pairs(playerState.ActiveQuests) do
        if activeQuest.Id == questId then
            return true
        end
    end
    return false
end

-- Check if quest is completed
function QuestSystem.IsQuestCompleted(player, questId)
    local playerState = playerQuestStates[player.UserId]
    if not playerState then return false end
    
    for _, completedQuest in pairs(playerState.CompletedQuests) do
        if completedQuest.Id == questId then
            return true
        end
    end
    return false
end

-- Get player's active quests
function QuestSystem.GetActiveQuests(player)
    local playerState = playerQuestStates[player.UserId]
    return playerState and playerState.ActiveQuests or {}
end

-- Get player's completed quests
function QuestSystem.GetCompletedQuests(player)
    local playerState = playerQuestStates[player.UserId]
    return playerState and playerState.CompletedQuests or {}
end

-- Get available quests for player
function QuestSystem.GetAvailableQuests(player)
    local available = {}
    
    for questId, quest in pairs(QUEST_DATABASE) do
        local canAccept, _ = QuestSystem.CanAcceptQuest(player, questId)
        if canAccept then
            table.insert(available, quest)
        end
    end
    
    return available
end

-- Handle remote events
questEvent.OnServerEvent:Connect(function(player, action, ...)
    local args = {...}
    
    if action == "AcceptQuest" then
        local questId = args[1]
        local success, message = QuestSystem.AcceptQuest(player, questId)
        questEvent:FireClient(player, "AcceptQuestResponse", success, message)
        
    elseif action == "CompleteQuest" then
        local questId = args[1]
        local success, message = QuestSystem.CompleteQuest(player, questId)
        questEvent:FireClient(player, "CompleteQuestResponse", success, message)
        
    elseif action == "GetActiveQuests" then
        local activeQuests = QuestSystem.GetActiveQuests(player)
        questEvent:FireClient(player, "ActiveQuestsResponse", activeQuests)
        
    elseif action == "GetAvailableQuests" then
        local availableQuests = QuestSystem.GetAvailableQuests(player)
        questEvent:FireClient(player, "AvailableQuestsResponse", availableQuests)
    end
end)

-- Player events
Players.PlayerAdded:Connect(function(player)
    InitializePlayerQuests(player)
end)

Players.PlayerRemoving:Connect(function(player)
    playerQuestStates[player.UserId] = nil
end)

-- Export the module
_G.RPG_QuestSystem = QuestSystem
return QuestSystem
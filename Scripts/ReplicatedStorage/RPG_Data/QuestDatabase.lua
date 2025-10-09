--[[
    Quest Database Module
    Contains all quest definitions and objectives
]]

local QuestDatabase = {}

-- Quest types
QuestDatabase.QuestTypes = {
    MAIN = "Main",
    SIDE = "Side",
    DAILY = "Daily",
    WEEKLY = "Weekly",
    EVENT = "Event"
}

-- Objective types
QuestDatabase.ObjectiveTypes = {
    KILL_ENEMY = "KillEnemy",
    KILL_BOSS = "KillBoss",
    TALK_TO_NPC = "TalkToNPC",
    FIND_ITEM = "FindItem",
    DELIVER_ITEM = "DeliverItem",
    EXPLORE_AREA = "ExploreArea",
    COMPLETE_DUNGEON = "CompleteDungeon",
    COLLECT_RESOURCES = "CollectResources",
    CRAFT_ITEM = "CraftItem",
    REACH_LEVEL = "ReachLevel"
}

-- Quest database
QuestDatabase.Quests = {
    -- Tutorial Quests
    ["Tutorial_1"] = {
        Id = "Tutorial_1",
        Name = "Welcome to the Adventure!",
        Description = "Talk to the village elder to begin your journey.",
        Type = QuestDatabase.QuestTypes.MAIN,
        Level = 1,
        Objectives = {
            {
                Type = QuestDatabase.ObjectiveTypes.TALK_TO_NPC,
                Target = "Village Elder",
                Required = 1,
                Current = 0,
                Description = "Speak with the village elder"
            }
        },
        Rewards = {
            Gold = 50,
            Experience = 100,
            Items = {
                {Name = "Health Potion", Quantity = 3}
            }
        },
        Prerequisites = {},
        Repeatable = false,
        TimeLimit = 0, -- No time limit
        Priority = 1
    },
    
    ["Tutorial_2"] = {
        Id = "Tutorial_2",
        Name = "First Steps",
        Description = "Defeat 5 slimes to prove your worth.",
        Type = QuestDatabase.QuestTypes.MAIN,
        Level = 1,
        Objectives = {
            {
                Type = QuestDatabase.ObjectiveTypes.KILL_ENEMY,
                Target = "Slime",
                Required = 5,
                Current = 0,
                Description = "Defeat 5 slimes"
            }
        },
        Rewards = {
            Gold = 100,
            Experience = 200,
            Items = {
                {Name = "Wooden Sword", Quantity = 1}
            }
        },
        Prerequisites = {"Tutorial_1"},
        Repeatable = false,
        TimeLimit = 0,
        Priority = 2
    },
    
    -- Main Story Quests
    ["Main_1"] = {
        Id = "Main_1",
        Name = "The Dark Forest",
        Description = "Explore the dark forest and find the ancient artifact.",
        Type = QuestDatabase.QuestTypes.MAIN,
        Level = 5,
        Objectives = {
            {
                Type = QuestDatabase.ObjectiveTypes.EXPLORE_AREA,
                Target = "Dark Forest",
                Required = 1,
                Current = 0,
                Description = "Explore the dark forest"
            },
            {
                Type = QuestDatabase.ObjectiveTypes.FIND_ITEM,
                Target = "Ancient Artifact",
                Required = 1,
                Current = 0,
                Description = "Find the ancient artifact"
            }
        },
        Rewards = {
            Gold = 500,
            Experience = 1000,
            Items = {
                {Name = "Iron Sword", Quantity = 1}
            }
        },
        Prerequisites = {"Tutorial_2"},
        Repeatable = false,
        TimeLimit = 0,
        Priority = 3
    },
    
    ["Main_2"] = {
        Id = "Main_2",
        Name = "The Goblin King",
        Description = "Defeat the Goblin King to save the village.",
        Type = QuestDatabase.QuestTypes.MAIN,
        Level = 10,
        Objectives = {
            {
                Type = QuestDatabase.ObjectiveTypes.KILL_BOSS,
                Target = "Goblin King",
                Required = 1,
                Current = 0,
                Description = "Defeat the Goblin King"
            }
        },
        Rewards = {
            Gold = 1000,
            Experience = 2000,
            Items = {
                {Name = "Steel Sword", Quantity = 1},
                {Name = "Chain Mail", Quantity = 1}
            }
        },
        Prerequisites = {"Main_1"},
        Repeatable = false,
        TimeLimit = 0,
        Priority = 4
    },
    
    -- Side Quests
    ["Side_1"] = {
        Id = "Side_1",
        Name = "Goblin Problem",
        Description = "Help the villagers by clearing out the goblin camp.",
        Type = QuestDatabase.QuestTypes.SIDE,
        Level = 3,
        Objectives = {
            {
                Type = QuestDatabase.ObjectiveTypes.KILL_ENEMY,
                Target = "Goblin",
                Required = 10,
                Current = 0,
                Description = "Defeat 10 goblins"
            },
            {
                Type = QuestDatabase.ObjectiveTypes.KILL_BOSS,
                Target = "Goblin Chief",
                Required = 1,
                Current = 0,
                Description = "Defeat the Goblin Chief"
            }
        },
        Rewards = {
            Gold = 300,
            Experience = 500,
            Items = {
                {Name = "Leather Armor", Quantity = 1}
            }
        },
        Prerequisites = {},
        Repeatable = true,
        TimeLimit = 0,
        Priority = 5
    },
    
    ["Side_2"] = {
        Id = "Side_2",
        Name = "Lost Merchant",
        Description = "Find the lost merchant and return his goods.",
        Type = QuestDatabase.QuestTypes.SIDE,
        Level = 7,
        Objectives = {
            {
                Type = QuestDatabase.ObjectiveTypes.TALK_TO_NPC,
                Target = "Lost Merchant",
                Required = 1,
                Current = 0,
                Description = "Find the lost merchant"
            },
            {
                Type = QuestDatabase.ObjectiveTypes.DELIVER_ITEM,
                Target = "Merchant Goods",
                Required = 1,
                Current = 0,
                Description = "Return the merchant's goods"
            }
        },
        Rewards = {
            Gold = 750,
            Experience = 800,
            Items = {
                {Name = "Ring of Strength", Quantity = 1}
            }
        },
        Prerequisites = {},
        Repeatable = false,
        TimeLimit = 0,
        Priority = 6
    },
    
    -- Daily Quests
    ["Daily_1"] = {
        Id = "Daily_1",
        Name = "Daily Slime Hunt",
        Description = "Defeat 20 slimes for daily rewards.",
        Type = QuestDatabase.QuestTypes.DAILY,
        Level = 1,
        Objectives = {
            {
                Type = QuestDatabase.ObjectiveTypes.KILL_ENEMY,
                Target = "Slime",
                Required = 20,
                Current = 0,
                Description = "Defeat 20 slimes"
            }
        },
        Rewards = {
            Gold = 200,
            Experience = 400,
            Items = {
                {Name = "Health Potion", Quantity = 5}
            }
        },
        Prerequisites = {},
        Repeatable = true,
        TimeLimit = 86400, -- 24 hours
        Priority = 7
    },
    
    ["Daily_2"] = {
        Id = "Daily_2",
        Name = "Resource Gathering",
        Description = "Collect 50 wood and 30 stone.",
        Type = QuestDatabase.QuestTypes.DAILY,
        Level = 3,
        Objectives = {
            {
                Type = QuestDatabase.ObjectiveTypes.COLLECT_RESOURCES,
                Target = "Wood",
                Required = 50,
                Current = 0,
                Description = "Collect 50 wood"
            },
            {
                Type = QuestDatabase.ObjectiveTypes.COLLECT_RESOURCES,
                Target = "Stone",
                Required = 30,
                Current = 0,
                Description = "Collect 30 stone"
            }
        },
        Rewards = {
            Gold = 150,
            Experience = 300,
            Items = {
                {Name = "Mana Potion", Quantity = 3}
            }
        },
        Prerequisites = {},
        Repeatable = true,
        TimeLimit = 86400,
        Priority = 8
    },
    
    -- Weekly Quests
    ["Weekly_1"] = {
        Id = "Weekly_1",
        Name = "Dungeon Master",
        Description = "Complete 5 dungeons this week.",
        Type = QuestDatabase.QuestTypes.WEEKLY,
        Level = 15,
        Objectives = {
            {
                Type = QuestDatabase.ObjectiveTypes.COMPLETE_DUNGEON,
                Target = "Any Dungeon",
                Required = 5,
                Current = 0,
                Description = "Complete 5 dungeons"
            }
        },
        Rewards = {
            Gold = 2000,
            Experience = 5000,
            Items = {
                {Name = "Greater Health Potion", Quantity = 10},
                {Name = "Greater Mana Potion", Quantity = 10}
            }
        },
        Prerequisites = {},
        Repeatable = true,
        TimeLimit = 604800, -- 7 days
        Priority = 9
    }
}

-- Get quest info
function QuestDatabase.GetQuestInfo(questId)
    return QuestDatabase.Quests[questId]
end

-- Get quests by type
function QuestDatabase.GetQuestsByType(questType)
    local quests = {}
    
    for id, quest in pairs(QuestDatabase.Quests) do
        if quest.Type == questType then
            quests[id] = quest
        end
    end
    
    return quests
end

-- Get quests by level
function QuestDatabase.GetQuestsByLevel(level)
    local quests = {}
    
    for id, quest in pairs(QuestDatabase.Quests) do
        if quest.Level <= level then
            quests[id] = quest
        end
    end
    
    return quests
end

-- Get quests by prerequisites
function QuestDatabase.GetQuestsByPrerequisites(completedQuests)
    local quests = {}
    
    for id, quest in pairs(QuestDatabase.Quests) do
        local canAccept = true
        
        for _, prereq in pairs(quest.Prerequisites) do
            if not completedQuests[prereq] then
                canAccept = false
                break
            end
        end
        
        if canAccept then
            quests[id] = quest
        end
    end
    
    return quests
end

-- Get available quests
function QuestDatabase.GetAvailableQuests(playerLevel, completedQuests)
    local available = {}
    
    for id, quest in pairs(QuestDatabase.Quests) do
        -- Check level requirement
        if playerLevel >= quest.Level then
            -- Check prerequisites
            local canAccept = true
            for _, prereq in pairs(quest.Prerequisites) do
                if not completedQuests[prereq] then
                    canAccept = false
                    break
                end
            end
            
            if canAccept then
                available[id] = quest
            end
        end
    end
    
    return available
end

-- Check if quest exists
function QuestDatabase.QuestExists(questId)
    return QuestDatabase.Quests[questId] ~= nil
end

-- Get quest objectives
function QuestDatabase.GetQuestObjectives(questId)
    local quest = QuestDatabase.GetQuestInfo(questId)
    return quest and quest.Objectives or {}
end

-- Get quest rewards
function QuestDatabase.GetQuestRewards(questId)
    local quest = QuestDatabase.GetQuestInfo(questId)
    return quest and quest.Rewards or {}
end

-- Get quest prerequisites
function QuestDatabase.GetQuestPrerequisites(questId)
    local quest = QuestDatabase.GetQuestInfo(questId)
    return quest and quest.Prerequisites or {}
end

-- Check if quest is repeatable
function QuestDatabase.IsQuestRepeatable(questId)
    local quest = QuestDatabase.GetQuestInfo(questId)
    return quest and quest.Repeatable or false
end

-- Get quest time limit
function QuestDatabase.GetQuestTimeLimit(questId)
    local quest = QuestDatabase.GetQuestInfo(questId)
    return quest and quest.TimeLimit or 0
end

-- Get quest priority
function QuestDatabase.GetQuestPriority(questId)
    local quest = QuestDatabase.GetQuestInfo(questId)
    return quest and quest.Priority or 0
end

-- Get all quest IDs
function QuestDatabase.GetAllQuestIds()
    local ids = {}
    
    for id, _ in pairs(QuestDatabase.Quests) do
        table.insert(ids, id)
    end
    
    return ids
end

-- Get quest count
function QuestDatabase.GetQuestCount()
    local count = 0
    
    for _ in pairs(QuestDatabase.Quests) do
        count = count + 1
    end
    
    return count
end

-- Get quest count by type
function QuestDatabase.GetQuestCountByType(questType)
    local count = 0
    
    for _, quest in pairs(QuestDatabase.Quests) do
        if quest.Type == questType then
            count = count + 1
        end
    end
    
    return count
end

return QuestDatabase
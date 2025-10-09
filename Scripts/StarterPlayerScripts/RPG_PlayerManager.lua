--[[
    RPG Player Manager (Client)
    Manages player data synchronization and UI updates
    Enhanced version of Evercyan's player management
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Wait for shared data
local sharedData = ReplicatedStorage:WaitForChild("RPG_Data")
local playerStats = sharedData:WaitForChild("PlayerStats")

-- Wait for remote events
local remoteEvents = ReplicatedStorage:WaitForChild("RPG_Events")
local combatEvent = remoteEvents:WaitForChild("CombatEvent")
local economyEvent = remoteEvents:WaitForChild("EconomyEvent")
local questEvent = remoteEvents:WaitForChild("QuestEvent")

-- Player Manager Module
local PlayerManager = {}

-- Player data cache
local playerData = {}
local uiElements = {}

-- Initialize player data
function PlayerManager.InitializePlayerData()
    playerData = {
        Level = 1,
        Experience = 0,
        ExperienceToNext = 100,
        Gold = 100,
        Health = 100,
        MaxHealth = 100,
        Mana = 50,
        MaxMana = 50,
        Strength = 10,
        Defense = 10,
        Speed = 10,
        Intelligence = 10,
        Vitality = 10
    }
end

-- Update player data
function PlayerManager.UpdatePlayerData(newData)
    for key, value in pairs(newData) do
        playerData[key] = value
    end
    
    -- Update UI
    PlayerManager.UpdateUI()
end

-- Create main HUD
function PlayerManager.CreateMainHUD()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "RPG_HUD"
    screenGui.Parent = playerGui
    
    -- Health bar
    local healthFrame = Instance.new("Frame")
    healthFrame.Name = "HealthFrame"
    healthFrame.Size = UDim2.new(0, 200, 0, 20)
    healthFrame.Position = UDim2.new(0, 10, 0, 10)
    healthFrame.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
    healthFrame.BorderSizePixel = 0
    healthFrame.Parent = screenGui
    
    local healthBar = Instance.new("Frame")
    healthBar.Name = "HealthBar"
    healthBar.Size = UDim2.new(1, 0, 1, 0)
    healthBar.BackgroundColor3 = Color3.new(0.8, 0.2, 0.2)
    healthBar.BorderSizePixel = 0
    healthBar.Parent = healthFrame
    
    local healthLabel = Instance.new("TextLabel")
    healthLabel.Name = "HealthLabel"
    healthLabel.Size = UDim2.new(1, 0, 1, 0)
    healthLabel.BackgroundTransparency = 1
    healthLabel.Text = "Health: 100/100"
    healthLabel.TextColor3 = Color3.new(1, 1, 1)
    healthLabel.TextScaled = true
    healthLabel.Font = Enum.Font.SourceSansBold
    healthLabel.Parent = healthFrame
    
    -- Mana bar
    local manaFrame = Instance.new("Frame")
    manaFrame.Name = "ManaFrame"
    manaFrame.Size = UDim2.new(0, 200, 0, 20)
    manaFrame.Position = UDim2.new(0, 10, 0, 35)
    manaFrame.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
    manaFrame.BorderSizePixel = 0
    manaFrame.Parent = screenGui
    
    local manaBar = Instance.new("Frame")
    manaBar.Name = "ManaBar"
    manaBar.Size = UDim2.new(1, 0, 1, 0)
    manaBar.BackgroundColor3 = Color3.new(0.2, 0.2, 0.8)
    manaBar.BorderSizePixel = 0
    manaBar.Parent = manaFrame
    
    local manaLabel = Instance.new("TextLabel")
    manaLabel.Name = "ManaLabel"
    manaLabel.Size = UDim2.new(1, 0, 1, 0)
    manaLabel.BackgroundTransparency = 1
    manaLabel.Text = "Mana: 50/50"
    manaLabel.TextColor3 = Color3.new(1, 1, 1)
    manaLabel.TextScaled = true
    manaLabel.Font = Enum.Font.SourceSansBold
    manaLabel.Parent = manaFrame
    
    -- Level and Experience
    local levelFrame = Instance.new("Frame")
    levelFrame.Name = "LevelFrame"
    levelFrame.Size = UDim2.new(0, 200, 0, 40)
    levelFrame.Position = UDim2.new(0, 10, 0, 60)
    levelFrame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
    levelFrame.BorderSizePixel = 0
    levelFrame.Parent = screenGui
    
    local levelLabel = Instance.new("TextLabel")
    levelLabel.Name = "LevelLabel"
    levelLabel.Size = UDim2.new(1, 0, 0.5, 0)
    levelLabel.BackgroundTransparency = 1
    levelLabel.Text = "Level: 1"
    levelLabel.TextColor3 = Color3.new(1, 1, 1)
    levelLabel.TextScaled = true
    levelLabel.Font = Enum.Font.SourceSansBold
    levelLabel.Parent = levelFrame
    
    local expFrame = Instance.new("Frame")
    expFrame.Name = "ExpFrame"
    expFrame.Size = UDim2.new(1, -10, 0, 15)
    expFrame.Position = UDim2.new(0, 5, 0.5, 5)
    expFrame.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
    expFrame.BorderSizePixel = 0
    expFrame.Parent = levelFrame
    
    local expBar = Instance.new("Frame")
    expBar.Name = "ExpBar"
    expBar.Size = UDim2.new(0, 0, 1, 0)
    expBar.BackgroundColor3 = Color3.new(0.8, 0.8, 0.2)
    expBar.BorderSizePixel = 0
    expBar.Parent = expFrame
    
    local expLabel = Instance.new("TextLabel")
    expLabel.Name = "ExpLabel"
    expLabel.Size = UDim2.new(1, 0, 1, 0)
    expLabel.BackgroundTransparency = 1
    expLabel.Text = "0/100 XP"
    expLabel.TextColor3 = Color3.new(1, 1, 1)
    expLabel.TextScaled = true
    expLabel.Font = Enum.Font.SourceSans
    expLabel.Parent = expFrame
    
    -- Gold display
    local goldFrame = Instance.new("Frame")
    goldFrame.Name = "GoldFrame"
    goldFrame.Size = UDim2.new(0, 200, 0, 25)
    goldFrame.Position = UDim2.new(0, 10, 0, 105)
    goldFrame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
    goldFrame.BorderSizePixel = 0
    goldFrame.Parent = screenGui
    
    local goldLabel = Instance.new("TextLabel")
    goldLabel.Name = "GoldLabel"
    goldLabel.Size = UDim2.new(1, 0, 1, 0)
    goldLabel.BackgroundTransparency = 1
    goldLabel.Text = "💰 Gold: 100"
    goldLabel.TextColor3 = Color3.new(1, 1, 0)
    goldLabel.TextScaled = true
    goldLabel.Font = Enum.Font.SourceSansBold
    goldLabel.Parent = goldFrame
    
    -- Store UI elements
    uiElements = {
        HealthBar = healthBar,
        HealthLabel = healthLabel,
        ManaBar = manaBar,
        ManaLabel = manaLabel,
        LevelLabel = levelLabel,
        ExpBar = expBar,
        ExpLabel = expLabel,
        GoldLabel = goldLabel
    }
end

-- Update UI elements
function PlayerManager.UpdateUI()
    if not uiElements.HealthBar then return end
    
    -- Update health
    local healthPercent = playerData.Health / playerData.MaxHealth
    uiElements.HealthBar.Size = UDim2.new(healthPercent, 0, 1, 0)
    uiElements.HealthLabel.Text = "Health: " .. playerData.Health .. "/" .. playerData.MaxHealth
    
    -- Update mana
    local manaPercent = playerData.Mana / playerData.MaxMana
    uiElements.ManaBar.Size = UDim2.new(manaPercent, 0, 1, 0)
    uiElements.ManaLabel.Text = "Mana: " .. playerData.Mana .. "/" .. playerData.MaxMana
    
    -- Update level
    uiElements.LevelLabel.Text = "Level: " .. playerData.Level
    
    -- Update experience
    local expPercent = playerData.Experience / playerData.ExperienceToNext
    uiElements.ExpBar.Size = UDim2.new(expPercent, 0, 1, 0)
    uiElements.ExpLabel.Text = playerData.Experience .. "/" .. playerData.ExperienceToNext .. " XP"
    
    -- Update gold
    uiElements.GoldLabel.Text = "💰 Gold: " .. playerData.Gold
end

-- Handle input
function PlayerManager.HandleInput(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.I then
        -- Open inventory
        PlayerManager.ToggleInventory()
    elseif input.KeyCode == Enum.KeyCode.C then
        -- Open character menu
        PlayerManager.ToggleCharacterMenu()
    elseif input.KeyCode == Enum.KeyCode.Q then
        -- Open quest log
        PlayerManager.ToggleQuestLog()
    elseif input.KeyCode == Enum.KeyCode.E then
        -- Interact
        PlayerManager.Interact()
    end
end

-- Toggle inventory
function PlayerManager.ToggleInventory()
    -- This would open/close the inventory GUI
    print("Opening inventory...")
end

-- Toggle character menu
function PlayerManager.ToggleCharacterMenu()
    -- This would open/close the character menu
    print("Opening character menu...")
end

-- Toggle quest log
function PlayerManager.ToggleQuestLog()
    -- This would open/close the quest log
    print("Opening quest log...")
end

-- Interact with objects
function PlayerManager.Interact()
    -- This would handle interaction with NPCs, objects, etc.
    print("Interacting...")
end

-- Handle remote events
combatEvent.OnClientEvent:Connect(function(action, data)
    if action == "DamageDealt" then
        -- Show damage numbers
        print("Dealt " .. data.Damage .. " damage!")
    elseif action == "DamageTaken" then
        -- Update health
        PlayerManager.UpdatePlayerData({Health = data.Health})
    end
end)

economyEvent.OnClientEvent:Connect(function(action, data)
    if action == "GoldUpdated" then
        PlayerManager.UpdatePlayerData({Gold = data.Gold})
    elseif action == "ItemPurchased" then
        print("Purchased: " .. data.ItemName)
    end
end)

questEvent.OnClientEvent:Connect(function(action, data)
    if action == "QuestAccepted" then
        print("Quest accepted: " .. data.QuestName)
    elseif action == "QuestCompleted" then
        print("Quest completed: " .. data.QuestName)
    elseif action == "ObjectiveUpdated" then
        print("Objective updated: " .. data.Objective)
    end
end)

-- Initialize
PlayerManager.InitializePlayerData()
PlayerManager.CreateMainHUD()

-- Connect input
UserInputService.InputBegan:Connect(PlayerManager.HandleInput)

-- Export the module
_G.RPG_PlayerManager = PlayerManager
return PlayerManager
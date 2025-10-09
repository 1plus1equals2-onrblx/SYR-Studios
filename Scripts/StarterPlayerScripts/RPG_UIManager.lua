--[[
    RPG UI Manager (Client)
    Manages all UI elements and interactions
    Enhanced version of Evercyan's UI system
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
local economyEvent = remoteEvents:WaitForChild("EconomyEvent")
local questEvent = remoteEvents:WaitForChild("QuestEvent")

-- UI Manager Module
local UIManager = {}

-- UI state
local uiState = {
    InventoryOpen = false,
    CharacterMenuOpen = false,
    QuestLogOpen = false,
    ShopOpen = false
}

-- UI elements
local uiElements = {}

-- Create main UI container
function UIManager.CreateMainUIContainer()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "RPG_UI"
    screenGui.Parent = playerGui
    
    return screenGui
end

-- Create inventory GUI
function UIManager.CreateInventoryGUI()
    local screenGui = UIManager.CreateMainUIContainer()
    
    -- Main frame
    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "InventoryFrame"
    mainFrame.Size = UDim2.new(0, 600, 0, 400)
    mainFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
    mainFrame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
    mainFrame.BorderSizePixel = 0
    mainFrame.Visible = false
    mainFrame.Parent = screenGui
    
    -- Add corner radius
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = mainFrame
    
    -- Title
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Name = "TitleLabel"
    titleLabel.Size = UDim2.new(1, 0, 0, 40)
    titleLabel.Position = UDim2.new(0, 0, 0, 0)
    titleLabel.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
    titleLabel.BorderSizePixel = 0
    titleLabel.Text = "Inventory"
    titleLabel.TextColor3 = Color3.new(1, 1, 1)
    titleLabel.TextScaled = true
    titleLabel.Font = Enum.Font.SourceSansBold
    titleLabel.Parent = mainFrame
    
    -- Close button
    local closeButton = Instance.new("TextButton")
    closeButton.Name = "CloseButton"
    closeButton.Size = UDim2.new(0, 30, 0, 30)
    closeButton.Position = UDim2.new(1, -35, 0, 5)
    closeButton.BackgroundColor3 = Color3.new(0.8, 0.2, 0.2)
    closeButton.BorderSizePixel = 0
    closeButton.Text = "X"
    closeButton.TextColor3 = Color3.new(1, 1, 1)
    closeButton.TextScaled = true
    closeButton.Font = Enum.Font.SourceSansBold
    closeButton.Parent = mainFrame
    
    -- Inventory grid
    local inventoryGrid = Instance.new("Frame")
    inventoryGrid.Name = "InventoryGrid"
    inventoryGrid.Size = UDim2.new(1, -20, 1, -60)
    inventoryGrid.Position = UDim2.new(0, 10, 0, 50)
    inventoryGrid.BackgroundTransparency = 1
    inventoryGrid.Parent = mainFrame
    
    -- Create grid layout
    local gridLayout = Instance.new("UIGridLayout")
    gridLayout.CellSize = UDim2.new(0, 80, 0, 80)
    gridLayout.CellPadding = UDim2.new(0, 5, 0, 5)
    gridLayout.Parent = inventoryGrid
    
    -- Close button functionality
    closeButton.MouseButton1Click:Connect(function()
        UIManager.CloseInventory()
    end)
    
    uiElements.InventoryFrame = mainFrame
    uiElements.InventoryGrid = inventoryGrid
end

-- Create character menu GUI
function UIManager.CreateCharacterMenuGUI()
    local screenGui = UIManager.CreateMainUIContainer()
    
    -- Main frame
    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "CharacterFrame"
    mainFrame.Size = UDim2.new(0, 500, 0, 600)
    mainFrame.Position = UDim2.new(0.5, -250, 0.5, -300)
    mainFrame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
    mainFrame.BorderSizePixel = 0
    mainFrame.Visible = false
    mainFrame.Parent = screenGui
    
    -- Add corner radius
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = mainFrame
    
    -- Title
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Name = "TitleLabel"
    titleLabel.Size = UDim2.new(1, 0, 0, 40)
    titleLabel.Position = UDim2.new(0, 0, 0, 0)
    titleLabel.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
    titleLabel.BorderSizePixel = 0
    titleLabel.Text = "Character"
    titleLabel.TextColor3 = Color3.new(1, 1, 1)
    titleLabel.TextScaled = true
    titleLabel.Font = Enum.Font.SourceSansBold
    titleLabel.Parent = mainFrame
    
    -- Close button
    local closeButton = Instance.new("TextButton")
    closeButton.Name = "CloseButton"
    closeButton.Size = UDim2.new(0, 30, 0, 30)
    closeButton.Position = UDim2.new(1, -35, 0, 5)
    closeButton.BackgroundColor3 = Color3.new(0.8, 0.2, 0.2)
    closeButton.BorderSizePixel = 0
    closeButton.Text = "X"
    closeButton.TextColor3 = Color3.new(1, 1, 1)
    closeButton.TextScaled = true
    closeButton.Font = Enum.Font.SourceSansBold
    closeButton.Parent = mainFrame
    
    -- Stats section
    local statsFrame = Instance.new("Frame")
    statsFrame.Name = "StatsFrame"
    statsFrame.Size = UDim2.new(1, -20, 0, 200)
    statsFrame.Position = UDim2.new(0, 10, 0, 50)
    statsFrame.BackgroundColor3 = Color3.new(0.15, 0.15, 0.15)
    statsFrame.BorderSizePixel = 0
    statsFrame.Parent = mainFrame
    
    -- Stats title
    local statsTitle = Instance.new("TextLabel")
    statsTitle.Name = "StatsTitle"
    statsTitle.Size = UDim2.new(1, 0, 0, 30)
    statsTitle.Position = UDim2.new(0, 0, 0, 0)
    statsTitle.BackgroundTransparency = 1
    statsTitle.Text = "Stats"
    statsTitle.TextColor3 = Color3.new(1, 1, 1)
    statsTitle.TextScaled = true
    statsTitle.Font = Enum.Font.SourceSansBold
    statsTitle.Parent = statsFrame
    
    -- Stats list
    local statsList = Instance.new("Frame")
    statsList.Name = "StatsList"
    statsList.Size = UDim2.new(1, -10, 1, -40)
    statsList.Position = UDim2.new(0, 5, 0, 35)
    statsList.BackgroundTransparency = 1
    statsList.Parent = statsFrame
    
    -- Equipment section
    local equipmentFrame = Instance.new("Frame")
    equipmentFrame.Name = "EquipmentFrame"
    equipmentFrame.Size = UDim2.new(1, -20, 0, 200)
    equipmentFrame.Position = UDim2.new(0, 10, 0, 260)
    equipmentFrame.BackgroundColor3 = Color3.new(0.15, 0.15, 0.15)
    equipmentFrame.BorderSizePixel = 0
    equipmentFrame.Parent = mainFrame
    
    -- Equipment title
    local equipmentTitle = Instance.new("TextLabel")
    equipmentTitle.Name = "EquipmentTitle"
    equipmentTitle.Size = UDim2.new(1, 0, 0, 30)
    equipmentTitle.Position = UDim2.new(0, 0, 0, 0)
    equipmentTitle.BackgroundTransparency = 1
    equipmentTitle.Text = "Equipment"
    equipmentTitle.TextColor3 = Color3.new(1, 1, 1)
    equipmentTitle.TextScaled = true
    equipmentTitle.Font = Enum.Font.SourceSansBold
    equipmentTitle.Parent = equipmentFrame
    
    -- Close button functionality
    closeButton.MouseButton1Click:Connect(function()
        UIManager.CloseCharacterMenu()
    end)
    
    uiElements.CharacterFrame = mainFrame
    uiElements.StatsList = statsList
end

-- Create quest log GUI
function UIManager.CreateQuestLogGUI()
    local screenGui = UIManager.CreateMainUIContainer()
    
    -- Main frame
    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "QuestFrame"
    mainFrame.Size = UDim2.new(0, 700, 0, 500)
    mainFrame.Position = UDim2.new(0.5, -350, 0.5, -250)
    mainFrame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
    mainFrame.BorderSizePixel = 0
    mainFrame.Visible = false
    mainFrame.Parent = screenGui
    
    -- Add corner radius
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = mainFrame
    
    -- Title
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Name = "TitleLabel"
    titleLabel.Size = UDim2.new(1, 0, 0, 40)
    titleLabel.Position = UDim2.new(0, 0, 0, 0)
    titleLabel.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
    titleLabel.BorderSizePixel = 0
    titleLabel.Text = "Quest Log"
    titleLabel.TextColor3 = Color3.new(1, 1, 1)
    titleLabel.TextScaled = true
    titleLabel.Font = Enum.Font.SourceSansBold
    titleLabel.Parent = mainFrame
    
    -- Close button
    local closeButton = Instance.new("TextButton")
    closeButton.Name = "CloseButton"
    closeButton.Size = UDim2.new(0, 30, 0, 30)
    closeButton.Position = UDim2.new(1, -35, 0, 5)
    closeButton.BackgroundColor3 = Color3.new(0.8, 0.2, 0.2)
    closeButton.BorderSizePixel = 0
    closeButton.Text = "X"
    closeButton.TextColor3 = Color3.new(1, 1, 1)
    closeButton.TextScaled = true
    closeButton.Font = Enum.Font.SourceSansBold
    closeButton.Parent = mainFrame
    
    -- Quest list
    local questList = Instance.new("ScrollingFrame")
    questList.Name = "QuestList"
    questList.Size = UDim2.new(1, -20, 1, -60)
    questList.Position = UDim2.new(0, 10, 0, 50)
    questList.BackgroundColor3 = Color3.new(0.15, 0.15, 0.15)
    questList.BorderSizePixel = 0
    questList.ScrollBarThickness = 8
    questList.Parent = mainFrame
    
    -- Close button functionality
    closeButton.MouseButton1Click:Connect(function()
        UIManager.CloseQuestLog()
    end)
    
    uiElements.QuestFrame = mainFrame
    uiElements.QuestList = questList
end

-- Open inventory
function UIManager.OpenInventory()
    if uiElements.InventoryFrame then
        uiElements.InventoryFrame.Visible = true
        uiState.InventoryOpen = true
        UIManager.UpdateInventory()
    end
end

-- Close inventory
function UIManager.CloseInventory()
    if uiElements.InventoryFrame then
        uiElements.InventoryFrame.Visible = false
        uiState.InventoryOpen = false
    end
end

-- Open character menu
function UIManager.OpenCharacterMenu()
    if uiElements.CharacterFrame then
        uiElements.CharacterFrame.Visible = true
        uiState.CharacterMenuOpen = true
        UIManager.UpdateCharacterMenu()
    end
end

-- Close character menu
function UIManager.CloseCharacterMenu()
    if uiElements.CharacterFrame then
        uiElements.CharacterFrame.Visible = false
        uiState.CharacterMenuOpen = false
    end
end

-- Open quest log
function UIManager.OpenQuestLog()
    if uiElements.QuestFrame then
        uiElements.QuestFrame.Visible = true
        uiState.QuestLogOpen = true
        UIManager.UpdateQuestLog()
    end
end

-- Close quest log
function UIManager.CloseQuestLog()
    if uiElements.QuestFrame then
        uiElements.QuestFrame.Visible = false
        uiState.QuestLogOpen = false
    end
end

-- Update inventory
function UIManager.UpdateInventory()
    if not uiElements.InventoryGrid then return end
    
    -- Clear existing items
    for _, child in pairs(uiElements.InventoryGrid:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end
    
    -- Get player inventory (this would come from the server)
    local inventory = {} -- Placeholder
    
    -- Create inventory slots
    for i = 1, 30 do -- 30 inventory slots
        local slot = Instance.new("Frame")
        slot.Name = "Slot" .. i
        slot.Size = UDim2.new(0, 80, 0, 80)
        slot.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
        slot.BorderSizePixel = 1
        slot.BorderColor3 = Color3.new(0.5, 0.5, 0.5)
        slot.Parent = uiElements.InventoryGrid
        
        -- Add corner radius
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 5)
        corner.Parent = slot
        
        -- Item icon (placeholder)
        local itemIcon = Instance.new("TextLabel")
        itemIcon.Name = "ItemIcon"
        itemIcon.Size = UDim2.new(1, 0, 1, 0)
        itemIcon.BackgroundTransparency = 1
        itemIcon.Text = "?"
        itemIcon.TextColor3 = Color3.new(1, 1, 1)
        itemIcon.TextScaled = true
        itemIcon.Font = Enum.Font.SourceSansBold
        itemIcon.Parent = slot
    end
end

-- Update character menu
function UIManager.UpdateCharacterMenu()
    if not uiElements.StatsList then return end
    
    -- Clear existing stats
    for _, child in pairs(uiElements.StatsList:GetChildren()) do
        child:Destroy()
    end
    
    -- Get player stats (this would come from the server)
    local stats = {
        {Name = "Level", Value = 1},
        {Name = "Strength", Value = 10},
        {Name = "Defense", Value = 10},
        {Name = "Speed", Value = 10},
        {Name = "Intelligence", Value = 10},
        {Name = "Vitality", Value = 10}
    }
    
    -- Create stat labels
    for i, stat in pairs(stats) do
        local statFrame = Instance.new("Frame")
        statFrame.Name = "StatFrame" .. i
        statFrame.Size = UDim2.new(1, 0, 0, 25)
        statFrame.BackgroundTransparency = 1
        statFrame.Parent = uiElements.StatsList
        
        local statName = Instance.new("TextLabel")
        statName.Name = "StatName"
        statName.Size = UDim2.new(0.5, 0, 1, 0)
        statName.Position = UDim2.new(0, 0, 0, 0)
        statName.BackgroundTransparency = 1
        statName.Text = stat.Name .. ":"
        statName.TextColor3 = Color3.new(1, 1, 1)
        statName.TextXAlignment = Enum.TextXAlignment.Left
        statName.TextScaled = true
        statName.Font = Enum.Font.SourceSans
        statName.Parent = statFrame
        
        local statValue = Instance.new("TextLabel")
        statValue.Name = "StatValue"
        statValue.Size = UDim2.new(0.5, 0, 1, 0)
        statValue.Position = UDim2.new(0.5, 0, 0, 0)
        statValue.BackgroundTransparency = 1
        statValue.Text = tostring(stat.Value)
        statValue.TextColor3 = Color3.new(0.8, 0.8, 0.8)
        statValue.TextXAlignment = Enum.TextXAlignment.Right
        statValue.TextScaled = true
        statValue.Font = Enum.Font.SourceSansBold
        statValue.Parent = statFrame
    end
end

-- Update quest log
function UIManager.UpdateQuestLog()
    if not uiElements.QuestList then return end
    
    -- Clear existing quests
    for _, child in pairs(uiElements.QuestList:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end
    
    -- Get player quests (this would come from the server)
    local quests = {} -- Placeholder
    
    -- Create quest entries
    for i, quest in pairs(quests) do
        local questFrame = Instance.new("Frame")
        questFrame.Name = "QuestFrame" .. i
        questFrame.Size = UDim2.new(1, -10, 0, 100)
        questFrame.Position = UDim2.new(0, 5, 0, (i-1) * 105)
        questFrame.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
        questFrame.BorderSizePixel = 0
        questFrame.Parent = uiElements.QuestList
        
        -- Add corner radius
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 5)
        corner.Parent = questFrame
        
        -- Quest title
        local questTitle = Instance.new("TextLabel")
        questTitle.Name = "QuestTitle"
        questTitle.Size = UDim2.new(1, -10, 0, 30)
        questTitle.Position = UDim2.new(0, 5, 0, 5)
        questTitle.BackgroundTransparency = 1
        questTitle.Text = quest.Name or "Quest " .. i
        questTitle.TextColor3 = Color3.new(1, 1, 1)
        questTitle.TextXAlignment = Enum.TextXAlignment.Left
        questTitle.TextScaled = true
        questTitle.Font = Enum.Font.SourceSansBold
        questTitle.Parent = questFrame
        
        -- Quest description
        local questDesc = Instance.new("TextLabel")
        questDesc.Name = "QuestDesc"
        questDesc.Size = UDim2.new(1, -10, 0, 40)
        questDesc.Position = UDim2.new(0, 5, 0, 35)
        questDesc.BackgroundTransparency = 1
        questDesc.Text = quest.Description or "No description available"
        questDesc.TextColor3 = Color3.new(0.8, 0.8, 0.8)
        questDesc.TextXAlignment = Enum.TextXAlignment.Left
        questDesc.TextScaled = true
        questDesc.Font = Enum.Font.SourceSans
        questDesc.Parent = questFrame
        
        -- Quest progress
        local questProgress = Instance.new("TextLabel")
        questProgress.Name = "QuestProgress"
        questProgress.Size = UDim2.new(1, -10, 0, 20)
        questProgress.Position = UDim2.new(0, 5, 0, 75)
        questProgress.BackgroundTransparency = 1
        questProgress.Text = "Progress: 0/1"
        questProgress.TextColor3 = Color3.new(0.6, 0.6, 0.6)
        questProgress.TextXAlignment = Enum.TextXAlignment.Left
        questProgress.TextScaled = true
        questProgress.Font = Enum.Font.SourceSans
        questProgress.Parent = questFrame
    end
end

-- Handle input
function UIManager.HandleInput(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.I then
        if uiState.InventoryOpen then
            UIManager.CloseInventory()
        else
            UIManager.OpenInventory()
        end
    elseif input.KeyCode == Enum.KeyCode.C then
        if uiState.CharacterMenuOpen then
            UIManager.CloseCharacterMenu()
        else
            UIManager.OpenCharacterMenu()
        end
    elseif input.KeyCode == Enum.KeyCode.Q then
        if uiState.QuestLogOpen then
            UIManager.CloseQuestLog()
        else
            UIManager.OpenQuestLog()
        end
    elseif input.KeyCode == Enum.KeyCode.Escape then
        -- Close all UIs
        UIManager.CloseInventory()
        UIManager.CloseCharacterMenu()
        UIManager.CloseQuestLog()
    end
end

-- Initialize UI
function UIManager.Initialize()
    UIManager.CreateInventoryGUI()
    UIManager.CreateCharacterMenuGUI()
    UIManager.CreateQuestLogGUI()
end

-- Connect input
UserInputService.InputBegan:Connect(UIManager.HandleInput)

-- Initialize
UIManager.Initialize()

-- Export the module
_G.RPG_UIManager = UIManager
return UIManager
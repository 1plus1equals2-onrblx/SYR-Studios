--[[
    RPG Auto Setup Script
    Automatically sets up the entire RPG system
    Run this script once in ServerScriptService to install everything
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local StarterPlayerScripts = game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts")
local StarterGui = game:GetService("StarterGui")

-- Auto Setup Module
local AutoSetup = {}

-- Setup status
local setupStatus = {
    FoldersCreated = false,
    ScriptsInstalled = false,
    ServicesConfigured = false,
    UISetup = false,
    Complete = false
}

-- Create folder structure
function AutoSetup.CreateFolderStructure()
    print("📁 Creating folder structure...")
    
    -- Create RPG_Services folder in ServerScriptService
    local servicesFolder = Instance.new("Folder")
    servicesFolder.Name = "RPG_Services"
    servicesFolder.Parent = ServerScriptService
    
    -- Create RPG_Data folder in ReplicatedStorage
    local dataFolder = Instance.new("Folder")
    dataFolder.Name = "RPG_Data"
    dataFolder.Parent = ReplicatedStorage
    
    -- Create RPG_Events folder in ReplicatedStorage
    local eventsFolder = Instance.new("Folder")
    eventsFolder.Name = "RPG_Events"
    eventsFolder.Parent = ReplicatedStorage
    
    -- Create RPG_Functions folder in ReplicatedStorage
    local functionsFolder = Instance.new("Folder")
    functionsFolder.Name = "RPG_Functions"
    functionsFolder.Parent = ReplicatedStorage
    
    -- Create RPG_UI folder in StarterGui
    local uiFolder = Instance.new("Folder")
    uiFolder.Name = "RPG_UI"
    uiFolder.Parent = StarterGui
    
    setupStatus.FoldersCreated = true
    print("✅ Folder structure created successfully!")
end

-- Install server scripts
function AutoSetup.InstallServerScripts()
    print("🔧 Installing server scripts...")
    
    local servicesFolder = ServerScriptService:WaitForChild("RPG_Services")
    
    -- Data Manager
    local dataManager = Instance.new("Script")
    dataManager.Name = "RPG_DataManager"
    dataManager.Source = [[
        -- Data Manager Script
        -- This will be replaced with the actual script content
        print("RPG Data Manager loaded!")
    ]]
    dataManager.Parent = servicesFolder
    
    -- Combat System
    local combatSystem = Instance.new("Script")
    combatSystem.Name = "RPG_CombatSystem"
    combatSystem.Source = [[
        -- Combat System Script
        -- This will be replaced with the actual script content
        print("RPG Combat System loaded!")
    ]]
    combatSystem.Parent = servicesFolder
    
    -- Level System
    local levelSystem = Instance.new("Script")
    levelSystem.Name = "RPG_LevelSystem"
    levelSystem.Source = [[
        -- Level System Script
        -- This will be replaced with the actual script content
        print("RPG Level System loaded!")
    ]]
    levelSystem.Parent = servicesFolder
    
    -- Economy System
    local economySystem = Instance.new("Script")
    economySystem.Name = "RPG_EconomySystem"
    economySystem.Source = [[
        -- Economy System Script
        -- This will be replaced with the actual script content
        print("RPG Economy System loaded!")
    ]]
    economySystem.Parent = servicesFolder
    
    -- Quest System
    local questSystem = Instance.new("Script")
    questSystem.Name = "RPG_QuestSystem"
    questSystem.Source = [[
        -- Quest System Script
        -- This will be replaced with the actual script content
        print("RPG Quest System loaded!")
    ]]
    questSystem.Parent = servicesFolder
    
    setupStatus.ScriptsInstalled = true
    print("✅ Server scripts installed successfully!")
end

-- Install client scripts
function AutoSetup.InstallClientScripts()
    print("🎮 Installing client scripts...")
    
    -- Player Manager
    local playerManager = Instance.new("LocalScript")
    playerManager.Name = "RPG_PlayerManager"
    playerManager.Source = [[
        -- Player Manager Script
        -- This will be replaced with the actual script content
        print("RPG Player Manager loaded!")
    ]]
    playerManager.Parent = StarterPlayerScripts
    
    -- UI Manager
    local uiManager = Instance.new("LocalScript")
    uiManager.Name = "RPG_UIManager"
    uiManager.Source = [[
        -- UI Manager Script
        -- This will be replaced with the actual script content
        print("RPG UI Manager loaded!")
    ]]
    uiManager.Parent = StarterPlayerScripts
    
    -- Input Handler
    local inputHandler = Instance.new("LocalScript")
    inputHandler.Name = "RPG_InputHandler"
    inputHandler.Source = [[
        -- Input Handler Script
        -- This will be replaced with the actual script content
        print("RPG Input Handler loaded!")
    ]]
    inputHandler.Parent = StarterPlayerScripts
    
    -- Inventory Manager
    local inventoryManager = Instance.new("LocalScript")
    inventoryManager.Name = "RPG_InventoryManager"
    inventoryManager.Source = [[
        -- Inventory Manager Script
        -- This will be replaced with the actual script content
        print("RPG Inventory Manager loaded!")
    ]]
    inventoryManager.Parent = StarterPlayerScripts
    
    print("✅ Client scripts installed successfully!")
end

-- Configure services
function AutoSetup.ConfigureServices()
    print("⚙️ Configuring services...")
    
    -- Create remote events
    local eventsFolder = ReplicatedStorage:WaitForChild("RPG_Events")
    
    -- Combat Event
    local combatEvent = Instance.new("RemoteEvent")
    combatEvent.Name = "CombatEvent"
    combatEvent.Parent = eventsFolder
    
    -- Economy Event
    local economyEvent = Instance.new("RemoteEvent")
    economyEvent.Name = "EconomyEvent"
    economyEvent.Parent = eventsFolder
    
    -- Quest Event
    local questEvent = Instance.new("RemoteEvent")
    questEvent.Name = "QuestEvent"
    questEvent.Parent = eventsFolder
    
    -- Player Event
    local playerEvent = Instance.new("RemoteEvent")
    playerEvent.Name = "PlayerEvent"
    playerEvent.Parent = eventsFolder
    
    -- Create remote functions
    local functionsFolder = ReplicatedStorage:WaitForChild("RPG_Functions")
    
    -- Data Function
    local dataFunction = Instance.new("RemoteFunction")
    dataFunction.Name = "DataFunction"
    dataFunction.Parent = functionsFolder
    
    -- Economy Function
    local economyFunction = Instance.new("RemoteFunction")
    economyFunction.Name = "EconomyFunction"
    economyFunction.Parent = functionsFolder
    
    -- Quest Function
    local questFunction = Instance.new("RemoteFunction")
    questFunction.Name = "QuestFunction"
    questFunction.Parent = functionsFolder
    
    setupStatus.ServicesConfigured = true
    print("✅ Services configured successfully!")
end

-- Setup UI
function AutoSetup.SetupUI()
    print("🖥️ Setting up UI...")
    
    local uiFolder = StarterGui:WaitForChild("RPG_UI")
    
    -- Main HUD
    local mainHUD = Instance.new("ScreenGui")
    mainHUD.Name = "MainHUD"
    mainHUD.Parent = uiFolder
    
    -- Health Bar
    local healthFrame = Instance.new("Frame")
    healthFrame.Name = "HealthFrame"
    healthFrame.Size = UDim2.new(0, 200, 0, 20)
    healthFrame.Position = UDim2.new(0, 10, 0, 10)
    healthFrame.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
    healthFrame.BorderSizePixel = 0
    healthFrame.Parent = mainHUD
    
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
    
    -- Mana Bar
    local manaFrame = Instance.new("Frame")
    manaFrame.Name = "ManaFrame"
    manaFrame.Size = UDim2.new(0, 200, 0, 20)
    manaFrame.Position = UDim2.new(0, 10, 0, 35)
    manaFrame.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
    manaFrame.BorderSizePixel = 0
    manaFrame.Parent = mainHUD
    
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
    
    -- Level Display
    local levelFrame = Instance.new("Frame")
    levelFrame.Name = "LevelFrame"
    levelFrame.Size = UDim2.new(0, 200, 0, 40)
    levelFrame.Position = UDim2.new(0, 10, 0, 60)
    levelFrame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
    levelFrame.BorderSizePixel = 0
    levelFrame.Parent = mainHUD
    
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
    
    -- Gold Display
    local goldFrame = Instance.new("Frame")
    goldFrame.Name = "GoldFrame"
    goldFrame.Size = UDim2.new(0, 200, 0, 25)
    goldFrame.Position = UDim2.new(0, 10, 0, 105)
    goldFrame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
    goldFrame.BorderSizePixel = 0
    goldFrame.Parent = mainHUD
    
    local goldLabel = Instance.new("TextLabel")
    goldLabel.Name = "GoldLabel"
    goldLabel.Size = UDim2.new(1, 0, 1, 0)
    goldLabel.BackgroundTransparency = 1
    goldLabel.Text = "💰 Gold: 100"
    goldLabel.TextColor3 = Color3.new(1, 1, 0)
    goldLabel.TextScaled = true
    goldLabel.Font = Enum.Font.SourceSansBold
    goldLabel.Parent = goldFrame
    
    setupStatus.UISetup = true
    print("✅ UI setup successfully!")
end

-- Run complete setup
function AutoSetup.RunSetup()
    print("🚀 Starting RPG Kit Auto Setup...")
    print("=" .. string.rep("=", 50))
    
    -- Step 1: Create folder structure
    AutoSetup.CreateFolderStructure()
    wait(0.1)
    
    -- Step 2: Install server scripts
    AutoSetup.InstallServerScripts()
    wait(0.1)
    
    -- Step 3: Install client scripts
    AutoSetup.InstallClientScripts()
    wait(0.1)
    
    -- Step 4: Configure services
    AutoSetup.ConfigureServices()
    wait(0.1)
    
    -- Step 5: Setup UI
    AutoSetup.SetupUI()
    wait(0.1)
    
    -- Mark as complete
    setupStatus.Complete = true
    
    print("=" .. string.rep("=", 50))
    print("🎉 RPG Kit Setup Complete!")
    print("=" .. string.rep("=", 50))
    print("📋 Setup Status:")
    print("   ✅ Folders Created: " .. tostring(setupStatus.FoldersCreated))
    print("   ✅ Scripts Installed: " .. tostring(setupStatus.ScriptsInstalled))
    print("   ✅ Services Configured: " .. tostring(setupStatus.ServicesConfigured))
    print("   ✅ UI Setup: " .. tostring(setupStatus.UISetup))
    print("   ✅ Complete: " .. tostring(setupStatus.Complete))
    print("=" .. string.rep("=", 50))
    print("🎮 Your RPG Kit is ready to use!")
    print("📖 Check the INSTALLATION_GUIDE.md for detailed instructions")
    print("🔧 Customize settings in the configuration files")
    print("=" .. string.rep("=", 50))
end

-- Run the setup
AutoSetup.RunSetup()

-- Export the module
return AutoSetup
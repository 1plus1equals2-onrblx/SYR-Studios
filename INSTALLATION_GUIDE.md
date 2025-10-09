# 🎮 Custom RPG Kit - Complete Installation Guide

## 📋 Table of Contents
1. [Quick Start (5 minutes)](#quick-start)
2. [Detailed Installation](#detailed-installation)
3. [Configuration](#configuration)
4. [Testing & Troubleshooting](#testing--troubleshooting)
5. [System Overview](#system-overview)

---

## 🚀 Quick Start (5 minutes)

### Method 1: Auto-Setup (Recommended)
1. **Open Roblox Studio**
2. **Create a new place** or open existing one
3. **Copy the `RPG_AutoSetup.lua` script** from the Scripts folder
4. **Paste it into ServerScriptService**
5. **Run the game** (F5) - everything will be set up automatically!
6. **Check the Output** for setup confirmation

### Method 2: Manual Installation
Follow the detailed steps below for manual installation.

---

## 📁 Detailed Installation

### Step 1: Create Folder Structure

#### In ServerScriptService:
```
📁 ServerScriptService/
├── 📄 RPG_DataManager.lua
├── 📄 RPG_CombatSystem.lua
├── 📄 RPG_QuestManager.lua
├── 📄 RPG_EconomySystem.lua
└── 📄 RPG_LevelSystem.lua
```

#### In StarterPlayerScripts:
```
📁 StarterPlayerScripts/
├── 📄 RPG_PlayerManager.lua
├── 📄 RPG_UIManager.lua
├── 📄 RPG_InputHandler.lua
└── 📄 RPG_InventoryManager.lua
```

#### In ReplicatedStorage:
```
📁 ReplicatedStorage/
├── 📁 RPG_Data/
│   ├── 📄 PlayerStats.lua
│   ├── 📄 ItemDatabase.lua
│   └── 📄 QuestDatabase.lua
├── 📁 RPG_Events/
│   ├── 📄 RemoteEvents.lua
│   └── 📄 RemoteFunctions.lua
└── 📄 RPG_SharedData.lua
```

#### In StarterGui:
```
📁 StarterGui/
└── 📁 RPG_UI/
    ├── 📄 MainHUD.lua
    ├── 📄 InventoryGUI.lua
    ├── 📄 CharacterGUI.lua
    └── 📄 QuestGUI.lua
```

### Step 2: Copy Scripts
1. **Copy each script** from the Scripts folder
2. **Paste into the correct location** as shown above
3. **Ensure proper naming** - exact names are important!

### Step 3: Configure Services
1. **Open ServerScriptService**
2. **Right-click** → Insert Object → Folder
3. **Name it "RPG_Services"**
4. **Move all RPG scripts** into this folder

---

## ⚙️ Configuration

### Basic Settings
Edit `RPG_Config.lua` in ReplicatedStorage/RPG_Data/:

```lua
-- Player Settings
MAX_LEVEL = 100
BASE_EXP_REQUIRED = 100
EXP_MULTIPLIER = 1.5

-- Combat Settings
BASE_DAMAGE = 10
CRITICAL_CHANCE = 0.1
DODGE_CHANCE = 0.05

-- Economy Settings
STARTING_GOLD = 100
GOLD_MULTIPLIER = 1.0
```

### UI Customization
- **Colors**: Edit the Color3 values in UI scripts
- **Positioning**: Modify the Position and Size properties
- **Themes**: Change the Style property for different looks

---

## 🧪 Testing & Troubleshooting

### System Check
1. **Run the game** (F5)
2. **Check the Output** for any error messages
3. **Look for "RPG System Initialized"** message
4. **Test basic functions**:
   - Open inventory (I key)
   - Open character menu (C key)
   - Open quest log (Q key)

### Common Issues

#### "Script not found" Error
- **Solution**: Check script names are exactly correct
- **Check**: Scripts are in the right folders

#### "RemoteEvent not found" Error
- **Solution**: Ensure RemoteEvents.lua is in ReplicatedStorage/RPG_Events/
- **Check**: Scripts are loaded in correct order

#### UI Not Appearing
- **Solution**: Check StarterGui folder structure
- **Check**: UI scripts are properly named

#### Data Not Saving
- **Solution**: Verify DataStore is enabled
- **Check**: DataManager script is running

### Performance Tips
- **Limit UI updates** to 60 FPS
- **Use object pooling** for frequent spawns
- **Optimize loops** in combat calculations

---

## 🎮 System Overview

### Core Systems
- **Character System**: Stats, leveling, experience
- **Combat System**: Damage, weapons, health
- **Inventory System**: Items, equipment, storage
- **Quest System**: Objectives, rewards, progression
- **Economy System**: Gold, shops, trading

### Controls
- **I Key**: Open/Close Inventory
- **C Key**: Open/Close Character Menu
- **Q Key**: Open/Close Quest Log
- **E Key**: Interact with NPCs/Objects
- **Left Click**: Attack/Use item
- **Right Click**: Block/Defend

### Features
- **Multiplayer Support**: All systems work with multiple players
- **Data Persistence**: Player progress saves automatically
- **Modular Design**: Easy to add new features
- **Performance Optimized**: Smooth gameplay experience

---

## 📞 Support

### Getting Help
1. **Check the Output** for error messages
2. **Read the troubleshooting section** above
3. **Verify installation** follows the guide exactly
4. **Test in a new place** if issues persist

### Customization
- **Edit configuration files** for basic changes
- **Modify scripts** for advanced customization
- **Add new features** using the existing framework

---

## 🎯 Next Steps

1. **Test all systems** thoroughly
2. **Customize settings** to your liking
3. **Add your own content** (items, quests, etc.)
4. **Expand with new features** as needed

**Happy RPG Building! 🎮**
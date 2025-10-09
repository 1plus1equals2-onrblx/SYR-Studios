--[[
    Item Database Module
    Contains all item definitions and properties
]]

local ItemDatabase = {}

-- Item types
ItemDatabase.ItemTypes = {
    WEAPON = "Weapon",
    ARMOR = "Armor",
    ACCESSORY = "Accessory",
    CONSUMABLE = "Consumable",
    MATERIAL = "Material",
    QUEST = "Quest"
}

-- Item rarities
ItemDatabase.ItemRarities = {
    COMMON = "Common",
    UNCOMMON = "Uncommon",
    RARE = "Rare",
    EPIC = "Epic",
    LEGENDARY = "Legendary",
    MYTHIC = "Mythic"
}

-- Rarity colors
ItemDatabase.RarityColors = {
    [ItemDatabase.ItemRarities.COMMON] = Color3.new(0.8, 0.8, 0.8), -- White
    [ItemDatabase.ItemRarities.UNCOMMON] = Color3.new(0.2, 0.8, 0.2), -- Green
    [ItemDatabase.ItemRarities.RARE] = Color3.new(0.2, 0.2, 0.8), -- Blue
    [ItemDatabase.ItemRarities.EPIC] = Color3.new(0.8, 0.2, 0.8), -- Purple
    [ItemDatabase.ItemRarities.LEGENDARY] = Color3.new(0.8, 0.8, 0.2), -- Gold
    [ItemDatabase.ItemRarities.MYTHIC] = Color3.new(0.8, 0.4, 0.2) -- Orange
}

-- Item database
ItemDatabase.Items = {
    -- Weapons
    ["Wooden Sword"] = {
        Name = "Wooden Sword",
        Type = ItemDatabase.ItemTypes.WEAPON,
        Rarity = ItemDatabase.ItemRarities.COMMON,
        Price = 50,
        Level = 1,
        Stats = {
            Damage = 15,
            Speed = 1.0
        },
        Description = "A basic wooden sword. Not very effective, but better than nothing.",
        Icon = "rbxasset://textures/ui/GuiImagePlaceholder.png"
    },
    
    ["Iron Sword"] = {
        Name = "Iron Sword",
        Type = ItemDatabase.ItemTypes.WEAPON,
        Rarity = ItemDatabase.ItemRarities.UNCOMMON,
        Price = 150,
        Level = 5,
        Stats = {
            Damage = 25,
            Speed = 1.1
        },
        Description = "A sturdy iron sword. Reliable and well-balanced.",
        Icon = "rbxasset://textures/ui/GuiImagePlaceholder.png"
    },
    
    ["Steel Sword"] = {
        Name = "Steel Sword",
        Type = ItemDatabase.ItemTypes.WEAPON,
        Rarity = ItemDatabase.ItemRarities.RARE,
        Price = 400,
        Level = 10,
        Stats = {
            Damage = 40,
            Speed = 1.2
        },
        Description = "A well-crafted steel sword. Sharp and durable.",
        Icon = "rbxasset://textures/ui/GuiImagePlaceholder.png"
    },
    
    ["Dragon Sword"] = {
        Name = "Dragon Sword",
        Type = ItemDatabase.ItemTypes.WEAPON,
        Rarity = ItemDatabase.ItemRarities.LEGENDARY,
        Price = 1000,
        Level = 20,
        Stats = {
            Damage = 75,
            Speed = 1.5,
            CriticalChance = 0.1
        },
        Description = "A legendary sword forged from dragon scales. Burns with inner fire.",
        Icon = "rbxasset://textures/ui/GuiImagePlaceholder.png"
    },
    
    -- Armor
    ["Leather Armor"] = {
        Name = "Leather Armor",
        Type = ItemDatabase.ItemTypes.ARMOR,
        Rarity = ItemDatabase.ItemRarities.COMMON,
        Price = 75,
        Level = 1,
        Stats = {
            Defense = 10,
            Speed = 0.9
        },
        Description = "Basic leather armor. Provides minimal protection.",
        Icon = "rbxasset://textures/ui/GuiImagePlaceholder.png"
    },
    
    ["Chain Mail"] = {
        Name = "Chain Mail",
        Type = ItemDatabase.ItemTypes.ARMOR,
        Rarity = ItemDatabase.ItemRarities.UNCOMMON,
        Price = 200,
        Level = 5,
        Stats = {
            Defense = 20,
            Speed = 0.8
        },
        Description = "Interlocked metal rings provide good protection.",
        Icon = "rbxasset://textures/ui/GuiImagePlaceholder.png"
    },
    
    ["Plate Armor"] = {
        Name = "Plate Armor",
        Type = ItemDatabase.ItemTypes.ARMOR,
        Rarity = ItemDatabase.ItemRarities.RARE,
        Price = 500,
        Level = 10,
        Stats = {
            Defense = 35,
            Speed = 0.7
        },
        Description = "Heavy metal plates offer excellent protection.",
        Icon = "rbxasset://textures/ui/GuiImagePlaceholder.png"
    },
    
    ["Dragon Armor"] = {
        Name = "Dragon Armor",
        Type = ItemDatabase.ItemTypes.ARMOR,
        Rarity = ItemDatabase.ItemRarities.LEGENDARY,
        Price = 1500,
        Level = 20,
        Stats = {
            Defense = 60,
            Speed = 0.8,
            FireResistance = 0.5
        },
        Description = "Armor crafted from dragon scales. Resistant to fire.",
        Icon = "rbxasset://textures/ui/GuiImagePlaceholder.png"
    },
    
    -- Accessories
    ["Ring of Strength"] = {
        Name = "Ring of Strength",
        Type = ItemDatabase.ItemTypes.ACCESSORY,
        Rarity = ItemDatabase.ItemRarities.RARE,
        Price = 300,
        Level = 8,
        Stats = {
            Strength = 5
        },
        Description = "A magical ring that increases physical strength.",
        Icon = "rbxasset://textures/ui/GuiImagePlaceholder.png"
    },
    
    ["Amulet of Defense"] = {
        Name = "Amulet of Defense",
        Type = ItemDatabase.ItemTypes.ACCESSORY,
        Rarity = ItemDatabase.ItemRarities.RARE,
        Price = 350,
        Level = 8,
        Stats = {
            Defense = 5
        },
        Description = "A protective amulet that enhances defense.",
        Icon = "rbxasset://textures/ui/GuiImagePlaceholder.png"
    },
    
    ["Boots of Speed"] = {
        Name = "Boots of Speed",
        Type = ItemDatabase.ItemTypes.ACCESSORY,
        Rarity = ItemDatabase.ItemRarities.UNCOMMON,
        Price = 200,
        Level = 5,
        Stats = {
            Speed = 10
        },
        Description = "Magical boots that increase movement speed.",
        Icon = "rbxasset://textures/ui/GuiImagePlaceholder.png"
    },
    
    -- Consumables
    ["Health Potion"] = {
        Name = "Health Potion",
        Type = ItemDatabase.ItemTypes.CONSUMABLE,
        Rarity = ItemDatabase.ItemRarities.COMMON,
        Price = 25,
        Level = 1,
        Stats = {
            Heal = 50
        },
        Description = "Restores 50 health points when consumed.",
        Icon = "rbxasset://textures/ui/GuiImagePlaceholder.png",
        Consumable = true
    },
    
    ["Mana Potion"] = {
        Name = "Mana Potion",
        Type = ItemDatabase.ItemTypes.CONSUMABLE,
        Rarity = ItemDatabase.ItemRarities.COMMON,
        Price = 30,
        Level = 1,
        Stats = {
            Mana = 50
        },
        Description = "Restores 50 mana points when consumed.",
        Icon = "rbxasset://textures/ui/GuiImagePlaceholder.png",
        Consumable = true
    },
    
    ["Greater Health Potion"] = {
        Name = "Greater Health Potion",
        Type = ItemDatabase.ItemTypes.CONSUMABLE,
        Rarity = ItemDatabase.ItemRarities.UNCOMMON,
        Price = 75,
        Level = 5,
        Stats = {
            Heal = 150
        },
        Description = "Restores 150 health points when consumed.",
        Icon = "rbxasset://textures/ui/GuiImagePlaceholder.png",
        Consumable = true
    },
    
    ["Greater Mana Potion"] = {
        Name = "Greater Mana Potion",
        Type = ItemDatabase.ItemTypes.CONSUMABLE,
        Rarity = ItemDatabase.ItemRarities.UNCOMMON,
        Price = 90,
        Level = 5,
        Stats = {
            Mana = 150
        },
        Description = "Restores 150 mana points when consumed.",
        Icon = "rbxasset://textures/ui/GuiImagePlaceholder.png",
        Consumable = true
    }
}

-- Get item info
function ItemDatabase.GetItemInfo(itemName)
    return ItemDatabase.Items[itemName]
end

-- Get items by type
function ItemDatabase.GetItemsByType(itemType)
    local items = {}
    
    for name, item in pairs(ItemDatabase.Items) do
        if item.Type == itemType then
            items[name] = item
        end
    end
    
    return items
end

-- Get items by rarity
function ItemDatabase.GetItemsByRarity(rarity)
    local items = {}
    
    for name, item in pairs(ItemDatabase.Items) do
        if item.Rarity == rarity then
            items[name] = item
        end
    end
    
    return items
end

-- Get items by level
function ItemDatabase.GetItemsByLevel(level)
    local items = {}
    
    for name, item in pairs(ItemDatabase.Items) do
        if item.Level <= level then
            items[name] = item
        end
    end
    
    return items
end

-- Get rarity color
function ItemDatabase.GetRarityColor(rarity)
    return ItemDatabase.RarityColors[rarity] or Color3.new(1, 1, 1)
end

-- Check if item exists
function ItemDatabase.ItemExists(itemName)
    return ItemDatabase.Items[itemName] ~= nil
end

-- Get item price
function ItemDatabase.GetItemPrice(itemName)
    local item = ItemDatabase.GetItemInfo(itemName)
    return item and item.Price or 0
end

-- Get item level requirement
function ItemDatabase.GetItemLevelRequirement(itemName)
    local item = ItemDatabase.GetItemInfo(itemName)
    return item and item.Level or 1
end

-- Check if player can use item
function ItemDatabase.CanPlayerUseItem(itemName, playerLevel)
    local item = ItemDatabase.GetItemInfo(itemName)
    if not item then return false end
    
    return playerLevel >= item.Level
end

-- Get item stats
function ItemDatabase.GetItemStats(itemName)
    local item = ItemDatabase.GetItemInfo(itemName)
    return item and item.Stats or {}
end

-- Get item description
function ItemDatabase.GetItemDescription(itemName)
    local item = ItemDatabase.GetItemInfo(itemName)
    return item and item.Description or "No description available"
end

-- Get item icon
function ItemDatabase.GetItemIcon(itemName)
    local item = ItemDatabase.GetItemInfo(itemName)
    return item and item.Icon or "rbxasset://textures/ui/GuiImagePlaceholder.png"
end

-- Check if item is consumable
function ItemDatabase.IsConsumable(itemName)
    local item = ItemDatabase.GetItemInfo(itemName)
    return item and item.Consumable or false
end

-- Get all item names
function ItemDatabase.GetAllItemNames()
    local names = {}
    
    for name, _ in pairs(ItemDatabase.Items) do
        table.insert(names, name)
    end
    
    return names
end

-- Get item count
function ItemDatabase.GetItemCount()
    local count = 0
    
    for _ in pairs(ItemDatabase.Items) do
        count = count + 1
    end
    
    return count
end

return ItemDatabase
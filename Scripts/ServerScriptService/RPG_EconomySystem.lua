--[[
    RPG Economy System
    Enhanced economy system with shops, trading, and market mechanics
    Based on Evercyan's system but with more features
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Wait for shared data
local sharedData = ReplicatedStorage:WaitForChild("RPG_Data")
local playerStats = sharedData:WaitForChild("PlayerStats")

-- Wait for remote events
local remoteEvents = ReplicatedStorage:WaitForChild("RPG_Events")
local economyEvent = remoteEvents:WaitForChild("EconomyEvent")

-- Economy System Module
local EconomySystem = {}

-- Economy settings
local ECONOMY_SETTINGS = {
    STARTING_GOLD = 100,
    GOLD_MULTIPLIER = 1.0,
    MAX_GOLD = 999999,
    TAX_RATE = 0.05, -- 5% tax on trades
    MIN_TRADE_AMOUNT = 1,
    MAX_TRADE_AMOUNT = 10000
}

-- Item database (simplified version)
local ITEM_DATABASE = {
    -- Weapons
    ["Wooden Sword"] = {Type = "Weapon", Rarity = "Common", Price = 50, Stats = {Damage = 15}},
    ["Iron Sword"] = {Type = "Weapon", Rarity = "Uncommon", Price = 150, Stats = {Damage = 25}},
    ["Steel Sword"] = {Type = "Weapon", Rarity = "Rare", Price = 400, Stats = {Damage = 40}},
    ["Dragon Sword"] = {Type = "Weapon", Rarity = "Legendary", Price = 1000, Stats = {Damage = 75}},
    
    -- Armor
    ["Leather Armor"] = {Type = "Armor", Rarity = "Common", Price = 75, Stats = {Defense = 10}},
    ["Chain Mail"] = {Type = "Armor", Rarity = "Uncommon", Price = 200, Stats = {Defense = 20}},
    ["Plate Armor"] = {Type = "Armor", Rarity = "Rare", Price = 500, Stats = {Defense = 35}},
    ["Dragon Armor"] = {Type = "Armor", Rarity = "Legendary", Price = 1500, Stats = {Defense = 60}},
    
    -- Potions
    ["Health Potion"] = {Type = "Consumable", Rarity = "Common", Price = 25, Stats = {Heal = 50}},
    ["Mana Potion"] = {Type = "Consumable", Rarity = "Common", Price = 30, Stats = {Mana = 50}},
    ["Greater Health Potion"] = {Type = "Consumable", Rarity = "Uncommon", Price = 75, Stats = {Heal = 150}},
    ["Greater Mana Potion"] = {Type = "Consumable", Rarity = "Uncommon", Price = 90, Stats = {Mana = 150}},
    
    -- Accessories
    ["Ring of Strength"] = {Type = "Accessory", Rarity = "Rare", Price = 300, Stats = {Strength = 5}},
    ["Amulet of Defense"] = {Type = "Accessory", Rarity = "Rare", Price = 350, Stats = {Defense = 5}},
    ["Boots of Speed"] = {Type = "Accessory", Rarity = "Uncommon", Price = 200, Stats = {Speed = 10}}
}

-- Shop configurations
local SHOPS = {
    ["Weapon Shop"] = {
        Items = {"Wooden Sword", "Iron Sword", "Steel Sword", "Dragon Sword"},
        Discount = 0.0 -- No discount
    },
    ["Armor Shop"] = {
        Items = {"Leather Armor", "Chain Mail", "Plate Armor", "Dragon Armor"},
        Discount = 0.0
    },
    ["Potion Shop"] = {
        Items = {"Health Potion", "Mana Potion", "Greater Health Potion", "Greater Mana Potion"},
        Discount = 0.1 -- 10% discount
    },
    ["Accessory Shop"] = {
        Items = {"Ring of Strength", "Amulet of Defense", "Boots of Speed"},
        Discount = 0.05 -- 5% discount
    }
}

-- Get item info
function EconomySystem.GetItemInfo(itemName)
    return ITEM_DATABASE[itemName]
end

-- Get shop info
function EconomySystem.GetShopInfo(shopName)
    return SHOPS[shopName]
end

-- Calculate item price
function EconomySystem.CalculateItemPrice(itemName, shopName)
    local itemInfo = EconomySystem.GetItemInfo(itemName)
    if not itemInfo then return 0 end
    
    local basePrice = itemInfo.Price
    local shopInfo = EconomySystem.GetShopInfo(shopName)
    local discount = shopInfo and shopInfo.Discount or 0
    
    return math.floor(basePrice * (1 - discount))
end

-- Buy item
function EconomySystem.BuyItem(player, itemName, quantity, shopName)
    local playerData = _G.RPG_DataManager.GetPlayerData(player)
    if not playerData then return false, "Player data not found" end
    
    local itemInfo = EconomySystem.GetItemInfo(itemName)
    if not itemInfo then return false, "Item not found" end
    
    local price = EconomySystem.CalculateItemPrice(itemName, shopName)
    local totalCost = price * quantity
    
    -- Check if player has enough gold
    if playerData.Gold < totalCost then
        return false, "Not enough gold! Need " .. totalCost .. " gold, have " .. playerData.Gold
    end
    
    -- Check if player has space in inventory
    if not playerData.Inventory then
        playerData.Inventory = {}
    end
    
    if #playerData.Inventory >= 50 then -- Max inventory size
        return false, "Inventory is full!"
    end
    
    -- Deduct gold
    _G.RPG_DataManager.SpendGold(player, totalCost)
    
    -- Add item to inventory
    local item = {
        Name = itemName,
        Quantity = quantity,
        Rarity = itemInfo.Rarity,
        Stats = itemInfo.Stats,
        Type = itemInfo.Type
    }
    
    table.insert(playerData.Inventory, item)
    
    -- Update player data
    _G.RPG_DataManager.UpdatePlayerData(player, {
        Inventory = playerData.Inventory
    })
    
    print("🛒 " .. player.Name .. " bought " .. quantity .. "x " .. itemName .. " for " .. totalCost .. " gold!")
    return true, "Successfully bought " .. quantity .. "x " .. itemName
end

-- Sell item
function EconomySystem.SellItem(player, itemIndex, quantity)
    local playerData = _G.RPG_DataManager.GetPlayerData(player)
    if not playerData then return false, "Player data not found" end
    
    if not playerData.Inventory or not playerData.Inventory[itemIndex] then
        return false, "Item not found in inventory"
    end
    
    local item = playerData.Inventory[itemIndex]
    local itemInfo = EconomySystem.GetItemInfo(item.Name)
    if not itemInfo then return false, "Item info not found" end
    
    -- Calculate sell price (50% of buy price)
    local sellPrice = math.floor(itemInfo.Price * 0.5 * quantity)
    
    -- Remove item from inventory
    if item.Quantity <= quantity then
        table.remove(playerData.Inventory, itemIndex)
    else
        item.Quantity = item.Quantity - quantity
    end
    
    -- Add gold
    _G.RPG_DataManager.AddGold(player, sellPrice)
    
    -- Update player data
    _G.RPG_DataManager.UpdatePlayerData(player, {
        Inventory = playerData.Inventory
    })
    
    print("💰 " .. player.Name .. " sold " .. quantity .. "x " .. item.Name .. " for " .. sellPrice .. " gold!")
    return true, "Successfully sold " .. quantity .. "x " .. item.Name
end

-- Trade between players
function EconomySystem.TradeItems(player1, player2, item1, item2, gold1, gold2)
    local player1Data = _G.RPG_DataManager.GetPlayerData(player1)
    local player2Data = _G.RPG_DataManager.GetPlayerData(player2)
    
    if not player1Data or not player2Data then
        return false, "Player data not found"
    end
    
    -- Check if both players have enough gold
    if player1Data.Gold < gold1 or player2Data.Gold < gold2 then
        return false, "Not enough gold for trade"
    end
    
    -- Check if both players have the items
    if not EconomySystem.PlayerHasItem(player1, item1) or not EconomySystem.PlayerHasItem(player2, item2) then
        return false, "One or both players don't have the required items"
    end
    
    -- Execute trade
    -- Remove items and gold from both players
    EconomySystem.RemoveItemFromPlayer(player1, item1)
    EconomySystem.RemoveItemFromPlayer(player2, item2)
    _G.RPG_DataManager.SpendGold(player1, gold1)
    _G.RPG_DataManager.SpendGold(player2, gold2)
    
    -- Add items and gold to both players
    EconomySystem.AddItemToPlayer(player1, item2)
    EconomySystem.AddItemToPlayer(player2, item1)
    _G.RPG_DataManager.AddGold(player1, gold2)
    _G.RPG_DataManager.AddGold(player2, gold1)
    
    print("🤝 Trade completed between " .. player1.Name .. " and " .. player2.Name .. "!")
    return true, "Trade completed successfully"
end

-- Check if player has item
function EconomySystem.PlayerHasItem(player, itemName)
    local playerData = _G.RPG_DataManager.GetPlayerData(player)
    if not playerData or not playerData.Inventory then return false end
    
    for _, item in pairs(playerData.Inventory) do
        if item.Name == itemName then
            return true
        end
    end
    return false
end

-- Add item to player
function EconomySystem.AddItemToPlayer(player, itemName)
    local playerData = _G.RPG_DataManager.GetPlayerData(player)
    if not playerData then return false end
    
    if not playerData.Inventory then
        playerData.Inventory = {}
    end
    
    local item = {
        Name = itemName,
        Quantity = 1,
        Rarity = "Common"
    }
    
    table.insert(playerData.Inventory, item)
    return true
end

-- Remove item from player
function EconomySystem.RemoveItemFromPlayer(player, itemName)
    local playerData = _G.RPG_DataManager.GetPlayerData(player)
    if not playerData or not playerData.Inventory then return false end
    
    for i, item in pairs(playerData.Inventory) do
        if item.Name == itemName then
            table.remove(playerData.Inventory, i)
            return true
        end
    end
    return false
end

-- Get player's gold
function EconomySystem.GetPlayerGold(player)
    local playerData = _G.RPG_DataManager.GetPlayerData(player)
    return playerData and playerData.Gold or 0
end

-- Add gold to player
function EconomySystem.AddGold(player, amount)
    return _G.RPG_DataManager.AddGold(player, amount)
end

-- Handle remote events
economyEvent.OnServerEvent:Connect(function(player, action, ...)
    local args = {...}
    
    if action == "BuyItem" then
        local itemName, quantity, shopName = args[1], args[2], args[3]
        local success, message = EconomySystem.BuyItem(player, itemName, quantity, shopName)
        -- Send response back to client
        economyEvent:FireClient(player, "BuyItemResponse", success, message)
        
    elseif action == "SellItem" then
        local itemIndex, quantity = args[1], args[2]
        local success, message = EconomySystem.SellItem(player, itemIndex, quantity)
        economyEvent:FireClient(player, "SellItemResponse", success, message)
        
    elseif action == "GetShopInfo" then
        local shopName = args[1]
        local shopInfo = EconomySystem.GetShopInfo(shopName)
        economyEvent:FireClient(player, "ShopInfoResponse", shopInfo)
    end
end)

-- Export the module
_G.RPG_EconomySystem = EconomySystem
return EconomySystem
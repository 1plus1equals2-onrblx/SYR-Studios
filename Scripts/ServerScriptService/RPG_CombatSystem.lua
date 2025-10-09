--[[
    RPG Combat System
    Enhanced combat system with improved mechanics
    Based on Evercyan's combat but with better balance
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

-- Wait for shared data
local sharedData = ReplicatedStorage:WaitForChild("RPG_Data")
local playerStats = sharedData:WaitForChild("PlayerStats")

-- Wait for remote events
local remoteEvents = ReplicatedStorage:WaitForChild("RPG_Events")
local combatEvent = remoteEvents:WaitForChild("CombatEvent")

-- Combat System Module
local CombatSystem = {}

-- Combat settings
local COMBAT_SETTINGS = {
    BASE_DAMAGE = 10,
    CRITICAL_MULTIPLIER = 2.0,
    CRITICAL_CHANCE = 0.1,
    DODGE_CHANCE = 0.05,
    BLOCK_REDUCTION = 0.5,
    COMBAT_RANGE = 10,
    COMBAT_COOLDOWN = 1.0
}

-- Player combat states
local playerCombatStates = {}
local playerCooldowns = {}

-- Initialize player combat state
local function InitializePlayerCombat(player)
    playerCombatStates[player.UserId] = {
        InCombat = false,
        LastAttack = 0,
        Blocking = false,
        Target = nil
    }
    playerCooldowns[player.UserId] = {
        Attack = 0,
        Block = 0,
        Special = 0
    }
end

-- Calculate damage
function CombatSystem.CalculateDamage(attacker, target, baseDamage)
    local attackerData = _G.RPG_DataManager.GetPlayerData(attacker)
    local targetData = _G.RPG_DataManager.GetPlayerData(target)
    
    if not attackerData or not targetData then
        return 0
    end
    
    -- Base damage calculation
    local strength = attackerData.Strength or 10
    local defense = targetData.Defense or 10
    
    -- Damage formula: (Base + Strength) * (1 - Defense/200)
    local damage = (baseDamage + strength) * (1 - defense / 200)
    
    -- Critical hit chance
    local critChance = COMBAT_SETTINGS.CRITICAL_CHANCE
    if math.random() < critChance then
        damage = damage * COMBAT_SETTINGS.CRITICAL_MULTIPLIER
        print("💥 Critical hit! " .. attacker.Name .. " dealt " .. math.floor(damage) .. " damage!")
    end
    
    -- Blocking reduction
    if targetData.Blocking then
        damage = damage * (1 - COMBAT_SETTINGS.BLOCK_REDUCTION)
        print("🛡️ " .. target.Name .. " blocked! Damage reduced to " .. math.floor(damage))
    end
    
    -- Dodge chance
    local dodgeChance = COMBAT_SETTINGS.DODGE_CHANCE
    if math.random() < dodgeChance then
        damage = 0
        print("💨 " .. target.Name .. " dodged the attack!")
    end
    
    return math.max(0, math.floor(damage))
end

-- Deal damage to player
function CombatSystem.DealDamage(attacker, target, damage)
    local targetData = _G.RPG_DataManager.GetPlayerData(target)
    if not targetData then return false end
    
    -- Reduce health
    targetData.Health = math.max(0, targetData.Health - damage)
    
    -- Update player stats
    _G.RPG_DataManager.UpdatePlayerData(target, {
        Health = targetData.Health
    })
    
    -- Check if player died
    if targetData.Health <= 0 then
        CombatSystem.HandlePlayerDeath(target)
    end
    
    -- Show damage numbers (if enabled)
    if targetData.Settings.ShowDamageNumbers then
        CombatSystem.ShowDamageNumber(target, damage)
    end
    
    return true
end

-- Handle player death
function CombatSystem.HandlePlayerDeath(player)
    local playerData = _G.RPG_DataManager.GetPlayerData(player)
    if not playerData then return end
    
    -- Reset health and mana
    playerData.Health = playerData.MaxHealth
    playerData.Mana = playerData.MaxMana
    
    -- Respawn player
    player:LoadCharacter()
    
    -- Update data
    _G.RPG_DataManager.UpdatePlayerData(player, {
        Health = playerData.Health,
        Mana = playerData.Mana
    })
    
    print("💀 " .. player.Name .. " has died and respawned!")
end

-- Show damage numbers
function CombatSystem.ShowDamageNumber(target, damage)
    -- This would create a floating damage number above the player
    -- Implementation depends on your UI system
    print("💥 " .. target.Name .. " took " .. damage .. " damage!")
end

-- Process attack
function CombatSystem.ProcessAttack(attacker, target)
    local currentTime = tick()
    local attackerId = attacker.UserId
    
    -- Check cooldown
    if currentTime - playerCooldowns[attackerId].Attack < COMBAT_SETTINGS.COMBAT_COOLDOWN then
        return false
    end
    
    -- Check if target is in range
    local distance = (attacker.Character and target.Character) and 
        (attacker.Character.HumanoidRootPart.Position - target.Character.HumanoidRootPart.Position).Magnitude or math.huge
    
    if distance > COMBAT_SETTINGS.COMBAT_RANGE then
        return false
    end
    
    -- Calculate and deal damage
    local damage = CombatSystem.CalculateDamage(attacker, target, COMBAT_SETTINGS.BASE_DAMAGE)
    CombatSystem.DealDamage(attacker, target, damage)
    
    -- Update cooldown
    playerCooldowns[attackerId].Attack = currentTime
    
    -- Set combat state
    playerCombatStates[attackerId].InCombat = true
    playerCombatStates[attackerId].LastAttack = currentTime
    playerCombatStates[attackerId].Target = target
    
    return true
end

-- Process block
function CombatSystem.ProcessBlock(player, blocking)
    local playerData = _G.RPG_DataManager.GetPlayerData(player)
    if not playerData then return false end
    
    playerData.Blocking = blocking
    _G.RPG_DataManager.UpdatePlayerData(player, {
        Blocking = blocking
    })
    
    return true
end

-- Handle remote events
combatEvent.OnServerEvent:Connect(function(player, action, target)
    if action == "Attack" and target then
        CombatSystem.ProcessAttack(player, target)
    elseif action == "Block" then
        CombatSystem.ProcessBlock(player, true)
    elseif action == "StopBlock" then
        CombatSystem.ProcessBlock(player, false)
    end
end)

-- Player events
Players.PlayerAdded:Connect(function(player)
    InitializePlayerCombat(player)
end)

Players.PlayerRemoving:Connect(function(player)
    playerCombatStates[player.UserId] = nil
    playerCooldowns[player.UserId] = nil
end)

-- Combat state cleanup
spawn(function()
    while true do
        wait(1)
        local currentTime = tick()
        
        for userId, state in pairs(playerCombatStates) do
            if currentTime - state.LastAttack > 10 then -- 10 seconds of inactivity
                state.InCombat = false
                state.Target = nil
            end
        end
    end
end)

-- Export the module
_G.RPG_CombatSystem = CombatSystem
return CombatSystem
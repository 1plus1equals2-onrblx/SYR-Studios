--[[
    Remote Events Module
    Contains all remote events and functions for client-server communication
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Create remote events folder
local remoteEvents = Instance.new("Folder")
remoteEvents.Name = "RPG_Events"
remoteEvents.Parent = ReplicatedStorage

-- Combat Events
local combatEvent = Instance.new("RemoteEvent")
combatEvent.Name = "CombatEvent"
combatEvent.Parent = remoteEvents

-- Economy Events
local economyEvent = Instance.new("RemoteEvent")
economyEvent.Name = "EconomyEvent"
economyEvent.Parent = remoteEvents

-- Quest Events
local questEvent = Instance.new("RemoteEvent")
questEvent.Name = "QuestEvent"
questEvent.Parent = remoteEvents

-- Player Events
local playerEvent = Instance.new("RemoteEvent")
playerEvent.Name = "PlayerEvent"
playerEvent.Parent = remoteEvents

-- UI Events
local uiEvent = Instance.new("RemoteEvent")
uiEvent.Name = "UIEvent"
uiEvent.Parent = remoteEvents

-- Create remote functions folder
local remoteFunctions = Instance.new("Folder")
remoteFunctions.Name = "RPG_Functions"
remoteFunctions.Parent = ReplicatedStorage

-- Data Functions
local dataFunction = Instance.new("RemoteFunction")
dataFunction.Name = "DataFunction"
dataFunction.Parent = remoteFunctions

-- Economy Functions
local economyFunction = Instance.new("RemoteFunction")
economyFunction.Name = "EconomyFunction"
economyFunction.Parent = remoteFunctions

-- Quest Functions
local questFunction = Instance.new("RemoteFunction")
questFunction.Name = "QuestFunction"
questFunction.Parent = remoteFunctions

-- Player Functions
local playerFunction = Instance.new("RemoteFunction")
playerFunction.Name = "PlayerFunction"
playerFunction.Parent = remoteFunctions

-- Export events and functions
return {
    Events = {
        Combat = combatEvent,
        Economy = economyEvent,
        Quest = questEvent,
        Player = playerEvent,
        UI = uiEvent
    },
    Functions = {
        Data = dataFunction,
        Economy = economyFunction,
        Quest = questFunction,
        Player = playerFunction
    }
}
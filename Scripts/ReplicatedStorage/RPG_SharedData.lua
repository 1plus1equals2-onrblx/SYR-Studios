--[[
    RPG Shared Data
    Contains all shared data structures and constants
    Enhanced version of Evercyan's shared data system
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Create shared data folder
local sharedData = Instance.new("Folder")
sharedData.Name = "RPG_Data"
sharedData.Parent = ReplicatedStorage

-- Player stats module
local PlayerStats = require(script.PlayerStats)

-- Item database module
local ItemDatabase = require(script.ItemDatabase)

-- Quest database module
local QuestDatabase = require(script.QuestDatabase)

-- Create subfolders
local dataFolder = Instance.new("Folder")
dataFolder.Name = "Data"
dataFolder.Parent = sharedData

local eventsFolder = Instance.new("Folder")
eventsFolder.Name = "Events"
eventsFolder.Parent = sharedData

-- Create remote events
local remoteEvents = Instance.new("Folder")
remoteEvents.Name = "RPG_Events"
remoteEvents.Parent = ReplicatedStorage

-- Combat events
local combatEvent = Instance.new("RemoteEvent")
combatEvent.Name = "CombatEvent"
combatEvent.Parent = remoteEvents

-- Economy events
local economyEvent = Instance.new("RemoteEvent")
economyEvent.Name = "EconomyEvent"
economyEvent.Parent = remoteEvents

-- Quest events
local questEvent = Instance.new("RemoteEvent")
questEvent.Name = "QuestEvent"
questEvent.Parent = remoteEvents

-- Player events
local playerEvent = Instance.new("RemoteEvent")
playerEvent.Name = "PlayerEvent"
playerEvent.Parent = remoteEvents

-- Remote functions
local remoteFunctions = Instance.new("Folder")
remoteFunctions.Name = "RPG_Functions"
remoteFunctions.Parent = ReplicatedStorage

-- Data functions
local dataFunction = Instance.new("RemoteFunction")
dataFunction.Name = "DataFunction"
dataFunction.Parent = remoteFunctions

-- Economy functions
local economyFunction = Instance.new("RemoteFunction")
economyFunction.Name = "EconomyFunction"
economyFunction.Parent = remoteFunctions

-- Quest functions
local questFunction = Instance.new("RemoteFunction")
questFunction.Name = "QuestFunction"
questFunction.Parent = remoteFunctions

-- Export shared data
return {
    PlayerStats = PlayerStats,
    ItemDatabase = ItemDatabase,
    QuestDatabase = QuestDatabase,
    Events = {
        Combat = combatEvent,
        Economy = economyEvent,
        Quest = questEvent,
        Player = playerEvent
    },
    Functions = {
        Data = dataFunction,
        Economy = economyFunction,
        Quest = questFunction
    }
}
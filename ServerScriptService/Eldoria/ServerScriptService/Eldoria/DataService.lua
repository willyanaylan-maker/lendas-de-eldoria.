
local DataStoreService = game:GetService("DataStoreService")
local Config = require(script.Parent.Config)

local Store = DataStoreService:GetDataStore(Config.DataStoreName)
local DataService = {}
local Cache = {}

local Defaults = {
    Level = 1,
    XP = 0,
    Gold = Config.StartingGold,
    HP = 100,
    MaxHP = 100,
    Mana = 50,
    MaxMana = 50,
    Strength = 5,
    Defense = 2,
    Skills = {Sword = 1, Magic = 1},
    Inventory = {potion = Config.StartingPotions},
    Equipment = {},
    QuestProgress = {},
    Kills = 0,
    Guild = "",
    Party = {}
}

local function CopyTable(original)
    local copy = {}
    for key, value in pairs(original) do
        if type(value) == "table" then
            copy[key] = CopyTable(value)
        else
            copy[key] = value
        end
    end
    return copy
end

function DataService.Load(player)
    local data = CopyTable(Defaults)

    local success, saved = pcall(function()
        return Store:GetAsync("Player_" .. player.UserId)
    end)

    if success and type(saved) == "table" then
        for key, value in pairs(saved) do
            data[key] = value
        end
    end

    Cache[player.UserId] = data
    return data
end

function DataService.Get(player)
    return Cache[player.UserId] or DataService.Load(player)
end

function DataService.Save(player)
    local data = Cache[player.UserId]
    if not data then return false end

    local success = pcall(function()
        Store:UpdateAsync("Player_" .. player.UserId, function()
            return data
        end)
    end)

    return success
end

function DataService.Remove(player)
    DataService.Save(player)
    Cache[player.UserId] = nil
end

function DataService.AddXP(player, amount)
    local data = DataService.Get(player)
    data.XP = data.XP + amount

    while data.Level < Config.MaxLevel
        and data.XP >= data.Level * Config.XPPerLevel do

        data.XP = data.XP - data.Level * Config.XPPerLevel
        data.Level = data.Level + 1
        data.MaxHP = data.MaxHP + 10
        data.MaxMana = data.MaxMana + 5
        data.HP = data.MaxHP
        data.Mana = data.MaxMana
        data.Strength = data.Strength + 2
    end
end

return DataService

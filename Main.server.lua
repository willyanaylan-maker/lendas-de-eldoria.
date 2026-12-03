local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local root = ReplicatedStorage:WaitForChild("Eldoria")
local remotes = root:WaitForChild("Remotes")
local Action = remotes:WaitForChild("Action")
local GetState = remotes:WaitForChild("GetState")

local modules = script.Parent:WaitForChild("EldoriaServer")
local DataService = require(modules.DataService)
local PlayerService = require(modules.PlayerService)
local MonsterService = require(modules.MonsterService)
local CombatService = require(modules.CombatService)
local CommandService = require(modules.CommandService)

MonsterService.Init()

Players.PlayerAdded:Connect(function(player)
    PlayerService.Setup(player)
    player.Chatted:Connect(function(message)
        CommandService.Run(player, message)
    end)
end)

for _, player in ipairs(Players:GetPlayers()) do
    task.spawn(PlayerService.Setup, player)
end

Players.PlayerRemoving:Connect(function(player)
    DataService.Save(player)
    DataService.Remove(player)
end)

Action.OnServerEvent:Connect(function(player, action)
    if action == "Attack" then
        CombatService.Attack(player, false)
    elseif action == "Fireball" then
        CombatService.Attack(player, true)
    elseif action == "Heal" then
        CombatService.Heal(player)
    end
end)

GetState.OnServerInvoke = function(player)
    return DataService.Clone(DataService.Get(player))
end

game:BindToClose(function()
    for _, player in ipairs(Players:GetPlayers()) do
        DataService.Save(player)
    end
end)

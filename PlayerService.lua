local Players = game:GetService("Players")
local DataService = require(script.Parent.DataService)
local PlayerService = {}

function PlayerService.Sync(player)
    local data = DataService.Get(player)
    if not data then return end
    local stats = player:FindFirstChild("leaderstats")
    if stats then
        stats.Level.Value = data.Level
        stats.Gold.Value = data.Gold
    end
    local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.MaxHealth = data.MaxHP
        humanoid.Health = math.clamp(data.HP, 0, data.MaxHP)
    end
end

function PlayerService.AddXP(player, amount)
    local data = DataService.Get(player)
    if not data then return end
    data.XP += math.max(0, math.floor(amount))
    while data.Level < 500 and data.XP >= data.Level * 100 do
        data.XP -= data.Level * 100
        data.Level += 1
        data.MaxHP += 12
        data.MaxMana += 5
        data.Strength += 2
        data.Defense += 1
        data.HP, data.Mana = data.MaxHP, data.MaxMana
    end
    PlayerService.Sync(player)
end

function PlayerService.Setup(player)
    local data = DataService.Load(player)
    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player
    local level = Instance.new("IntValue")
    level.Name, level.Value, level.Parent = "Level", data.Level, leaderstats
    local gold = Instance.new("IntValue")
    gold.Name, gold.Value, gold.Parent = "Gold", data.Gold, leaderstats
    player.CharacterAdded:Connect(function()
        task.wait(0.25)
        PlayerService.Sync(player)
    end)
end

return PlayerService

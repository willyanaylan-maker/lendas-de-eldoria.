
local DataService = require(script.Parent.DataService)

local PlayerService = {}

function PlayerService.Setup(player)
    local data = DataService.Load(player)

    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player

    local values = {"Level", "Gold", "Kills"}

    for _, name in ipairs(values) do
        local value = Instance.new("IntValue")
        value.Name = name
        value.Value = data[name] or 0
        value.Parent = leaderstats
    end
end

function PlayerService.Refresh(player)
    local data = DataService.Get(player)
    local leaderstats = player:FindFirstChild("leaderstats")

    if not leaderstats then return end

    for _, name in ipairs({"Level", "Gold", "Kills"}) do
        local value = leaderstats:FindFirstChild(name)

        if value then
            value.Value = data[name] or 0
        end
    end
end

return PlayerService

local Workspace = game:GetService("Workspace")
local Config = require(script.Parent.Config)
local MonsterService = {}
local folder

local function part(parent, name, size, position, color, shape)
    local p = Instance.new("Part")
    p.Name, p.Size, p.Position = name, size, position
    p.Anchored = true
    p.Color = color
    p.Material = Enum.Material.SmoothPlastic
    if shape then p.Shape = shape end
    p.Parent = parent
    return p
end

function MonsterService.Init()
    folder = Workspace:FindFirstChild("Monsters") or Instance.new("Folder")
    folder.Name, folder.Parent = "Monsters", Workspace
    if #folder:GetChildren() > 0 then return end
    local spawnPoints = {
        Vector3.new(45, 3, 45), Vector3.new(-45, 3, 45), Vector3.new(45, 3, -45),
        Vector3.new(-45, 3, -45), Vector3.new(65, 3, 0), Vector3.new(-65, 3, 0),
    }
    local types = {"Slime","Slime","Slime","Goblin","Goblin","Orc"}
    for index, monsterName in ipairs(types) do
        MonsterService.Spawn(monsterName, spawnPoints[index])
    end
end

function MonsterService.Spawn(monsterName, position)
    local def = Config.Monsters[monsterName]
    if not def then return nil end
    local model = Instance.new("Model")
    model.Name = monsterName
    model.Parent = folder
    local body = part(model, "HumanoidRootPart", Vector3.new(3,4,2), position, def.Color)
    part(model, "Head", Vector3.new(2,2,2), position + Vector3.new(0,3,0), def.Color:Lerp(Color3.new(1,1,1), 0.2), Enum.PartType.Ball)
    model.PrimaryPart = body
    local humanoid = Instance.new("Humanoid")
    humanoid.MaxHealth, humanoid.Health = def.Health, def.Health
    humanoid.Parent = model
    model:SetAttribute("XP", def.XP)
    model:SetAttribute("Gold", def.Gold)
    model:SetAttribute("Rewarded", false)
    local billboard = Instance.new("BillboardGui")
    billboard.Size, billboard.StudsOffset, billboard.AlwaysOnTop = UDim2.fromOffset(130, 28), Vector3.new(0,4,0), true
    billboard.Parent = body
    local label = Instance.new("TextLabel")
    label.Size, label.BackgroundTransparency = UDim2.fromScale(1,1), 1
    label.Text, label.TextScaled, label.Font = monsterName, true, Enum.Font.GothamBold
    label.TextColor3, label.TextStrokeTransparency = Color3.new(1,0.35,0.25), 0
    label.Parent = billboard
    return model
end

function MonsterService.GetNearest(player, maxRange)
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root or not folder then return nil end
    local nearest, distance
    for _, model in ipairs(folder:GetChildren()) do
        local humanoid = model:FindFirstChildOfClass("Humanoid")
        if model.PrimaryPart and humanoid and humanoid.Health > 0 then
            local d = (model.PrimaryPart.Position - root.Position).Magnitude
            if d <= maxRange and (not distance or d < distance) then
                nearest, distance = model, d
            end
        end
    end
    return nearest
end

return MonsterService

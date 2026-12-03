local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local remotes = ReplicatedStorage:WaitForChild("Eldoria"):WaitForChild("Remotes")
local Action = remotes:WaitForChild("Action")
local Notify = remotes:WaitForChild("Notify")
local GetState = remotes:WaitForChild("GetState")

local gui = Instance.new("ScreenGui")
gui.Name, gui.ResetOnSpawn = "EldoriaHUD", false
gui.Parent = player:WaitForChild("PlayerGui")

local function makeLabel(parent, text, size, position)
    local label = Instance.new("TextLabel")
    label.Size, label.Position = size, position
    label.BackgroundColor3, label.BackgroundTransparency = Color3.fromRGB(22,22,32), 0.15
    label.TextColor3, label.Text = Color3.new(1,1,1), text
    label.TextScaled, label.Font = true, Enum.Font.GothamBold
    label.Parent = parent
    return label
end

local panel = Instance.new("Frame")
panel.Size, panel.Position = UDim2.fromOffset(235,105), UDim2.fromOffset(10,10)
panel.BackgroundColor3, panel.BackgroundTransparency = Color3.fromRGB(15,15,25), 0.1
panel.Parent = gui
makeLabel(panel, "LENDAS DE ELDORIA", UDim2.new(1,-8,0,25), UDim2.fromOffset(4,3))
local stats = makeLabel(panel, "Carregando...", UDim2.new(1,-8,0,70), UDim2.fromOffset(4,31))
stats.TextXAlignment = Enum.TextXAlignment.Left

local message = makeLabel(gui, "Bem-vindo a Eldoria! /help", UDim2.new(0.65,0,0,34), UDim2.new(0.175,0,0,10))
Notify.OnClientEvent:Connect(function(text)
    message.Text = tostring(text)
end)

local actions = Instance.new("Frame")
actions.Size, actions.Position = UDim2.fromOffset(230,145), UDim2.new(1,-240,1,-155)
actions.BackgroundTransparency = 1
actions.Parent = gui

local function addButton(text, x, y, action)
    local button = Instance.new("TextButton")
    button.Size, button.Position = UDim2.fromOffset(110,42), UDim2.fromOffset(x,y)
    button.BackgroundColor3, button.TextColor3 = Color3.fromRGB(65,80,115), Color3.new(1,1,1)
    button.Text, button.TextScaled = text, true
    button.Font = Enum.Font.GothamBold
    button.Parent = actions
    button.Activated:Connect(function() Action:FireServer(action) end)
end

addButton("ATACAR", 0, 0, "Attack")
addButton("FOGO", 118, 0, "Fireball")
addButton("POÇÃO", 0, 48, "Heal")
addButton("STATUS", 118, 48, "Refresh")

local function refresh()
    local ok, data = pcall(function() return GetState:InvokeServer() end)
    if ok and data then
        stats.Text = ("Nível: %d | Ouro: %d\nHP: %d/%d\nMana: %d/%d | XP: %d/%d"):format(
            data.Level, data.Gold, data.HP, data.MaxHP, data.Mana, data.MaxMana, data.XP, data.Level*100)
    end
end

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.Q then Action:FireServer("Attack")
    elseif input.KeyCode == Enum.KeyCode.E then Action:FireServer("Fireball")
    elseif input.KeyCode == Enum.KeyCode.R then Action:FireServer("Heal") end
end)

task.spawn(function()
    while gui.Parent do refresh(); task.wait(4) end
end)

local DataStoreService = game:GetService("DataStoreService")
local Config = require(script.Parent.Config)
local Store = DataStoreService:GetDataStore(Config.DataStoreName)
local DataService = {}
local cache = {}

local function cloneDefault()
    local data = {}
    for key, value in pairs(Config.DefaultData) do data[key] = value end
    return data
end

function DataService.Load(player)
    local data = cloneDefault()
    local ok, saved = pcall(function()
        return Store:GetAsync("u_" .. player.UserId)
    end)
    if ok and type(saved) == "table" then
        for key, defaultValue in pairs(Config.DefaultData) do
            if saved[key] == nil then saved[key] = defaultValue end
        end
        data = saved
    elseif not ok then
        warn("Falha ao carregar dados de " .. player.Name .. ": " .. tostring(saved))
    end
    cache[player] = data
    return data
end

function DataService.Get(player)
    return cache[player]
end

function DataService.Save(player)
    local data = cache[player]
    if not data then return false end
    local ok, err = pcall(function()
        Store:UpdateAsync("u_" .. player.UserId, function()
            return data
        end)
    end)
    if not ok then warn("Falha ao salvar " .. player.Name .. ": " .. tostring(err)) end
    return ok
end

function DataService.Remove(player)
    cache[player] = nil
end

function DataService.Clone(data)
    local copy = {}
    for key, value in pairs(data or {}) do copy[key] = value end
    return copy
end

return DataService

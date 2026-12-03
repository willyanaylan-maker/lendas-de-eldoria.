
local Config = require(script.Parent.Config)
local DataService = require(script.Parent.DataService)

local InventoryService = {}

function InventoryService.Count(player, item)
    local data = DataService.Get(player)
    return data.Inventory[item] or 0
end

function InventoryService.Add(player, item, amount)
    if not Config.Items[item] then
        return false, "Item desconhecido."
    end

    local data = DataService.Get(player)
    data.Inventory[item] = (data.Inventory[item] or 0) + amount

    return true, "Item adicionado."
end

function InventoryService.Remove(player, item, amount)
    local data = DataService.Get(player)

    if InventoryService.Count(player, item) < amount then
        return false
    end

    data.Inventory[item] = data.Inventory[item] - amount

    if data.Inventory[item] <= 0 then
        data.Inventory[item] = nil
    end

    return true
end

function InventoryService.Buy(player, item, amount)
    amount = math.clamp(tonumber(amount) or 1, 1, 99)

    local definition = Config.Items[item]

    if not definition then
        return false, "Item não existe na loja."
    end

    local data = DataService.Get(player)
    local cost = definition.price * amount

    if data.Gold < cost then
        return false, "Ouro insuficiente."
    end

    data.Gold = data.Gold - cost
    InventoryService.Add(player, item, amount)

    return true, "Compra realizada!"
end

function InventoryService.Sell(player, item, amount)
    amount = math.clamp(tonumber(amount) or 1, 1, 99)

    local definition = Config.Items[item]

    if not definition then
        return false, "Item desconhecido."
    end

    if not InventoryService.Remove(player, item, amount) then
        return false, "Você não possui esse item."
    end

    local data = DataService.Get(player)
    data.Gold = data.Gold + definition.sell * amount

    return true, "Venda realizada!"
end

function InventoryService.Use(player, item)
    local definition = Config.Items[item]

    if not definition then
        return false, "Item desconhecido."
    end

    if not InventoryService.Remove(player, item, 1) then
        return false, "Você não possui esse item."
    end

    local data = DataService.Get(player)

    if definition.heal then
        data.HP = math.min(
            data.MaxHP,
            data.HP + definition.heal
        )
    end

    if definition.mana then
        data.Mana = math.min(
            data.MaxMana,
            data.Mana + definition.mana
        )
    end

    return true, "Item utilizado!"
end

return InventoryService

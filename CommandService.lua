local Players = game:GetService("Players")
local Config = require(script.Parent.Config)
local DataService = require(script.Parent.DataService)
local CombatService = require(script.Parent.CombatService)
local PlayerService = require(script.Parent.PlayerService)
local CommandService = {}

local function say(player, text)
    game.ReplicatedStorage.Eldoria.Remotes.Notify:FireClient(player, text)
end

function CommandService.Run(player, message)
    if string.sub(message, 1, 1) ~= "/" then return end
    local args = string.split(string.sub(message, 2), " ")
    local command = string.lower(args[1] or "")
    local data = DataService.Get(player)
    if not data then return end

    if command == "help" then
        say(player, "/help /level /stats /inventory /skills /quest /hunt /heal /buy potion /save /online /rank")
    elseif command == "level" or command == "stats" then
        say(player, ("Nível %d | XP %d/%d | HP %d/%d | Mana %d/%d | Ouro %d"):format(
            data.Level, data.XP, data.Level * Config.XPBase, data.HP, data.MaxHP, data.Mana, data.MaxMana, data.Gold))
    elseif command == "inventory" then
        say(player, ("Mochila: %d poções | Ouro: %d"):format(data.Potions, data.Gold))
    elseif command == "skills" then
        say(player, "Habilidades: Ataque (Q), Bola de Fogo (E), Cura (R).")
    elseif command == "quest" then
        say(player, "Missão inicial: derrote monstros. Abates: " .. data.Kills .. ".")
    elseif command == "hunt" then
        say(player, "Caça: Slimes, Goblins e Orcs nas áreas externas da cidade.")
    elseif command == "heal" then
        CombatService.Heal(player)
    elseif command == "buy" and string.lower(args[2] or "") == "potion" then
        if data.Gold >= Config.PotionPrice then
            data.Gold -= Config.PotionPrice
            data.Potions += 1
            PlayerService.Sync(player)
            say(player, "Poção comprada por " .. Config.PotionPrice .. " ouro.")
        else
            say(player, "Ouro insuficiente. A poção custa " .. Config.PotionPrice .. ".")
        end
    elseif command == "save" then
        local ok = DataService.Save(player)
        say(player, ok and "Progresso salvo." or "Não foi possível salvar agora.")
    elseif command == "online" then
        say(player, "Jogadores neste servidor: " .. #Players:GetPlayers())
    elseif command == "rank" then
        say(player, "Seu nível: " .. data.Level .. " | Abates: " .. data.Kills)
    else
        say(player, "Comando desconhecido. Digite /help.")
    end
end

return CommandService

local Config = require(script.Parent.Config)
local DataService = require(script.Parent.DataService)
local PlayerService = require(script.Parent.PlayerService)
local MonsterService = require(script.Parent.MonsterService)
local CombatService = {}
local cooldowns = {}

local function notify(player, message)
    game.ReplicatedStorage.Eldoria.Remotes.Notify:FireClient(player, message)
end

local function reward(player, monster)
    if monster:GetAttribute("Rewarded") then return end
    monster:SetAttribute("Rewarded", true)
    local data = DataService.Get(player)
    if not data then return end
    data.Kills += 1
    data.Gold += monster:GetAttribute("Gold") or 0
    PlayerService.AddXP(player, monster:GetAttribute("XP") or 0)
    notify(player, "Monstro derrotado! XP e ouro recebidos.")
    task.delay(5, function()
        local name = monster.Name
        if monster.Parent then monster:Destroy() end
        local point = Vector3.new(math.random(-85,85), 3, math.random(-85,85))
        MonsterService.Spawn(name, point)
    end)
end

function CombatService.Attack(player, isMagic)
    local data = DataService.Get(player)
    if not data then return end
    local now = os.clock()
    local key = tostring(player.UserId) .. (isMagic and "_magic" or "_attack")
    local delayTime = isMagic and Config.FireballCooldown or Config.AttackCooldown
    if now - (cooldowns[key] or 0) < delayTime then return end
    cooldowns[key] = now
    if isMagic then
        if data.Mana < Config.FireballMana then notify(player, "Mana insuficiente."); return end
        data.Mana -= Config.FireballMana
    end
    local monster = MonsterService.GetNearest(player, Config.AttackRange)
    if not monster then notify(player, "Nenhum monstro no alcance."); return end
    local humanoid = monster:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    local damage = isMagic and (data.Strength * 2 + 15) or (data.Strength + math.random(0,5))
    humanoid:TakeDamage(damage)
    notify(player, (isMagic and "Bola de fogo: " or "Ataque: ") .. damage .. " de dano.")
    if humanoid.Health <= 0 then reward(player, monster) end
    PlayerService.Sync(player)
end

function CombatService.Heal(player)
    local data = DataService.Get(player)
    if not data or data.Potions <= 0 then notify(player, "Sem poções."); return end
    data.Potions -= 1
    data.HP = math.min(data.MaxHP, data.HP + Config.PotionHeal)
    local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    if humanoid then humanoid.Health = math.min(humanoid.MaxHealth, humanoid.Health + Config.PotionHeal) end
    notify(player, "Poção utilizada.")
    PlayerService.Sync(player)
end

return CombatService

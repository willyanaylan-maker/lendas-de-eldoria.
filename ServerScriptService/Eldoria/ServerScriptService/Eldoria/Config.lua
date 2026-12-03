local Config = {}

Config.DataStoreName = "Eldoria_PlayerData_v1"
Config.MaxLevel = 500
Config.XPBase = 100
Config.AttackRange = 18
Config.AttackCooldown = 0.8
Config.FireballCooldown = 2.5
Config.PotionPrice = 25
Config.PotionHeal = 50
Config.FireballMana = 15

Config.DefaultData = {
    Level = 1, XP = 0, Gold = 100, Class = "Cavaleiro",
    HP = 100, MaxHP = 100, Mana = 50, MaxMana = 50,
    Strength = 10, Defense = 5, Potions = 3, Kills = 0,
}

Config.Monsters = {
    Slime = {Health = 35, XP = 20, Gold = 5, Damage = 4, Strength = 5, Color = Color3.fromRGB(70,220,90)},
    Goblin = {Health = 65, XP = 45, Gold = 12, Damage = 7, Strength = 9, Color = Color3.fromRGB(70,150,65)},
    Orc = {Health = 150, XP = 100, Gold = 30, Damage = 12, Strength = 15, Color = Color3.fromRGB(80,115,50)},
}
return Config

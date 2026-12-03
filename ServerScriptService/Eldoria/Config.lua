local C = {}

C.DataStoreName = "Eldoria_v1"
C.StartingGold = 100
C.StartingPotions = 3
C.MaxLevel = 100
C.XPPerLevel = 100
C.AttackRange = 18
C.AdminUserIds = {}

C.Items = {
    potion = {name="Poção", price=25, sell=10, heal=50},
    mana = {name="Poção de Mana", price=30, sell=12, mana=40},
    sword = {name="Espada", price=120, sell=50, attack=8},
    shield = {name="Escudo", price=90, sell=35, defense=4}
}

C.Monsters = {
    Slime = {hp=40, xp=20, gold=8},
    Goblin = {hp=80, xp=45, gold=18},
    Orc = {hp=180, xp=100, gold=35},
    Boss = {hp=800, xp=500, gold=250}
}

C.Spells = {
    fireball = {level=3, mana=15, damage=35},
    heal = {level=2, mana=12, heal=45},
    lightning = {level=8, mana=35, damage=90}
}

C.Quests = {
    slime = {title="Caçador de Slimes", target="Slime", amount=5, xp=100, gold=50},
    goblin = {title="Problema Goblin", target="Goblin", amount=3, xp=180, gold=90}
}

return C

# Lendas de Eldoria — base MMORPG Roblox

Este pacote contém uma base modular em Luau para Roblox Studio. Ele não é um jogo publicado nem um MMORPG completo pronto: precisa ser importado/testado no Roblox Studio, receber modelos/mapas próprios e passar por testes multiplayer.

## Instalação
1. No Roblox Studio, crie um projeto **Baseplate**.
2. Em `ReplicatedStorage`, crie uma pasta `Eldoria` e dentro dela uma pasta `Remotes`.
3. Crie `RemoteEvent` chamados `Action` e `Notify`, e um `RemoteFunction` chamado `GetState`.
4. Em `ServerScriptService`, crie uma pasta `EldoriaServer` e adicione os ModuleScripts conforme a árvore abaixo.
5. Coloque `Main.server.lua` como Script em `ServerScriptService`.
6. Em `StarterPlayer > StarterPlayerScripts`, coloque `Main.client.lua` como LocalScript.
7. Em `Workspace`, crie uma pasta `EldoriaWorld` e outra `Monsters`.
8. Publique o jogo. Para testar DataStore no Studio, habilite **Game Settings > Security > Enable Studio Access to API Services**. Use um DataStore de teste separado.

## Árvore
- `ServerScriptService/EldoriaServer/Config.lua` (ModuleScript)
- `ServerScriptService/EldoriaServer/DataService.lua` (ModuleScript)
- `ServerScriptService/EldoriaServer/PlayerService.lua` (ModuleScript)
- `ServerScriptService/EldoriaServer/MonsterService.lua` (ModuleScript)
- `ServerScriptService/EldoriaServer/CombatService.lua` (ModuleScript)
- `ServerScriptService/EldoriaServer/CommandService.lua` (ModuleScript)
- `ServerScriptService/Main.server.lua` (Script)
- `StarterPlayer/StarterPlayerScripts/Main.client.lua` (LocalScript)

## Comandos de chat
`/help`, `/level`, `/stats`, `/inventory`, `/skills`, `/quest`, `/hunt`, `/heal`, `/buy potion`, `/save`, `/online`, `/rank`.

## Controles
- PC: `Q` atacar monstro próximo, `E` bola de fogo, `R` poção.
- Celular: botões na interface.

## Segurança e escopo
O servidor valida alcance, mana, poções, cooldown e recompensas. Nunca confie em dano, XP ou ouro enviados pelo cliente. O comércio, guildas, party persistente, PvP, bosses e quests completas são pontos de expansão, não estão implementados nesta base.

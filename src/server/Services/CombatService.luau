local Modux = require(game.ReplicatedStorage.Shared.Modux)

local CombatService = Modux.Service("CombatService")
CombatService:Import("PlayerService")

CombatService:OnInit(function(self) end)

CombatService:OnStart(function(self) end)

return CombatService

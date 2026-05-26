local Modux = require(game.ReplicatedStorage.Shared.Modux)

local CollisionGroupService = Modux.Service("CollisionGroupService")
CollisionGroupService:Import("PlayerService")

--> Change Character CollisionGroup to "Players"
CollisionGroupService.CharacterToDefault = function(self, Character: Player)
	for _, instance in Character:GetDescendants() do
		if instance:IsA("BasePart") then
			instance.CollisionGroup = "Players"
		end
	end
end

CollisionGroupService:OnInit(function(self)
	self.PlayerService:OnCharacterRemoved(function(Character, Player: Player)
		self:CharacterToDefault(Character)
	end)
end)

CollisionGroupService:OnStart(function(self) end)

return CollisionGroupService

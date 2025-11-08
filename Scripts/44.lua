local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("GOW_Lua_Magic_Resurrection");

function tbMagic:Init()
end

function tbMagic:TargetCheck(k, t)
	local npc = t;
	if (npc.Camp == g_emFightCamp.Player) then
		if npc.FightBody.IsFighting then
			self:SetCheckMsg(XT("Không thể thi triển trên đối tượng đang chiến đấu"))
			return false
		end
		return true
	end
	return false
end

function tbMagic:MagicEnter(IDs, IsThing)
	self.TargetID = IDs[0];
	local target = ThingMgr:FindThingByID(self.TargetID)
	if target ~= nil then
		target:Resurrection();
		target.PropertyMgr.BodyData:RemoveAllDamange()
		target:AddHealth(target.MaxHp)
		WorldLua:PlayEffect("Effect/A/Prefabs/Projectiles/Light/LightImpactNormal", target.Pos, 5);	
		GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Door"):CheckCastSkill1()			
	end
end
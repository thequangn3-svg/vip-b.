local tbTable = GameMain:GetMod("_SkillScript");
local tbSkill = tbTable:GetSkill("GOW_Skill_yaoshou_NormalAttack");



function tbSkill:Apply(skilldef, key, from)	
end

function tbSkill:FightBodyApply(skilldef, fightbody, from)
end

function tbSkill:MissileBomb(skilldef, pos, from)		
end

function tbSkill:FlyCheck(skilldef, keys, from)
	local enpc = from
	local tnpcid = nil
	if enpc == nil then
		return false
	else
		tnpcid = enpc.FightBody.TargetID
	end
	local tnpc = ThingMgr:FindThingByID(tnpcid)
	if tnpc ~= nil then 
		local cuongdo = savelist["MiniBoss_CuongDo"] or 10
		WorldLua:CameraShake(0.2, 0.1);
		enpc:FightWith(tnpc, true, false)
		local canhgioi = enpc.PropertyMgr.Practice.LogicStage
		tnpc:ReduceLingDamage((canhgioi*cuongdo)/10, skilldef.Element, true, "Pháp thuật đả kích", from);
		tnpc:AddLing(-tnpc:GetProperty("NpcLingMaxValue")*(0.01+cuongdo/100))
	end			
end

function tbSkill:GetValueAddv(skilldef, fightbody, from)
end



local tbTable = GameMain:GetMod("_SkillScript");
local tbSkill = tbTable:GetSkill("_SpecialWeaponSkill");


function tbSkill:Enter()	
end

function tbSkill:PreApply(skilldef, key, from)
	self:CreateMissile("Light", key, from)
	self:CreateMissile("Wind", key, from)
	self:CreateMissile("Dark", key, from)
	self:CreateMissile("Thunder", key, from)
	self:CreateMissile("Soul", key, from)
end

function tbSkill:Apply(skilldef, key, from)
end

function tbSkill:CreateMissile(skillname, key, from)
	local def = FightMgr:GetSkillDef(skillname)
	if (def == nil) then
		return
	end
	FightMgr.MissileMgr:CreateMissile(def, from, key);
end

function tbSkill:PreCast(skilldef, from)	
end

function tbSkill:Cast(skilldef, from)
end

function tbSkill:MissileBomb(skilldef, pos, from)
	local skill_Name = skilldef.Name
	if  string.find(skill_Name,"Light") then
		WorldLua:PlayAudio("Spr/Equip/Skill_Sound/Light.wav");
	end
	if  string.find(skill_Name,"Dark") then
		WorldLua:PlayAudio("Spr/Equip/Skill_Sound/Dark.wav");
	end
	if  string.find(skill_Name,"Wind") then
		WorldLua:PlayAudio("Spr/Equip/Skill_Sound/Wind.wav");
	end
	if  string.find(skill_Name,"Thunder") then
		WorldLua:PlayAudio("Spr/Equip/Skill_Sound/Thunder.wav");
	end
	if  string.find(skill_Name,"Water") then
		WorldLua:PlayAudio("Spr/Equip/Skill_Sound/Water.wav");
	end
	if  string.find(skill_Name,"Soul") then
		WorldLua:PlayAudio("Spr/Equip/Skill_Sound/Dark.wav");
	end
end

function tbSkill:FightBodyApply(skilldef, fightbody, from)
end

function tbSkill:FlyCheck(skilldef, keys, from)
	local npc = from
	if not npc.IsDisciple then
		npc:AddModifier("Modifier_Buff_Fly")
	end
end

function tbSkill:GetValueAddv(skilldef, fightbody, from)
end

--BUFF
local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("Lua_Modifier_Spells_CounterAttack");
local tbEvent = GameMain:GetMod("_Event");
local savelist = savelist or {}

function tbModifier:Enter(modifier, npc)
	tbEvent:RegisterEvent(g_emEvent.SkillCast, tbModifier.OnSkillCast, npc.ID)
end

function tbModifier:OnGetSaveData()
	local save = savelist
	return save
end


function tbModifier:OnLoadData(modifier, npc, tbData)
	savelist = tbData or {}
	tbEvent:RegisterEvent(g_emEvent.SkillCast, tbModifier.OnSkillCast, npc.ID)
end

function tbModifier:Step(modifier, npc, dt)
	savelist[npc.ID.."check"] = math.min(0.95,modifier.Scale)
	modifier.Desc = "Khi bị pháp thuật công kích có "..string.format("%.1f",savelist[npc.ID.."check"]*100).."％ tỷ lệ phản kích pháp thuật, khiến mục tiêu nhận đồng dạng thương tổn"
end

function tbModifier:UpdateStack(modifier, npc, add)
end

function tbModifier:Leave(modifier, npc)

end

function tbModifier.OnSkillCast(t,target,obj)	
	local skillname = obj[0]
	local skilldef = FightMgr:GetSkillDef(skillname)
	if skilldef == nil or skilldef.Kind ~= CS.XiaWorld.Fight.g_emFightSkillKind.Damage then
		return nil
	end
	local npc = ThingMgr:FindThingByID(tonumber(t))
	local target = target
	if npc and target and npc ~= target then
	
		if target.FightBody.TargetID == npc.ID and target.IsDisciple then
			local shuoming = nil
			if WorldLua:CheckRate(savelist[npc.ID.."check"]) then
				npc:FightWith(target, true, false)
				npc:DoCastSkillLua(skillname,target.Key, 0)
				local displayName = skilldef.DisplayName or ""
				shuoming = npc:GetName().." sử dụng "..target:GetName().." công kích chính mình pháp thuật "..displayName.." đem tiến hành một lần phản kích"
			end
			if shuoming ~= nil then
				local jiyi = npc.LuaHelper:ParseNpcStory(shuoming)
				npc.LuaHelper:AddMemery(jiyi)
				MessageMgr:AddMessage(6291,nil, shuoming, -1, npc.Key, 0)
			end
		end
	end
end

























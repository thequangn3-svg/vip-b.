local tbYY = GameMain:GetMod("_LogicMode"):CreateMode("GOW_Lua_MiniBoss_SetPos")

function tbYY:OnModeEnter(p)
	self:ShowLine(0)
	self:SetKeyCondition("NoBuilding|InLight")
	self:OpenThingCheck()
	self:SetHeadMsg("Lựa chọn một cái địa điểm triệu hoán yêu linh")
end

function tbYY:CheckThing(k)
	local map = self:GetMap()
	if map ~= nil then
		return true
	end
end

function tbYY:OnModeLeave()
end

function tbYY:Apply(key)
	local map = self:GetMap()
	GameMain:GetMod("GOW_Lua_Boss"):CallMiniBoss(key)
end




















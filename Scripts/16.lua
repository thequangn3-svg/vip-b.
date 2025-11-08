local tbYY = GameMain:GetMod("_LogicMode"):CreateMode("GOW_UI_SetPos")

function tbYY:OnModeEnter(p)
	self:ShowLine(0)
	self:SetKeyCondition("InLight")
	self:OpenThingCheck()
	self:SetHeadMsg("Lựa chọn một cái vị trí làm điểm chỉ định thả items")
end

function tbYY:CheckThing(k)
	return true
end

function tbYY:OnModeLeave()
end

function tbYY:Apply(key)
	GameMain:GetMod('ThingHelper'):GetThing('GOW_Lua_Storage'):SetDropKey(key)
end


















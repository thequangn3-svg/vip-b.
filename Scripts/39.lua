local GOWPlace = GameMain:GetMod("GOW_WorldMap_Place");
local tbEvent = GameMain:GetMod("_Event");

function GOWPlace:OnInit()

end

function GOWPlace:OnEnter()
	tbEvent:RegisterEvent(g_emEvent.SecretUpdate, GOWPlace.OnSecretUpdate, "GOW_WorldMap_Place")
end


function GOWPlace:OnLeave()
	tbEvent:UnRegisterEvent(g_emEvent.SecretUpdate, "GOW_WorldMap_Place")
end


function GOWPlace.OnSecretUpdate(t,obj)
	if PlacesMgr:IsLocked("Place_GOW") == true then
		if MapStoryMgr:HasSecret(926180) == true then
			PlacesMgr:UnLockPlace("Place_GOW");
			MapStoryMgr:GetSecretDef(926180).Hide = true
		end
	end
end
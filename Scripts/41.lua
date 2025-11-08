local tbMagic = GameMain:GetMod("MagicHelper"):GetMagic("Lua_Magic_DragItems");


function tbMagic:TargetCheck(key, t)
	return true
end

function tbMagic:MagicEnter(IDs, IsThing)
	local keys = IDs;
	for i=0,keys.Count-1 do
		local item = Map.Things:GetThingAtGrid(keys[i],"Item");
		if item ~= nil and item.InWhoseBag == 0 then
			GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Storage"):Classify_SaveItems(item)
		end
	end
	GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Storage"):Classify_SaveItems(nil,true)
end























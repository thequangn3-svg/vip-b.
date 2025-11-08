local tbThing = GameMain:GetMod("ThingHelper"):GetThing("GOW_Lua_Plant_MiniBoss_MocLinh"); 
local savelist = savelist or {}


function tbThing:OnInit()
end

function tbThing:OnStep(dt)
	local plant = self.it
	
	if savelist[plant.ID.."exist"] == nil then 
		savelist[plant.ID.."exist"] = 0
	end
	
	savelist[plant.ID.."exist"] = savelist[plant.ID.."exist"]-dt
	
	if savelist[plant.ID.."exist"] < 0 then
		savelist[plant.ID.."exist"] = 10
		local cuongdo = savelist["MiniBoss_CuongDo"] or 10
		local Aroundkey = GameUlt.GetNearGrid(plant.Key, 5)
		for k,v in pairs(Aroundkey) do
			local npcs = Map.Things:GetNpcByKey(v);
			if npcs ~= nil then
				for i = 0, npcs.Count-1,1 do
					local npc = npcs[i];
					if npc.IsDisciple and npc.IsPlayerThing and npc.IsDeath == false then
						local linglibi = npc.LingV/npc:GetProperty("NpcLingMaxValue")
						if linglibi > 0.05 then 
							local canhgioi = npc.PropertyMgr.Practice.LogicStage
							local lingcost = npc:GetProperty("NpcLingMaxValue")*0.001*cuongdo
							npc:AddLing(-lingcost)
							npc:AddModifier("GOW_Modifier_MiniBoss_MocLinh") 
							plant:AddLing(lingcost)
						end
					end
				end
			end
		end
	end
end
	
	
	
	
	
	
	
	
	
	
	

















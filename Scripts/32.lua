local SPAWNLHG = GameMain:GetMod("GOW_Lua_LHG_Spawn");
local NewID = {}
local OldID = {}


function SPAWNLHG:GetAllModNpcID()
	NewID = {};
	for k,v in pairs(NpcMgr:GetReincarnateIDs()) do
		if OldID[v] == nil then
			NewID[k] = v;
		end
	end
	return NewID;
end

function SPAWNLHG:LHG_Random()
	local Npc = me;
	local npc = nil;
	local name = Npc.npcObj.Name;
	local IDList = SPAWNLHG:GetAllModNpcID();
	if IDList ~= {} then
		world:SetRandomSeed();
		local rate = me:RandomInt(1,#IDList);
		local reincarnateDataByID = NpcMgr:GetReincarnateDataByID(IDList[rate]);
		xlua.private_accessible(CS.XiaWorld.NpcRandomMechine);
		if reincarnateDataByID.Race == "Human" or reincarnateDataByID.Race == nil then
			npc = CS.XiaWorld.NpcRandomMechine._RandomNpc("Human", reincarnateDataByID.Sex, 0, reincarnateDataByID.LastName, reincarnateDataByID.FristName, true, reincarnateDataByID)
		else
			npc = CS.XiaWorld.NpcRandomMechine._RandomNpc(reincarnateDataByID.Race, reincarnateDataByID.Sex, 0, reincarnateDataByID.LastName, reincarnateDataByID.FristName, true, reincarnateDataByID);
		end
		CS.XiaWorld.NpcMgr.Instance:AddNpc(npc,Map:RandomBronGrid(),Map,CS.XiaWorld.Fight.g_emFightCamp.Player);
		npc:ChangeRank(CS.XiaWorld.g_emNpcRank.Worker);
		me:AddMsg("Thành công triệu hoán Luân Hồi Giả ---- 【 "..NpcMgr:GetReincarnateDataByID(IDList[rate]).LastName..NpcMgr:GetReincarnateDataByID(IDList[rate]).FristName.." 】");
		SPAWNLHG:AddOldID(IDList[rate]);

		local lhgname = "【 "..NpcMgr:GetReincarnateDataByID(IDList[rate]).LastName..NpcMgr:GetReincarnateDataByID(IDList[rate]).FristName.." 】"
		return lhgname
	else
		return nil
	end
end

function SPAWNLHG:AddOldID(ID)
	OldID[ID] = 1;
end

function SPAWNLHG:OnSave()
	local tbSave = { index1 = OldID };
	return tbSave;
end

function SPAWNLHG:OnLoad(tbLoad)
	if tbLoad ~= nil then
	OldID = tbLoad["index1"];
	end
end
-- The Chronicle of Hamza --

-- Debug functions --

if GetComputerName() == "STAKANYASH" then
    println("TCoH: Developer mode is active")
    CONFIG_DEVELOPER = true

	-- include test.lua
	EXECUTE_SCRIPT "data\\scripts\\test.lua"
else
    CONFIG_DEVELOPER = false
end

function DevPrint(msg)
	if CONFIG_DEVELOPER == true then
		println(msg)
	end
end

function DevLOG(msg)
	if CONFIG_DEVELOPER == true then
		LOG("[I] TCoH DEVLOG: "..msg)
	end
end

-- Game functions --

function StartMoney()
	if GetVar("AddedStartMoney").AsInt==0 then
		local min = 1000
		local max = 2500
		local randomMoney = math.random(min, max)
		g_Player:AddMoney( randomMoney )
		DevPrint("StartMoney: Added "..randomMoney.." coins.")

		SetVar("AddedStartMoney", 1)
	else
		AddFadingMsgId( "fm_commandcantusetwice" )
    	AddImportantFadingMsgId( "fm_commandcantusetwice" )
	end
end

function SetMainMenuTime()
	local now = os.date("*t")
	local hour = now.hour

	if hour then
		SetGameTime(hour, 0)
	else
		LOG("[E] TCoH: mainmenu.ssl: Can't get current hour. Reported hour: "..hour..".")
	end

	LOG("[I] TCoH: mainmenu.ssl: Current hour: "..hour..", game time set accordingly.")
end

function CreateFirstAttackersCS()
	CreateVehicleEx("UralStartBez","FrstAttacker0",CVector(2572.051, 267.215, 3917.664), 1062)
	CreateVehicleEx("UralStartBez","FrstAttacker1",CVector(2572.051, 267.215, 3917.664), 1062)
	CreateVehicleEx("BezHunter","FrstAttacker2",CVector(2572.051, 267.215, 3917.664), 1062)
	CreateVehicleEx("UralStartBez","FrstAttacker3",CVector(2572.051, 267.215, 3917.664), 1062)

	for i=0,3 do
		local veh = getObj("FrstAttacker"..i)
		if veh then
			veh:SetRotation(Quaternion(-0.055, -0.774, 0.005, 0.631))
			veh:SetGamePositionOnGround(CVector(getPos("FirstDeb_spawnloc_"..i)))
			veh:SetRandomSkin()
		end

		local skin = GetEntityByName("FrstAttacker"..i):GetSkin()

		SetVar("FirstAttackSkin"..i, tonumber(skin))
		DevPrint("CreateFirstAttackersCS: FirstAttackSkin"..i.." is: "..skin)
	end
end

function CreateFirstAttackers()
	CreateTeam("StartDebyli",1062,CVector(2572.051, 267.215, 3917.664),{"UralStartBez","UralStartBez","BezHunter", "UralStartBez"},CVector(2594.501, 262.854, 3906.361), nil)

	for i=0,3 do
		local skin = GetVar("FirstAttackSkin"..i).AsInt
		DevPrint("CreateFirstAttackers: FirstAttackSkin"..i.." is: "..skin)

		local vehcs = getObj("FrstAttacker"..i)
		if vehcs then
			vehcs:Remove()
			DevPrint("CreateFirstAttackers: Vehicle FrstAttacker"..i.." removed.")
		end

		local veh = getObj("StartDebyli_vehicle_"..i)
		if veh then
			veh:SetRotation(Quaternion(-0.055, -0.774, 0.005, 0.631))
			veh:SetGamePositionOnGround(CVector(getPos("FirstDeb_spawnloc_"..i)))
			veh:SetSkin(skin)
			DevPrint("CreateFirstAttackers: Skin "..skin.." for vehicle: "..i)
		end
	end
end

function CreateRacers()
	local WinningRandom = random(4)
	local positions = {
		{4,1,2,3},
		{1,4,2,3},
		{1,2,4,3},
		{1,3,2,4}
	}
	SetVar("WinningNumber", WinningRandom)

	local F = {}
	F[1] = CreateVehicleEx("UralRace00", "Formula1", CVector(getPos("RaceStart"..positions[WinningRandom][1].."_loc"))+CVector(0,1,0), 1100)
	F[2] = CreateVehicleEx("UralRace01", "Formula2", CVector(getPos("RaceStart"..positions[WinningRandom][2].."_loc"))+CVector(0,1,0), 1100)
	F[3] = CreateVehicleEx("UralMansurRace", "Formula3", CVector(getPos("RaceStart"..positions[WinningRandom][3].."_loc"))+CVector(0,1,0), 1100)
	F[4] = CreateVehicleEx("UralRace01", "Formula4", CVector(getPos("RaceStart"..positions[WinningRandom][4].."_loc"))+CVector(0,1,0), 1100)

	for i=1,4 do
		if F[i] then 
			F[i]:SetRotation(Quaternion(0.000, -0.999, 0.000, 0.050))
			if i==3 then
				F[i]:SetSkin(1)
			else
				F[i]:SetRandomSkin()
			end
			F[i]:SetForcedMaxTorque(500)
			F[i]:SetMaxSpeed(83.4)
			F[i]:SetCruisingSpeed(65)
		end
	end

	TActivate("RaceStartSpec_cs")

	local skin0 = GetEntityByName("Formula1"):GetSkin() 
	local skin1 = GetEntityByName("Formula2"):GetSkin() 
	local skin2 = GetEntityByName("Formula3"):GetSkin() 
	local skin3 = GetEntityByName("Formula4"):GetSkin() 

	SetVar("FormulaSkin0", tonumber(skin0))
	SetVar("FormulaSkin1", tonumber(skin1))
	SetVar("FormulaSkin2", tonumber(skin2))
	SetVar("FormulaSkin3", tonumber(skin3))

	local FVeh1 = CreateVehicleEx("UralRace00", "Formula1_1", CVector(getPos("RaceSpec_1L_loc"))+CVector(0,1,0), 1100)
	if FVeh1 then
		FVeh1:SetRotation(Quaternion(0.014, -0.011, -0.010, 1.000))
	end

	local FVeh2 = CreateVehicleEx("UralRace01", "Formula2_1", CVector(getPos("RaceSpec_1M_loc"))+CVector(0,1,0), 1100)
	if FVeh2 then
		FVeh2:SetRotation(Quaternion(0.014, -0.011, -0.010, 1.000))
	end

	local FVeh3 = CreateVehicleEx("UralMansurRace", "Formula3_1", CVector(getPos("RaceSpec_1R_loc"))+CVector(0,1,0), 1100)
	if FVeh3 then
		FVeh3:SetRotation(Quaternion(0.014, -0.011, -0.010, 1.000))
	end

	local FVeh4 = CreateVehicleEx("UralRace01", "Formula4_1", CVector(getPos("RaceSpec_1_1M_loc"))+CVector(0,1,0), 1100)
	if FVeh4 then
		FVeh4:SetRotation(Quaternion(0.014, -0.011, -0.010, 1.000))
	end
end

function RaceCutsceneCams()
	local winnum = GetVar("WinningNumber").AsInt
	local skin0 = GetVar("FormulaSkin0").AsInt
	local skin1 = GetVar("FormulaSkin1").AsInt
	local skin2 = GetVar("FormulaSkin2").AsInt
	local skin3 = GetVar("FormulaSkin3").AsInt

	local FVeh1 = GetEntityByName("Formula1")
	local FVeh1ID = FVeh1:GetId()

	local FVeh2 = GetEntityByName("Formula2")
	local FVeh2ID = FVeh2:GetId()

	local FVeh3 = GetEntityByName("Formula3")
	local FVeh3ID = FVeh3:GetId()

	local FVeh4 = GetEntityByName("Formula4")
    local FVeh4ID = FVeh4:GetId()

	local FVeh4_1 = GetEntityByName("Formula4_1")
	local FVeh4_1ID = FVeh4_1:GetId()

	DevPrint("RaceCutsceneCams: Winning number is "..winnum)

	if winnum == 1 then		
		Fly("RaceStart_cam04", CINEMATIC_AIM_TO_ID, FVeh1ID, 3, 1, 0 )
		Fly("RaceStart_cam01", CINEMATIC_AIM_TO_ID, FVeh2ID, 3, 0, 0 )
		Fly("RaceStart_cam02", CINEMATIC_AIM_TO_ID, FVeh3ID, 3, 0, 0 )
		Fly("RaceStart_cam03", CINEMATIC_AIM_TO_ID, FVeh4ID, 3, 0, 0 )
	elseif winnum == 2 then
		Fly("RaceStart_cam01", CINEMATIC_AIM_TO_ID, FVeh1ID, 3, 1, 0 )
		Fly("RaceStart_cam04", CINEMATIC_AIM_TO_ID, FVeh2ID, 3, 0, 0 )
		Fly("RaceStart_cam02", CINEMATIC_AIM_TO_ID, FVeh3ID, 3, 0, 0 )
		Fly("RaceStart_cam03", CINEMATIC_AIM_TO_ID, FVeh4ID, 3, 0, 0 )
	elseif winnum == 3 then
		Fly("RaceStart_cam01", CINEMATIC_AIM_TO_ID, FVeh1ID, 3, 1, 0 )
		Fly("RaceStart_cam02", CINEMATIC_AIM_TO_ID, FVeh2ID, 3, 0, 0 )
		Fly("RaceStart_cam04", CINEMATIC_AIM_TO_ID, FVeh3ID, 3, 0, 0 )
		Fly("RaceStart_cam03", CINEMATIC_AIM_TO_ID, FVeh4ID, 3, 0, 0 )
	elseif winnum == 4 then
		Fly("RaceStart_cam01", CINEMATIC_AIM_TO_ID, FVeh1ID, 3, 1, 0 )
		Fly("RaceStart_cam03", CINEMATIC_AIM_TO_ID, FVeh2ID, 3, 0, 0 )
		Fly("RaceStart_cam02", CINEMATIC_AIM_TO_ID, FVeh3ID, 3, 0, 0 )
		Fly("RaceStart_cam04", CINEMATIC_AIM_TO_ID, FVeh4ID, 3, 0, 0 )
	end

	Fly("RaceSpec_cam01", CINEMATIC_NO_AIM, nil, 3, 0, 0 )
	Fly("RaceSpec_cam02", CINEMATIC_AIM_TO_ID, FVeh4_1ID, 8.5, 0, 0 )
    Fly("RaceSpec_cam03", CINEMATIC_NO_AIM, nil, 3, 0, 0 )
	Fly("RaceSpec_cam04", CINEMATIC_NO_AIM, nil, 8, 0, 0 )
	Fly("RaceSpec_cam05", CINEMATIC_NO_AIM, nil, 8, 0, 0 )

	if winnum == 1 then		
		Fly("RaceSpec_cam06", CINEMATIC_AIM_TO_ID, FVeh1ID, 13, 0, 1 )
	elseif winnum == 2 then
		Fly("RaceSpec_cam06", CINEMATIC_AIM_TO_ID, FVeh2ID, 13, 0, 1 )
	elseif winnum == 3 then
		Fly("RaceSpec_cam06", CINEMATIC_AIM_TO_ID, FVeh3ID, 13, 0, 1 )
	elseif winnum == 4 then
		Fly("RaceSpec_cam06", CINEMATIC_AIM_TO_ID, FVeh4ID, 13, 0, 1 )
	end

	StartCinematic()

	local FVeh1 = getObj("Formula1_1")
	if FVeh1 then
		FVeh1:SetSkin(skin0)
	end

	local FVeh2 = getObj("Formula2_1")
	if FVeh2 then
		FVeh2:SetSkin(skin1)
	end

	local FVeh3 = getObj("Formula3_1")
	if FVeh3 then
		FVeh3:SetSkin(skin2)
	end

	local FVeh4 = getObj("Formula4_1")
	if FVeh4 then
		FVeh4:SetSkin(skin3)
	end
end

function CreateGadadAttackers()
	CreateTeam("GadadDebyli",1062,CVector(5525.333, 260.348, 6889.820),{"TankBez","UralShot","BelazShot","TankBez","TankBez"},CVector(5587.709, 260.537, 6833.567), nil)

	local GApos = {CVector(getPos("GadadMadSpawn1")), CVector(getPos("GadadMadSpawn2")), CVector(getPos("GadadMadSpawn3")), CVector(getPos("GadadMadSpawn4")), CVector(getPos("GadadMadSpawn5"))}
	local GArot = {Quaternion(0.004, 0.903, -0.001, 0.431), Quaternion(0.003, 0.397, -0.003, 0.918), Quaternion(0.003, 0.190, 0.006, 0.982), Quaternion(0.003, 0.997, -0.003, -0.075), Quaternion(0.009, 0.986, -0.004, 0.167)}

	local GA = {}
	GA[1] = getObj("GadadDebyli_vehicle_0")
	GA[2] = getObj("GadadDebyli_vehicle_1")
	GA[3] = getObj("GadadDebyli_vehicle_2")
	GA[4] = getObj("GadadDebyli_vehicle_3")
	GA[5] = getObj("GadadDebyli_vehicle_4")

	for i=1,5 do
		if GA[i] then
			GA[i]:SetGamePositionOnGround(GApos[i])
			GA[i]:SetRotation(GArot[i])
			GA[i]:SetRandomSkin()
		end
	end
end

function CreateHarakatDefenders()
	CreateTeam("GadadDefenders",1091,CVector(5480.567, 265.695, 6978.483),{"Hunter01","BelazShot","UralShot"},CVector(5436.812, 255.650, 7026.962), nil)

	local HDpos = {CVector(getPos("HaraDefSpawn1")), CVector(getPos("HaraDefSpawn2")), CVector(getPos("HaraDefSpawn3"))}
	local HDrot = {Quaternion(-0.014, -0.861, 0.003, 0.508), Quaternion(0.007, -0.142, -0.013, 0.990), Quaternion(0.003, -0.005, 0.003, 1.000)}

	local HD = {}
	HD[1] = getObj("GadadDefenders_vehicle_0")
	HD[2] = getObj("GadadDefenders_vehicle_1")
	HD[3] = getObj("GadadDefenders_vehicle_2")

	for i=1,3 do
		if HD[i] then
			HD[i]:SetGamePositionOnGround(HDpos[i])
			HD[i]:SetRotation(HDrot[i])
			HD[i]:SetRandomSkin()
		end
	end
end

function CreateAlfaranDefenders()
	CreateTeam("GadadAlfaDefenders",1092,CVector(5504.042, 274.573, 6686.349),{"BelazShot","Hunter01"},CVector(5479.855, 264.233, 6680.261), nil)

	local ADpos = {CVector(getPos("AlfaDefSpawn1")), CVector(getPos("HaraDefSpawn2")) + CVector(0,0,10)}
	local ADrot = {Quaternion(0.000, 0.994, 0.007, -0.111), Quaternion(0.003, 0.334, 0.002, 0.943)}

	local AD = {}
	AD[1] = getObj("GadadAlfaDefenders_vehicle_0")
	AD[2] = getObj("GadadAlfaDefenders_vehicle_1")

	for i=1,2 do
		if AD[i] then
			AD[i]:SetGamePositionOnGround(ADpos[i])
			AD[i]:SetRotation(ADrot[i])
			AD[i]:SetRandomSkin()
		end
	end
end

function CreateTheKefAttackers()
    CreateTeam("BanditsTeam",1024,CVector(6125.474, 254.088, 5072.637),{"UralShot1", "UralShot1", "UralShot", "UralShot1"},CVector(6173.737, 255.168, 5089.908), nil)

    local vehPos = {CVector(getPos("BanditKefSpawn1")), CVector(getPos("BanditKefSpawn2")), CVector(getPos("BanditKefSpawn3")), CVector(getPos("BanditKefSpawn4"))}
    local vehRot = {Quaternion(-0.004, 0.572, 0.002, 0.821), Quaternion(0.008, 0.385, -0.003, 0.923), Quaternion(-0.000, 0.385, -0.001, 0.923), Quaternion(-0.000, 0.385, -0.001, 0.923)}

    local veh = {}
    for i=1,4 do
        veh[i] = getObj("BanditsTeam_vehicle_"..(i-1))
    end

    for i=1,4 do
        if veh[i] then
            veh[i]:SetGamePositionOnGround(vehPos[i])
            veh[i]:SetRotation(vehRot[i])
            veh[i]:SetRandomSkin()
        end
    end
end

function CreateMansurAndParents()
	CreateVehicleEx("UralMansur", "MansurCar", CVector(5432.852, 251.100, 7027.151), 1090)
	CreateVehicleEx("UralShotParents", "ParentsCar", CVector(5466.223, 251.064, 7012.226), 1090)

	local Mansur = getObj("MansurCar")
	if Mansur then
		Mansur:SetRotation(Quaternion(0.002, -0.932, -0.003, -0.362))
		Mansur:SetSkin(1)
	end

	local Parents = getObj("ParentsCar")
	if Parents then
		Parents:SetRotation(Quaternion(0.001, 0.649, -0.003, -0.761))
		Parents:SetSkin(3)
	end
end

function CreateBuharaAndAivanJrAttackers()
	local attm = CreateTeam("BuharaAttack", 1025, CVector(1706.407, 231.845, 6608.407),{"UralShot1","UralShot1","Ural01","Cruiser01"}, CVector(1587.880, 229.640, 6611.723), nil, Quaternion(-0.052, 0.996, 0.024, -0.061))
		if attm then
			AddVehicleGunsWithRandomAffix( attm:GetVehicle(0), "kpvt01", 3, 10)
			attm:GetVehicle(1):AddItemsToRepository("add_stability_and_speed", 1)
			AddVehicleGunsWithRandomAffix( attm:GetVehicle(2), "hunterSideGun",  3, 8+random(2))
			AddVehicleGunsWithRandomAffix( attm:GetVehicle(3), "vulcan01", 3, 10)
		end

	local BApos = {CVector(getPos("BuharaAttackersSpawn0_loc")), CVector(getPos("BuharaAttackersSpawn1_loc")), CVector(getPos("BuharaAttackersSpawn2_loc")), CVector(getPos("BuharaAttackersSpawn3_loc"))}
	
	local BA = {}
	BA[1] = getObj("BuharaAttack_vehicle_0")
	BA[2] = getObj("BuharaAttack_vehicle_1")
	BA[3] = getObj("BuharaAttack_vehicle_2")
	BA[4] = getObj("BuharaAttack_vehicle_3")

	for i=1,4 do
		if BA[i] then
			BA[i]:SetGamePositionOnGround(BApos[i])
			BA[i]:SetRotation(Quaternion(-0.052, 0.996, 0.024, -0.061))
			BA[i]:SetRandomSkin()
		end
	end
end

function CreateBuharaAndAivanJr()
	CreateTeam("Buharers",1026, CVector(getPos("BuhSpawn_loc")),{"DemoUral1","DemoMolokovoz1"})
	CreateTeam("AivanJr", 1095, CVector(getPos("BuhSpawn_loc")),{"BelazShot1"})

	for i=0,1 do
		local buhara = getObj("Buharers_vehicle_"..i)
		if buhara then
			buhara:SetGamePositionOnGround(CVector(getPos("BuhDefSpawn"..i.."_loc")))
			buhara:SetRotation(Quaternion(-0.022, 0.083, -0.023, 0.996))
			buhara:SetSkin(0)
		end
	end

	local aivanjr = getObj("AivanJr_vehicle_0")
	if aivanjr then
		aivanjr:SetGamePositionOnGround(CVector(getPos("AivanJrDefSpawn_loc")))
		aivanjr:SetRotation(Quaternion(-0.022, 0.083, -0.023, 0.996))
		aivanjr:SetSkin(0)
	end
end

function CreateMadmanZarmek()
	local AttackerPrototypes = {"UralShot", "TankBez", "Hunter01", "UralDadHamza", "Hunter02"}

	local selectedProtos = {}
	for a = 1, 3 do
		local idx = math.random(1, table.getn(AttackerPrototypes))
		selectedProtos[a] = AttackerPrototypes[idx]
		DevPrint(selectedProtos)
	end

	SetVar("ZarmekFAProto0", selectedProtos[1])
	SetVar("ZarmekFAProto1", selectedProtos[2])
	SetVar("ZarmekFAProto2", selectedProtos[3])

	CreateTeam("Bezumtsi",1062,CVector(2572.051, 267.215, 3917.664), selectedProtos, CVector(2594.501, 262.854, 3906.361), nil)

	local BezPos = {CVector(getPos("MadManSpawn_firstarrive0_loc")), CVector(getPos("MadManSpawn_firstarrive1_loc")), CVector(getPos("MadManSpawn_firstarrive2_loc"))}

	local Bez = {}
	Bez[1] = getObj("Bezumtsi_vehicle_0")
	Bez[2] = getObj("Bezumtsi_vehicle_1")
	Bez[3] = getObj("Bezumtsi_vehicle_2")

	for i=1,3 do
		if Bez[i] then
			Bez[i]:SetGamePositionOnGround(BezPos[i])
			Bez[i]:SetRotation(Quaternion(0.002, -0.665, -0.001, 0.746))
			Bez[i]:SetRandomSkin()
		end
	end
end

function CreateMansurandAivenDefenders()
	CreateTeam("ManCar", 1090 ,CVector(2572.051, 267.215, 3917.664),{"UralMansur"},CVector(2594.501, 262.854, 3906.361), nil)
	CreateTeam("AivenCar", 1095 ,CVector(2572.051, 267.215, 3917.664),{"BelazShot1"},CVector(2594.501, 262.854, 3906.361), nil)

	local veh0 = getObj("ManCar_vehicle_0")
	if veh0 then
		veh0:SetGamePositionOnGround(CVector(getPos("MansurDefender_loc")))
		veh0:SetRotation(Quaternion(0.029, 0.831, 0.014, 0.555))
		veh0:SetSkin(1)
	end

	local veh1 = getObj("AivenCar_vehicle_0")
	if veh1 then
		veh1:SetGamePositionOnGround(CVector(getPos("AivenDefender_loc")))
		veh1:SetRotation(Quaternion(0.003, 0.864, 0.000, 0.504))
		veh1:SetSkin(0)
	end

	SetTolerance(1090, 1095, RS_ALLY)
	SetTolerance(1090, 1100, RS_ALLY)
	SetTolerance(1095, 1100, RS_ALLY)
	SetTolerance(1100, 1062, RS_ENEMY)
	SetTolerance(1090, 1062, RS_ENEMY)
	SetTolerance(1095, 1062, RS_ENEMY)
end

function CreateMansurandAivenAttack()
	CreateTeam("ManCar", 1090 ,CVector(2572.051, 267.215, 3917.664),{"UralMansur"},CVector(2594.501, 262.854, 3906.361), nil)
	CreateTeam("AivenCar", 1095 ,CVector(2572.051, 267.215, 3917.664),{"BelazShot1"},CVector(2594.501, 262.854, 3906.361), nil)

	local veh0 = getObj("ManCar_vehicle_0")
	if veh0 then
		veh0:SetGamePositionOnGround(CVector(getPos("MansurAttacktoBase_startfight_loc")))
		veh0:SetRotation(Quaternion(-0.000, 0.669, -0.000, 0.744))
		veh0:SetSkin(1)
	end

	local veh1 = getObj("AivenCar_vehicle_0")
	if veh1 then
		veh1:SetGamePositionOnGround(CVector(getPos("AivenAttacktoBase_startfight_loc")))
		veh1:SetRotation(Quaternion(-0.000, 0.669, -0.000, 0.744))
		veh1:SetSkin(0)
	end

	local AR = getObj("AivenCarGTZ_vehicle_0")
	if AR then
		AR:Remove()
	end

	SetTolerance(1090, 1095, RS_ALLY)
	SetTolerance(1090, 1100, RS_ALLY)
	SetTolerance(1095, 1100, RS_ALLY)
	SetTolerance(1100, 1062, RS_ENEMY)
	SetTolerance(1090, 1062, RS_ENEMY)
	SetTolerance(1095, 1062, RS_ENEMY)
end

function MadmanCutsceneSpawn()
	local AttackerPrototypes = {"UralShot", "TankBez", "BelazShot", "MirotvorecDefender", "CoolBelaz_2"}

	local selectedProtos = {}
	for i = 1, 4 do
		local idx = math.random(1, table.getn(AttackerPrototypes))
		selectedProtos[i] = AttackerPrototypes[idx]
	end

	SetVar("GadadAProto0", selectedProtos[1])
	SetVar("GadadAProto1", selectedProtos[2])
	SetVar("GadadAProto2", selectedProtos[3])
	SetVar("GadadAProto3", selectedProtos[4])

	local Madman1 = CreateVehicleEx(GetVar("GadadAProto0").AsString,"MadmanInvaders0",CVector(getPos("Madman_invasion_loc_0")), 1062)
	local Madman2 = CreateVehicleEx(GetVar("GadadAProto1").AsString,"MadmanInvaders1",CVector(getPos("Madman_invasion_loc_1")), 1062)
	local Madman3 = CreateVehicleEx(GetVar("GadadAProto2").AsString,"MadmanInvaders2",CVector(getPos("Madman_invasion_loc_2")), 1062)
	local Madman4 = CreateVehicleEx(GetVar("GadadAProto3").AsString,"MadmanInvaders3",CVector(getPos("Madman_invasion_loc_3")), 1062)

	for i=0,3 do
		local MadmanCar = getObj("MadmanInvaders"..i)
		if MadmanCar then
			MadmanCar:SetRandomSkin()
			MadmanCar:SetRotation(Quaternion(-0.049, -0.545, -0.008, 0.837))
			MadmanCar:SetExternalPathByName("Madman_Invasion_Path")
			MadmanCar:SetCruisingSpeed(25)
			MadmanCar:SetMaxSpeed(25)
			MadmanCar:setGodMode(1)
		end
	end	

	local Askin0 = GetEntityByName("MadmanInvaders0"):GetSkin()
	local Askin1 = GetEntityByName("MadmanInvaders1"):GetSkin() 
	local Askin2 = GetEntityByName("MadmanInvaders2"):GetSkin() 
	local Askin3 = GetEntityByName("MadmanInvaders3"):GetSkin() 

	SetVar("GadadASkin1", tonumber(Askin0))
	SetVar("GadadASkin2", tonumber(Askin1))
	SetVar("GadadASkin3", tonumber(Askin2))
	SetVar("GadadASkin4", tonumber(Askin3))
end

function MadmanCutsceneNeftegradSpawn(int)
	local selectedProtos = {}

	if int == 1 then
		local AttackerPrototypes = {"UralShot", "TankBez", "BelazShot", "MirotvorecDefender", "CoolBelaz_2"}

		for i = 1, 4 do
			local idx = math.random(1, table.getn(AttackerPrototypes))
			selectedProtos[i] = AttackerPrototypes[idx]
		end

		SetVar("NeftegradAProto0", selectedProtos[1])
		SetVar("NeftegradAProto1", selectedProtos[2])
		SetVar("NeftegradAProto2", selectedProtos[3])
		SetVar("NeftegradAProto3", selectedProtos[4])
	elseif int == 2 then
		selectedProtos = {
			GetVar("NeftegradAProto0").AsString,
			GetVar("NeftegradAProto1").AsString,
			GetVar("NeftegradAProto2").AsString,
			GetVar("NeftegradAProto3").AsString,
		}
	end

	local Attackers = CreateTeam("Neftegrad_attackers",1062,CVector(getPos("BuharAttack_loc")),selectedProtos,CVector(getPos("BAEndPoint_loc")), nil, Quaternion(-0.037, 0.992, 0.016, 0.117))
	local Defenders = CreateTeam("Neftegrad_defend",1060,CVector(getPos("BuharAttack_loc")),{"UralShot","DemoMolokovoz1"},CVector(getPos("BAEndPoint_loc")), nil, Quaternion(-0.037, 0.992, 0.016, 0.117))

	for i=0,1 do
		local DVehs = getObj("Neftegrad_defend_vehicle_"..i)
		if DVehs then
			DVehs:SetGamePositionOnGround(getPos("Neftegrad_defend_loc_"..i))
			if int == 1 then
				DVehs:SetRandomSkin()
			elseif int == 2 then
				DVehs:SetSkin(GetVar("NeftegradDSkin"..i).AsInt)
			end
			DVehs:SetRotation(Quaternion(-0.000, -0.181, -0.005, 0.984))
			DVehs:setGodMode(1)
		end
	end

	for i=0,3 do
		local AVehs = getObj("Neftegrad_attackers_vehicle_"..i)
		if AVehs then
			AVehs:SetGamePositionOnGround(getPos("Neftegrad_attack_loc_"..i))
			if int == 1 then
				AVehs:SetRandomSkin()
			elseif int == 2 then
				AVehs:SetSkin(GetVar("NeftegradASkin"..i).AsInt)
			end
			AVehs:SetRotation(Quaternion(0.014, -0.996, -0.056, 0.066))
			AVehs:setGodMode(1)
		end
	end

	if int == 1 then
		local Dskin0 = GetEntityByName("Neftegrad_defend_vehicle_0"):GetSkin()
		local Dskin1 = GetEntityByName("Neftegrad_defend_vehicle_1"):GetSkin() 

		local Askin0 = GetEntityByName("Neftegrad_attackers_vehicle_0"):GetSkin()
		local Askin1 = GetEntityByName("Neftegrad_attackers_vehicle_1"):GetSkin() 
		local Askin2 = GetEntityByName("Neftegrad_attackers_vehicle_2"):GetSkin() 
		local Askin3 = GetEntityByName("Neftegrad_attackers_vehicle_3"):GetSkin() 

		SetVar("NeftegradDSkin0", tonumber(Dskin0))
		SetVar("NeftegradDSkin1", tonumber(Dskin1))

		SetVar("NeftegradASkin1", tonumber(Askin0))
		SetVar("NeftegradASkin2", tonumber(Askin1))
		SetVar("NeftegradASkin3", tonumber(Askin2))
		SetVar("NeftegradASkin4", tonumber(Askin3))
	end
end

function MadmanCutsceneNeftegradRemove()
	for i=0,1 do
		local DVehs = getObj("Neftegrad_defend_vehicle_"..i)
		if DVehs then
			DVehs:Remove()
		end
	end

	for i=0,3 do
		local AVehs = getObj("Neftegrad_attackers_vehicle_"..i)
		if AVehs then
			AVehs:Remove()
		end
	end
end

function MadmanCutsceneKefSpawn()
	local AttackerPrototypes = {"UralShot", "TankBez", "BelazShot", "MirotvorecDefender", "CoolBelaz_2"}

	local selectedProtos = {}
	for i = 1, 5 do
		local idx = math.random(1, table.getn(AttackerPrototypes))
		selectedProtos[i] = AttackerPrototypes[idx]
	end

	SetVar("KefAProto0", selectedProtos[1])
	SetVar("KefAProto1", selectedProtos[2])
	SetVar("KefAProto2", selectedProtos[3])
	SetVar("KefAProto3", selectedProtos[4])
	SetVar("KefAProto4", selectedProtos[5])

	local Attackers = CreateTeam("Kef_Attack",1062,CVector(getPos("BuharAttack_loc")),selectedProtos,CVector(getPos("BAEndPoint_loc")), nil, Quaternion(-0.037, 0.992, 0.016, 0.117))
	local Defenders = CreateTeam("Kef_Defend",1025,CVector(getPos("BuharAttack_loc")),{"BelazShot","UralShot","PlayerStartCar","Hunter01"},CVector(getPos("BAEndPoint_loc")), nil, Quaternion(-0.037, 0.992, 0.016, 0.117))

	for i=0,4 do
		local AVehs = getObj("Kef_Attack_vehicle_"..i)
		if AVehs then
			AVehs:SetGamePositionOnGround(getPos("Kef_Attack_loc_"..i))
			AVehs:setGodMode(1)
			AVehs:SetRandomSkin()
			AVehs:SetRotation(Quaternion(-0.001, 0.417, 0.000, 0.909))
		end
	end

	for i=0,3 do
		local DVehs = getObj("Kef_Defend_vehicle_"..i)
		if DVehs then
			DVehs:setGodMode(1)
			DVehs:SetGamePositionOnGround(getPos("Kef_Defend_loc_"..i))
			if i==2 then
				local PSkin = GetVar("PlayerMilkSkin").AsInt
				DVehs:SetSkin(PSkin)
			else
				DVehs:SetRandomSkin()
			end
			DVehs:SetRotation(Quaternion(0.004, 0.909, -0.001, -0.417))
		end
	end

	local Dskin0 = GetEntityByName("Kef_Defend_vehicle_0"):GetSkin()
	local Dskin1 = GetEntityByName("Kef_Defend_vehicle_1"):GetSkin() 
	local Dskin3 = GetEntityByName("Kef_Defend_vehicle_3"):GetSkin() 

	local Askin0 = GetEntityByName("Kef_Attack_vehicle_0"):GetSkin()
	local Askin1 = GetEntityByName("Kef_Attack_vehicle_1"):GetSkin() 
	local Askin2 = GetEntityByName("Kef_Attack_vehicle_2"):GetSkin()
	local Askin3 = GetEntityByName("Kef_Attack_vehicle_3"):GetSkin() 
	local Askin4 = GetEntityByName("Kef_Attack_vehicle_4"):GetSkin() 

	SetVar("KefDSkin0", tonumber(Dskin0))
	SetVar("KefDSkin1", tonumber(Dskin1))
	SetVar("KefDSkin3", tonumber(Dskin3))

	SetVar("KefASkin0", tonumber(Askin0))
	SetVar("KefASkin1", tonumber(Askin1))
	SetVar("KefASkin2", tonumber(Askin2))
	SetVar("KefASkin3", tonumber(Askin3))
	SetVar("KefASkin4", tonumber(Askin4))
end

function MadmanCutsceneKefRemove()
	for i=0,4 do
		local AVehs = getObj("Kef_Attack_vehicle_"..i)
		if AVehs then
			AVehs:Remove()
		end
	end

	for i=0,3 do
		local DVehs = getObj("Kef_Defend_vehicle_"..i)
		if DVehs then
			DVehs:Remove()
		end
	end
end

function MadmanCutsceneAlihamSpawn()
	local AttackerPrototypes = {"UralShot", "TankBez", "BelazShot", "MirotvorecDefender", "CoolBelaz_2", "Hunter01"}

	local selectedProtos = {}
	for i = 1, 4 do
		local idx = math.random(1, table.getn(AttackerPrototypes))
		selectedProtos[i] = AttackerPrototypes[idx]
	end

	SetVar("AlihamAProto0", selectedProtos[1])
	SetVar("AlihamAProto1", selectedProtos[2])
	SetVar("AlihamAProto2", selectedProtos[3])
	SetVar("AlihamAProto3", selectedProtos[4])

	local Attackers = CreateTeam("Aliham_Attack",1062,CVector(getPos("BuharAttack_loc")),selectedProtos,CVector(getPos("BAEndPoint_loc")), nil, Quaternion(-0.037, 0.992, 0.016, 0.117))
	local Defenders = CreateTeam("Aliham_Defend",1060,CVector(getPos("BuharAttack_loc")),{"UralShot","DemoMolokovoz1","Hunter01"},CVector(getPos("BAEndPoint_loc")), nil, Quaternion(-0.037, 0.992, 0.016, 0.117))

	for i=0,3 do
		local AVehs = getObj("Aliham_Attack_vehicle_"..i)
		if AVehs then
			AVehs:SetGamePositionOnGround(getPos("Aliham_attack_loc_"..i))
			AVehs:SetRandomSkin()
			AVehs:SetRotation(Quaternion(0.010, 0.810, -0.002, -0.586))
			AVehs:setGodMode(1)
		end
	end

	for i=0,2 do
		local DVehs = getObj("Aliham_Defend_vehicle_"..i)
		if DVehs then
			DVehs:SetGamePositionOnGround(getPos("Aliham_defend_loc_"..i))
			DVehs:SetRandomSkin()
			DVehs:SetRotation(Quaternion(-0.001, 0.483, 0.001, 0.875))
			DVehs:setGodMode(1)
		end
	end

	local Dskin0 = GetEntityByName("Aliham_Defend_vehicle_0"):GetSkin()
	local Dskin1 = GetEntityByName("Aliham_Defend_vehicle_1"):GetSkin()
	local Dskin2 = GetEntityByName("Aliham_Defend_vehicle_2"):GetSkin()

	local Askin0 = GetEntityByName("Aliham_Attack_vehicle_0"):GetSkin()
	local Askin1 = GetEntityByName("Aliham_Attack_vehicle_1"):GetSkin()
	local Askin2 = GetEntityByName("Aliham_Attack_vehicle_2"):GetSkin()
	local Askin3 = GetEntityByName("Aliham_Attack_vehicle_3"):GetSkin()

	SetVar("AlihamDskin0", tonumber(Dskin0))
	SetVar("AlihamDskin1", tonumber(Dskin1))
	SetVar("AlihamDskin2", tonumber(Dskin2))

	SetVar("AlihamAskin0", tonumber(Askin0))
	SetVar("AlihamAskin1", tonumber(Askin1))
	SetVar("AlihamAskin2", tonumber(Askin2))
	SetVar("AlihamAskin3", tonumber(Askin3))
end

function MadmanCutsceneAlihamRemove()
	for i=0,3 do
		local AVehs = getObj("Aliham_Attack_vehicle_"..i)
		if AVehs then
			AVehs:Remove()
		end
	end

	for i=0,2 do
		local DVehs = getObj("Aliham_Defend_vehicle_"..i)
		if DVehs then
			DVehs:Remove()
		end
	end
end

function SpawnBotsAliham()
	local Madman1 = CreateVehicleEx(GetVar("AlihamAProto0").AsString,"MadmanInvadersAliham0",CVector(getPos("Aliham_attack_loc_0")), 1062)
	local Madman2 = CreateVehicleEx(GetVar("AlihamAProto1").AsString,"MadmanInvadersAliham1",CVector(getPos("Aliham_attack_loc_1")), 1062)
	local Madman3 = CreateVehicleEx(GetVar("AlihamAProto2").AsString,"MadmanInvadersAliham2",CVector(getPos("Aliham_attack_loc_2")), 1062)
	local Madman4 = CreateVehicleEx(GetVar("AlihamAProto3").AsString,"MadmanInvadersAliham3",CVector(getPos("Aliham_attack_loc_3")), 1062)

	local Defender1 = CreateVehicleEx("UralShot","MadmanDefendAliham0",CVector(getPos("Aliham_defend_loc_0")), 1060)
	local Defender2 = CreateVehicleEx("DemoMolokovoz1","MadmanDefendAliham1",CVector(getPos("Aliham_defend_loc_1")), 1060)
	local Defender3 = CreateVehicleEx("Hunter01","MadmanDefendAliham2",CVector(getPos("Aliham_defend_loc_2")), 1060)

	local Dskin0 = GetVar("AlihamDskin0").AsInt
	local Dskin1 = GetVar("AlihamDskin1").AsInt
	local Dskin2 = GetVar("AlihamDskin2").AsInt

	local Askin0 = GetVar("AlihamAskin0").AsInt
	local Askin1 = GetVar("AlihamAskin1").AsInt
	local Askin2 = GetVar("AlihamAskin2").AsInt
	local Askin3 = GetVar("AlihamAskin3").AsInt

	for i=0,2 do
		local DefendCar = getObj("MadmanDefendAliham"..i)
		if DefendCar then
			if i==0 then
				if 0 > Dskin0 then
					DefendCar:SetRandomSkin()
				else
					DefendCar:SetSkin(Dskin0)
				end
			elseif i==1 then
				if 0 > Dskin1 then
					DefendCar:SetRandomSkin()
				else
					DefendCar:SetSkin(Dskin1)
				end
			elseif i==2 then
				if 0 > Dskin2 then
					DefendCar:SetRandomSkin()
				else
					DefendCar:SetSkin(Dskin2)
				end
			end
			DefendCar:SetRotation(Quaternion(-0.001, 0.483, 0.001, 0.875))
			DefendCar:setGodMode(1)
		end
	end

	for i=0,3 do
		local MadmanCar = getObj("MadmanInvadersAliham"..i)
		if MadmanCar then
			if i==0 then
				if 0 > Askin0 then
					MadmanCar:SetRandomSkin()
				else
					MadmanCar:SetSkin(Askin0)
				end
			elseif i==1 then
				if 0 > Askin1 then
					MadmanCar:SetRandomSkin()
				else
					MadmanCar:SetSkin(Askin1)
				end
			elseif i==2 then
				if 0 > Askin2 then
					MadmanCar:SetRandomSkin()
				else
					MadmanCar:SetSkin(Askin2)
				end
			elseif i==3 then
				if 0 > Askin3 then
					MadmanCar:SetRandomSkin()
				else
					MadmanCar:SetSkin(Askin3)
				end
			end
			MadmanCar:SetRotation(Quaternion(0.010, 0.810, -0.002, -0.586))
			MadmanCar:setGodMode(1)
		end
	end
end 

function DespawnBotsSpawnFightersAliham()
	local selectedProtos = {
		GetVar("AlihamAProto0").AsString,
		GetVar("AlihamAProto1").AsString,
		GetVar("AlihamAProto2").AsString,
		GetVar("AlihamAProto3").AsString,
	}

	local Attackers = CreateTeam("MadmanInvadersAliham",1062,CVector(getPos("BuharAttack_loc")),selectedProtos,CVector(getPos("BAEndPoint_loc")), nil, Quaternion(-0.037, 0.992, 0.016, 0.117))
	local Defenders = CreateTeam("MadmanDefendAliham",1060,CVector(getPos("BuharAttack_loc")),{"UralShot","DemoMolokovoz1","Hunter01"},CVector(getPos("BAEndPoint_loc")), nil, Quaternion(-0.037, 0.992, 0.016, 0.117))

	local Dskin0 = GetVar("AlihamDskin0").AsInt
	local Dskin1 = GetVar("AlihamDskin1").AsInt
	local Dskin2 = GetVar("AlihamDskin2").AsInt

	local Askin0 = GetVar("AlihamAskin0").AsInt
	local Askin1 = GetVar("AlihamAskin1").AsInt
	local Askin2 = GetVar("AlihamAskin2").AsInt
	local Askin3 = GetVar("AlihamAskin3").AsInt

	for i=0,2 do
		local dBots = getObj("MadmanDefendAliham"..i)
		if dBots then
			dBots:Remove()
		end

		local DefendCar = getObj("MadmanDefendAliham_vehicle_"..i)
		if DefendCar then
			if i==0 then
				if 0 > Dskin0 then
					DefendCar:SetRandomSkin()
				else
					DefendCar:SetSkin(Dskin0)
				end
			elseif i==1 then
				if 0 > Dskin1 then
					DefendCar:SetRandomSkin()
				else
					DefendCar:SetSkin(Dskin1)
				end
			elseif i==2 then
				if 0 > Dskin2 then
					DefendCar:SetRandomSkin()
				else
					DefendCar:SetSkin(Dskin2)
				end
			end
			DefendCar:SetRotation(Quaternion(-0.001, 0.483, 0.001, 0.875))
			DefendCar:SetGamePositionOnGround(getPos("Aliham_defend_loc_"..i))
		end
	end	

	for i=0,3 do
		local ABots = getObj("MadmanInvadersAliham"..i)
		if ABots then
			ABots:Remove()
		end

		local MadmanCar = getObj("MadmanInvadersAliham_vehicle_"..i)
		if MadmanCar then
			if i==0 then
				if 0 > Askin0 then
					MadmanCar:SetRandomSkin()
				else
					MadmanCar:SetSkin(Askin0)
				end
			elseif i==1 then
				if 0 > Askin1 then
					MadmanCar:SetRandomSkin()
				else
					MadmanCar:SetSkin(Askin1)
				end
			elseif i==2 then
				if 0 > Askin2 then
					MadmanCar:SetRandomSkin()
				else
					MadmanCar:SetSkin(Askin2)
				end
			elseif i==3 then
				if 0 > Askin3 then
					MadmanCar:SetRandomSkin()
				else
					MadmanCar:SetSkin(Askin3)
				end
			end
			MadmanCar:SetRotation(Quaternion(0.010, 0.810, -0.002, -0.586))
			MadmanCar:SetGamePositionOnGround(getPos("Aliham_attack_loc_"..i))
		end
	end	
end

function GadadBotSpawn()
	local Madman1 = CreateVehicleEx(GetVar("GadadAProto0").AsString,"GMadmanInvaders0",CVector(getPos("Gadad_attack_loc_0")), 1062)
	local Madman2 = CreateVehicleEx(GetVar("GadadAProto1").AsString,"GMadmanInvaders1",CVector(getPos("Gadad_attack_loc_1")), 1062)
	local Madman3 = CreateVehicleEx(GetVar("GadadAProto2").AsString,"GMadmanInvaders2",CVector(getPos("Gadad_attack_loc_2")), 1062)
	local Madman4 = CreateVehicleEx(GetVar("GadadAProto3").AsString,"GMadmanInvaders3",CVector(getPos("Gadad_attack_loc_3")), 1062)

	local skin0 = GetVar("GadadASkin1").AsInt
	local skin1 = GetVar("GadadASkin2").AsInt
	local skin2 = GetVar("GadadASkin3").AsInt
	local skin3 = GetVar("GadadASkin4").AsInt

	SetTolerance(1023, 1062, RS_NEUTRAL)

	for i=0,3 do
		local A = getObj("GMadmanInvaders"..i)
		if A then
			A:setGodMode(1)
			A:SetRotation(Quaternion(-0.001, 0.145, 0.000, 0.989))
			if i==0 then
				if 0 > skin0 then
					A:SetRandomSkin()
				else
					A:SetSkin(skin0)
				end
			elseif i==1 then
				if 0 > skin1 then
					A:SetRandomSkin()
				else
					A:SetSkin(skin1)
				end
			elseif i==2 then
				if 0 > skin2 then
					A:SetRandomSkin()
				else
					A:SetSkin(skin2)
				end
			elseif i==3 then
				if 0 > skin3 then
					A:SetRandomSkin()
				else
					A:SetSkin(skin3)
				end
			end
		end
	end
end

function DespawnBotsSpawnFightersGadad()
	local selectedProtos = {
		GetVar("GadadAProto0").AsString,
		GetVar("GadadAProto1").AsString,
		GetVar("GadadAProto2").AsString,
		GetVar("GadadAProto3").AsString,
	}

	local Attackers = CreateTeam("MadmanInvadersGadad",1062,CVector(getPos("BuharAttack_loc")),selectedProtos,CVector(getPos("BAEndPoint_loc")), nil, Quaternion(-0.037, 0.992, 0.016, 0.117))

	local Askin0 = GetVar("GadadASkin1").AsInt
	local Askin1 = GetVar("GadadASkin2").AsInt
	local Askin2 = GetVar("GadadASkin3").AsInt
	local Askin3 = GetVar("GadadASkin4").AsInt

	for i=0,3 do
		local ABots = getObj("GMadmanInvaders"..i)
		if ABots then
			ABots:Remove()
		end

		local MadmanCar = getObj("MadmanInvadersGadad_vehicle_"..i)
		if MadmanCar then
			if i==0 then
				if 0 > Askin0 then
					MadmanCar:SetRandomSkin()
				else
					MadmanCar:SetSkin(Askin0)
				end
			elseif i==1 then
				if 0 > Askin1 then
					MadmanCar:SetRandomSkin()
				else
					MadmanCar:SetSkin(Askin1)
				end
			elseif i==2 then
				if 0 > Askin2 then
					MadmanCar:SetRandomSkin()
				else
					MadmanCar:SetSkin(Askin2)
				end
			elseif i==3 then
				if 0 > Askin3 then
					MadmanCar:SetRandomSkin()
				else
					MadmanCar:SetSkin(Askin3)
				end
			end
			MadmanCar:SetRotation(Quaternion(-0.001, 0.145, 0.000, 0.989))
			MadmanCar:SetGamePositionOnGround(getPos("Gadad_attack_loc_"..i))
		end
	end	
end

function SpawnBotsKef()
	local A1 = CreateVehicleEx(GetVar("KefAProto0").AsString,"KMadmanInvaders0",CVector(getPos("Kef_Attack_loc_0")), 1062)
	local A2 = CreateVehicleEx(GetVar("KefAProto1").AsString,"KMadmanInvaders1",CVector(getPos("Kef_Attack_loc_1")), 1062)
	local A3 = CreateVehicleEx(GetVar("KefAProto2").AsString,"KMadmanInvaders2",CVector(getPos("Kef_Attack_loc_2")), 1062)
	local A4 = CreateVehicleEx(GetVar("KefAProto3").AsString,"KMadmanInvaders3",CVector(getPos("Kef_Attack_loc_3")), 1062)
	local A5 = CreateVehicleEx(GetVar("KefAProto4").AsString,"KMadmanInvaders4",CVector(getPos("Kef_Attack_loc_4")), 1062)

	local D1 = CreateVehicleEx("BelazShot","KMadmanDefend0",CVector(getPos("Kef_Defend_loc_0")), 1025)
	local D2 = CreateVehicleEx("UralShot","KMadmanDefend1",CVector(getPos("Kef_Defend_loc_1")), 1025)
	local D3 = CreateVehicleEx("PlayerStartCar","KMadmanDefend2",CVector(getPos("Kef_Defend_loc_2")), 1025)
	local D4 = CreateVehicleEx("Hunter01","KMadmanDefend3",CVector(getPos("Kef_Defend_loc_3")), 1025)

	local Dskin0 = GetVar("KefDSkin0").AsInt
	local Dskin1 = GetVar("KefDSkin1").AsInt
	local Dskin2 = GetVar("PlayerMilkSkin").AsInt
	local Dskin3 = GetVar("KefDSkin3").AsInt

	local Askin0 = GetVar("KefASkin0").AsInt
	local Askin1 = GetVar("KefASkin1").AsInt
	local Askin2 = GetVar("KefASkin2").AsInt
	local Askin3 = GetVar("KefASkin3").AsInt
	local Askin4 = GetVar("KefASkin4").AsInt

	for i=0,4 do
		local AVehs = getObj("KMadmanInvaders"..i)
		if AVehs then
			AVehs:setGodMode(1)
			AVehs:SetRotation(Quaternion(-0.001, 0.417, 0.000, 0.909))
			if i==0 then
				if 0 > Askin0 then
					AVehs:SetRandomSkin()
				else
					AVehs:SetSkin(Askin0)
				end
			elseif i==1 then
				if 0 > Askin1 then
					AVehs:SetRandomSkin()
				else
					AVehs:SetSkin(Askin1)
				end
			elseif i==2 then
				if 0 > Askin2 then
					AVehs:SetRandomSkin()
				else
					AVehs:SetSkin(Askin2)
				end
			elseif i==3 then
				if 0 > Askin3 then
					AVehs:SetRandomSkin()
				else
					AVehs:SetSkin(Askin3)
				end
			elseif i==4 then
				if 0 > Askin4 then
					AVehs:SetRandomSkin()
				else
					AVehs:SetSkin(Askin4)
				end
			end
		end
	end

	for i=0,3 do
		local DVehs = getObj("KMadmanDefend"..i)
		if DVehs then
			DVehs:setGodMode(1)
			if i==0 then
				if 0 > Dskin0 then
					DVehs:SetRandomSkin()
				else
					DVehs:SetSkin(Dskin0)
				end
			elseif i==1 then
				if 0 > Dskin1 then
					DVehs:SetRandomSkin()
				else
					DVehs:SetSkin(Dskin1)
				end
			elseif i==2 then
				if 0 > Dskin2 then
					DVehs:SetRandomSkin()
				else
					DVehs:SetSkin(Dskin2)
				end
			elseif i==3 then
				if 0 > Dskin3 then
					DVehs:SetRandomSkin()
				else
					DVehs:SetSkin(Dskin3)
				end
			end
			DVehs:SetRotation(Quaternion(0.004, 0.909, -0.001, -0.417))
		end
	end

	SetTolerance(1025,1062,RS_NEUTRAL)
end

function DespawnBotsSpawnFightersKef()
	local selectedProtos = {
		GetVar("KefAProto0").AsString,
		GetVar("KefAProto1").AsString,
		GetVar("KefAProto2").AsString,
		GetVar("KefAProto3").AsString,
		GetVar("KefAProto4").AsString,
	}

	local Attackers = CreateTeam("KefInvasionAttack",1062,CVector(getPos("BuharAttack_loc")),selectedProtos,CVector(getPos("BAEndPoint_loc")), nil, Quaternion(-0.037, 0.992, 0.016, 0.117))
	local Defenders = CreateTeam("KefInvasionDefend",1025,CVector(getPos("BuharAttack_loc")),{"BelazShot","UralShot","PlayerStartCar","Hunter01"},CVector(getPos("BAEndPoint_loc")), nil, Quaternion(-0.037, 0.992, 0.016, 0.117))

	local Dskin0 = GetVar("KefDSkin0").AsInt
	local Dskin1 = GetVar("KefDSkin1").AsInt
	local Dskin2 = GetVar("PlayerMilkSkin").AsInt
	local Dskin3 = GetVar("KefDSkin3").AsInt

	local Askin0 = GetVar("KefASkin0").AsInt
	local Askin1 = GetVar("KefASkin1").AsInt
	local Askin2 = GetVar("KefASkin2").AsInt
	local Askin3 = GetVar("KefASkin3").AsInt
	local Askin4 = GetVar("KefASkin4").AsInt

	for i=0,3 do
		local dBots = getObj("KMadmanDefend"..i)
		if dBots then
			dBots:Remove()
		end

		local Defend = getObj("KefInvasionDefend_vehicle_"..i)
		if Defend then
			if i==0 then
				if 0 > Dskin0 then
					Defend:SetRandomSkin()
				else
					Defend:SetSkin(Dskin0)
				end
			elseif i==1 then
				if 0 > Dskin1 then
					Defend:SetRandomSkin()
				else
					Defend:SetSkin(Dskin1)
				end
			elseif i==2 then
				if 0 > Dskin2 then
					Defend:SetRandomSkin()
					Defend:setGodMode(1)
				else
					Defend:SetSkin(Dskin2)
					Defend:setGodMode(1)
				end
			elseif i==3 then
				if 0 > Dskin3 then
					Defend:SetRandomSkin()
				else
					Defend:SetSkin(Dskin3)
				end
			end
			Defend:SetRotation(Quaternion(0.004, 0.909, -0.001, -0.417))
			Defend:SetGamePositionOnGround(getPos("Kef_Defend_loc_"..i))
		end
	end	

	for i=0,4 do
		local aBots = getObj("KMadmanInvaders"..i)
		if aBots then
			aBots:Remove()
		end

		local AVehs = getObj("KefInvasionAttack_vehicle_"..i)
		if AVehs then
			AVehs:SetGamePositionOnGround(getPos("Kef_Attack_loc_"..i))
			AVehs:SetRotation(Quaternion(-0.001, 0.417, 0.000, 0.909))
			if i==0 then
				if 0 > Askin0 then
					AVehs:SetRandomSkin()
				else
					AVehs:SetSkin(Askin0)
				end
			elseif i==1 then
				if 0 > Askin1 then
					AVehs:SetRandomSkin()
				else
					AVehs:SetSkin(Askin1)
				end
			elseif i==2 then
				if 0 > Askin2 then
					AVehs:SetRandomSkin()
				else
					AVehs:SetSkin(Askin2)
				end
			elseif i==3 then
				if 0 > Askin3 then
					AVehs:SetRandomSkin()
				else
					AVehs:SetSkin(Askin3)
				end
			elseif i==4 then
				if 0 > Askin4 then
					AVehs:SetRandomSkin()
				else
					AVehs:SetSkin(Askin4)
				end
			end
		end
	end
end

function NeftegradBotSpawn()
	local A1 = CreateVehicleEx(GetVar("NeftegradAProto0").AsString, "NMadmanInvaders0", CVector(getPos("Neftegrad_attack_loc_0")), 1062)
	local A2 = CreateVehicleEx(GetVar("NeftegradAProto1").AsString, "NMadmanInvaders1", CVector(getPos("Neftegrad_attack_loc_1")), 1062)
	local A3 = CreateVehicleEx(GetVar("NeftegradAProto2").AsString, "NMadmanInvaders2", CVector(getPos("Neftegrad_attack_loc_2")), 1062)
	local A4 = CreateVehicleEx(GetVar("NeftegradAProto3").AsString, "NMadmanInvaders3", CVector(getPos("Neftegrad_attack_loc_3")), 1062)

	local D1 = CreateVehicleEx("UralShot","NMadmanDefend0",CVector(getPos("Neftegrad_defend_loc_0")), 1060)
	local D2 = CreateVehicleEx("DemoMolokovoz1","NMadmanDefend1",CVector(getPos("Neftegrad_defend_loc_1")), 1060)

	local Dskin0 = GetVar("NeftegradDSkin0").AsInt
	local Dskin1 = GetVar("NeftegradDSkin1").AsInt

	local Askin0 = GetVar("NeftegradASkin1").AsInt
	local Askin1 = GetVar("NeftegradASkin2").AsInt
	local Askin2 = GetVar("NeftegradASkin3").AsInt

	for i=0,1 do
		local DVehs = getObj("Neftegrad_defend_vehicle_"..i)
		if DVehs then
			if i==0 then
				if 0 > Dskin0 then
					DVehs:SetRandomSkin()
				else
					DVehs:SetSkin(Dskin0)
				end
			else
				if 0 > Dskin1 then
					DVehs:SetRandomSkin()
				else
					DVehs:SetSkin(Dskin1)
				end
			end
			DVehs:SetRotation(Quaternion(-0.000, -0.181, -0.005, 0.984))
			DVehs:setGodMode(1)
		end
	end

	for i=0,3 do
		local AVehs = getObj("NMadmanInvaders"..i)
		if AVehs then
			if i==0 then
				if 0 > Askin0 then
					AVehs:SetRandomSkin()
				else
					AVehs:SetSkin(Askin0)
				end
			elseif i==1 then
				if 0 > Askin1 then
					AVehs:SetRandomSkin()
				else
					AVehs:SetSkin(Askin1)
				end
			elseif i==2 then
				if 0 > Askin2 then
					AVehs:SetRandomSkin()
				else
					AVehs:SetSkin(Askin2)
				end
			end
			AVehs:SetRotation(Quaternion(0.014, -0.996, -0.056, 0.066))
			AVehs:setGodMode(1)
		end
	end
end

function DespawnBotsSpawnFightersNG()
	local selectedProtos = {
		GetVar("NeftegradAProto0").AsString,
		GetVar("NeftegradAProto1").AsString,
		GetVar("NeftegradAProto2").AsString,
		GetVar("NeftegradAProto3").AsString,
	}

	local Attackers = CreateTeam("NGMadmanInvaders", 1062, CVector(getPos("BuharAttack_loc")), selectedProtos, CVector(getPos("BAEndPoint_loc")), nil, Quaternion(-0.037, 0.992, 0.016, 0.117))
	local Defenders = CreateTeam("NGDefenders",1060,CVector(getPos("BuharAttack_loc")),{"UralShot","DemoMolokovoz1"},CVector(getPos("BAEndPoint_loc")), nil, Quaternion(-0.037, 0.992, 0.016, 0.117))
	local SDefenders = CreateTeam("NGSDefenders",1061,CVector(getPos("BuharAttack_loc")),{"Cruiser01","Cruiser01"},CVector(getPos("BAEndPoint_loc")), nil, Quaternion(-0.037, 0.992, 0.016, 0.117))

	local Dskin1 = GetVar("NeftegradDSkin1").AsInt

	local Askin0 = GetVar("NeftegradASkin1").AsInt
	local Askin2 = GetVar("NeftegradASkin3").AsInt

	for i=0,1 do
		local d = getObj("NMadmanDefend"..i)
		if d then
			d:Remove()
		end

		local DVehs = getObj("NGDefenders_vehicle_"..i)
		if DVehs then
			if i==0 then
				DVehs:AddModifier("hp", "= 0")
			else
				if 0 > Dskin1 then
					DVehs:SetRandomSkin()
				else
					DVehs:SetSkin(Dskin1)
				end
			end
			DVehs:SetGamePositionOnGround(getPos("Neftegrad_defend_loc_"..i))
			DVehs:SetRotation(Quaternion(-0.000, -0.181, -0.005, 0.984))
		end

		local SDVehs = getObj("NGSDefenders_vehicle_"..i)
		if SDVehs then
			if i==0 then
				SDVehs:SetGamePositionOnGround(getPos("Neftegrad_defend_loc_0")+CVector(10,0,0))
			else
				SDVehs:SetGamePositionOnGround(getPos("Neftegrad_defend_loc_1")+CVector(10,0,0))
			end
			SDVehs:SetRotation(Quaternion(-0.000, -0.181, -0.005, 0.984))
			SDVehs:SetRandomSkin()
			SDVehs:setGodMode(1)
		end
	end

	for i=0,3 do
		local a = getObj("NMadmanInvaders"..i)
		if a then
			a:Remove()
		end

		local AVehs = getObj("NGMadmanInvaders_vehicle_"..i)
		if AVehs then
			if i==0 then
				if 0 > Askin0 then
					AVehs:SetRandomSkin()
				else
					AVehs:SetSkin(Askin0)
				end
			elseif i==1 then
				local NGA1HP = math.random(1000, 2000)
				AVehs:AddModifier("hp", "= "..NGA1HP)
			elseif i==2 then
				if 0 > Askin2 then
					AVehs:SetRandomSkin()
				else
					AVehs:SetSkin(Askin2)
				end
			end
			AVehs:SetGamePositionOnGround(getPos("Neftegrad_attack_loc_"..i))
			AVehs:SetRotation(Quaternion(0.014, -0.996, -0.056, 0.066))
		end
	end

	local S0 = GetEntityByName("NGSDefenders_vehicle_0"):GetSkin()
	local S1 = GetEntityByName("NGSDefenders_vehicle_1"):GetSkin()

	SetVar("ScSkin0", tonumber(S0))
	SetVar("ScSkin1", tonumber(S1))
end

function NGRepelFailed()
	local P = GetPlayerVehicle()
	if P then
		CreateEffectInsertedInRemove( "ET_PS_VEH_EXP1_MED1", CVector(getPos(P)), Quaternion(0.0000, 0.0000, 0.0000, 1.0000), true )
		P:SetSkin(16)
	end

	for i=0,2 do
		local a = getObj("NGMadmanInvaders_vehicle_"..i)
		if a then
			a:AddModifier("hp", "= 0")
		end
	end

	for i=0,1 do
		local DVehs = getObj("NGDefenders_vehicle_"..i)
		if DVehs then
			DVehs:AddModifier("hp", "= 0")
		end

		local SDVehs = getObj("NGSDefenders_vehicle_"..i)
		if SDVehs then
			SDVehs:setGodMode(0)
			SDVehs:AddModifier("hp", "= 0")
		end
	end

	local fCar = getObj("FatherCar_vehicle_0")
	if fCar then
		fCar:setGodMode(0)
		fCar:setImmortalMode(0)
		fCar:AddModifier("hp", "= 0")
	end

	local MCar = getObj("MansurCar_vehicle_0")
	if MCar then
		MCar:setImmortalMode(0)
		MCar:AddModifier("hp", "= 0")
	end

	local ACar = getObj("AivenCar_vehicle_0")
	if ACar then
		ACar:setImmortalMode(0)
		ACar:AddModifier("hp", "= 0")
	end
end

function CreateSergo()
	local Sergo = random(3)
	
	if Sergo==1 then
		CreateNewDummyObject( "mirotvorecCab05", "Mirca0", -1, -1, CVector(2679.231, 255.022, 3850.615), Quaternion(0.0000, 0.0000, 0.0000, 0.0000), 0)
		CreateNewDummyObject( "mirotvorecCargo05", "Mirca1", -1, -1, CVector(2679.296, 255.022, 3846.946), Quaternion(0.0000, 0.0000, 0.0000, 0.0000), 0)

		CreateNewDummyObject( "mirotvorecWheel01", "Mirca2", -1, -1, CVector(2675.757, 255.022, 3852.448), Quaternion(0.0000, 0.0000, -0.2861, 0.9582), 0)
		CreateNewDummyObject( "mirotvorecWheel01", "Mirca3", -1, -1, CVector(2675.653, 255.022, 3848.893), Quaternion(0.0000, 0.0000, -0.2588, 0.9659), 0)
		CreateNewDummyObject( "mirotvorecWheel01", "Mirca4", -1, -1, CVector(2675.850, 255.022, 3845.192), Quaternion(0.0000, 0.0000, -0.2462, 0.9692), 0)
		CreateNewDummyObject( "mirotvorecWheel01", "Mirca5", -1, -1, CVector(2682.811, 255.022, 3845.152), Quaternion(-0.2984, 0.9536, 0.0117, -0.0375), 0)
		CreateNewDummyObject( "mirotvorecWheel01", "Mirca6", -1, -1, CVector(2683.131, 255.022, 3848.754), Quaternion(-0.3194, 0.9476, 0.0035, -0.0103), 0)
		CreateNewDummyObject( "mirotvorecWheel01", "Mirca7", -1, -1, CVector(2682.690, 255.022, 3852.646), Quaternion(0.3213, -0.9465, 0.0098, -0.0289), 0)

		CreateNewDummyObject( "SergoFull", "sergodead", -1, -1, CVector(2692.606, 255.022, 3840.900), Quaternion(-0.6939, -0.0345, -0.0333, 0.7185), 0)

		TActivate("SergoPOS_1_tr")
		SetVar("SergoPlace", 1)
	elseif Sergo==2 then
		CreateNewDummyObject( "mirotvorecCab05", "Mirca0", -1, -1, CVector(3582.408, 255.028, 2232.645), Quaternion(0.0000, 0.0000, 0.0000, 0.0000), 0)
		CreateNewDummyObject( "mirotvorecCargo05", "Mirca1", -1, -1, CVector(3582.515, 255.028, 2229.046), Quaternion(0.0000, 0.0000, 0.0000, 0.0000), 0)

		CreateNewDummyObject( "mirotvorecWheel01", "Mirca2", -1, -1, CVector(3585.784, 255.028, 2227.389), Quaternion(-0.1994, 0.9799, 0.0003, -0.0022), 0)
		CreateNewDummyObject( "mirotvorecWheel01", "Mirca3", -1, -1, CVector(3585.946, 255.028, 2230.912), Quaternion(-0.2462, 0.9692, 0.0011, -0.0042), 0)
		CreateNewDummyObject( "mirotvorecWheel01", "Mirca4", -1, -1, CVector(3585.691, 255.028, 2234.462), Quaternion(-0.2986, 0.9544, 0.0013, -0.0042), 0)
		CreateNewDummyObject( "mirotvorecWheel01", "Mirca5", -1, -1, CVector(3579.119, 255.028, 2227.285), Quaternion(0.0000, 0.0000, -0.2672, 0.9636), 0)
		CreateNewDummyObject( "mirotvorecWheel01", "Mirca6", -1, -1, CVector(3579.033, 255.028, 2230.883), Quaternion(0.0000, 0.0000, -0.3194, 0.9476), 0)
		CreateNewDummyObject( "mirotvorecWheel01", "Mirca7", -1, -1, CVector(3579.257, 255.028, 2234.549), Quaternion(0.0000, 0.0000, -0.3482, 0.9374), 0)

		CreateNewDummyObject( "SergoFull", "sergodead", -1, -1, CVector(3576.900, 255.028, 2232.832), Quaternion(-0.6511, 0.0000, 0.0000, 0.7590), 0)

		TActivate("SergoPOS_2_tr")
		SetVar("SergoPlace", 2)
	elseif Sergo==3 then
		CreateNewDummyObject( "mirotvorecCab05", "Mirca0", -1, -1, CVector(297.951, 255.369, 3824.779), Quaternion(0.0000, 0.0000, 0.0000, 0.0000), 0)
		CreateNewDummyObject( "mirotvorecCargo05", "Mirca1", -1, -1, CVector(298.029, 255.369, 3821.169), Quaternion(0.0000, 0.0000, 0.0000, 0.0000), 0)

		CreateNewDummyObject( "mirotvorecWheel01", "Mirca2", -1, -1, CVector(294.519, 255.369, 3826.488), Quaternion(0.0112, 0.0667, -0.1647, 0.9840), 0)
		CreateNewDummyObject( "mirotvorecWheel01", "Mirca3", -1, -1, CVector(294.395, 255.369, 3822.856), Quaternion(0.0000, 0.0000, -0.2015, 0.9795), 0)
		CreateNewDummyObject( "mirotvorecWheel01", "Mirca4", -1, -1, CVector(294.550, 255.369, 3819.384), Quaternion(-0.0163, -0.0856, -0.1858, 0.9787), 0)
		CreateNewDummyObject( "mirotvorecWheel01", "Mirca5", -1, -1, CVector(301.149, 255.369, 3819.281), Quaternion(-0.1801, 0.9795, -0.0031, -0.0900), 0)
		CreateNewDummyObject( "mirotvorecWheel01", "Mirca6", -1, -1, CVector(301.370, 255.369, 3823.116), Quaternion(-0.2052, 0.9786, -0.0152, 0.0085), 0)
		CreateNewDummyObject( "mirotvorecWheel01", "Mirca7", -1, -1, CVector(301.250, 255.369, 3826.754), Quaternion(0.2116, -0.9747, 0.0153, -0.0703), 0)

		CreateNewDummyObject( "SergoFull", "sergodead", -1, -1, CVector(305.398, 255.369, 3819.719), Quaternion(-0.0855, 0.7299, 0.6718, 0.0929), 0)

		TActivate("SergoPOS_3_tr")
		SetVar("SergoPlace", 3)
	end

	for i=0,7 do
		local Mirca = getObj("Mirca"..i)
		if Mirca then
			Mirca:SetSkin(8)
		end
	end

	local sergod = getObj("sergodead")
	if sergod then
		sergod:SetNodeAction(AT_RESERVED1)
	end

	DevPrint("CreateSergo: Sergo position is "..Sergo)
end

function ConnectAivenDD()
	local Place = GetVar("SergoPlace").AsInt
	if Place==1 then
		TeamCreate("AivenCarDD", 1095, CVector(getPos("SergoFinded1_L")), {"BelazShot1"}, nil, nil, Quaternion(-0.004, -0.816, 0.016, 0.578))
	elseif Place==2 then
		TeamCreate("AivenCarDD", 1095, CVector(getPos("SergoFinded2_L")), {"BelazShot1"}, nil, nil, Quaternion(-0.001, 0.981, 0.015, 0.191))
	elseif Place==3 then
		TeamCreate("AivenCarDD", 1095, CVector(getPos("SergoFinded3_L")), {"BelazShot1"}, nil, nil, Quaternion(0.008, 0.035, 0.018, 0.999))
	end

	local vehAiven = getObj("AivenCarDD_vehicle_0")
	if vehAiven then
		vehAiven:SetSkin(0)
		vehAiven:setImmortalMode(1)

		local newControllerId = CreateNewObject {
			prototypeName	= "someNPCMotionController",
			objName	= "AivenControllerDDLR4M1"
		}
		
		local newController = GetEntityByID(newControllerId)
		
		if newController then
			newController:setVehicleUnderControl(vehAiven)
		end
	end
end

function ConnectMansurDD()
	local Place = GetVar("SergoPlace").AsInt
	if Place==1 then
		TeamCreate("MansurCarDD", 1090, CVector(getPos("SergoFinded1_R")), {"UralMansur"}, nil, nil, Quaternion(-0.004, -0.816, 0.016, 0.578))
	elseif Place==2 then
		TeamCreate("MansurCarDD", 1090, CVector(getPos("SergoFinded2_R")), {"UralMansur"}, nil, nil, Quaternion(-0.001, 0.981, 0.015, 0.191))
	elseif Place==3 then
		TeamCreate("MansurCarDD", 1090, CVector(getPos("SergoFinded3_R")), {"UralMansur"}, nil, nil, Quaternion(-0.001, 0.981, 0.015, 0.191))
	end

	local M = getObj("MansurCarDD_vehicle_0")
	if M then
		M:SetSkin(1)
		M:setImmortalMode(1)

		local newControllerId = CreateNewObject {
			prototypeName	= "someNPCMotionController",
			objName	= "MansurControllerDDLR4M1"
		}
		
		local newController = GetEntityByID(newControllerId)
		
		if newController then
			newController:setVehicleUnderControl(M)
		end
	end
end

function GetConfigMusVol()
    local mus_Volume = 0
    local scanFile = io.open("data\\config.cfg", "r+")
    if scanFile then
        for line in scanFile:lines() do
            local musVolumeLine = string.find(line, 'mus_Volume="')
            if musVolumeLine then
                local strlen = string.len(line)
                mus_Volume = string.sub(line, musVolumeLine + 12, strlen - 1)
                mus_Volume = tonumber(mus_Volume)
            end
        end
        scanFile:close()
    end
    return mus_Volume
end

function GetWalkers()
	local hum1 = getObj("Human517")
	if hum1 == nil then
		hum1 = CreateHuman("Human", 1001, CVector(2961.945, 228.022, 2322.317), "hum1", "")
		DevPrint("GetWalkers: hum1 is not found! Spawning a new one...")
	end

	local hum2 = getObj("Human516")
	if hum2 == nil then
		hum2 = CreateHuman("Human", 1001, CVector(2953.504, 227.431, 2314.889), "hum2", "")
		DevPrint("GetWalkers: hum2 is not found! Spawning a new one...")
	end

	local hum3 = getObj("Human3493")
	if hum3 == nil then
		hum3 = CreateHuman("Human3", 1001, CVector(2943.511, 226.274, 2347.507), "hum3", "")
		DevPrint("GetWalkers: hum3 is not found! Spawning a new one...")
	end

	local hum4 = getObj("Human514")
	if hum4 == nil then
		hum4 = CreateHuman("Human", 1001, CVector(2931.955, 226.906, 2339.359), "hum4", "")
		DevPrint("GetWalkers: hum4 is not found! Spawning a new one...")
	end

	local hum5 = getObj("Human491")
	if hum5 == nil then
		hum5 = CreateHuman("Human", 1001, CVector(2942.255, 227.331, 2330.157), "hum5", "")
		DevPrint("GetWalkers: hum5 is not found! Spawning a new one...")
	end

	local hum6 = getObj("Human492")
	if hum6 == nil then
		hum6 = CreateHuman("Human", 1001, CVector(2953.030, 226.643, 2344.396), "hum6", "")
		DevPrint("GetWalkers: hum6 is not found! Spawning a new one...")
	end

	local hum7 = getObj("Human487")
	if hum7 == nil then
		hum7 = CreateHuman("Human", 1001, CVector(2938.669, 226.457, 2345.319), "hum7", "")
		DevPrint("GetWalkers: hum7 is not found! Spawning a new one...")
	end

	local hum8 = getObj("Human3494")
	if hum8 == nil then
		hum8 = CreateHuman("Human3", 1001, CVector(2936.213, 224.973, 2360.407), "hum8", "")
		DevPrint("GetWalkers: hum8 is not found! Spawning a new one...")
	end
end

function AddSaleItems()
	local shops = {
		{
			name     = "Kef",
			entity   = "Kef_Workshop",
			cargo    = {
				"bugCargo02","bugCargo03",
				"molokovozCargo02","molokovozCargo03",
				"uralCargo01","uralCargo02","uralCargo03","uralCargo04",
				"belazCargo01","belazCargo02","belazCargo03","belazCargo04",
				"mirotvorecCargo01","mirotvorecCargo02","mirotvorecCargo03","mirotvorecCargo05",
			},
			cabs     = {
				"bugCab02","bugCab03",
				"molokovozCab02","molokovozCab03",
				"belazCab01","belazCab02","belazCab03","belazCab04",
				"mirotvorecCab01","mirotvorecCab02","mirotvorecCab03","mirotvorecCab05",
				"uralCab02","uralCab03","uralCab04","uralCab05",
			},
		},
		{
			name     = "Gadad",
			entity   = "Gadad_Workshop",
			cargo    = {
				"bugCargo02","bugCargo03",
				"molokovozCargo02","molokovozCargo03",
				"uralCargo01","uralCargo02","uralCargo03",
				"belazCargo01","belazCargo02","belazCargo03","belazCargo04","belazCargo05",
				"mirotvorecCargo01","mirotvorecCargo02","mirotvorecCargo03","mirotvorecCargo04",
			},
			cabs     = {
				"bugCab02","bugCab03",
				"molokovozCab02","molokovozCab03",
				"belazCab01","belazCab02","belazCab03","belazCab04","belazCab05",
				"mirotvorecCab01","mirotvorecCab02","mirotvorecCab03","mirotvorecCab04",
				"uralCab02","uralCab03","uralCab04",
			},
		},
		{
			name     = "Kazif",
			entity   = "Kazif_Workshop",
			cargo    = {
				"bugCargo02","bugCargo03",
				"molokovozCargo02","molokovozCargo03",
				"uralCargo01","uralCargo02","uralCargo04",
				"belazCargo01","belazCargo02","belazCargo03","belazCargo05",
				"mirotvorecCargo01","mirotvorecCargo02","mirotvorecCargo03","mirotvorecCargo04","mirotvorecCargo05",
			},
			cabs     = {
				"bugCab02","bugCab03",
				"molokovozCab02","molokovozCab03",
				"belazCab01","belazCab02","belazCab03","belazCab05",
				"mirotvorecCab01","mirotvorecCab02","mirotvorecCab03","mirotvorecCab04","mirotvorecCab05",
				"uralCab01","uralCab02","uralCab04",
			},
		},
	}

	for _, shop in ipairs(shops) do
		local workshop    = GetEntityByName(shop.entity)
		local vehiclesRepo = workshop:GetRepositoryByTypename("Vehicles")
		local cabinRepo    = workshop:GetRepositoryByTypename("CabinsAndBaskets")

		if vehiclesRepo then
			vehiclesRepo:AddItems("UralForSale", 1)
			vehiclesRepo:AddItems("BelazForSale", 1)
			vehiclesRepo:AddItems("MirotvorecForSale", 1)
			DevPrint("AddSaleItems: Prototypes added to " .. shop.name .. ".")
		end

		if cabinRepo then
			for _, item in ipairs(shop.cargo) do cabinRepo:AddItems(item, 1) end
			for _, item in ipairs(shop.cabs)  do cabinRepo:AddItems(item, 1) end
			DevPrint("AddSaleItems: Cabs and baskets added to " .. shop.name .. ".")
		end
	end
end

function ShowGoodEndNarrator()
	if lang == "RU" then
		AddCinematicMessage(77770, 0)
		AddCinematicMessage(77772, 0.5)
		AddCinematicMessage(77773, 0.5)
		AddCinematicMessage(77771, 0.5)
		AddCinematicMessage(77774, 0.5)
		AddCinematicMessage(77775, 0.5)
		AddCinematicMessage(77776, 0.5)
		AddCinematicMessage(77777, 0.5)
	elseif lang == "EN" then
		AddCinematicMessage(77770, 0)
		AddCinematicMessage(77772, 0.5)
		AddCinematicMessage(77773, 0.5)
		AddCinematicMessage(777732, 0.5)
		AddCinematicMessage(77771, 0.5)
		AddCinematicMessage(77774, 0.5)
		AddCinematicMessage(77775, 0.5)
		AddCinematicMessage(77776, 0.5)
		AddCinematicMessage(77777, 0.5)
		AddCinematicMessage(777771, 0.5)
	else
		TCoH_langError()
	end
end

function AlfaAmbushSpawn(int)
    if int ~= 0 and int ~= 1 and int ~= 2 then
        LOG("[E] TCoH.lua ERROR in AlfaAmbushSpawn function: Invalid value!")
        return false
    end

    local AttackerPrototypes = {
        [0] = {"DemoMolokovoz1", "Hunter01", "BezHunter"},
        [1] = {"BezHunter", "UralStartBez", "Hunter01"},
        [2] = {"BelazShot", "BezHunter", "UralStartBez", "Hunter01", "DemoMolokovoz1"}
    }

    local selectedProtos = {}

    for a = 1, 3 do
        local idx = math.random(1, table.getn(AttackerPrototypes[int]))
        selectedProtos[a] = AttackerPrototypes[int][idx]
    end

    SetVar("AmbushProto0", selectedProtos[1])
    SetVar("AmbushProto1", selectedProtos[2])
    SetVar("AmbushProto2", selectedProtos[3])

    local TeamName = "AlfaAmbush" .. int
    local SpawnPrefix = "AlfaZasada_spawn_" .. int .. "_veh_loc_"

    CreateTeam(TeamName, 1025, CVector(2572.051, 267.215, 3917.664), selectedProtos)

    for i = 0, 2 do
        local AlAmVeh = getObj(TeamName .. "_vehicle_" .. i)

        if AlAmVeh then
            AlAmVeh:SetGamePositionOnGround(CVector(getPos(SpawnPrefix .. i)))
            AlAmVeh:SetRandomSkin()
        end
    end

    return true
end

function MadmanInvasionTimerDeactivate()
    local triggers = {
        "Repel_timer",
        "Repel_timer_120sec",
        "Repel_timer_60sec",
        "Repel_timer_30sec",
        "Repel_timer_15sec",
        "Repel_timerexpires"
    }

    DevLOG("MadmanInvasionTimerDeactivate: Deactivating all triggers...")
    for _, triggerName in ipairs(triggers) do
        TDeactivate(triggerName)
        DevLOG("MadmanInvasionTimerDeactivate: TDeactivate called for '" .. triggerName .. "'")
    end

    DevLOG("MadmanInvasionTimerDeactivate: Checking triggers status...")
    local retryTriggers = {}
    for _, triggerName in ipairs(triggers) do
        if getObj(triggerName):IsActivated() == 1 then
            DevLOG("MadmanInvasionTimerDeactivate: '" .. triggerName .. "' is still active, retrying deactivation...")
            TDeactivate(triggerName)
            retryTriggers[triggerName] = true
        else
            DevLOG("MadmanInvasionTimerDeactivate: '" .. triggerName .. "' is deactivated OK")
        end
    end

    DevLOG("MadmanInvasionTimerDeactivate: Re-checking retried triggers...")
    for triggerName, _ in pairs(retryTriggers) do
        if getObj(triggerName):IsActivated() == 1 then
            DevLOG("MadmanInvasionTimerDeactivate: ERROR - '" .. triggerName .. "' still active after retry!")
            LOG("ERROR: Trigger '" .. triggerName .. "' still activated after deactivation!")
        else
            DevLOG("MadmanInvasionTimerDeactivate: '" .. triggerName .. "' is deactivated OK after retry")
        end
    end

    DevLOG("MadmanInvasionTimerDeactivate: Done.")
end

function QuestInvasionMusicCheck()
	local Q_State = GetVar("InvasionStatus").AsInt

	if Q_State == 1 or Q_State == 2 or Q_State == 3 then
		PlayCustomMusic("Passage02a")
	elseif Q_State == 4 then	
		PlayCustomMusic("battle01")
	end

	return Q_State
end

function TCoH_langError()
	LOG('[E] TCoH ERROR: "lang" is not in [RU, EN] or not defined!')
	LOG('[E] "lang" is: '..lang)
	LOG('[E] Mod version is: '..version)
	LOG('[E] Mod build is: '..build)
	LOG("[E] Report: https://github.com/stakanyash/The-Chronicle-of-Hamza/issues/new")
	
	println("ExM: TCoH has encountered an ERROR! Check exmachina.log for more info.")
	SpawnMessageBox("666")
end

-- End of TCoH functions --

-- Borrowings starts here --

-- E Jet's function --
-- Returns all player weapon slots as a table converted to a string --

function GetListOfPlayerGuns()
    local Plv = GetPlayerVehicle()
    local parts={"CABIN_","BASKET_","CHASSIS_"}
    local slots={"SMALL_","BIG_","GIANT_","SIDE_","SPECIAL_"}
    local guns={"GUN","GUN_0","GUN_1","GUN_2","WEAPON"}
    local i,j,k=1,1,1
    local s,g=1,1
    local ListOfPlayerGuns = {}
    ListOfPlayerGuns[s] = {}
    while parts[i] do
    while slots[j] do
        g=1
        while guns[k] do
        local gunslot=parts[i]..slots[j]..guns[k]
        if gunslot then
            if Plv:CanPartBeAttached(gunslot) then
                local slotagain = Plv:GetPartByName(gunslot)
                if slotagain then
                    local ok, gun = pcall(function()
                        local prop = slotagain:GetProperty("Prototype")
                        return prop and prop.AsString
                    end)

                    if ok and gun then
                        ListOfPlayerGuns[s][g] = tostring(gunslot)
                        g = g + 1
                        ListOfPlayerGuns[s][g] = tostring(gun)
                        s = s + 1
                        ListOfPlayerGuns[s] = {}
                        g = 1
                    end
                end
            end
        end
        k=k+1
        end
        k=1
        j=j+1
    end
    j=1
    i=i+1
    end  
    if not ListOfPlayerGuns[getn(ListOfPlayerGuns)][1] then
    table.remove(ListOfPlayerGuns)
    end
    return ListOfPlayerGuns
end

-- ExM: apaTche function --
-- function that allows for an easy fix of trigger duplication caused by GE_TIME_PERIOD timer

function TimerHack(seconds, unique_id)
	local retVal = true
	local currentTime = "etto"..os.time()
	currentTime = string.sub(currentTime, 9)
	if math.floor(seconds)~=seconds then
		currentTime = os.clock()
	end
	local triggerID = ""
	if unique_id then
		triggerID = triggerID..unique_id
	end

	previousTime = GetVar("PreviousTime"..triggerID).AsInt
	if previousTime ~= -1 then
		previousTime = tonumber(GetVar("PreviousTime"..triggerID).AsString)
		DevLOG("currentTime is "..currentTime..", previousTime is "..previousTime)
	end
	
	if previousTime <= 0 then
		DevLOG("previousTime is undefined")
		previousTime = currentTime
		SetVar("PreviousTime"..triggerID, previousTime)
	end

	local timeDifference = math.abs(currentTime - previousTime)
	if seconds >= 10 then
		timeDifference = timeDifference + 1
	elseif seconds < 1 then
		timeDifference = timeDifference + 0.025
	end

	DevLOG("timeDifference is "..timeDifference)
	if seconds <= timeDifference then
		DevLOG("it's more than "..seconds)
		retVal = false
		SetVar("PreviousTime"..triggerID, currentTime)
	end

	return retVal
end

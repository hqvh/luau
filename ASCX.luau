local ScriptVersion = "curse-city-t12-20261205-3"
local RuntimeFolder = "Unnamed Script/Phone/" .. ScriptVersion
local WebhookDestination = "https://discord.com/api/webhooks/1519753844035293436/"
	.. "yWccmb62-7snAGQ53IVEJ3yVBs9oR8P9oVf168KwimRrrIivjrFVTcAMQFAZeGXK6O4D"

getgenv()["Unnamed Script Config"] = getgenv()["Unnamed Script Config"] or {
	AutoStart = true,
	UnattendedSetupApplied = true,
	FarmSettings = {
		Mode = "Gems",
		PriorityPreset = "Custom",
		Priorities = {
			"Materials",
			"Loot",
			"Rewards",
			"Gems",
		},
		MaterialId = "shattered_earring",
		MaterialTarget = 800,
		MaterialBossWaitSeconds = 45,
		Champion = "",
		Banner = "city",
		TeamPreset = "Attack Slot 2",
		AttackTeamSlot2 = {
			"wood_sage",
			"solo_hunter",
			"special_grade",
			"awakened_sorcerer",
			"water_goddess",
		},
		World = "Current",
		Enemy = "Any",
		GemTarget = 0,
		GemRoute = "Smart",
		CoinTarget = 0,
		MaxRuns = 0,
		SessionMinutes = 0,
		GoldBudget = 10000000,
		GoldReserve = 50000,
		GemReserve = 1000,
		SummonBudget = 1000000,
		ProgressionPlaceVersion = 57,
		ProgressionPlaceId = 78266264678775,
		ProgressionGemReserve = 1000,
		ProgressionStorageMargin = 8,
		ProgressionFeedBatch = 25,
		ProgressionGoal = "Auto",
		ProgressionGoalStars = 2,
		ProgressionMerchantReserve = 1000,
		ProgressionMerchantBudget = 1000,
		KeyReserve = 0,
		KeyChestLimit = 0,
		RaidTier = 10,
		AdaptiveRaidTier = false,
		RaidReviewSeconds = 1800,
		RaidRewardWeights = { Gems = 1, Medals = 25, TraitTokens = 250 },
		FailureWaitSeconds = 120,
		FailureMaximumSeconds = 3600,
		Raid = "curse_city",
		TowerId = "infinite",
		TowerAutoClaim = false,
		SlowRaidSeconds = 0,
		AfterRaid = "Next raid",
		AfterRaidDefeat = "Retry raid",
		ResumeAfterTeleport = true,
		RuntimePath = RuntimeFolder .. "/Runtime.luau",
		ResumePath = RuntimeFolder .. "/Resume.json",
		WebhookEnabled = true,
		WebhookUrl = WebhookDestination,
		WebhookSeconds = 2,
		WebhookSummonEvery = 10,
		WebhookProgressMinutes = 5,
		WebhookEvents = {
			RaidWin = true,
			RaidDefeat = true,
			BossWin = true,
			BossDefeat = true,
			OtherRun = true,
			Quests = true,
			Evolution = true,
			Summons = true,
			Traits = true,
			Rewards = true,
			Materials = true,
			Progress = true,
			Errors = true,
			Session = true,
		},
		WebhookPingMode = "None",
		WebhookUserId = "",
		WebhookRoleId = "",
		WebhookPingEvents = { "RaidDefeat", "BossDefeat", "Errors" },
	},
	Features = {
		Combat = true,
		SmartTarget = true,
		SmartRetreat = true,
		Abilities = true,
		Quests = false,
		Rewards = true,
		Loot = true,
		ContinueRuns = true,
		EquipBest = true,
		Evolve = false,
		Repairs = true,
		Summon = false,
		Feed = false,
		Ascend = false,
		Dismantle = false,
		Traits = false,
		Craft = false,
		Shiny = false,
		Boosters = false,
		Merchant = false,
		ProgressionSpend = false,
		Upgrades = false,
		AutoProgression = false,
	},
}

local Profile = getgenv()["Unnamed Script Config"]
Profile.FarmSettings = Profile.FarmSettings or {}
Profile.Features = Profile.Features or {}
Profile.FarmSettings.ProgressionGoal = Profile.FarmSettings.ProgressionGoal or "Auto"
Profile.FarmSettings.ProgressionGoalStars = Profile.FarmSettings.ProgressionGoalStars or 2
if Profile.FarmSettings.KeyChestLimit == nil then
	Profile.FarmSettings.KeyChestLimit = 0
end
Profile.FarmSettings.ProgressionMerchantReserve = Profile.FarmSettings.ProgressionMerchantReserve or 1000
Profile.FarmSettings.ProgressionMerchantBudget = Profile.FarmSettings.ProgressionMerchantBudget or 1000
Profile.FarmSettings.RaidReviewSeconds = Profile.FarmSettings.RaidReviewSeconds or 1800
Profile.FarmSettings.RaidRewardWeights = Profile.FarmSettings.RaidRewardWeights
	or { Gems = 1, Medals = 25, TraitTokens = 250 }
Profile.FarmSettings.FailureWaitSeconds = Profile.FarmSettings.FailureWaitSeconds or 120
Profile.FarmSettings.FailureMaximumSeconds = Profile.FarmSettings.FailureMaximumSeconds or 3600
Profile.Features.ProgressionSpend = Profile.Features.ProgressionSpend == true
if Profile.WebhookSetupVersion ~= 3 or Profile.PhoneCacheVersion ~= ScriptVersion then
	Profile.FarmSettings.WebhookUrl = WebhookDestination
	Profile.FarmSettings.WebhookEnabled = true
	Profile.FarmSettings.WebhookProgressMinutes = 5
	Profile.FarmSettings.WebhookPingMode = "None"
	Profile.FarmSettings.WebhookEvents = Profile.FarmSettings.WebhookEvents or {}

	for _, EventId in ipairs({
		"RaidWin",
		"RaidDefeat",
		"BossWin",
		"BossDefeat",
		"OtherRun",
		"Quests",
		"Evolution",
		"Summons",
		"Traits",
		"Rewards",
		"Materials",
		"Progress",
		"Errors",
		"Session",
	}) do
		Profile.FarmSettings.WebhookEvents[EventId] = true
	end

	Profile.WebhookSetupVersion = 3
end
if Profile.RaidTierSetupVersion ~= 2 or Profile.PhoneCacheVersion ~= ScriptVersion then
	Profile.FarmSettings.RaidTier = 10
	Profile.FarmSettings.AdaptiveRaidTier = false
	Profile.RaidTierSetupVersion = 2
end
if Profile.EarringPrioritySetupVersion ~= 1 or Profile.PhoneCacheVersion ~= ScriptVersion then
	Profile.FarmSettings.PriorityPreset = "Custom"
	Profile.FarmSettings.Priorities = {
		"Materials",
		"Loot",
		"Rewards",
		"Gems",
	}
	Profile.EarringPrioritySetupVersion = 1
end
if Profile.PhoneCacheVersion ~= ScriptVersion then
	Profile.AutoStart = true
	Profile.FarmSettings.ResumeAfterTeleport = true
	Profile.PhoneCacheVersion = ScriptVersion
end
Profile.FarmSettings.RuntimePath = RuntimeFolder .. "/Runtime.luau"
Profile.FarmSettings.ResumePath = RuntimeFolder .. "/Resume.json"
if not Profile.UnattendedSetupApplied then
	Profile.AutoStart = true
	Profile.FarmSettings.Mode = "Smart"
	Profile.FarmSettings.PriorityPreset = "Custom"
	Profile.FarmSettings.Priorities = {
		"Raids",
		"Gems",
		"Training",
		"Rewards",
		"Loot",
		"Quests",
		"Progression",
		"Mobs",
	}
	Profile.FarmSettings.MaterialId = "Selected evolution"
	Profile.FarmSettings.MaterialTarget = 100
	Profile.FarmSettings.Banner = "city"
	Profile.FarmSettings.Raid = "Rotation"
	Profile.FarmSettings.RaidTier = 9
	Profile.FarmSettings.AdaptiveRaidTier = false
	Profile.FarmSettings.AfterRaid = "Next raid"
	Profile.FarmSettings.AfterRaidDefeat = "Retry raid"
	Profile.FarmSettings.TeamPreset = "Balanced"
	Profile.FarmSettings.World = "Current"
	Profile.FarmSettings.Enemy = "Any"
	Profile.FarmSettings.GemTarget = 0
	Profile.FarmSettings.CoinTarget = 0
	Profile.FarmSettings.MaxRuns = 0
	Profile.FarmSettings.SessionMinutes = 0
	Profile.FarmSettings.GemReserve = 1000
	Profile.FarmSettings.SummonBudget = 1000000
	Profile.FarmSettings.ProgressionPlaceVersion = 56
	Profile.FarmSettings.ProgressionGemReserve = 1000
	Profile.FarmSettings.ProgressionStorageMargin = 8
	Profile.FarmSettings.ProgressionFeedBatch = 25
	Profile.FarmSettings.ResumeAfterTeleport = true
	Profile.FarmSettings.KeyChestLimit = 0
	Profile.FarmSettings.KeyReserve = 0
	Profile.Features.Combat = true
	Profile.Features.SmartTarget = true
	Profile.Features.SmartRetreat = true
	Profile.Features.Abilities = true
	Profile.Features.Quests = true
	Profile.Features.Rewards = true
	Profile.Features.Loot = true
	Profile.Features.ContinueRuns = true
	Profile.Features.EquipBest = true
	Profile.Features.Evolve = false
	Profile.Features.Repairs = true
	Profile.Features.Summon = false
	Profile.Features.Feed = false
	Profile.Features.Ascend = false
	Profile.Features.Dismantle = false
	Profile.Features.Traits = false
	Profile.Features.Craft = false
	Profile.Features.Shiny = false
	Profile.Features.Boosters = false
	Profile.Features.Merchant = false
	Profile.Features.ProgressionSpend = false
	Profile.Features.Upgrades = false
	Profile.Features.AutoProgression = true
	Profile.UnattendedSetupApplied = true
end

if Profile.EarringFarmSetupVersion ~= 2 then
	Profile.AutoStart = true
	Profile.FarmSettings.Mode = "Smart"
	Profile.FarmSettings.PriorityPreset = "Custom"
	Profile.FarmSettings.Priorities = {
		"Materials",
		"Loot",
		"Rewards",
		"Gems",
	}
	Profile.FarmSettings.MaterialId = "shattered_earring"
	Profile.FarmSettings.MaterialTarget = 800
	Profile.FarmSettings.MaterialBossWaitSeconds = 45
	Profile.FarmSettings.GemRoute = "Enemies"
	Profile.FarmSettings.GemTarget = 0
	Profile.Features.Combat = true
	Profile.Features.SmartTarget = true
	Profile.Features.SmartRetreat = true
	Profile.Features.Abilities = true
	Profile.Features.Loot = true
	Profile.Features.Rewards = true
	Profile.Features.EquipBest = true
	Profile.Features.Quests = false
	Profile.Features.ContinueRuns = false
	Profile.Features.AutoProgression = false
	Profile.Features.ProgressionSpend = false
	Profile.Features.Summon = false
	Profile.EarringFarmSetupVersion = 2
end

if Profile.RaidFarmSetupVersion ~= 1 then
	Profile.AutoStart = true
	Profile.FarmSettings.Mode = "Raids"
	Profile.FarmSettings.Raid = "curse_city"
	Profile.FarmSettings.RaidTier = 10
	Profile.FarmSettings.AdaptiveRaidTier = false
	Profile.FarmSettings.AfterRaid = "Next raid"
	Profile.FarmSettings.AfterRaidDefeat = "Retry raid"
	Profile.FarmSettings.ResumeAfterTeleport = true
	Profile.FarmSettings.KeyChestLimit = 0
	Profile.FarmSettings.KeyReserve = 0
	Profile.Features.Combat = true
	Profile.Features.SmartTarget = true
	Profile.Features.SmartRetreat = true
	Profile.Features.Abilities = true
	Profile.Features.Rewards = true
	Profile.Features.Loot = true
	Profile.Features.ContinueRuns = true
	Profile.Features.EquipBest = false
	Profile.Features.Quests = false
	Profile.Features.Repairs = false
	Profile.Features.Summon = false
	Profile.Features.Feed = false
	Profile.Features.Ascend = false
	Profile.Features.Traits = false
	Profile.Features.Merchant = false
	Profile.Features.ProgressionSpend = false
	Profile.Features.AutoProgression = false
	Profile.RaidFarmSetupVersion = 1
end

if Profile.PhoneGemFarmSetupVersion ~= 1 then
	Profile.AutoStart = true
	Profile.FarmSettings.Mode = "Gems"
	Profile.FarmSettings.GemRoute = "Smart"
	Profile.FarmSettings.GemTarget = 0
	Profile.FarmSettings.MaxRuns = 0
	Profile.FarmSettings.SessionMinutes = 0
	Profile.FarmSettings.RaidTier = 10
	Profile.FarmSettings.AdaptiveRaidTier = false
	Profile.FarmSettings.AfterRaid = "Next raid"
	Profile.FarmSettings.AfterRaidDefeat = "Retry raid"
	Profile.FarmSettings.ResumeAfterTeleport = true
	Profile.FarmSettings.KeyChestLimit = 0
	Profile.FarmSettings.KeyReserve = 0
	Profile.Features.Combat = true
	Profile.Features.SmartTarget = true
	Profile.Features.SmartRetreat = true
	Profile.Features.Abilities = true
	Profile.Features.Loot = true
	Profile.Features.Rewards = true
	Profile.Features.ContinueRuns = true
	Profile.Features.EquipBest = true
	Profile.Features.Quests = false
	Profile.Features.Repairs = false
	Profile.Features.Summon = false
	Profile.Features.Feed = false
	Profile.Features.Ascend = false
	Profile.Features.Dismantle = false
	Profile.Features.Traits = false
	Profile.Features.Craft = false
	Profile.Features.Shiny = false
	Profile.Features.Boosters = false
	Profile.Features.Merchant = false
	Profile.Features.ProgressionSpend = false
	Profile.Features.Upgrades = false
	Profile.Features.AutoProgression = false
	Profile.PhoneGemFarmSetupVersion = 1
end

if Profile.AttackTeamSetupVersion ~= 1 then
	Profile.FarmSettings.TeamPreset = "Attack Slot 2"
	Profile.FarmSettings.AttackTeamSlot2 = {
		"wood_sage",
		"solo_hunter",
		"special_grade",
		"awakened_sorcerer",
		"water_goddess",
	}
	Profile.AttackTeamSetupVersion = 1
end

if Profile.Features.AutoProgression and Profile.FarmSettings.Mode == "Smart" then
	local Priorities = Profile.FarmSettings.Priorities or {}

	if not table.find(Priorities, "Progression") then
		local GemIndex = table.find(Priorities, "Gems") or #Priorities + 1
		table.insert(Priorities, GemIndex, "Progression")
		Profile.FarmSettings.Priorities = Priorities
	end
end

if typeof(Profile.FarmSettings.ProgressionPlaceVersion) == "number"
	and Profile.FarmSettings.ProgressionPlaceVersion < 56 then
	Profile.FarmSettings.ProgressionPlaceVersion = 56
end

Profile.AutoStart = true
Profile.FarmSettings.Mode = "Raids"
Profile.FarmSettings.Raid = "curse_city"
Profile.FarmSettings.RaidTier = 12
Profile.FarmSettings.AdaptiveRaidTier = false
Profile.FarmSettings.AfterRaid = "Next raid"
Profile.FarmSettings.AfterRaidDefeat = "Retry raid"
Profile.FarmSettings.ResumeAfterTeleport = true
Profile.FarmSettings.MaxRuns = 0
Profile.FarmSettings.SessionMinutes = 0
Profile.FarmSettings.KeyChestLimit = 0
Profile.FarmSettings.CardMode = "Smart"
Profile.FarmSettings.TeamPreset = "Attack Slot 2"
Profile.FarmSettings.EncounterPreset = "Balanced"
Profile.FarmSettings.RetreatPreset = "Balanced"
Profile.Features = {
	Combat = true,
	SmartTarget = true,
	SmartRetreat = true,
	Abilities = true,
	Rewards = true,
	Loot = true,
	ContinueRuns = true,
	EquipBest = false,
	Quests = false,
	Repairs = false,
	Summon = false,
	Feed = false,
	Evolve = false,
	Craft = false,
	Traits = false,
	Ascend = false,
	Shiny = false,
	Dismantle = false,
	Boosters = false,
	Merchant = false,
	ProgressionSpend = false,
	Upgrades = false,
	AutoProgression = false,
}

if not game:IsLoaded() then
	game.Loaded:Wait()
end

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then
	Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
	LocalPlayer = Players.LocalPlayer
end

local ScriptFolder = "Unnamed Script"
local VersionPath = ScriptFolder .. "/version.txt"
local CacheReady = typeof(isfolder) == "function"
	and typeof(isfile) == "function"
	and typeof(readfile) == "function"
	and typeof(writefile) == "function"
	and typeof(makefolder) == "function"
	and typeof(delfolder) == "function"

if CacheReady then
	local FolderChecked, FolderExists = pcall(isfolder, ScriptFolder)

	if not FolderChecked then
		CacheReady = false
		Profile.ResumeError = "Script folder could not be checked"
	elseif FolderExists then
		local MarkerChecked, MarkerExists = pcall(isfile, VersionPath)
		local SavedVersion = nil

		if MarkerChecked and MarkerExists then
			local Read, VersionText = pcall(readfile, VersionPath)

			if Read then
				SavedVersion = VersionText
			end
		end

		if SavedVersion ~= ScriptVersion then
			local Deleted, DeleteError = pcall(delfolder, ScriptFolder)
			local Checked, Remains = pcall(isfolder, ScriptFolder)

			if not Deleted or not Checked or Remains then
				CacheReady = false
				Profile.ResumeError = "Old script folder could not be cleared: " .. tostring(DeleteError)
			end
		end
	end
else
	Profile.ResumeError = "Versioned cache needs the executor file functions"
end

if CacheReady then
	local Made, MakeError = pcall(makefolder, ScriptFolder)
	local Checked, Exists = pcall(isfolder, ScriptFolder)

	if not Checked or not Exists then
		CacheReady = false
		Profile.ResumeError = "Script folder could not be created: " .. tostring(MakeError)
	else
		local Written, WriteError = pcall(writefile, VersionPath, ScriptVersion)

		if not Written then
			CacheReady = false
			Profile.ResumeError = "Script version could not be saved: " .. tostring(WriteError)
		end
	end
end

Profile.ScriptVersion = ScriptVersion
if not CacheReady then
	Profile.FarmSettings.ResumeAfterTeleport = false
end

if LocalPlayer and typeof(isfile) == "function" and typeof(readfile) == "function"
	and typeof(writefile) == "function" then
	for _, RetiredPath in ipairs({
		"Unnamed Script/Phone/Resume.json",
		"Unnamed Script/Currency/Resume.json",
	}) do
		local ExistsRead, Exists = pcall(isfile, RetiredPath)

		if ExistsRead and Exists then
			local Read, Encoded = pcall(readfile, RetiredPath)
			local Decoded, Saved = false, nil

			if Read then
				Decoded, Saved = pcall(HttpService.JSONDecode, HttpService, Encoded)
			end

			if Decoded and typeof(Saved) == "table" then
				Saved.Enabled = false
				Saved.Expires = 0
			else
				Saved = { Enabled = false, Expires = 0 }
			end

			local Prepared, Retired = pcall(HttpService.JSONEncode, HttpService, Saved)

			if Prepared then
				local Written, WriteError = pcall(writefile, RetiredPath, Retired)

				if not Written then
					Profile.ResumeError = "Old resume could not be disabled: " .. tostring(WriteError)
				end
			end
		end
	end
end

local RuntimeSource = [====================[
local FarmSettingsDefaults = {
	UniverseId = 10778033190,
	TickSeconds = 0.25,
	RequestTimeout = 14,
	OrderSeconds = 2,
	TargetStallSeconds = 45,
	ApproachDistance = 32,
	RecoveryHealth = 0.2,
	ResumeHealth = 0.8,
	RetreatPreset = "Balanced",
	RetreatWindowSeconds = 12,
	RetreatTeamLoss = 0.2,
	RetreatEnemyProgress = 0.05,
	RetreatPauseSeconds = 3,
	RaidRetreatHealth = 0.25,
	RaidRetreatLimit = 1,
	RetreatSkipSeconds = 12,
	TargetOrder = "Nearest",
	TargetSkipSeconds = 30,
	EncounterPreset = "Balanced",
	EncounterFinishHealth = 0.2,
	EncounterTeamPressure = 0.45,
	EncounterAddCount = 2,
	EncounterRadius = 160,
	EncounterSwitchSeconds = 1.5,
	EncounterCoffins = true,
	EncounterHealers = true,
	EncounterSummons = true,
	FarmRadius = 1800,
	GoldReserve = 50000,
	GoldBudget = 10000000,
	GemReserve = 500,
	SummonBudget = 100,
	MaterialBudget = 10,
	ProgressionPlaceVersion = 56,
	ProgressionPlaceId = 78266264678775,
	ProgressionGemReserve = 1000,
	ProgressionStorageMargin = 8,
	ProgressionFeedBatch = 25,
	ProgressionGoal = "Auto",
	ProgressionGoalStars = 2,
	ProgressionBannerOrder = { "city", "ninja", "alien", "pirate" },
	ProgressionBannerTargets = {
		city = "solo_hunter",
		ninja = "wood_sage",
		alien = "first_king",
		pirate = "fire_devil",
	},
	ProgressionPreserveCopies = { ki_warrior = 6, young_assassin = 3 },
	ProgressionAscendOrder = {
		"water_goddess",
		"solo_hunter",
		"first_king",
		"fire_devil",
		"wood_sage",
		"awakened_sorcerer",
		"lightning_assassin",
		"traitor_ninja",
		"ultimate_ki_warrior",
		"untouchable_sorcerer",
	},
	RaidTier = 1,
	MaxRuns = 0,
	KeyChestLimit = 1,
	KeyReserve = 0,
	SessionMinutes = 0,
	Mode = "Smart",
	PriorityPreset = "Target then raids",
	Priorities = {
		"Rewards",
		"Training",
		"Loot",
		"Target",
		"Raids",
		"Progression",
		"Materials",
		"Quests",
		"Upgrades",
		"Bosses",
		"Mobs",
	},
	MaterialId = "Selected evolution",
	MaterialTarget = 100,
	MaterialBossWaitSeconds = 120,
	CoinTarget = 0,
	GemTarget = 0,
	CurrencyRouteSeconds = 90,
	GemRoute = "Smart",
	AdaptiveRaidTier = false,
	RaidReviewSeconds = 1800,
	RaidRewardWeights = { Gems = 1, Medals = 25, TraitTokens = 250 },
	SlowRaidSeconds = 0,
	FailureWaitSeconds = 120,
	FailureMaximumSeconds = 3600,
	ProgressionMerchantReserve = 1000,
	ProgressionMerchantBudget = 1000,
	TeamPreset = "Attack Slot 2",
	AttackTeamSlot2 = {
		"wood_sage",
		"solo_hunter",
		"special_grade",
		"awakened_sorcerer",
		"water_goddess",
	},
	World = "Current",
	Enemy = "Any",
	Mission = "",
	Raid = "Rotation",
	TowerId = "infinite",
	TowerAutoClaim = false,
	Banner = "city",
	Champion = "",
	Fruit = "city_fruit",
	Recipe = 0,
	TraitSlot = "1",
	ConsumeUids = {},
	ShinySource = "",
	Booster = "gold_booster",
	MerchantOffer = "",
	MerchantReserve = 0,
	MerchantBudget = 100,
	UpgradeId = "",
	Code = "",
	WantedTraits = { "Champion", "Lightspeed", "HonouredOne", "Draconic", "CrimsonDemon" },
	CardPriority = {},
	CardMode = "Smart",
	CardWeights = {},
	AfterRaid = "Next raid",
	AfterRaidDefeat = "Retry raid",
	ResultVote = "retry",
	Movement = "Pivot",
	StopKey = Enum.KeyCode.End,
	ToggleKey = Enum.KeyCode.RightControl,
	ResumeAfterTeleport = true,
	RuntimePath = "Unnamed Script/Currency/Runtime.luau",
	ResumePath = "Unnamed Script/Currency/Resume.json",
	WebhookEnabled = false,
	WebhookUrl = "",
	WebhookSeconds = 2,
	WebhookSummonEvery = 10,
	WebhookProgressMinutes = 15,
	WebhookEvents = {
		RaidWin = true,
		RaidDefeat = true,
		BossWin = true,
		BossDefeat = true,
		OtherRun = false,
		Quests = true,
		Evolution = true,
		Summons = false,
		Traits = false,
		Rewards = false,
		Materials = true,
		Progress = true,
		Errors = true,
		Session = false,
	},
	WebhookPingMode = "None",
	WebhookUserId = "",
	WebhookRoleId = "",
	WebhookPingEvents = { "RaidDefeat", "BossDefeat", "Errors" },
}

local function AdaptFluent(Fluent)
	local CreateNativeWindow = Fluent.CreateWindow
	local UserInputService = game:GetService("UserInputService")
	local Workspace = game:GetService("Workspace")

	function Fluent:CreateWindow(Settings)
		local Camera = Workspace.CurrentCamera
		local Viewport = Camera and Camera.ViewportSize or Vector2.new(760, 560)
		local Width = math.min(760, math.max(300, Viewport.X - 24))
		local Height = math.min(560, math.max(260, Viewport.Y - 24))
		local NativeWindow = CreateNativeWindow(self, {
			Title = Settings.Title,
			SubTitle = "Anime Champions X",
			Size = UDim2.fromOffset(Width, Height),
			TabWidth = Viewport.X < 600 and 96 or 162,
			Acrylic = false,
			Animated = false,
			Theme = "Darker",
			MinimizeKey = Settings.ToggleKey or Enum.KeyCode.RightControl,
			ScreenGuiName = "Unnamed Script",
		})

		if not NativeWindow then
			return nil
		end
		Fluent.NativeWindow = NativeWindow

		local Window = {}
		local Connections = {}
		local DestroyCallbacks = {}
		local Destroyed = false
		local ElementCount = 0
		local MobileRows = {}
		Fluent.MobileRows = MobileRows
		local MobileButton = Instance.new("TextButton")

		MobileButton.Name = "OpenInterface"
		MobileButton.Text = "Menu"
		MobileButton.TextSize = 16
		MobileButton.Font = Enum.Font.GothamMedium
		MobileButton.TextColor3 = Color3.fromRGB(245, 245, 245)
		MobileButton.BackgroundColor3 = Color3.fromRGB(35, 48, 62)
		MobileButton.Size = UDim2.fromOffset(60, 48)
		MobileButton.AnchorPoint = Vector2.new(1, 0)
		MobileButton.Position = UDim2.new(1, -12, 0, 12)
		MobileButton.ZIndex = 100
		MobileButton.Visible = UserInputService.TouchEnabled or Viewport.X < 600
		MobileButton.Parent = Fluent.GUI
		local Corner = Instance.new("UICorner")

		Corner.CornerRadius = UDim.new(0, 8)
		Corner.Parent = MobileButton

		local function RegisterWideControl(NativeControl, NativeTab)
			local Frame = NativeControl and NativeControl.Frame
			if not Frame and NativeTab and NativeTab.Container then
				for _, Child in ipairs(NativeTab.Container:GetChildren()) do
					if Child:IsA("GuiObject") then
						Frame = Child
					end
				end
			end

			if not Frame then
				return NativeControl
			end

			local Row = { Frame = Frame, Height = Frame.Size.Y.Offset, Controls = {} }

			for _, Child in ipairs(Frame:GetChildren()) do
				if Child:IsA("GuiObject") and Child.Size.X.Offset >= 140 and Child.Position.X.Scale >= 0.9 then
					table.insert(Row.Controls, {
						Child = Child,
						Size = Child.Size,
						Position = Child.Position,
						AnchorPoint = Child.AnchorPoint,
					})
				end
			end

			table.insert(MobileRows, Row)
			return NativeControl
		end

		local function ApplyViewport(CurrentViewport)
			if Destroyed or not NativeWindow.Root.Parent then
				return
			end

			local Mobile = CurrentViewport.X < 600 or UserInputService.TouchEnabled
			local CurrentWidth = math.min(760, math.max(300, CurrentViewport.X - 24))
			local CurrentHeight = math.min(560, math.max(260, CurrentViewport.Y - 24))
			local TabWidth = Mobile and 96 or 162

			NativeWindow.Size = UDim2.fromOffset(CurrentWidth, CurrentHeight)
			NativeWindow.Root.Size = NativeWindow.Size
			NativeWindow.Root.Position = UDim2.fromOffset(
				math.max(0, (CurrentViewport.X - CurrentWidth) / 2),
				math.max(0, (CurrentViewport.Y - CurrentHeight) / 2)
			)
			NativeWindow.TabHolder.Parent.Size = UDim2.new(0, TabWidth, 1, -66)
			local ContentCanvas = NativeWindow.ContainerCanvas
				or NativeWindow.Root:FindFirstChildWhichIsA("CanvasGroup")

			if ContentCanvas then
				ContentCanvas.Size = UDim2.new(1, -TabWidth - 32, 1, -102)
				ContentCanvas.Position = UDim2.fromOffset(TabWidth + 26, 94)
			end
			NativeWindow.TabDisplay.Position = UDim2.fromOffset(TabWidth + 26, 56)
			NativeWindow.TabDisplay.TextSize = Mobile and 20 or 28
			MobileButton.Visible = Mobile
			for _, Row in ipairs(MobileRows) do
				if Row.Frame.Parent and #Row.Controls > 0 then
					Row.Frame.Size = UDim2.new(1, 0, 0, Mobile and math.max(80, Row.Height + 30) or Row.Height)
					for _, Control in ipairs(Row.Controls) do
						if Mobile then
							Control.Child.Size = UDim2.new(1, -20, 0, Control.Size.Y.Offset)
							Control.Child.Position = UDim2.new(0, 10, 1, -8)
							Control.Child.AnchorPoint = Vector2.new(0, 1)
						else
							Control.Child.Size = Control.Size
							Control.Child.Position = Control.Position
							Control.Child.AnchorPoint = Control.AnchorPoint
						end
					end
				end
			end
		end

		local function NextElementId()
			ElementCount += 1
			return "UnnamedScript" .. tostring(ElementCount)
		end

		local function AdaptTab(NativeTab)
			local Tab = {}

			function Tab:Section(Title)
				return AdaptTab(NativeTab:AddSection(Title))
			end

			function Tab:Select()
				NativeWindow:SelectTab(NativeTab)
			end

			function Tab:Paragraph(Options)
				Fluent.LastControl = Options.Title
				local Paragraph = NativeTab:AddParagraph({ Title = Options.Title, Content = Options.Desc })

				return Paragraph
			end

			function Tab:Button(Options)
				Fluent.LastControl = Options.Title
				return NativeTab:AddButton({
					Title = Options.Title,
					Description = Options.Desc,
					Callback = Options.Callback,
				})
			end

			function Tab:Toggle(Options)
				Fluent.LastControl = Options.Title
				local NativeToggle = NativeTab:AddToggle(NextElementId(), {
					Title = Options.Title,
					Description = Options.Desc,
					Default = Options.Value,
					Callback = Options.Callback,
				})
				local Toggle = {}

				function Toggle:Set(Enabled, Notify)
					local PreviousCallback = NativeToggle.Callback

					if Notify == false then
						NativeToggle.Callback = nil
					end

					NativeToggle:SetValue(Enabled)
					NativeToggle.Callback = PreviousCallback
				end

				return Toggle
			end

			function Tab:Dropdown(Options)
				Fluent.LastControl = Options.Title
				local Selected = Options.Value

				if Options.Multi then
					Selected = {}
					for _, Choice in ipairs(Options.Value or {}) do
						Selected[Choice] = true
					end
				end

				local Dropdown = RegisterWideControl(
					NativeTab:AddDropdown(NextElementId(), {
						Title = Options.Title,
						Description = Options.Desc,
						Values = Options.Values,
						Default = Selected,
						Multi = Options.Multi or false,
						Callback = function(Selection)
							if Options.Multi then
								local Choices = {}
								for Choice, Chosen in pairs(Selection) do
									if Chosen then
										table.insert(Choices, Choice)
									end
								end
								Options.Callback(Choices)
							else
								Options.Callback(Selection)
							end
						end,
					}),
					NativeTab
				)
				ApplyViewport(Camera and Camera.ViewportSize or Viewport)
				return Dropdown
			end

			function Tab:Slider(Options)
				Fluent.LastControl = Options.Title
				local SliderRange = Options.Value
				local Slider = RegisterWideControl(
					NativeTab:AddSlider(NextElementId(), {
						Title = Options.Title,
						Description = Options.Desc,
						Min = SliderRange.Min,
						Max = SliderRange.Max,
						Default = SliderRange.Default,
						Rounding = 0,
						Callback = function(SettingNumber)
							local Increment = Options.Step or 1
							Options.Callback(math.floor(SettingNumber / Increment + 0.5) * Increment)
						end,
					}),
					NativeTab
				)
				ApplyViewport(Camera and Camera.ViewportSize or Viewport)
				return Slider
			end

			function Tab:Input(Options)
				Fluent.LastControl = Options.Title
				local Input = RegisterWideControl(
					NativeTab:AddInput(NextElementId(), {
						Title = Options.Title,
						Description = Options.Desc,
						Default = Options.Value,
						Finished = false,
						Callback = Options.Callback,
					}),
					NativeTab
				)
				ApplyViewport(Camera and Camera.ViewportSize or Viewport)
				return Input
			end

			return Tab
		end

		function Window:Tab(Options)
			Fluent.LastControl = Options.Title
			return AdaptTab(NativeWindow:AddTab({ Title = Options.Title, Icon = Options.Icon }))
		end

		function Window:OnDestroy(Callback)
			table.insert(DestroyCallbacks, Callback)
		end

		function Window:Destroy()
			if Destroyed then
				return
			end

			Destroyed = true
			for _, Connection in ipairs(Connections) do
				Connection:Disconnect()
			end

			for _, Callback in ipairs(DestroyCallbacks) do
				pcall(Callback)
			end

			Fluent:Destroy()
			if typeof(getgenv) == "function" and getgenv().Fluent == Fluent then
				getgenv().Fluent = nil
			end
		end

		function Window:ApplyViewport(CurrentViewport)
			ApplyViewport(CurrentViewport)
		end

		Fluent.ModifiedWindow = Window
		table.insert(
			Connections,
			MobileButton.Activated:Connect(function()
				NativeWindow:Minimize()
			end)
		)
		table.insert(
			Connections,
			Fluent.GUI.Destroying:Connect(function()
				Window:Destroy()
			end)
		)
		if Camera then
			table.insert(
				Connections,
				Camera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
					ApplyViewport(Camera.ViewportSize)
				end)
			)
		end

		ApplyViewport(Viewport)
		return Window
	end

	return Fluent
end

local function LoadUpstream(): any
	--[[
    Fluent Interface Suite
    This script is not intended to be modified.
    To view the source code, see the 'src' folder on GitHub!

    Author: dawid
    License: MIT
    GitHub: https://github.com/dawid-scripts/Fluent
--]]

	local a, b = {
		{
			1,
			"ModuleScript",
			{ "MainModule" },
			{
				{ 18, "ModuleScript", { "Creator" } },
				{ 28, "ModuleScript", { "Icons" } },
				{
					47,
					"ModuleScript",
					{ "Themes" },
					{
						{ 50, "ModuleScript", { "Dark" } },
						{ 52, "ModuleScript", { "Light" } },
						{ 51, "ModuleScript", { "Darker" } },
						{ 53, "ModuleScript", { "Rose" } },
						{ 49, "ModuleScript", { "Aqua" } },
						{ 48, "ModuleScript", { "Amethyst" } },
					},
				},
				{
					19,
					"ModuleScript",
					{ "Elements" },
					{
						{ 21, "ModuleScript", { "Colorpicker" } },
						{ 27, "ModuleScript", { "Toggle" } },
						{ 23, "ModuleScript", { "Input" } },
						{ 20, "ModuleScript", { "Button" } },
						{ 25, "ModuleScript", { "Paragraph" } },
						{ 22, "ModuleScript", { "Dropdown" } },
						{ 26, "ModuleScript", { "Slider" } },
						{ 24, "ModuleScript", { "Keybind" } },
					},
				},
				{
					29,
					"Folder",
					{ "Packages" },
					{
						{
							30,
							"ModuleScript",
							{ "Flipper" },
							{
								{ 33, "ModuleScript", { "GroupMotor" } },
								{ 46, "ModuleScript", { "isMotor.spec" } },
								{ 39, "ModuleScript", { "Signal" } },
								{ 40, "ModuleScript", { "Signal.spec" } },
								{ 45, "ModuleScript", { "isMotor" } },
								{ 36, "ModuleScript", { "Instant.spec" } },
								{ 44, "ModuleScript", { "Spring.spec" } },
								{ 42, "ModuleScript", { "SingleMotor.spec" } },
								{ 38, "ModuleScript", { "Linear.spec" } },
								{ 31, "ModuleScript", { "BaseMotor" } },
								{ 43, "ModuleScript", { "Spring" } },
								{ 35, "ModuleScript", { "Instant" } },
								{ 37, "ModuleScript", { "Linear" } },
								{ 41, "ModuleScript", { "SingleMotor" } },
								{ 34, "ModuleScript", { "GroupMotor.spec" } },
								{ 32, "ModuleScript", { "BaseMotor.spec" } },
							},
						},
					},
				},
				{
					2,
					"ModuleScript",
					{ "Acrylic" },
					{
						{ 3, "ModuleScript", { "AcrylicBlur" } },
						{ 5, "ModuleScript", { "CreateAcrylic" } },
						{ 6, "ModuleScript", { "Utils" } },
						{ 4, "ModuleScript", { "AcrylicPaint" } },
					},
				},
				{
					7,
					"Folder",
					{ "Components" },
					{
						{ 9, "ModuleScript", { "Button" } },
						{ 12, "ModuleScript", { "Notification" } },
						{ 13, "ModuleScript", { "Section" } },
						{ 17, "ModuleScript", { "Window" } },
						{ 14, "ModuleScript", { "Tab" } },
						{ 10, "ModuleScript", { "Dialog" } },
						{ 8, "ModuleScript", { "Assets" } },
						{ 16, "ModuleScript", { "TitleBar" } },
						{ 15, "ModuleScript", { "Textbox" } },
						{ 11, "ModuleScript", { "Element" } },
					},
				},
			},
		},
	}
	local aa = {
		function()
			local c, d, e, f, g = b(1)
			local h, i, j, k, l, m =
				game:GetService("Lighting"),
				game:GetService("RunService"),
				game:GetService("Players").LocalPlayer,
				game:GetService("UserInputService"),
				game:GetService("TweenService"),
				game:GetService("Workspace").CurrentCamera
			local n, o = j:GetMouse(), d
			local p, q, r, s = e(o.Creator), e(o.Elements), e(o.Acrylic), o.Components
			local t, u, v = e(s.Notification), p.New, protectgui or (syn and syn.protect_gui) or function() end
			local w = u("ScreenGui", { Parent = i:IsStudio() and j.PlayerGui or game:GetService("CoreGui") })
			v(w)
			t:Init(w)
			local x = {
				Version = "1.1.0",
				OpenFrames = {},
				Options = {},
				Themes = e(o.Themes).Names,
				Window = nil,
				WindowFrame = nil,
				Unloaded = false,
				Theme = "Dark",
				DialogOpen = false,
				UseAcrylic = false,
				Acrylic = false,
				Transparency = true,
				MinimizeKeybind = nil,
				MinimizeKey = Enum.KeyCode.LeftControl,
				GUI = w,
			}
			function x.SafeCallback(y, z, ...)
				if not z then
					return
				end
				local A, B = pcall(z, ...)
				if not A then
					local C, D = B:find(":%d+: ")
					if not D then
						return x:Notify({ Title = "Interface", Content = "Callback error", SubContent = B, Duration = 5 })
					end
					return x:Notify({ Title = "Interface", Content = "Callback error", SubContent = B:sub(D + 1), Duration = 5 })
				end
			end
			function x.Round(y, z, A)
				if A == 0 then
					return math.floor(z)
				end
				z = tostring(z)
				return z:find("%.") and tonumber(z:sub(1, z:find("%.") + A)) or z
			end
			local y = e(o.Icons).assets
			function x.GetIcon(z, A)
				if A ~= nil and y["lucide-" .. A] then
					return y["lucide-" .. A]
				end
				return nil
			end
			local z = {}
			z.__index = z
			z.__namecall = function(A, B, ...)
				return z[B](...)
			end
			for A, B in ipairs(q) do
				z["Add" .. B.__type] = function(C, D, E)
					B.Container = C.Container
					B.Type = C.Type
					B.ScrollFrame = C.ScrollFrame
					B.Library = x
					return B:New(D, E)
				end
			end
			x.Elements = z
			function x.CreateWindow(C, D)
				assert(D.Title, "Window - Missing Title")
				if x.Window then
					print("You cannot create more than one window.")
					return
				end
				x.MinimizeKey = D.MinimizeKey
				x.UseAcrylic = D.Acrylic
				if D.Acrylic then
					r.init()
				end
				local E =
					e(s.Window)({ Parent = w, Size = D.Size, Title = D.Title, SubTitle = D.SubTitle, TabWidth = D.TabWidth })
				x.Window = E
				x:SetTheme(D.Theme)
				return E
			end
			function x.SetTheme(C, D)
				if x.Window and table.find(x.Themes, D) then
					x.Theme = D
					p.UpdateTheme()
				end
			end
			function x.Destroy(C)
				if x.Window then
					x.Unloaded = true
					if x.UseAcrylic then
						x.Window.AcrylicPaint.Model:Destroy()
					end
					p.Disconnect()
					x.GUI:Destroy()
				end
			end
			function x.ToggleAcrylic(C, D)
				if x.Window then
					if x.UseAcrylic then
						x.Acrylic = D
						x.Window.AcrylicPaint.Model.Transparency = D and 0.98 or 1
						if D then
							r.Enable()
						else
							r.Disable()
						end
					end
				end
			end
			function x.ToggleTransparency(C, D)
				if x.Window then
					x.Window.AcrylicPaint.Frame.Background.BackgroundTransparency = D and 0.35 or 0
				end
			end
			function x.Notify(C, D)
				return t:New(D)
			end
			if getgenv then
				getgenv().Fluent = x
			end
			return x
		end,
		function()
			local c, d, e, f, g = b(2)
			local h =
				{ AcrylicBlur = e(d.AcrylicBlur), CreateAcrylic = e(d.CreateAcrylic), AcrylicPaint = e(d.AcrylicPaint) }
			function h.init()
				local i = Instance.new("DepthOfFieldEffect")
				i.FarIntensity = 0
				i.InFocusRadius = 0.1
				i.NearIntensity = 1
				local j = {}
				function h.Enable()
					for k, l in pairs(j) do
						l.Enabled = false
					end
					i.Parent = game:GetService("Lighting")
				end
				function h.Disable()
					for k, l in pairs(j) do
						l.Enabled = l.enabled
					end
					i.Parent = nil
				end
				local k = function()
					local k = function(k)
						if k:IsA("DepthOfFieldEffect") then
							j[k] = { enabled = k.Enabled }
						end
					end
					for l, m in pairs(game:GetService("Lighting"):GetChildren()) do
						k(m)
					end
					if game:GetService("Workspace").CurrentCamera then
						for n, o in pairs(game:GetService("Workspace").CurrentCamera:GetChildren()) do
							k(o)
						end
					end
				end
				k()
				h.Enable()
			end
			return h
		end,
		function()
			local c, d, e, f, g = b(3)
			local h, i, j, k = e(d.Parent.Parent.Creator), e(d.Parent.CreateAcrylic), unpack(e(d.Parent.Utils))
			local l = function(l)
				local m = {}
				l = l or 0.001
				local n, o = { topLeft = Vector2.new(), topRight = Vector2.new(), bottomRight = Vector2.new() }, i()
				o.Parent = workspace
				local p, q =
					function(p, q)
						n.topLeft = q
						n.topRight = q + Vector2.new(p.X, 0)
						n.bottomRight = q + p
					end, function()
						local p = game:GetService("Workspace").CurrentCamera
						if p then
							p = p.CFrame
						end
						local q = p
						if not q then
							q = CFrame.new()
						end
						local r, s, t, u = q, n.topLeft, n.topRight, n.bottomRight
						local v, w, x = j(s, l), j(t, l), j(u, l)
						local y, z = (w - v).Magnitude, (w - x).Magnitude
						o.CFrame = CFrame.fromMatrix((v + x) / 2, r.XVector, r.YVector, r.ZVector)
						o.Mesh.Scale = Vector3.new(y, z, 0)
					end
				local r, s =
					function(r)
						local s = k()
						local t, u = r.AbsoluteSize - Vector2.new(s, s), r.AbsolutePosition + Vector2.new(s / 2, s / 2)
						p(t, u)
						task.spawn(q)
					end, function()
						local r = game:GetService("Workspace").CurrentCamera
						if not r then
							return
						end
						table.insert(m, r:GetPropertyChangedSignal("CFrame"):Connect(q))
						table.insert(m, r:GetPropertyChangedSignal("ViewportSize"):Connect(q))
						table.insert(m, r:GetPropertyChangedSignal("FieldOfView"):Connect(q))
						task.spawn(q)
					end
				o.Destroying:Connect(function()
					for t, u in m do
						pcall(function()
							u:Disconnect()
						end)
					end
				end)
				s()
				return r, o
			end
			return function(m)
				local n, o, p = {}, l(m)
				local q = h.New("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) })
				h.AddSignal(q:GetPropertyChangedSignal("AbsolutePosition"), function()
					o(q)
				end)
				h.AddSignal(q:GetPropertyChangedSignal("AbsoluteSize"), function()
					o(q)
				end)
				n.AddParent = function(r)
					h.AddSignal(r:GetPropertyChangedSignal("Visible"), function()
						n.SetVisibility(r.Visible)
					end)
				end
				n.SetVisibility = function(r)
					p.Transparency = r and 0.98 or 1
				end
				n.Frame = q
				n.Model = p
				return n
			end
		end,
		function()
			local c, d, e, f, g = b(4)
			local h, i = e(d.Parent.Parent.Creator), e(d.Parent.AcrylicBlur)
			local j = h.New
			return function(k)
				local l = {}
				l.Frame = j(
					"Frame",
					{
						Size = UDim2.fromScale(1, 1),
						BackgroundTransparency = 0.9,
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BorderSizePixel = 0,
					},
					{
						j(
							"ImageLabel",
							{
								Image = "rbxassetid://8992230677",
								ScaleType = "Slice",
								SliceCenter = Rect.new(Vector2.new(99, 99), Vector2.new(99, 99)),
								AnchorPoint = Vector2.new(0.5, 0.5),
								Size = UDim2.new(1, 120, 1, 116),
								Position = UDim2.new(0.5, 0, 0.5, 0),
								BackgroundTransparency = 1,
								ImageColor3 = Color3.fromRGB(0, 0, 0),
								ImageTransparency = 0.7,
							}
						),
						j("UICorner", { CornerRadius = UDim.new(0, 8) }),
						j(
							"Frame",
							{
								BackgroundTransparency = 0.45,
								Size = UDim2.fromScale(1, 1),
								Name = "Background",
								ThemeTag = { BackgroundColor3 = "AcrylicMain" },
							},
							{ j("UICorner", { CornerRadius = UDim.new(0, 8) }) }
						),
						j(
							"Frame",
							{
								BackgroundColor3 = Color3.fromRGB(255, 255, 255),
								BackgroundTransparency = 0.4,
								Size = UDim2.fromScale(1, 1),
							},
							{
								j("UICorner", { CornerRadius = UDim.new(0, 8) }),
								j("UIGradient", { Rotation = 90, ThemeTag = { Color = "AcrylicGradient" } }),
							}
						),
						j(
							"ImageLabel",
							{
								Image = "rbxassetid://9968344105",
								ImageTransparency = 0.98,
								ScaleType = Enum.ScaleType.Tile,
								TileSize = UDim2.new(0, 128, 0, 128),
								Size = UDim2.fromScale(1, 1),
								BackgroundTransparency = 1,
							},
							{ j("UICorner", { CornerRadius = UDim.new(0, 8) }) }
						),
						j(
							"ImageLabel",
							{
								Image = "rbxassetid://9968344227",
								ImageTransparency = 0.9,
								ScaleType = Enum.ScaleType.Tile,
								TileSize = UDim2.new(0, 128, 0, 128),
								Size = UDim2.fromScale(1, 1),
								BackgroundTransparency = 1,
								ThemeTag = { ImageTransparency = "AcrylicNoise" },
							},
							{ j("UICorner", { CornerRadius = UDim.new(0, 8) }) }
						),
						j(
							"Frame",
							{ BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 2 },
							{
								j("UICorner", { CornerRadius = UDim.new(0, 8) }),
								j(
									"UIStroke",
									{ Transparency = 0.5, Thickness = 1, ThemeTag = { Color = "AcrylicBorder" } }
								),
							}
						),
					}
				)
				local m
				if e(d.Parent.Parent).UseAcrylic then
					m = i()
					m.Frame.Parent = l.Frame
					l.Model = m.Model
					l.AddParent = m.AddParent
					l.SetVisibility = m.SetVisibility
				end
				return l
			end
		end,
		function()
			local c, d, e, f, g = b(5)
			local h = d.Parent.Parent
			local i = e(h.Creator)
			local j = function()
				local j = i.New(
					"Part",
					{
						Name = "Body",
						Color = Color3.new(0, 0, 0),
						Material = Enum.Material.Glass,
						Size = Vector3.new(1, 1, 0),
						Anchored = true,
						CanCollide = false,
						Locked = true,
						CastShadow = false,
						Transparency = 0.98,
					},
					{ i.New("SpecialMesh", { MeshType = Enum.MeshType.Brick, Offset = Vector3.new(0, 0, -1E-6) }) }
				)
				return j
			end
			return j
		end,
		function()
			local c, d, e, f, g = b(6)
			local h, i =
				function(h, i, j, k, l)
					return (h - i) * (l - k) / (j - i) + k
				end, function(h, i)
					local j = game:GetService("Workspace").CurrentCamera:ScreenPointToRay(h.X, h.Y)
					return j.Origin + j.Direction * i
				end
			local j = function()
				local j = game:GetService("Workspace").CurrentCamera.ViewportSize.Y
				return h(j, 0, 2560, 8, 56)
			end
			return { i, j }
		end,
		[8] = function()
			local c, d, e, f, g = b(8)
			return {
				Close = "rbxassetid://9886659671",
				Min = "rbxassetid://9886659276",
				Max = "rbxassetid://9886659406",
				Restore = "rbxassetid://9886659001",
			}
		end,
		[9] = function()
			local c, d, e, f, g = b(9)
			local h = d.Parent.Parent
			local i, j = e(h.Packages.Flipper), e(h.Creator)
			local k, l = j.New, i.Spring.new
			return function(m, n, o)
				o = o or false
				local p = {}
				p.Title = k(
					"TextLabel",
					{
						FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
						TextColor3 = Color3.fromRGB(200, 200, 200),
						TextSize = 14,
						TextWrapped = true,
						TextXAlignment = Enum.TextXAlignment.Center,
						TextYAlignment = Enum.TextYAlignment.Center,
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						Size = UDim2.fromScale(1, 1),
						ThemeTag = { TextColor3 = "Text" },
					}
				)
				p.HoverFrame = k(
					"Frame",
					{ Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ThemeTag = { BackgroundColor3 = "Hover" } },
					{ k("UICorner", { CornerRadius = UDim.new(0, 4) }) }
				)
				p.Frame = k(
					"TextButton",
					{ Size = UDim2.new(0, 0, 0, 32), Parent = n, ThemeTag = { BackgroundColor3 = "DialogButton" } },
					{
						k("UICorner", { CornerRadius = UDim.new(0, 4) }),
						k(
							"UIStroke",
							{
								ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
								Transparency = 0.65,
								ThemeTag = { Color = "DialogButtonBorder" },
							}
						),
						p.HoverFrame,
						p.Title,
					}
				)
				local q, r = j.SpringMotor(1, p.HoverFrame, "BackgroundTransparency", o)
				j.AddSignal(p.Frame.MouseEnter, function()
					r(0.97)
				end)
				j.AddSignal(p.Frame.MouseLeave, function()
					r(1)
				end)
				j.AddSignal(p.Frame.MouseButton1Down, function()
					r(1)
				end)
				j.AddSignal(p.Frame.MouseButton1Up, function()
					r(0.97)
				end)
				return p
			end
		end,
		[10] = function()
			local c, d, e, f, g = b(10)
			local h, i, j, k =
				game:GetService("UserInputService"),
				game:GetService("Players").LocalPlayer:GetMouse(),
				game:GetService("Workspace").CurrentCamera,
				d.Parent.Parent
			local l, m = e(k.Packages.Flipper), e(k.Creator)
			local n, o, p, q = l.Spring.new, l.Instant.new, m.New, { Window = nil }
			function q.Init(r, s)
				q.Window = s
				return q
			end
			function q.Create(r)
				local s = { Buttons = 0 }
				s.TintFrame = p(
					"TextButton",
					{
						Text = "",
						Size = UDim2.fromScale(1, 1),
						BackgroundColor3 = Color3.fromRGB(0, 0, 0),
						BackgroundTransparency = 1,
						Parent = q.Window.Root,
					},
					{ p("UICorner", { CornerRadius = UDim.new(0, 8) }) }
				)
				local t, u = m.SpringMotor(1, s.TintFrame, "BackgroundTransparency", true)
				s.ButtonHolder = p(
					"Frame",
					{
						Size = UDim2.new(1, -40, 1, -40),
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(0.5, 0.5),
						BackgroundTransparency = 1,
					},
					{
						p(
							"UIListLayout",
							{
								Padding = UDim.new(0, 10),
								FillDirection = Enum.FillDirection.Horizontal,
								HorizontalAlignment = Enum.HorizontalAlignment.Center,
								SortOrder = Enum.SortOrder.LayoutOrder,
							}
						),
					}
				)
				s.ButtonHolderFrame = p(
					"Frame",
					{ Size = UDim2.new(1, 0, 0, 70), Position = UDim2.new(0, 0, 1, -70), ThemeTag = {
						BackgroundColor3 = "DialogHolder",
					} },
					{
						p(
							"Frame",
							{ Size = UDim2.new(1, 0, 0, 1), ThemeTag = { BackgroundColor3 = "DialogHolderLine" } }
						),
						s.ButtonHolder,
					}
				)
				s.Title = p(
					"TextLabel",
					{
						FontFace = Font.new(
							"rbxasset://fonts/families/GothamSSm.json",
							Enum.FontWeight.SemiBold,
							Enum.FontStyle.Normal
						),
						Text = "Dialog",
						TextColor3 = Color3.fromRGB(240, 240, 240),
						TextSize = 22,
						TextXAlignment = Enum.TextXAlignment.Left,
						Size = UDim2.new(1, 0, 0, 22),
						Position = UDim2.fromOffset(20, 25),
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BackgroundTransparency = 1,
						ThemeTag = { TextColor3 = "Text" },
					}
				)
				s.Scale = p("UIScale", { Scale = 1 })
				local v, w = m.SpringMotor(1.1, s.Scale, "Scale")
				s.Root = p(
					"CanvasGroup",
					{
						Size = UDim2.fromOffset(300, 165),
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(0.5, 0.5),
						GroupTransparency = 1,
						Parent = s.TintFrame,
						ThemeTag = { BackgroundColor3 = "Dialog" },
					},
					{
						p("UICorner", { CornerRadius = UDim.new(0, 8) }),
						p("UIStroke", { Transparency = 0.5, ThemeTag = { Color = "DialogBorder" } }),
						s.Scale,
						s.Title,
						s.ButtonHolderFrame,
					}
				)
				local x, y = m.SpringMotor(1, s.Root, "GroupTransparency")
				function s.Open(z)
					e(k).DialogOpen = true
					s.Scale.Scale = 1.1
					u(0.75)
					y(0)
					w(1)
				end
				function s.Close(z)
					e(k).DialogOpen = false
					u(1)
					y(1)
					w(1.1)
					s.Root.UIStroke:Destroy()
					task.wait(0.15)
					s.TintFrame:Destroy()
				end
				function s.Button(z, A, B)
					s.Buttons = s.Buttons + 1
					A = A or "Button"
					B = B or function() end
					local C = e(k.Components.Button)("", s.ButtonHolder, true)
					C.Title.Text = A
					for D, E in next, s.ButtonHolder:GetChildren() do
						if E:IsA("TextButton") then
							E.Size = UDim2.new(1 / s.Buttons, -(((s.Buttons - 1) * 10) / s.Buttons), 0, 32)
						end
					end
					m.AddSignal(C.Frame.MouseButton1Click, function()
						e(k):SafeCallback(B)
						pcall(function()
							s:Close()
						end)
					end)
					return C
				end
				return s
			end
			return q
		end,
		[11] = function()
			local c, d, e, f, g = b(11)
			local h = d.Parent.Parent
			local i, j = e(h.Packages.Flipper), e(h.Creator)
			local k, l = j.New, i.Spring.new
			return function(m, n, o, p)
				local q = {}
				q.TitleLabel = k(
					"TextLabel",
					{
						FontFace = Font.new(
							"rbxasset://fonts/families/GothamSSm.json",
							Enum.FontWeight.Medium,
							Enum.FontStyle.Normal
						),
						Text = m,
						TextColor3 = Color3.fromRGB(240, 240, 240),
						TextSize = 13,
						TextXAlignment = Enum.TextXAlignment.Left,
						Size = UDim2.new(1, 0, 0, 14),
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BackgroundTransparency = 1,
						ThemeTag = { TextColor3 = "Text" },
					}
				)
				q.DescLabel = k(
					"TextLabel",
					{
						FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
						Text = n,
						TextColor3 = Color3.fromRGB(200, 200, 200),
						TextSize = 12,
						TextWrapped = true,
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						Size = UDim2.new(1, 0, 0, 14),
						ThemeTag = { TextColor3 = "SubText" },
					}
				)
				q.LabelHolder = k(
					"Frame",
					{
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(10, 0),
						Size = UDim2.new(1, -28, 0, 0),
					},
					{
						k(
							"UIListLayout",
							{ SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }
						),
						k("UIPadding", { PaddingBottom = UDim.new(0, 13), PaddingTop = UDim.new(0, 13) }),
						q.TitleLabel,
						q.DescLabel,
					}
				)
				q.Border = k(
					"UIStroke",
					{
						Transparency = 0.5,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						Color = Color3.fromRGB(0, 0, 0),
						ThemeTag = { Color = "ElementBorder" },
					}
				)
				q.Frame = k(
					"TextButton",
					{
						Size = UDim2.new(1, 0, 0, 0),
						BackgroundTransparency = 0.89,
						BackgroundColor3 = Color3.fromRGB(130, 130, 130),
						Parent = o,
						AutomaticSize = Enum.AutomaticSize.Y,
						Text = "",
						LayoutOrder = 7,
						ThemeTag = { BackgroundColor3 = "Element", BackgroundTransparency = "ElementTransparency" },
					},
					{ k("UICorner", { CornerRadius = UDim.new(0, 4) }), q.Border, q.LabelHolder }
				)
				function q.SetTitle(r, s)
					q.TitleLabel.Text = s
				end
				function q.SetDesc(r, s)
					if s == nil then
						s = ""
					end
					if s == "" then
						q.DescLabel.Visible = false
					else
						q.DescLabel.Visible = true
					end
					q.DescLabel.Text = s
				end
				function q.Destroy(r)
					q.Frame:Destroy()
				end
				q:SetTitle(m)
				q:SetDesc(n)
				if p then
					local r, s, t =
						h.Themes,
						j.SpringMotor(
							j.GetThemeProperty("ElementTransparency"),
							q.Frame,
							"BackgroundTransparency",
							false,
							true
						)
					j.AddSignal(q.Frame.MouseEnter, function()
						t(j.GetThemeProperty("ElementTransparency") - j.GetThemeProperty("HoverChange"))
					end)
					j.AddSignal(q.Frame.MouseLeave, function()
						t(j.GetThemeProperty("ElementTransparency"))
					end)
					j.AddSignal(q.Frame.MouseButton1Down, function()
						t(j.GetThemeProperty("ElementTransparency") + j.GetThemeProperty("HoverChange"))
					end)
					j.AddSignal(q.Frame.MouseButton1Up, function()
						t(j.GetThemeProperty("ElementTransparency") - j.GetThemeProperty("HoverChange"))
					end)
				end
				return q
			end
		end,
		[12] = function()
			local c, d, e, f, g = b(12)
			local h = d.Parent.Parent
			local i, j, k = e(h.Packages.Flipper), e(h.Creator), e(h.Acrylic)
			local l, m, n, o = i.Spring.new, i.Instant.new, j.New, {}
			function o.Init(p, q)
				o.Holder = n(
					"Frame",
					{
						Position = UDim2.new(1, -30, 1, -30),
						Size = UDim2.new(0, 310, 1, -30),
						AnchorPoint = Vector2.new(1, 1),
						BackgroundTransparency = 1,
						Parent = q,
					},
					{
						n(
							"UIListLayout",
							{
								HorizontalAlignment = Enum.HorizontalAlignment.Center,
								SortOrder = Enum.SortOrder.LayoutOrder,
								VerticalAlignment = Enum.VerticalAlignment.Bottom,
								Padding = UDim.new(0, 20),
							}
						),
					}
				)
			end
			function o.New(p, q)
				q.Title = q.Title or "Title"
				q.Content = q.Content or "Content"
				q.SubContent = q.SubContent or ""
				q.Duration = q.Duration or nil
				q.Buttons = q.Buttons or {}
				local r = { Closed = false }
				r.AcrylicPaint = k.AcrylicPaint()
				r.Title = n(
					"TextLabel",
					{
						Position = UDim2.new(0, 14, 0, 17),
						Text = q.Title,
						RichText = true,
						TextColor3 = Color3.fromRGB(255, 255, 255),
						TextTransparency = 0,
						FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
						TextSize = 13,
						TextXAlignment = "Left",
						TextYAlignment = "Center",
						Size = UDim2.new(1, -12, 0, 12),
						TextWrapped = true,
						BackgroundTransparency = 1,
						ThemeTag = { TextColor3 = "Text" },
					}
				)
				r.ContentLabel = n(
					"TextLabel",
					{
						FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
						Text = q.Content,
						TextColor3 = Color3.fromRGB(240, 240, 240),
						TextSize = 14,
						TextXAlignment = Enum.TextXAlignment.Left,
						AutomaticSize = Enum.AutomaticSize.Y,
						Size = UDim2.new(1, 0, 0, 14),
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BackgroundTransparency = 1,
						TextWrapped = true,
						ThemeTag = { TextColor3 = "Text" },
					}
				)
				r.SubContentLabel = n(
					"TextLabel",
					{
						FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
						Text = q.SubContent,
						TextColor3 = Color3.fromRGB(240, 240, 240),
						TextSize = 14,
						TextXAlignment = Enum.TextXAlignment.Left,
						AutomaticSize = Enum.AutomaticSize.Y,
						Size = UDim2.new(1, 0, 0, 14),
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BackgroundTransparency = 1,
						TextWrapped = true,
						ThemeTag = { TextColor3 = "SubText" },
					}
				)
				r.LabelHolder = n(
					"Frame",
					{
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(14, 40),
						Size = UDim2.new(1, -28, 0, 0),
					},
					{
						n(
							"UIListLayout",
							{
								SortOrder = Enum.SortOrder.LayoutOrder,
								VerticalAlignment = Enum.VerticalAlignment.Center,
								Padding = UDim.new(0, 3),
							}
						),
						r.ContentLabel,
						r.SubContentLabel,
					}
				)
				r.CloseButton = n(
					"TextButton",
					{
						Text = "",
						Position = UDim2.new(1, -14, 0, 13),
						Size = UDim2.fromOffset(20, 20),
						AnchorPoint = Vector2.new(1, 0),
						BackgroundTransparency = 1,
					},
					{
						n(
							"ImageLabel",
							{
								Image = e(d.Parent.Assets).Close,
								Size = UDim2.fromOffset(16, 16),
								Position = UDim2.fromScale(0.5, 0.5),
								AnchorPoint = Vector2.new(0.5, 0.5),
								BackgroundTransparency = 1,
								ThemeTag = { ImageColor3 = "Text" },
							}
						),
					}
				)
				r.Root = n(
					"Frame",
					{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Position = UDim2.fromScale(1, 0) },
					{ r.AcrylicPaint.Frame, r.Title, r.CloseButton, r.LabelHolder }
				)
				if q.Content == "" then
					r.ContentLabel.Visible = false
				end
				if q.SubContent == "" then
					r.SubContentLabel.Visible = false
				end
				r.Holder = n(
					"Frame",
					{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 200), Parent = o.Holder },
					{ r.Root }
				)
				local s = i.GroupMotor.new({ Scale = 1, Offset = 60 })
				s:onStep(function(t)
					r.Root.Position = UDim2.new(t.Scale, t.Offset, 0, 0)
				end)
				j.AddSignal(r.CloseButton.MouseButton1Click, function()
					r:Close()
				end)
				function r.Open(t)
					local u = r.LabelHolder.AbsoluteSize.Y
					r.Holder.Size = UDim2.new(1, 0, 0, 58 + u)
					s:setGoal({ Scale = l(0, { frequency = 5 }), Offset = l(0, { frequency = 5 }) })
				end
				function r.Close(t)
					if not r.Closed then
						r.Closed = true
						task.spawn(function()
							s:setGoal({ Scale = l(1, { frequency = 5 }), Offset = l(60, { frequency = 5 }) })
							task.wait(0.4)
							if e(h).UseAcrylic then
								r.AcrylicPaint.Model:Destroy()
							end
							r.Holder:Destroy()
						end)
					end
				end
				r:Open()
				if q.Duration then
					task.delay(q.Duration, function()
						r:Close()
					end)
				end
				return r
			end
			return o
		end,
		[13] = function()
			local c, d, e, f, g = b(13)
			local h = d.Parent.Parent
			local i = e(h.Creator)
			local j = i.New
			return function(k, l)
				local m = {}
				m.Layout = j("UIListLayout", { Padding = UDim.new(0, 5) })
				m.Container = j(
					"Frame",
					{ Size = UDim2.new(1, 0, 0, 26), Position = UDim2.fromOffset(0, 24), BackgroundTransparency = 1 },
					{ m.Layout }
				)
				m.Root = j(
					"Frame",
					{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26), LayoutOrder = 7, Parent = l },
					{
						j(
							"TextLabel",
							{
								RichText = true,
								Text = k,
								TextTransparency = 0,
								FontFace = Font.new(
									"rbxassetid://12187365364",
									Enum.FontWeight.SemiBold,
									Enum.FontStyle.Normal
								),
								TextSize = 18,
								TextXAlignment = "Left",
								TextYAlignment = "Center",
								Size = UDim2.new(1, -16, 0, 18),
								Position = UDim2.fromOffset(0, 2),
								ThemeTag = { TextColor3 = "Text" },
							}
						),
						m.Container,
					}
				)
				i.AddSignal(m.Layout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
					m.Container.Size = UDim2.new(1, 0, 0, m.Layout.AbsoluteContentSize.Y)
					m.Root.Size = UDim2.new(1, 0, 0, m.Layout.AbsoluteContentSize.Y + 25)
				end)
				return m
			end
		end,
		[14] = function()
			local c, d, e, f, g = b(14)
			local h = d.Parent.Parent
			local i, j = e(h.Packages.Flipper), e(h.Creator)
			local k, l, m, n, o =
				j.New,
				i.Spring.new,
				i.Instant.new,
				h.Components,
				{ Window = nil, Tabs = {}, Containers = {}, SelectedTab = 0, TabCount = 0 }
			function o.Init(p, q)
				o.Window = q
				return o
			end
			function o.GetCurrentTabPos(p)
				local q, r = o.Window.TabHolder.AbsolutePosition.Y, o.Tabs[o.SelectedTab].Frame.AbsolutePosition.Y
				return r - q
			end
			function o.New(p, q, r, s)
				local t, u = e(h), o.Window
				local v = t.Elements
				o.TabCount = o.TabCount + 1
				local w, x = o.TabCount, { Selected = false, Name = q, Type = "Tab" }
				if t:GetIcon(r) then
					r = t:GetIcon(r)
				end
				if r == "" or nil then
					r = nil
				end
				x.Frame = k(
					"TextButton",
					{ Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, Parent = s, ThemeTag = {
						BackgroundColor3 = "Tab",
					} },
					{
						k("UICorner", { CornerRadius = UDim.new(0, 6) }),
						k(
							"TextLabel",
							{
								AnchorPoint = Vector2.new(0, 0.5),
								Position = r and UDim2.new(0, 30, 0.5, 0) or UDim2.new(0, 12, 0.5, 0),
								Text = q,
								RichText = true,
								TextColor3 = Color3.fromRGB(255, 255, 255),
								TextTransparency = 0,
								FontFace = Font.new(
									"rbxasset://fonts/families/GothamSSm.json",
									Enum.FontWeight.Regular,
									Enum.FontStyle.Normal
								),
								TextSize = 12,
								TextXAlignment = "Left",
								TextYAlignment = "Center",
								Size = UDim2.new(1, -12, 1, 0),
								BackgroundTransparency = 1,
								ThemeTag = { TextColor3 = "Text" },
							}
						),
						k(
							"ImageLabel",
							{
								AnchorPoint = Vector2.new(0, 0.5),
								Size = UDim2.fromOffset(16, 16),
								Position = UDim2.new(0, 8, 0.5, 0),
								BackgroundTransparency = 1,
								Image = r and r or nil,
								ThemeTag = { ImageColor3 = "Text" },
							}
						),
					}
				)
				local y = k("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder })
				x.ContainerFrame = k(
					"ScrollingFrame",
					{
						Size = UDim2.fromScale(1, 1),
						BackgroundTransparency = 1,
						Parent = u.ContainerHolder,
						Visible = false,
						BottomImage = "rbxassetid://6889812791",
						MidImage = "rbxassetid://6889812721",
						TopImage = "rbxassetid://6276641225",
						ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255),
						ScrollBarImageTransparency = 0.95,
						ScrollBarThickness = 3,
						BorderSizePixel = 0,
						CanvasSize = UDim2.fromScale(0, 0),
						ScrollingDirection = Enum.ScrollingDirection.Y,
					},
					{
						y,
						k(
							"UIPadding",
							{
								PaddingRight = UDim.new(0, 10),
								PaddingLeft = UDim.new(0, 1),
								PaddingTop = UDim.new(0, 1),
								PaddingBottom = UDim.new(0, 1),
							}
						),
					}
				)
				j.AddSignal(y:GetPropertyChangedSignal("AbsoluteContentSize"), function()
					x.ContainerFrame.CanvasSize = UDim2.new(0, 0, 0, y.AbsoluteContentSize.Y + 2)
				end)
				x.Motor, x.SetTransparency = j.SpringMotor(1, x.Frame, "BackgroundTransparency")
				j.AddSignal(x.Frame.MouseEnter, function()
					x.SetTransparency(x.Selected and 0.85 or 0.89)
				end)
				j.AddSignal(x.Frame.MouseLeave, function()
					x.SetTransparency(x.Selected and 0.89 or 1)
				end)
				j.AddSignal(x.Frame.MouseButton1Down, function()
					x.SetTransparency(0.92)
				end)
				j.AddSignal(x.Frame.MouseButton1Up, function()
					x.SetTransparency(x.Selected and 0.85 or 0.89)
				end)
				j.AddSignal(x.Frame.MouseButton1Click, function()
					o:SelectTab(w)
				end)
				o.Containers[w] = x.ContainerFrame
				o.Tabs[w] = x
				x.Container = x.ContainerFrame
				x.ScrollFrame = x.Container
				function x.AddSection(z, A)
					local B, C = { Type = "Section" }, e(n.Section)(A, x.Container)
					B.Container = C.Container
					B.ScrollFrame = x.Container
					setmetatable(B, v)
					return B
				end
				setmetatable(x, v)
				return x
			end
			function o.SelectTab(p, q)
				local r = o.Window
				o.SelectedTab = q
				for s, t in next, o.Tabs do
					t.SetTransparency(1)
					t.Selected = false
				end
				o.Tabs[q].SetTransparency(0.89)
				o.Tabs[q].Selected = true
				r.TabDisplay.Text = o.Tabs[q].Name
				r.SelectorPosMotor:setGoal(l(o:GetCurrentTabPos(), { frequency = 6 }))
				task.spawn(function()
					r.ContainerPosMotor:setGoal(l(110, { frequency = 10 }))
					r.ContainerBackMotor:setGoal(l(1, { frequency = 10 }))
					task.wait(0.15)
					for u, v in next, o.Containers do
						v.Visible = false
					end
					o.Containers[q].Visible = true
					r.ContainerPosMotor:setGoal(l(94, { frequency = 5 }))
					r.ContainerBackMotor:setGoal(l(0, { frequency = 8 }))
				end)
			end
			return o
		end,
		[15] = function()
			local c, d, e, f, g = b(15)
			local h, i = game:GetService("TextService"), d.Parent.Parent
			local j, k = e(i.Packages.Flipper), e(i.Creator)
			local l = k.New
			return function(m, n)
				n = n or false
				local o = {}
				o.Input = l(
					"TextBox",
					{
						FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
						TextColor3 = Color3.fromRGB(200, 200, 200),
						TextSize = 14,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextYAlignment = Enum.TextYAlignment.Center,
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						Size = UDim2.fromScale(1, 1),
						Position = UDim2.fromOffset(10, 0),
						ThemeTag = { TextColor3 = "Text", PlaceholderColor3 = "SubText" },
					}
				)
				o.Container = l(
					"Frame",
					{
						BackgroundTransparency = 1,
						ClipsDescendants = true,
						Position = UDim2.new(0, 6, 0, 0),
						Size = UDim2.new(1, -12, 1, 0),
					},
					{ o.Input }
				)
				o.Indicator = l(
					"Frame",
					{
						Size = UDim2.new(1, -4, 0, 1),
						Position = UDim2.new(0, 2, 1, 0),
						AnchorPoint = Vector2.new(0, 1),
						BackgroundTransparency = n and 0.5 or 0,
						ThemeTag = { BackgroundColor3 = n and "InputIndicator" or "DialogInputLine" },
					}
				)
				o.Frame = l(
					"Frame",
					{
						Size = UDim2.new(0, 0, 0, 30),
						BackgroundTransparency = n and 0.9 or 0,
						Parent = m,
						ThemeTag = { BackgroundColor3 = n and "Input" or "DialogInput" },
					},
					{
						l("UICorner", { CornerRadius = UDim.new(0, 4) }),
						l(
							"UIStroke",
							{
								ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
								Transparency = n and 0.5 or 0.65,
								ThemeTag = { Color = n and "InElementBorder" or "DialogButtonBorder" },
							}
						),
						o.Indicator,
						o.Container,
					}
				)
				local p = function()
					local p, q = 2, o.Container.AbsoluteSize.X
					if not o.Input:IsFocused() or o.Input.TextBounds.X <= q - 2 * p then
						o.Input.Position = UDim2.new(0, p, 0, 0)
					else
						local r = o.Input.CursorPosition
						if r ~= -1 then
							local s = string.sub(o.Input.Text, 1, r - 1)
							local t =
								h:GetTextSize(s, o.Input.TextSize, o.Input.Font, Vector2.new(math.huge, math.huge)).X
							local u = o.Input.Position.X.Offset + t
							if u < p then
								o.Input.Position = UDim2.fromOffset(p - t, 0)
							elseif u > q - p - 1 then
								o.Input.Position = UDim2.fromOffset(q - t - p - 1, 0)
							end
						end
					end
				end
				task.spawn(p)
				k.AddSignal(o.Input:GetPropertyChangedSignal("Text"), p)
				k.AddSignal(o.Input:GetPropertyChangedSignal("CursorPosition"), p)
				k.AddSignal(o.Input.Focused, function()
					p()
					o.Indicator.Size = UDim2.new(1, -2, 0, 2)
					o.Indicator.Position = UDim2.new(0, 1, 1, 0)
					o.Indicator.BackgroundTransparency = 0
					k.OverrideTag(o.Frame, { BackgroundColor3 = n and "InputFocused" or "DialogHolder" })
					k.OverrideTag(o.Indicator, { BackgroundColor3 = "Accent" })
				end)
				k.AddSignal(o.Input.FocusLost, function()
					p()
					o.Indicator.Size = UDim2.new(1, -4, 0, 1)
					o.Indicator.Position = UDim2.new(0, 2, 1, 0)
					o.Indicator.BackgroundTransparency = 0.5
					k.OverrideTag(o.Frame, { BackgroundColor3 = n and "Input" or "DialogInput" })
					k.OverrideTag(o.Indicator, { BackgroundColor3 = n and "InputIndicator" or "DialogInputLine" })
				end)
				return o
			end
		end,
		[16] = function()
			local c, d, e, f, g = b(16)
			local h, i = d.Parent.Parent, e(d.Parent.Assets)
			local j, k = e(h.Creator), e(h.Packages.Flipper)
			local l, m = j.New, j.AddSignal
			return function(n)
				local o, p, q =
					{}, e(h), function(o, p, q, r)
						local s = { Callback = r or function() end }
						s.Frame = l("TextButton", { Size = UDim2.new(0, 34, 1, -8), AnchorPoint = Vector2.new(1, 0), BackgroundTransparency = 1, Parent = q, Position = p, Text = "", ThemeTag = { BackgroundColor3 = "Text" } }, { l("UICorner", { CornerRadius = UDim.new(0, 7) }), l("ImageLabel", { Image = o, Size = UDim2.fromOffset(16, 16), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, Name = "Icon", ThemeTag = { ImageColor3 = "Text" } }) })
						local t, u = j.SpringMotor(1, s.Frame, "BackgroundTransparency")
						m(s.Frame.MouseEnter, function()
							u(0.94)
						end)
						m(s.Frame.MouseLeave, function()
							u(1, true)
						end)
						m(s.Frame.MouseButton1Down, function()
							u(0.96)
						end)
						m(s.Frame.MouseButton1Up, function()
							u(0.94)
						end)
						m(s.Frame.MouseButton1Click, s.Callback)
						s.SetCallback = function(v)
							s.Callback = v
						end
						return s
					end
				o.Frame = l(
					"Frame",
					{ Size = UDim2.new(1, 0, 0, 42), BackgroundTransparency = 1, Parent = n.Parent },
					{
						l(
							"Frame",
							{ Size = UDim2.new(1, -16, 1, 0), Position = UDim2.new(0, 16, 0, 0), BackgroundTransparency = 1 },
							{
								l(
									"UIListLayout",
									{
										Padding = UDim.new(0, 5),
										FillDirection = Enum.FillDirection.Horizontal,
										SortOrder = Enum.SortOrder.LayoutOrder,
									}
								),
								l(
									"TextLabel",
									{
										RichText = true,
										Text = n.Title,
										FontFace = Font.new(
											"rbxasset://fonts/families/GothamSSm.json",
											Enum.FontWeight.Regular,
											Enum.FontStyle.Normal
										),
										TextSize = 12,
										TextXAlignment = "Left",
										TextYAlignment = "Center",
										Size = UDim2.fromScale(0, 1),
										AutomaticSize = Enum.AutomaticSize.X,
										BackgroundTransparency = 1,
										ThemeTag = { TextColor3 = "Text" },
									}
								),
								l(
									"TextLabel",
									{
										RichText = true,
										Text = n.SubTitle,
										TextTransparency = 0.4,
										FontFace = Font.new(
											"rbxasset://fonts/families/GothamSSm.json",
											Enum.FontWeight.Regular,
											Enum.FontStyle.Normal
										),
										TextSize = 12,
										TextXAlignment = "Left",
										TextYAlignment = "Center",
										Size = UDim2.fromScale(0, 1),
										AutomaticSize = Enum.AutomaticSize.X,
										BackgroundTransparency = 1,
										ThemeTag = { TextColor3 = "Text" },
									}
								),
							}
						),
						l(
							"Frame",
							{
								BackgroundTransparency = 0.5,
								Size = UDim2.new(1, 0, 0, 1),
								Position = UDim2.new(0, 0, 1, 0),
								ThemeTag = { BackgroundColor3 = "TitleBarLine" },
							}
						),
					}
				)
				o.CloseButton = q(i.Close, UDim2.new(1, -4, 0, 4), o.Frame, function()
					p.Window:Dialog({
						Title = "Close",
						Content = "Are you sure you want to unload the interface?",
						Buttons = { {
							Title = "Yes",
							Callback = function()
								p:Destroy()
							end,
						}, {
							Title = "No",
						} },
					})
				end)
				o.MaxButton = q(i.Max, UDim2.new(1, -40, 0, 4), o.Frame, function()
					n.Window.Maximize(not n.Window.Maximized)
				end)
				o.MinButton = q(i.Min, UDim2.new(1, -80, 0, 4), o.Frame, function()
					p.Window:Minimize()
				end)
				return o
			end
		end,
		[17] = function()
			local c, d, e, f, g = b(17)
			local h, i, j, k =
				game:GetService("UserInputService"),
				game:GetService("Players").LocalPlayer:GetMouse(),
				game:GetService("Workspace").CurrentCamera,
				d.Parent.Parent
			local l, m, n, o, p = e(k.Packages.Flipper), e(k.Creator), e(k.Acrylic), e(d.Parent.Assets), d.Parent
			local q, r, s = l.Spring.new, l.Instant.new, m.New
			return function(t)
				local u, v, w, x, y, z =
					e(k),
					{
						Minimized = false,
						Maximized = false,
						Size = t.Size,
						CurrentPos = 0,
						Position = UDim2.fromOffset(
							j.ViewportSize.X / 2 - t.Size.X.Offset / 2,
							j.ViewportSize.Y / 2 - t.Size.Y.Offset / 2
						),
					},
					false
				local A, B = false
				local C = false
				v.AcrylicPaint = n.AcrylicPaint()
				local D, E =
					s(
						"Frame",
						{
							Size = UDim2.fromOffset(4, 0),
							BackgroundColor3 = Color3.fromRGB(76, 194, 255),
							Position = UDim2.fromOffset(0, 17),
							AnchorPoint = Vector2.new(0, 0.5),
							ThemeTag = { BackgroundColor3 = "Accent" },
						},
						{ s("UICorner", { CornerRadius = UDim.new(0, 2) }) }
					),
					s(
						"Frame",
						{ Size = UDim2.fromOffset(20, 20), BackgroundTransparency = 1, Position = UDim2.new(
							1,
							-20,
							1,
							-20
						) }
					)
				v.TabHolder = s(
					"ScrollingFrame",
					{
						Size = UDim2.fromScale(1, 1),
						BackgroundTransparency = 1,
						ScrollBarImageTransparency = 1,
						ScrollBarThickness = 0,
						BorderSizePixel = 0,
						CanvasSize = UDim2.fromScale(0, 0),
						ScrollingDirection = Enum.ScrollingDirection.Y,
					},
					{ s("UIListLayout", { Padding = UDim.new(0, 4) }) }
				)
				local F = s(
					"Frame",
					{
						Size = UDim2.new(0, t.TabWidth, 1, -66),
						Position = UDim2.new(0, 12, 0, 54),
						BackgroundTransparency = 1,
						ClipsDescendants = true,
					},
					{ v.TabHolder, D }
				)
				v.TabDisplay = s(
					"TextLabel",
					{
						RichText = true,
						Text = "Tab",
						TextTransparency = 0,
						FontFace = Font.new(
							"rbxassetid://12187365364",
							Enum.FontWeight.SemiBold,
							Enum.FontStyle.Normal
						),
						TextSize = 28,
						TextXAlignment = "Left",
						TextYAlignment = "Center",
						Size = UDim2.new(1, -16, 0, 28),
						Position = UDim2.fromOffset(t.TabWidth + 26, 56),
						BackgroundTransparency = 1,
						ThemeTag = { TextColor3 = "Text" },
					}
				)
				v.ContainerHolder = s(
					"CanvasGroup",
					{
						Size = UDim2.new(1, -t.TabWidth - 32, 1, -102),
						Position = UDim2.fromOffset(t.TabWidth + 26, 90),
						BackgroundTransparency = 1,
					}
				)
				v.Root = s(
					"Frame",
					{ BackgroundTransparency = 1, Size = v.Size, Position = v.Position, Parent = t.Parent },
					{ v.AcrylicPaint.Frame, v.TabDisplay, v.ContainerHolder, F, E }
				)
				v.TitleBar =
					e(d.Parent.TitleBar)({ Title = t.Title, SubTitle = t.SubTitle, Parent = v.Root, Window = v })
				if e(k).UseAcrylic then
					v.AcrylicPaint.AddParent(v.Root)
				end
				local G, H =
					l.GroupMotor.new({ X = v.Size.X.Offset, Y = v.Size.Y.Offset }),
					l.GroupMotor.new({ X = v.Position.X.Offset, Y = v.Position.Y.Offset })
				v.SelectorPosMotor = l.SingleMotor.new(17)
				v.SelectorSizeMotor = l.SingleMotor.new(0)
				v.ContainerBackMotor = l.SingleMotor.new(0)
				v.ContainerPosMotor = l.SingleMotor.new(94)
				G:onStep(function(I)
					v.Root.Size = UDim2.new(0, I.X, 0, I.Y)
				end)
				H:onStep(function(I)
					v.Root.Position = UDim2.new(0, I.X, 0, I.Y)
				end)
				local I, J = 0, 0
				v.SelectorPosMotor:onStep(function(K)
					D.Position = UDim2.new(0, 0, 0, K + 17)
					local L = tick()
					local M = L - J
					if I ~= nil then
						v.SelectorSizeMotor:setGoal(q((math.abs(K - I) / (M * 60)) + 16))
						I = K
					end
					J = L
				end)
				v.SelectorSizeMotor:onStep(function(K)
					D.Size = UDim2.new(0, 4, 0, K)
				end)
				v.ContainerBackMotor:onStep(function(K)
					v.ContainerHolder.GroupTransparency = K
				end)
				v.ContainerPosMotor:onStep(function(K)
					v.ContainerHolder.Position = UDim2.fromOffset(t.TabWidth + 26, K)
				end)
				local K, L
				v.Maximize = function(M, N, O)
					v.Maximized = M
					v.TitleBar.MaxButton.Frame.Icon.Image = M and o.Restore or o.Max
					if M then
						K = v.Size.X.Offset
						L = v.Size.Y.Offset
					end
					local P, Q = M and j.ViewportSize.X or K, M and j.ViewportSize.Y or L
					G:setGoal({
						X = l[O and "Instant" or "Spring"].new(P, { frequency = 6 }),
						Y = l[O and "Instant" or "Spring"].new(Q, { frequency = 6 }),
					})
					v.Size = UDim2.fromOffset(P, Q)
					if not N then
						H:setGoal({
							X = q(M and 0 or v.Position.X.Offset, { frequency = 6 }),
							Y = q(M and 0 or v.Position.Y.Offset, { frequency = 6 }),
						})
					end
				end
				m.AddSignal(v.TitleBar.Frame.InputBegan, function(M)
					if
						M.UserInputType == Enum.UserInputType.MouseButton1
						or M.UserInputType == Enum.UserInputType.Touch
					then
						w = true
						y = M.Position
						z = v.Root.Position
						if v.Maximized then
							z = UDim2.fromOffset(
								i.X - (i.X * ((K - 100) / v.Root.AbsoluteSize.X)),
								i.Y - (i.Y * (L / v.Root.AbsoluteSize.Y))
							)
						end
						M.Changed:Connect(function()
							if M.UserInputState == Enum.UserInputState.End then
								w = false
							end
						end)
					end
				end)
				m.AddSignal(v.TitleBar.Frame.InputChanged, function(M)
					if
						M.UserInputType == Enum.UserInputType.MouseMovement
						or M.UserInputType == Enum.UserInputType.Touch
					then
						x = M
					end
				end)
				m.AddSignal(E.InputBegan, function(M)
					if
						M.UserInputType == Enum.UserInputType.MouseButton1
						or M.UserInputType == Enum.UserInputType.Touch
					then
						A = true
						B = M.Position
					end
				end)
				m.AddSignal(h.InputChanged, function(M)
					if M == x and w then
						local N = M.Position - y
						v.Position = UDim2.fromOffset(z.X.Offset + N.X, z.Y.Offset + N.Y)
						H:setGoal({ X = r(v.Position.X.Offset), Y = r(v.Position.Y.Offset) })
						if v.Maximized then
							v.Maximize(false, true, true)
						end
					end
					if
						(
							M.UserInputType == Enum.UserInputType.MouseMovement
							or M.UserInputType == Enum.UserInputType.Touch
						) and A
					then
						local N, O = M.Position - B, v.Size
						local P = Vector3.new(O.X.Offset, O.Y.Offset, 0) + Vector3.new(1, 1, 0) * N
						local Q = Vector2.new(math.clamp(P.X, 470, 2048), math.clamp(P.Y, 380, 2048))
						G:setGoal({ X = l.Instant.new(Q.X), Y = l.Instant.new(Q.Y) })
					end
				end)
				m.AddSignal(h.InputEnded, function(M)
					if A == true or M.UserInputType == Enum.UserInputType.Touch then
						A = false
						v.Size = UDim2.fromOffset(G:getValue().X, G:getValue().Y)
					end
				end)
				m.AddSignal(v.TabHolder.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
					v.TabHolder.CanvasSize = UDim2.new(0, 0, 0, v.TabHolder.UIListLayout.AbsoluteContentSize.Y)
				end)
				m.AddSignal(h.InputBegan, function(M)
					if
						type(u.MinimizeKeybind) == "table"
						and u.MinimizeKeybind.Type == "Keybind"
						and not h:GetFocusedTextBox()
					then
						if M.KeyCode.Name == u.MinimizeKeybind.Value then
							v:Minimize()
						end
					elseif M.KeyCode == u.MinimizeKey and not h:GetFocusedTextBox() then
						v:Minimize()
					end
				end)
				function v.Minimize(M)
					v.Minimized = not v.Minimized
					v.Root.Visible = not v.Minimized
					if not C then
						C = true
						local N = u.MinimizeKeybind and u.MinimizeKeybind.Value or u.MinimizeKey.Name
						u:Notify({ Title = "Interface", Content = "Press " .. N .. " to toggle the inteface.", Duration = 6 })
					end
				end
				function v.Destroy(M)
					if e(k).UseAcrylic then
						v.AcrylicPaint.Model:Destroy()
					end
					v.Root:Destroy()
				end
				local M = e(p.Dialog):Init(v)
				function v.Dialog(N, O)
					local P = M:Create()
					P.Title.Text = O.Title
					local Q = s(
						"TextLabel",
						{
							FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
							Text = O.Content,
							TextColor3 = Color3.fromRGB(240, 240, 240),
							TextSize = 14,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextYAlignment = Enum.TextYAlignment.Top,
							Size = UDim2.new(1, -40, 1, 0),
							Position = UDim2.fromOffset(20, 60),
							BackgroundTransparency = 1,
							Parent = P.Root,
							ClipsDescendants = false,
							ThemeTag = { TextColor3 = "Text" },
						}
					)
					s(
						"UISizeConstraint",
						{ MinSize = Vector2.new(300, 165), MaxSize = Vector2.new(620, math.huge), Parent = P.Root }
					)
					P.Root.Size = UDim2.fromOffset(Q.TextBounds.X + 40, 165)
					if Q.TextBounds.X + 40 > v.Size.X.Offset - 120 then
						P.Root.Size = UDim2.fromOffset(v.Size.X.Offset - 120, 165)
						Q.TextWrapped = true
						P.Root.Size = UDim2.fromOffset(v.Size.X.Offset - 120, Q.TextBounds.Y + 150)
					end
					for R, S in next, O.Buttons do
						P:Button(S.Title, S.Callback)
					end
					P:Open()
				end
				local N = e(p.Tab):Init(v)
				function v.AddTab(O, P)
					return N:New(P.Title, P.Icon, v.TabHolder)
				end
				function v.SelectTab(O, P)
					N:SelectTab(1)
				end
				m.AddSignal(v.TabHolder:GetPropertyChangedSignal("CanvasPosition"), function()
					I = N:GetCurrentTabPos() + 16
					J = 0
					v.SelectorPosMotor:setGoal(r(N:GetCurrentTabPos()))
				end)
				return v
			end
		end,
		[18] = function()
			local c, d, e, f, g = b(18)
			local h = d.Parent
			local i, j, k =
				e(h.Themes),
				e(h.Packages.Flipper),
				{
					Registry = {},
					Signals = {},
					TransparencyMotors = {},
					DefaultProperties = {
						ScreenGui = { ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling },
						Frame = { BackgroundColor3 = Color3.new(1, 1, 1), BorderColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0 },
						ScrollingFrame = {
							BackgroundColor3 = Color3.new(1, 1, 1),
							BorderColor3 = Color3.new(0, 0, 0),
							ScrollBarImageColor3 = Color3.new(0, 0, 0),
						},
						TextLabel = {
							BackgroundColor3 = Color3.new(1, 1, 1),
							BorderColor3 = Color3.new(0, 0, 0),
							Font = Enum.Font.SourceSans,
							Text = "",
							TextColor3 = Color3.new(0, 0, 0),
							BackgroundTransparency = 1,
							TextSize = 14,
						},
						TextButton = {
							BackgroundColor3 = Color3.new(1, 1, 1),
							BorderColor3 = Color3.new(0, 0, 0),
							AutoButtonColor = false,
							Font = Enum.Font.SourceSans,
							Text = "",
							TextColor3 = Color3.new(0, 0, 0),
							TextSize = 14,
						},
						TextBox = {
							BackgroundColor3 = Color3.new(1, 1, 1),
							BorderColor3 = Color3.new(0, 0, 0),
							ClearTextOnFocus = false,
							Font = Enum.Font.SourceSans,
							Text = "",
							TextColor3 = Color3.new(0, 0, 0),
							TextSize = 14,
						},
						ImageLabel = {
							BackgroundTransparency = 1,
							BackgroundColor3 = Color3.new(1, 1, 1),
							BorderColor3 = Color3.new(0, 0, 0),
							BorderSizePixel = 0,
						},
						ImageButton = {
							BackgroundColor3 = Color3.new(1, 1, 1),
							BorderColor3 = Color3.new(0, 0, 0),
							AutoButtonColor = false,
						},
						CanvasGroup = {
							BackgroundColor3 = Color3.new(1, 1, 1),
							BorderColor3 = Color3.new(0, 0, 0),
							BorderSizePixel = 0,
						},
					},
				}
			local l = function(l, m)
				if m.ThemeTag then
					k.AddThemeObject(l, m.ThemeTag)
				end
			end
			function k.AddSignal(m, n)
				table.insert(k.Signals, m:Connect(n))
			end
			function k.Disconnect()
				for m = #k.Signals, 1, -1 do
					local n = table.remove(k.Signals, m)
					n:Disconnect()
				end
			end
			function k.GetThemeProperty(m)
				if i[e(h).Theme][m] then
					return i[e(h).Theme][m]
				end
				return i.Dark[m]
			end
			function k.UpdateTheme()
				for m, n in next, k.Registry do
					for o, p in next, n.Properties do
						m[o] = k.GetThemeProperty(p)
					end
				end
				for o, p in next, k.TransparencyMotors do
					p:setGoal(j.Instant.new(k.GetThemeProperty("ElementTransparency")))
				end
			end
			function k.AddThemeObject(m, n)
				local o = #k.Registry + 1
				local p = { Object = m, Properties = n, Idx = o }
				k.Registry[m] = p
				k.UpdateTheme()
				return m
			end
			function k.OverrideTag(m, n)
				k.Registry[m].Properties = n
				k.UpdateTheme()
			end
			function k.New(m, n, o)
				local p = Instance.new(m)
				for q, r in next, k.DefaultProperties[m] or {} do
					p[q] = r
				end
				for s, t in next, n or {} do
					if s ~= "ThemeTag" then
						p[s] = t
					end
				end
				for u, v in next, o or {} do
					v.Parent = p
				end
				l(p, n)
				return p
			end
			function k.SpringMotor(m, n, o, p, s)
				p = p or false
				s = s or false
				local t = j.SingleMotor.new(m)
				t:onStep(function(u)
					n[o] = u
				end)
				if s then
					table.insert(k.TransparencyMotors, t)
				end
				local u = function(u, v)
					v = v or false
					if not p then
						if not v then
							if o == "BackgroundTransparency" and e(h).DialogOpen then
								return
							end
						end
					end
					t:setGoal(j.Spring.new(u, { frequency = 8 }))
				end
				return t, u
			end
			return k
		end,
		[19] = function()
			local c, d, e, f, g = b(19)
			local h = {}
			for i, j in next, d:GetChildren() do
				table.insert(h, e(j))
			end
			return h
		end,
		[20] = function()
			local c, d, e, f, g = b(20)
			local h = d.Parent.Parent
			local i = e(h.Creator)
			local j, k, l = i.New, h.Components, {}
			l.__index = l
			l.__type = "Button"
			function l.New(m, n)
				assert(n.Title, "Button - Missing Title")
				n.Callback = n.Callback or function() end
				local o = e(k.Element)(n.Title, n.Description, m.Container, true)
				local p = j(
					"ImageLabel",
					{
						Image = "rbxassetid://10709791437",
						Size = UDim2.fromOffset(16, 16),
						AnchorPoint = Vector2.new(1, 0.5),
						Position = UDim2.new(1, -10, 0.5, 0),
						BackgroundTransparency = 1,
						Parent = o.Frame,
						ThemeTag = { ImageColor3 = "Text" },
					}
				)
				i.AddSignal(o.Frame.MouseButton1Click, function()
					m.Library:SafeCallback(n.Callback)
				end)
				return o
			end
			return l
		end,
		[21] = function()
			local c, d, e, f, g = b(21)
			local h, i, j, k =
				game:GetService("UserInputService"),
				game:GetService("TouchInputService"),
				game:GetService("RunService"),
				game:GetService("Players")
			local l, m = j.RenderStepped, k.LocalPlayer
			local n, o = m:GetMouse(), d.Parent.Parent
			local p = e(o.Creator)
			local s, t, u = p.New, o.Components, {}
			u.__index = u
			u.__type = "Colorpicker"
			function u.New(v, w, x)
				local y = v.Library
				assert(x.Title, "Colorpicker - Missing Title")
				assert(x.Default, "AddColorPicker: Missing default value.")
				local z = {
					Value = x.Default,
					Transparency = x.Transparency or 0,
					Type = "Colorpicker",
					Title = type(x.Title) == "string" and x.Title or "Colorpicker",
					Callback = x.Callback or function(z) end,
				}
				function z.SetHSVFromRGB(A, B)
					local C, D, E = Color3.toHSV(B)
					z.Hue = C
					z.Sat = D
					z.Vib = E
				end
				z:SetHSVFromRGB(z.Value)
				local A = e(t.Element)(x.Title, x.Description, v.Container, true)
				z.SetTitle = A.SetTitle
				z.SetDesc = A.SetDesc
				local B = s(
					"Frame",
					{ Size = UDim2.fromScale(1, 1), BackgroundColor3 = z.Value, Parent = A.Frame },
					{ s("UICorner", { CornerRadius = UDim.new(0, 4) }) }
				)
				local aa, ab =
					s(
						"ImageLabel",
						{
							Size = UDim2.fromOffset(26, 26),
							Position = UDim2.new(1, -10, 0.5, 0),
							AnchorPoint = Vector2.new(1, 0.5),
							Parent = A.Frame,
							Image = "http://www.roblox.com/asset/?id=14204231522",
							ImageTransparency = 0.45,
							ScaleType = Enum.ScaleType.Tile,
							TileSize = UDim2.fromOffset(40, 40),
						},
						{ s("UICorner", { CornerRadius = UDim.new(0, 4) }), B }
					),
					function()
						local C = e(t.Dialog):Create()
						C.Title.Text = z.Title
						C.Root.Size = UDim2.fromOffset(430, 330)
						local D, E, F, G, H, I =
							z.Hue, z.Sat, z.Vib, z.Transparency, function()
								local D = e(t.Textbox)()
								D.Frame.Parent = C.Root
								D.Frame.Size = UDim2.new(0, 90, 0, 32)
								return D
							end, function(D, E)
								return s("TextLabel", { FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal), Text = D, TextColor3 = Color3.fromRGB(240, 240, 240), TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, 0, 0, 32), Position = E, BackgroundTransparency = 1, Parent = C.Root, ThemeTag = { TextColor3 = "Text" } })
							end
						local J, K =
							function()
								local J = Color3.fromHSV(D, E, F)
								return { R = math.floor(J.r * 255), G = math.floor(J.g * 255), B = math.floor(J.b * 255) }
							end, s("ImageLabel", { Size = UDim2.new(0, 18, 0, 18), ScaleType = Enum.ScaleType.Fit, AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, Image = "http://www.roblox.com/asset/?id=4805639000" })
						local L, M =
							s(
								"ImageLabel",
								{
									Size = UDim2.fromOffset(180, 160),
									Position = UDim2.fromOffset(20, 55),
									Image = "rbxassetid://4155801252",
									BackgroundColor3 = z.Value,
									BackgroundTransparency = 0,
									Parent = C.Root,
								},
								{ s("UICorner", { CornerRadius = UDim.new(0, 4) }), K }
							),
							s(
								"Frame",
								{
									BackgroundColor3 = z.Value,
									Size = UDim2.fromScale(1, 1),
									BackgroundTransparency = z.Transparency,
								},
								{ s("UICorner", { CornerRadius = UDim.new(0, 4) }) }
							)
						local N, O =
							s(
								"ImageLabel",
								{
									Image = "http://www.roblox.com/asset/?id=14204231522",
									ImageTransparency = 0.45,
									ScaleType = Enum.ScaleType.Tile,
									TileSize = UDim2.fromOffset(40, 40),
									BackgroundTransparency = 1,
									Position = UDim2.fromOffset(112, 220),
									Size = UDim2.fromOffset(88, 24),
									Parent = C.Root,
								},
								{
									s("UICorner", { CornerRadius = UDim.new(0, 4) }),
									s("UIStroke", { Thickness = 2, Transparency = 0.75 }),
									M,
								}
							),
							s(
								"Frame",
								{ BackgroundColor3 = z.Value, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0 },
								{ s("UICorner", { CornerRadius = UDim.new(0, 4) }) }
							)
						local P, Q =
							s(
								"ImageLabel",
								{
									Image = "http://www.roblox.com/asset/?id=14204231522",
									ImageTransparency = 0.45,
									ScaleType = Enum.ScaleType.Tile,
									TileSize = UDim2.fromOffset(40, 40),
									BackgroundTransparency = 1,
									Position = UDim2.fromOffset(20, 220),
									Size = UDim2.fromOffset(88, 24),
									Parent = C.Root,
								},
								{
									s("UICorner", { CornerRadius = UDim.new(0, 4) }),
									s("UIStroke", { Thickness = 2, Transparency = 0.75 }),
									O,
								}
							),
							{}
						for R = 0, 1, 0.1 do
							table.insert(Q, ColorSequenceKeypoint.new(R, Color3.fromHSV(R, 1, 1)))
						end
						local R, S =
							s("UIGradient", { Color = ColorSequence.new(Q), Rotation = 90 }),
							s(
								"Frame",
								{ Size = UDim2.new(1, 0, 1, -10), Position = UDim2.fromOffset(0, 5), BackgroundTransparency = 1 }
							)
						local T, U, V =
							s(
								"ImageLabel",
								{
									Size = UDim2.fromOffset(14, 14),
									Image = "http://www.roblox.com/asset/?id=12266946128",
									Parent = S,
									ThemeTag = { ImageColor3 = "DialogInput" },
								}
							),
							s(
								"Frame",
								{ Size = UDim2.fromOffset(12, 190), Position = UDim2.fromOffset(210, 55), Parent = C.Root },
								{ s("UICorner", { CornerRadius = UDim.new(1, 0) }), R, S }
							),
							H()
						V.Frame.Position = UDim2.fromOffset(x.Transparency and 260 or 240, 55)
						I("Hex", UDim2.fromOffset(x.Transparency and 360 or 340, 55))
						local W = H()
						W.Frame.Position = UDim2.fromOffset(x.Transparency and 260 or 240, 95)
						I("Red", UDim2.fromOffset(x.Transparency and 360 or 340, 95))
						local X = H()
						X.Frame.Position = UDim2.fromOffset(x.Transparency and 260 or 240, 135)
						I("Green", UDim2.fromOffset(x.Transparency and 360 or 340, 135))
						local Y = H()
						Y.Frame.Position = UDim2.fromOffset(x.Transparency and 260 or 240, 175)
						I("Blue", UDim2.fromOffset(x.Transparency and 360 or 340, 175))
						local Z
						if x.Transparency then
							Z = H()
							Z.Frame.Position = UDim2.fromOffset(260, 215)
							I("Alpha", UDim2.fromOffset(360, 215))
						end
						local _, aa, ab
						if x.Transparency then
							local ac = s(
								"Frame",
								{ Size = UDim2.new(1, 0, 1, -10), Position = UDim2.fromOffset(0, 5), BackgroundTransparency = 1 }
							)
							aa = s(
								"ImageLabel",
								{
									Size = UDim2.fromOffset(14, 14),
									Image = "http://www.roblox.com/asset/?id=12266946128",
									Parent = ac,
									ThemeTag = { ImageColor3 = "DialogInput" },
								}
							)
							ab = s(
								"Frame",
								{ Size = UDim2.fromScale(1, 1) },
								{
									s(
										"UIGradient",
										{
											Transparency = NumberSequence.new({
												NumberSequenceKeypoint.new(0, 0),
												NumberSequenceKeypoint.new(1, 1),
											}),
											Rotation = 270,
										}
									),
									s("UICorner", { CornerRadius = UDim.new(1, 0) }),
								}
							)
							_ = s(
								"Frame",
								{
									Size = UDim2.fromOffset(12, 190),
									Position = UDim2.fromOffset(230, 55),
									Parent = C.Root,
									BackgroundTransparency = 1,
								},
								{
									s("UICorner", { CornerRadius = UDim.new(1, 0) }),
									s(
										"ImageLabel",
										{
											Image = "http://www.roblox.com/asset/?id=14204231522",
											ImageTransparency = 0.45,
											ScaleType = Enum.ScaleType.Tile,
											TileSize = UDim2.fromOffset(40, 40),
											BackgroundTransparency = 1,
											Size = UDim2.fromScale(1, 1),
											Parent = C.Root,
										},
										{ s("UICorner", { CornerRadius = UDim.new(1, 0) }) }
									),
									ab,
									ac,
								}
							)
						end
						local ac = function()
							L.BackgroundColor3 = Color3.fromHSV(D, 1, 1)
							T.Position = UDim2.new(0, -1, D, -6)
							K.Position = UDim2.new(E, 0, 1 - F, 0)
							O.BackgroundColor3 = Color3.fromHSV(D, E, F)
							V.Input.Text = "#" .. Color3.fromHSV(D, E, F):ToHex()
							W.Input.Text = J().R
							X.Input.Text = J().G
							Y.Input.Text = J().B
							if x.Transparency then
								ab.BackgroundColor3 = Color3.fromHSV(D, E, F)
								O.BackgroundTransparency = G
								aa.Position = UDim2.new(0, -1, 1 - G, -6)
								Z.Input.Text = e(o):Round((1 - G) * 100, 0) .. "%"
							end
						end
						p.AddSignal(V.Input.FocusLost, function(ad)
							if ad then
								local ae, af = pcall(Color3.fromHex, V.Input.Text)
								if ae and typeof(af) == "Color3" then
									D, E, F = Color3.toHSV(af)
								end
							end
							ac()
						end)
						p.AddSignal(W.Input.FocusLost, function(ad)
							if ad then
								local ae = J()
								local af, ag = pcall(Color3.fromRGB, W.Input.Text, ae.G, ae.B)
								if af and typeof(ag) == "Color3" then
									if tonumber(W.Input.Text) <= 255 then
										D, E, F = Color3.toHSV(ag)
									end
								end
							end
							ac()
						end)
						p.AddSignal(X.Input.FocusLost, function(ad)
							if ad then
								local ae = J()
								local af, ag = pcall(Color3.fromRGB, ae.R, X.Input.Text, ae.B)
								if af and typeof(ag) == "Color3" then
									if tonumber(X.Input.Text) <= 255 then
										D, E, F = Color3.toHSV(ag)
									end
								end
							end
							ac()
						end)
						p.AddSignal(Y.Input.FocusLost, function(ad)
							if ad then
								local ae = J()
								local af, ag = pcall(Color3.fromRGB, ae.R, ae.G, Y.Input.Text)
								if af and typeof(ag) == "Color3" then
									if tonumber(Y.Input.Text) <= 255 then
										D, E, F = Color3.toHSV(ag)
									end
								end
							end
							ac()
						end)
						if x.Transparency then
							p.AddSignal(Z.Input.FocusLost, function(ad)
								if ad then
									pcall(function()
										local ae = tonumber(Z.Input.Text)
										if ae >= 0 and ae <= 100 then
											G = 1 - ae * 0.01
										end
									end)
								end
								ac()
							end)
						end
						p.AddSignal(L.InputBegan, function(ad)
							if
								ad.UserInputType == Enum.UserInputType.MouseButton1
								or ad.UserInputType == Enum.UserInputType.Touch
							then
								while h:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
									local ae = L.AbsolutePosition.X
									local af = ae + L.AbsoluteSize.X
									local ag, ah = math.clamp(n.X, ae, af), L.AbsolutePosition.Y
									local ai = ah + L.AbsoluteSize.Y
									local aj = math.clamp(n.Y, ah, ai)
									E = (ag - ae) / (af - ae)
									F = 1 - ((aj - ah) / (ai - ah))
									ac()
									l:Wait()
								end
							end
						end)
						p.AddSignal(U.InputBegan, function(ad)
							if
								ad.UserInputType == Enum.UserInputType.MouseButton1
								or ad.UserInputType == Enum.UserInputType.Touch
							then
								while h:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
									local ae = U.AbsolutePosition.Y
									local af = ae + U.AbsoluteSize.Y
									local ag = math.clamp(n.Y, ae, af)
									D = ((ag - ae) / (af - ae))
									ac()
									l:Wait()
								end
							end
						end)
						if x.Transparency then
							p.AddSignal(_.InputBegan, function(ad)
								if ad.UserInputType == Enum.UserInputType.MouseButton1 then
									while h:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
										local ae = _.AbsolutePosition.Y
										local af = ae + _.AbsoluteSize.Y
										local ag = math.clamp(n.Y, ae, af)
										G = 1 - ((ag - ae) / (af - ae))
										ac()
										l:Wait()
									end
								end
							end)
						end
						ac()
						C:Button("Done", function()
							z:SetValue({ D, E, F }, G)
						end)
						C:Button("Cancel")
						C:Open()
					end
				function z.Display(ac)
					z.Value = Color3.fromHSV(z.Hue, z.Sat, z.Vib)
					B.BackgroundColor3 = z.Value
					B.BackgroundTransparency = z.Transparency
					u.Library:SafeCallback(z.Callback, z.Value)
					u.Library:SafeCallback(z.Changed, z.Value)
				end
				function z.SetValue(ac, ad, ae)
					local af = Color3.fromHSV(ad[1], ad[2], ad[3])
					z.Transparency = ae or 0
					z:SetHSVFromRGB(af)
					z:Display()
				end
				function z.SetValueRGB(ac, ad, ae)
					z.Transparency = ae or 0
					z:SetHSVFromRGB(ad)
					z:Display()
				end
				function z.OnChanged(ac, ad)
					z.Changed = ad
					ad(z.Value)
				end
				function z.Destroy(ac)
					A:Destroy()
					y.Options[w] = nil
				end
				p.AddSignal(A.Frame.MouseButton1Click, function()
					ab()
				end)
				z:Display()
				y.Options[w] = z
				return z
			end
			return u
		end,
		[22] = function()
			local aa, ab, ac, ad, ae = b(22)
			local af, ag, ah, ai, aj =
				game:GetService("TweenService"),
				game:GetService("UserInputService"),
				game:GetService("Players").LocalPlayer:GetMouse(),
				game:GetService("Workspace").CurrentCamera,
				ab.Parent.Parent
			local c, d = ac(aj.Creator), ac(aj.Packages.Flipper)
			local e, f, g = c.New, aj.Components, {}
			g.__index = g
			g.__type = "Dropdown"
			function g.New(h, i, j)
				local k, l, m =
					h.Library,
					{
						Values = j.Values,
						Value = j.Default,
						Multi = j.Multi,
						Buttons = {},
						Opened = false,
						Type = "Dropdown",
						Callback = j.Callback or function() end,
					},
					ac(f.Element)(j.Title, j.Description, h.Container, false)
				m.DescLabel.Size = UDim2.new(1, -170, 0, 14)
				l.SetTitle = m.SetTitle
				l.SetDesc = m.SetDesc
				local n, o =
					e(
						"TextLabel",
						{
							FontFace = Font.new(
								"rbxasset://fonts/families/GothamSSm.json",
								Enum.FontWeight.Regular,
								Enum.FontStyle.Normal
							),
							Text = "Value",
							TextColor3 = Color3.fromRGB(240, 240, 240),
							TextSize = 13,
							TextXAlignment = Enum.TextXAlignment.Left,
							Size = UDim2.new(1, -30, 0, 14),
							Position = UDim2.new(0, 8, 0.5, 0),
							AnchorPoint = Vector2.new(0, 0.5),
							BackgroundColor3 = Color3.fromRGB(255, 255, 255),
							BackgroundTransparency = 1,
							TextTruncate = Enum.TextTruncate.AtEnd,
							ThemeTag = { TextColor3 = "Text" },
						}
					),
					e(
						"ImageLabel",
						{
							Image = "rbxassetid://10709790948",
							Size = UDim2.fromOffset(16, 16),
							AnchorPoint = Vector2.new(1, 0.5),
							Position = UDim2.new(1, -8, 0.5, 0),
							BackgroundTransparency = 1,
							ThemeTag = { ImageColor3 = "SubText" },
						}
					)
				local p, s =
					e(
						"TextButton",
						{
							Size = UDim2.fromOffset(160, 30),
							Position = UDim2.new(1, -10, 0.5, 0),
							AnchorPoint = Vector2.new(1, 0.5),
							BackgroundTransparency = 0.9,
							Parent = m.Frame,
							ThemeTag = { BackgroundColor3 = "DropdownFrame" },
						},
						{
							e("UICorner", { CornerRadius = UDim.new(0, 5) }),
							e(
								"UIStroke",
								{
									Transparency = 0.5,
									ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
									ThemeTag = { Color = "InElementBorder" },
								}
							),
							o,
							n,
						}
					),
					e("UIListLayout", { Padding = UDim.new(0, 3) })
				local t = e(
					"ScrollingFrame",
					{
						Size = UDim2.new(1, -5, 1, -10),
						Position = UDim2.fromOffset(5, 5),
						BackgroundTransparency = 1,
						BottomImage = "rbxassetid://6889812791",
						MidImage = "rbxassetid://6889812721",
						TopImage = "rbxassetid://6276641225",
						ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255),
						ScrollBarImageTransparency = 0.95,
						ScrollBarThickness = 4,
						BorderSizePixel = 0,
						CanvasSize = UDim2.fromScale(0, 0),
					},
					{ s }
				)
				local u = e(
					"Frame",
					{ Size = UDim2.fromScale(1, 0.6), ThemeTag = { BackgroundColor3 = "DropdownHolder" } },
					{
						t,
						e("UICorner", { CornerRadius = UDim.new(0, 7) }),
						e(
							"UIStroke",
							{ ApplyStrokeMode = Enum.ApplyStrokeMode.Border, ThemeTag = { Color = "DropdownBorder" } }
						),
						e(
							"ImageLabel",
							{
								BackgroundTransparency = 1,
								Image = "http://www.roblox.com/asset/?id=5554236805",
								ScaleType = Enum.ScaleType.Slice,
								SliceCenter = Rect.new(23, 23, 277, 277),
								Size = UDim2.fromScale(1, 1) + UDim2.fromOffset(30, 30),
								Position = UDim2.fromOffset(-15, -15),
								ImageColor3 = Color3.fromRGB(0, 0, 0),
								ImageTransparency = 0.1,
							}
						),
					}
				)
				local v = e(
					"Frame",
					{ BackgroundTransparency = 1, Size = UDim2.fromOffset(170, 300), Parent = h.Library.GUI, Visible = false },
					{ u, e("UISizeConstraint", { MinSize = Vector2.new(170, 0) }) }
				)
				table.insert(k.OpenFrames, v)
				local w, x =
					function()
						local w = 0
						if ai.ViewportSize.Y - p.AbsolutePosition.Y < v.AbsoluteSize.Y - 5 then
							w = v.AbsoluteSize.Y - 5 - (ai.ViewportSize.Y - p.AbsolutePosition.Y) + 40
						end
						v.Position = UDim2.fromOffset(p.AbsolutePosition.X - 1, p.AbsolutePosition.Y - 5 - w)
					end, 0
				local y, z =
					function()
						if #l.Values > 10 then
							v.Size = UDim2.fromOffset(x, 392)
						else
							v.Size = UDim2.fromOffset(x, s.AbsoluteContentSize.Y + 10)
						end
					end, function()
						t.CanvasSize = UDim2.fromOffset(0, s.AbsoluteContentSize.Y)
					end
				w()
				y()
				c.AddSignal(p:GetPropertyChangedSignal("AbsolutePosition"), w)
				c.AddSignal(p.MouseButton1Click, function()
					l:Open()
				end)
				c.AddSignal(ag.InputBegan, function(A)
					if
						A.UserInputType == Enum.UserInputType.MouseButton1
						or A.UserInputType == Enum.UserInputType.Touch
					then
						local B, C = u.AbsolutePosition, u.AbsoluteSize
						if ah.X < B.X or ah.X > B.X + C.X or ah.Y < (B.Y - 20 - 1) or ah.Y > B.Y + C.Y then
							l:Close()
						end
					end
				end)
				local A = h.ScrollFrame
				function l.Open(B)
					l.Opened = true
					A.ScrollingEnabled = false
					v.Visible = true
					af:Create(
						u,
						TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
						{ Size = UDim2.fromScale(1, 1) }
					):Play()
				end
				function l.Close(B)
					l.Opened = false
					A.ScrollingEnabled = true
					u.Size = UDim2.fromScale(1, 0.6)
					v.Visible = false
				end
				function l.Display(B)
					local C, D = l.Values, ""
					if j.Multi then
						for E, F in next, C do
							if l.Value[F] then
								D = D .. F .. ", "
							end
						end
						D = D:sub(1, #D - 2)
					else
						D = l.Value or ""
					end
					n.Text = (D == "" and "--" or D)
				end
				function l.GetActiveValues(B)
					if j.Multi then
						local C = {}
						for D, E in next, l.Value do
							table.insert(C, D)
						end
						return C
					else
						return l.Value and 1 or 0
					end
				end
				function l.BuildDropdownList(B)
					local C, D = l.Values, {}
					for E, F in next, t:GetChildren() do
						if not F:IsA("UIListLayout") then
							F:Destroy()
						end
					end
					local G = 0
					for H, I in next, C do
						local J = {}
						G = G + 1
						local K, L =
							e(
								"Frame",
								{
									Size = UDim2.fromOffset(4, 14),
									BackgroundColor3 = Color3.fromRGB(76, 194, 255),
									Position = UDim2.fromOffset(-1, 16),
									AnchorPoint = Vector2.new(0, 0.5),
									ThemeTag = { BackgroundColor3 = "Accent" },
								},
								{ e("UICorner", { CornerRadius = UDim.new(0, 2) }) }
							),
							e(
								"TextLabel",
								{
									FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
									Text = I,
									TextColor3 = Color3.fromRGB(200, 200, 200),
									TextSize = 13,
									TextXAlignment = Enum.TextXAlignment.Left,
									BackgroundColor3 = Color3.fromRGB(255, 255, 255),
									AutomaticSize = Enum.AutomaticSize.Y,
									BackgroundTransparency = 1,
									Size = UDim2.fromScale(1, 1),
									Position = UDim2.fromOffset(10, 0),
									Name = "ButtonLabel",
									ThemeTag = { TextColor3 = "Text" },
								}
							)
						local M, N = (
							e(
								"TextButton",
								{
									Size = UDim2.new(1, -5, 0, 32),
									BackgroundTransparency = 1,
									ZIndex = 23,
									Text = "",
									Parent = t,
									ThemeTag = { BackgroundColor3 = "DropdownOption" },
								},
								{ K, L, e("UICorner", { CornerRadius = UDim.new(0, 6) }) }
							)
						)
						if j.Multi then
							N = l.Value[I]
						else
							N = l.Value == I
						end
						local O, P = c.SpringMotor(1, M, "BackgroundTransparency")
						local Q, R = c.SpringMotor(1, K, "BackgroundTransparency")
						local S = d.SingleMotor.new(6)
						S:onStep(function(T)
							K.Size = UDim2.new(0, 4, 0, T)
						end)
						c.AddSignal(M.MouseEnter, function()
							P(N and 0.85 or 0.89)
						end)
						c.AddSignal(M.MouseLeave, function()
							P(N and 0.89 or 1)
						end)
						c.AddSignal(M.MouseButton1Down, function()
							P(0.92)
						end)
						c.AddSignal(M.MouseButton1Up, function()
							P(N and 0.85 or 0.89)
						end)
						function J.UpdateButton(T)
							if j.Multi then
								N = l.Value[I]
								if N then
									P(0.89)
								end
							else
								N = l.Value == I
								P(N and 0.89 or 1)
							end
							S:setGoal(d.Spring.new(N and 14 or 6, { frequency = 6 }))
							R(N and 0 or 1)
						end
						L.InputBegan:Connect(function(T)
							if
								T.UserInputType == Enum.UserInputType.MouseButton1
								or T.UserInputType == Enum.UserInputType.Touch
							then
								local U = not N
								if l:GetActiveValues() == 1 and not U and not j.AllowNull then
								else
									if j.Multi then
										N = U
										l.Value[I] = N and true or nil
									else
										N = U
										l.Value = N and I or nil
										for V, W in next, D do
											W:UpdateButton()
										end
									end
									J:UpdateButton()
									l:Display()
									k:SafeCallback(l.Callback, l.Value)
									k:SafeCallback(l.Changed, l.Value)
								end
							end
						end)
						J:UpdateButton()
						l:Display()
						D[M] = J
					end
					x = 0
					for J, K in next, D do
						if J.ButtonLabel then
							if J.ButtonLabel.TextBounds.X > x then
								x = J.ButtonLabel.TextBounds.X
							end
						end
					end
					x = x + 30
					z()
					y()
				end
				function l.SetValues(B, C)
					if C then
						l.Values = C
					end
					l:BuildDropdownList()
				end
				function l.OnChanged(B, C)
					l.Changed = C
					C(l.Value)
				end
				function l.SetValue(B, C)
					if l.Multi then
						local D = {}
						for E, F in next, C do
							if table.find(l.Values, E) then
								D[E] = true
							end
						end
						l.Value = D
					else
						if not C then
							l.Value = nil
						elseif table.find(l.Values, C) then
							l.Value = C
						end
					end
					l:BuildDropdownList()
					k:SafeCallback(l.Callback, l.Value)
					k:SafeCallback(l.Changed, l.Value)
				end
				function l.Destroy(B)
					m:Destroy()
					k.Options[i] = nil
				end
				l:BuildDropdownList()
				l:Display()
				local B = {}
				if type(j.Default) == "string" then
					local C = table.find(l.Values, j.Default)
					if C then
						table.insert(B, C)
					end
				elseif type(j.Default) == "table" then
					for C, D in next, j.Default do
						local E = table.find(l.Values, D)
						if E then
							table.insert(B, E)
						end
					end
				elseif type(j.Default) == "number" and l.Values[j.Default] ~= nil then
					table.insert(B, j.Default)
				end
				if next(B) then
					for C = 1, #B do
						local D = B[C]
						if j.Multi then
							l.Value[l.Values[D]] = true
						else
							l.Value = l.Values[D]
						end
						if not j.Multi then
							break
						end
					end
					l:BuildDropdownList()
					l:Display()
				end
				k.Options[i] = l
				return l
			end
			return g
		end,
		[23] = function()
			local aa, ab, ac, ad, ae = b(23)
			local af = ab.Parent.Parent
			local ag = ac(af.Creator)
			local ah, ai, aj, c = ag.New, ag.AddSignal, af.Components, {}
			c.__index = c
			c.__type = "Input"
			function c.New(d, e, f)
				local g = d.Library
				assert(f.Title, "Input - Missing Title")
				f.Callback = f.Callback or function() end
				local h, i =
					{
						Value = f.Default or "",
						Numeric = f.Numeric or false,
						Finished = f.Finished or false,
						Callback = f.Callback or function(h) end,
						Type = "Input",
					},
					ac(aj.Element)(f.Title, f.Description, d.Container, false)
				h.SetTitle = i.SetTitle
				h.SetDesc = i.SetDesc
				local j = ac(aj.Textbox)(i.Frame, true)
				j.Frame.Position = UDim2.new(1, -10, 0.5, 0)
				j.Frame.AnchorPoint = Vector2.new(1, 0.5)
				j.Frame.Size = UDim2.fromOffset(160, 30)
				j.Input.Text = f.Default or ""
				j.Input.PlaceholderText = f.Placeholder or ""
				local k = j.Input
				function h.SetValue(l, m)
					if f.MaxLength and #m > f.MaxLength then
						m = m:sub(1, f.MaxLength)
					end
					if h.Numeric then
						if (not tonumber(m)) and m:len() > 0 then
							m = h.Value
						end
					end
					h.Value = m
					k.Text = m
					g:SafeCallback(h.Callback, h.Value)
					g:SafeCallback(h.Changed, h.Value)
				end
				if h.Finished then
					ai(k.FocusLost, function(l)
						if not l then
							return
						end
						h:SetValue(k.Text)
					end)
				else
					ai(k:GetPropertyChangedSignal("Text"), function()
						h:SetValue(k.Text)
					end)
				end
				function h.OnChanged(l, m)
					h.Changed = m
					m(h.Value)
				end
				function h.Destroy(l)
					i:Destroy()
					g.Options[e] = nil
				end
				g.Options[e] = h
				return h
			end
			return c
		end,
		[24] = function()
			local aa, ab, ac, ad, ae = b(24)
			local af, ag = game:GetService("UserInputService"), ab.Parent.Parent
			local ah = ac(ag.Creator)
			local ai, aj, c = ah.New, ag.Components, {}
			c.__index = c
			c.__type = "Keybind"
			function c.New(d, e, f)
				local g = d.Library
				assert(f.Title, "KeyBind - Missing Title")
				assert(f.Default, "KeyBind - Missing default value.")
				local h, i, j =
					{
						Value = f.Default,
						Toggled = false,
						Mode = f.Mode or "Toggle",
						Type = "Keybind",
						Callback = f.Callback or function(h) end,
						ChangedCallback = f.ChangedCallback or function(h) end,
					},
					false,
					ac(aj.Element)(f.Title, f.Description, d.Container, true)
				h.SetTitle = j.SetTitle
				h.SetDesc = j.SetDesc
				local k = ai(
					"TextLabel",
					{
						FontFace = Font.new(
							"rbxasset://fonts/families/GothamSSm.json",
							Enum.FontWeight.Regular,
							Enum.FontStyle.Normal
						),
						Text = f.Default,
						TextColor3 = Color3.fromRGB(240, 240, 240),
						TextSize = 13,
						TextXAlignment = Enum.TextXAlignment.Center,
						Size = UDim2.new(0, 0, 0, 14),
						Position = UDim2.new(0, 0, 0.5, 0),
						AnchorPoint = Vector2.new(0, 0.5),
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						AutomaticSize = Enum.AutomaticSize.X,
						BackgroundTransparency = 1,
						ThemeTag = { TextColor3 = "Text" },
					}
				)
				local l = ai(
					"TextButton",
					{
						Size = UDim2.fromOffset(0, 30),
						Position = UDim2.new(1, -10, 0.5, 0),
						AnchorPoint = Vector2.new(1, 0.5),
						BackgroundTransparency = 0.9,
						Parent = j.Frame,
						AutomaticSize = Enum.AutomaticSize.X,
						ThemeTag = { BackgroundColor3 = "Keybind" },
					},
					{
						ai("UICorner", { CornerRadius = UDim.new(0, 5) }),
						ai("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
						ai(
							"UIStroke",
							{
								Transparency = 0.5,
								ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
								ThemeTag = { Color = "InElementBorder" },
							}
						),
						k,
					}
				)
				function h.GetState(m)
					if af:GetFocusedTextBox() and h.Mode ~= "Always" then
						return false
					end
					if h.Mode == "Always" then
						return true
					elseif h.Mode == "Hold" then
						if h.Value == "None" then
							return false
						end
						local n = h.Value
						if n == "MouseLeft" or n == "MouseRight" then
							return n == "MouseLeft" and af:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
								or n == "MouseRight" and af:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
						else
							return af:IsKeyDown(Enum.KeyCode[h.Value])
						end
					else
						return h.Toggled
					end
				end
				function h.SetValue(m, n, o)
					n = n or h.Key
					o = o or h.Mode
					k.Text = n
					h.Value = n
					h.Mode = o
				end
				function h.OnClick(m, n)
					h.Clicked = n
				end
				function h.OnChanged(m, n)
					h.Changed = n
					n(h.Value)
				end
				function h.DoClick(m)
					g:SafeCallback(h.Callback, h.Toggled)
					g:SafeCallback(h.Clicked, h.Toggled)
				end
				function h.Destroy(m)
					j:Destroy()
					g.Options[e] = nil
				end
				ah.AddSignal(l.InputBegan, function(m)
					if
						m.UserInputType == Enum.UserInputType.MouseButton1
						or m.UserInputType == Enum.UserInputType.Touch
					then
						i = true
						k.Text = "..."
						wait(0.2)
						local n
						n = af.InputBegan:Connect(function(o)
							local p
							if o.UserInputType == Enum.UserInputType.Keyboard then
								p = o.KeyCode.Name
							elseif o.UserInputType == Enum.UserInputType.MouseButton1 then
								p = "MouseLeft"
							elseif o.UserInputType == Enum.UserInputType.MouseButton2 then
								p = "MouseRight"
							end
							local s
							s = af.InputEnded:Connect(function(t)
								if
									t.KeyCode.Name == p
									or p == "MouseLeft" and t.UserInputType == Enum.UserInputType.MouseButton1
									or p == "MouseRight" and t.UserInputType == Enum.UserInputType.MouseButton2
								then
									i = false
									k.Text = p
									h.Value = p
									g:SafeCallback(h.ChangedCallback, t.KeyCode or t.UserInputType)
									g:SafeCallback(h.Changed, t.KeyCode or t.UserInputType)
									n:Disconnect()
									s:Disconnect()
								end
							end)
						end)
					end
				end)
				ah.AddSignal(af.InputBegan, function(m)
					if not i and not af:GetFocusedTextBox() then
						if h.Mode == "Toggle" then
							local n = h.Value
							if n == "MouseLeft" or n == "MouseRight" then
								if
									n == "MouseLeft" and m.UserInputType == Enum.UserInputType.MouseButton1
									or n == "MouseRight" and m.UserInputType == Enum.UserInputType.MouseButton2
								then
									h.Toggled = not h.Toggled
									h:DoClick()
								end
							elseif m.UserInputType == Enum.UserInputType.Keyboard then
								if m.KeyCode.Name == n then
									h.Toggled = not h.Toggled
									h:DoClick()
								end
							end
						end
					end
				end)
				g.Options[e] = h
				return h
			end
			return c
		end,
		[25] = function()
			local aa, ab, ac, ad, ae = b(25)
			local af = ab.Parent.Parent
			local ag, ah, ai, aj = af.Components, ac(af.Packages.Flipper), ac(af.Creator), {}
			aj.__index = aj
			aj.__type = "Paragraph"
			function aj.New(c, d)
				assert(d.Title, "Paragraph - Missing Title")
				d.Content = d.Content or ""
				local e = ac(ag.Element)(d.Title, d.Content, aj.Container, false)
				e.Frame.BackgroundTransparency = 0.92
				e.Border.Transparency = 0.6
				return e
			end
			return aj
		end,
		[26] = function()
			local aa, ab, ac, ad, ae = b(26)
			local af, ag = game:GetService("UserInputService"), ab.Parent.Parent
			local ah = ac(ag.Creator)
			local ai, aj, c = ah.New, ag.Components, {}
			c.__index = c
			c.__type = "Slider"
			function c.New(d, e, f)
				local g = d.Library
				assert(f.Title, "Slider - Missing Title.")
				assert(f.Default, "Slider - Missing default value.")
				assert(f.Min, "Slider - Missing minimum value.")
				assert(f.Max, "Slider - Missing maximum value.")
				assert(f.Rounding, "Slider - Missing rounding value.")
				local h, i, j =
					{
						Value = nil,
						Min = f.Min,
						Max = f.Max,
						Rounding = f.Rounding,
						Callback = f.Callback or function(h) end,
						Type = "Slider",
					},
					false,
					ac(aj.Element)(f.Title, f.Description, d.Container, false)
				j.DescLabel.Size = UDim2.new(1, -170, 0, 14)
				h.SetTitle = j.SetTitle
				h.SetDesc = j.SetDesc
				local k = ai(
					"ImageLabel",
					{
						AnchorPoint = Vector2.new(0, 0.5),
						Position = UDim2.new(0, -7, 0.5, 0),
						Size = UDim2.fromOffset(14, 14),
						Image = "http://www.roblox.com/asset/?id=12266946128",
						ThemeTag = { ImageColor3 = "Accent" },
					}
				)
				local l, m, n =
					ai(
						"Frame",
						{ BackgroundTransparency = 1, Position = UDim2.fromOffset(7, 0), Size = UDim2.new(1, -14, 1, 0) },
						{ k }
					),
					ai(
						"Frame",
						{ Size = UDim2.new(0, 0, 1, 0), ThemeTag = { BackgroundColor3 = "Accent" } },
						{ ai("UICorner", { CornerRadius = UDim.new(1, 0) }) }
					),
					ai(
						"TextLabel",
						{
							FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
							Text = "Value",
							TextSize = 12,
							TextWrapped = true,
							TextXAlignment = Enum.TextXAlignment.Right,
							BackgroundColor3 = Color3.fromRGB(255, 255, 255),
							BackgroundTransparency = 1,
							Size = UDim2.new(0, 100, 0, 14),
							Position = UDim2.new(0, -4, 0.5, 0),
							AnchorPoint = Vector2.new(1, 0.5),
							ThemeTag = { TextColor3 = "SubText" },
						}
					)
				local o = ai(
					"Frame",
					{
						Size = UDim2.new(1, 0, 0, 4),
						AnchorPoint = Vector2.new(1, 0.5),
						Position = UDim2.new(1, -10, 0.5, 0),
						BackgroundTransparency = 0.4,
						Parent = j.Frame,
						ThemeTag = { BackgroundColor3 = "SliderRail" },
					},
					{
						ai("UICorner", { CornerRadius = UDim.new(1, 0) }),
						ai("UISizeConstraint", { MaxSize = Vector2.new(150, math.huge) }),
						n,
						m,
						l,
					}
				)
				ah.AddSignal(k.InputBegan, function(p)
					if
						p.UserInputType == Enum.UserInputType.MouseButton1
						or p.UserInputType == Enum.UserInputType.Touch
					then
						i = true
					end
				end)
				ah.AddSignal(k.InputEnded, function(p)
					if
						p.UserInputType == Enum.UserInputType.MouseButton1
						or p.UserInputType == Enum.UserInputType.Touch
					then
						i = false
					end
				end)
				ah.AddSignal(af.InputChanged, function(p)
					if
						i
						and (
							p.UserInputType == Enum.UserInputType.MouseMovement
							or p.UserInputType == Enum.UserInputType.Touch
						)
					then
						local s = math.clamp((p.Position.X - l.AbsolutePosition.X) / l.AbsoluteSize.X, 0, 1)
						h:SetValue(h.Min + ((h.Max - h.Min) * s))
					end
				end)
				function h.OnChanged(p, s)
					h.Changed = s
					s(h.Value)
				end
				function h.SetValue(p, s)
					p.Value = g:Round(math.clamp(s, h.Min, h.Max), h.Rounding)
					k.Position = UDim2.new((p.Value - h.Min) / (h.Max - h.Min), -7, 0.5, 0)
					m.Size = UDim2.fromScale((p.Value - h.Min) / (h.Max - h.Min), 1)
					n.Text = tostring(p.Value)
					g:SafeCallback(h.Callback, p.Value)
					g:SafeCallback(h.Changed, p.Value)
				end
				function h.Destroy(p)
					j:Destroy()
					g.Options[e] = nil
				end
				h:SetValue(f.Default)
				g.Options[e] = h
				return h
			end
			return c
		end,
		[27] = function()
			local aa, ab, ac, ad, ae = b(27)
			local af, ag = game:GetService("TweenService"), ab.Parent.Parent
			local ah = ac(ag.Creator)
			local ai, aj, c = ah.New, ag.Components, {}
			c.__index = c
			c.__type = "Toggle"
			function c.New(d, e, f)
				local g = d.Library
				assert(f.Title, "Toggle - Missing Title")
				local h, i =
					{ Value = f.Default or false, Callback = f.Callback or function(h) end, Type = "Toggle" },
					ac(aj.Element)(f.Title, f.Description, d.Container, true)
				i.DescLabel.Size = UDim2.new(1, -54, 0, 14)
				h.SetTitle = i.SetTitle
				h.SetDesc = i.SetDesc
				local j, k =
					ai(
						"ImageLabel",
						{
							AnchorPoint = Vector2.new(0, 0.5),
							Size = UDim2.fromOffset(14, 14),
							Position = UDim2.new(0, 2, 0.5, 0),
							Image = "http://www.roblox.com/asset/?id=12266946128",
							ImageTransparency = 0.5,
							ThemeTag = { ImageColor3 = "ToggleSlider" },
						}
					),
					ai("UIStroke", { Transparency = 0.5, ThemeTag = { Color = "ToggleSlider" } })
				local l = ai(
					"Frame",
					{
						Size = UDim2.fromOffset(36, 18),
						AnchorPoint = Vector2.new(1, 0.5),
						Position = UDim2.new(1, -10, 0.5, 0),
						Parent = i.Frame,
						BackgroundTransparency = 1,
						ThemeTag = { BackgroundColor3 = "Accent" },
					},
					{ ai("UICorner", { CornerRadius = UDim.new(0, 9) }), k, j }
				)
				function h.OnChanged(m, n)
					h.Changed = n
					n(h.Value)
				end
				function h.SetValue(m, n)
					n = not not n
					h.Value = n
					ah.OverrideTag(k, { Color = h.Value and "Accent" or "ToggleSlider" })
					ah.OverrideTag(j, { ImageColor3 = h.Value and "ToggleToggled" or "ToggleSlider" })
					af:Create(
						j,
						TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
						{ Position = UDim2.new(0, h.Value and 19 or 2, 0.5, 0) }
					):Play()
					af:Create(
						l,
						TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
						{ BackgroundTransparency = h.Value and 0 or 1 }
					):Play()
					j.ImageTransparency = h.Value and 0 or 0.5
					g:SafeCallback(h.Callback, h.Value)
					g:SafeCallback(h.Changed, h.Value)
				end
				function h.Destroy(m)
					i:Destroy()
					g.Options[e] = nil
				end
				ah.AddSignal(i.Frame.MouseButton1Click, function()
					h:SetValue(not h.Value)
				end)
				h:SetValue(h.Value)
				g.Options[e] = h
				return h
			end
			return c
		end,
		[28] = function()
			local aa, ab, ac, ad, ae = b(28)
			return {
				assets = {
					["lucide-accessibility"] = "rbxassetid://10709751939",
					["lucide-activity"] = "rbxassetid://10709752035",
					["lucide-air-vent"] = "rbxassetid://10709752131",
					["lucide-airplay"] = "rbxassetid://10709752254",
					["lucide-alarm-check"] = "rbxassetid://10709752405",
					["lucide-alarm-clock"] = "rbxassetid://10709752630",
					["lucide-alarm-clock-off"] = "rbxassetid://10709752508",
					["lucide-alarm-minus"] = "rbxassetid://10709752732",
					["lucide-alarm-plus"] = "rbxassetid://10709752825",
					["lucide-album"] = "rbxassetid://10709752906",
					["lucide-alert-circle"] = "rbxassetid://10709752996",
					["lucide-alert-octagon"] = "rbxassetid://10709753064",
					["lucide-alert-triangle"] = "rbxassetid://10709753149",
					["lucide-align-center"] = "rbxassetid://10709753570",
					["lucide-align-center-horizontal"] = "rbxassetid://10709753272",
					["lucide-align-center-vertical"] = "rbxassetid://10709753421",
					["lucide-align-end-horizontal"] = "rbxassetid://10709753692",
					["lucide-align-end-vertical"] = "rbxassetid://10709753808",
					["lucide-align-horizontal-distribute-center"] = "rbxassetid://10747779791",
					["lucide-align-horizontal-distribute-end"] = "rbxassetid://10747784534",
					["lucide-align-horizontal-distribute-start"] = "rbxassetid://10709754118",
					["lucide-align-horizontal-justify-center"] = "rbxassetid://10709754204",
					["lucide-align-horizontal-justify-end"] = "rbxassetid://10709754317",
					["lucide-align-horizontal-justify-start"] = "rbxassetid://10709754436",
					["lucide-align-horizontal-space-around"] = "rbxassetid://10709754590",
					["lucide-align-horizontal-space-between"] = "rbxassetid://10709754749",
					["lucide-align-justify"] = "rbxassetid://10709759610",
					["lucide-align-left"] = "rbxassetid://10709759764",
					["lucide-align-right"] = "rbxassetid://10709759895",
					["lucide-align-start-horizontal"] = "rbxassetid://10709760051",
					["lucide-align-start-vertical"] = "rbxassetid://10709760244",
					["lucide-align-vertical-distribute-center"] = "rbxassetid://10709760351",
					["lucide-align-vertical-distribute-end"] = "rbxassetid://10709760434",
					["lucide-align-vertical-distribute-start"] = "rbxassetid://10709760612",
					["lucide-align-vertical-justify-center"] = "rbxassetid://10709760814",
					["lucide-align-vertical-justify-end"] = "rbxassetid://10709761003",
					["lucide-align-vertical-justify-start"] = "rbxassetid://10709761176",
					["lucide-align-vertical-space-around"] = "rbxassetid://10709761324",
					["lucide-align-vertical-space-between"] = "rbxassetid://10709761434",
					["lucide-anchor"] = "rbxassetid://10709761530",
					["lucide-angry"] = "rbxassetid://10709761629",
					["lucide-annoyed"] = "rbxassetid://10709761722",
					["lucide-aperture"] = "rbxassetid://10709761813",
					["lucide-apple"] = "rbxassetid://10709761889",
					["lucide-archive"] = "rbxassetid://10709762233",
					["lucide-archive-restore"] = "rbxassetid://10709762058",
					["lucide-armchair"] = "rbxassetid://10709762327",
					["lucide-arrow-big-down"] = "rbxassetid://10747796644",
					["lucide-arrow-big-left"] = "rbxassetid://10709762574",
					["lucide-arrow-big-right"] = "rbxassetid://10709762727",
					["lucide-arrow-big-up"] = "rbxassetid://10709762879",
					["lucide-arrow-down"] = "rbxassetid://10709767827",
					["lucide-arrow-down-circle"] = "rbxassetid://10709763034",
					["lucide-arrow-down-left"] = "rbxassetid://10709767656",
					["lucide-arrow-down-right"] = "rbxassetid://10709767750",
					["lucide-arrow-left"] = "rbxassetid://10709768114",
					["lucide-arrow-left-circle"] = "rbxassetid://10709767936",
					["lucide-arrow-left-right"] = "rbxassetid://10709768019",
					["lucide-arrow-right"] = "rbxassetid://10709768347",
					["lucide-arrow-right-circle"] = "rbxassetid://10709768226",
					["lucide-arrow-up"] = "rbxassetid://10709768939",
					["lucide-arrow-up-circle"] = "rbxassetid://10709768432",
					["lucide-arrow-up-down"] = "rbxassetid://10709768538",
					["lucide-arrow-up-left"] = "rbxassetid://10709768661",
					["lucide-arrow-up-right"] = "rbxassetid://10709768787",
					["lucide-asterisk"] = "rbxassetid://10709769095",
					["lucide-at-sign"] = "rbxassetid://10709769286",
					["lucide-award"] = "rbxassetid://10709769406",
					["lucide-axe"] = "rbxassetid://10709769508",
					["lucide-axis-3d"] = "rbxassetid://10709769598",
					["lucide-baby"] = "rbxassetid://10709769732",
					["lucide-backpack"] = "rbxassetid://10709769841",
					["lucide-baggage-claim"] = "rbxassetid://10709769935",
					["lucide-banana"] = "rbxassetid://10709770005",
					["lucide-banknote"] = "rbxassetid://10709770178",
					["lucide-bar-chart"] = "rbxassetid://10709773755",
					["lucide-bar-chart-2"] = "rbxassetid://10709770317",
					["lucide-bar-chart-3"] = "rbxassetid://10709770431",
					["lucide-bar-chart-4"] = "rbxassetid://10709770560",
					["lucide-bar-chart-horizontal"] = "rbxassetid://10709773669",
					["lucide-barcode"] = "rbxassetid://10747360675",
					["lucide-baseline"] = "rbxassetid://10709773863",
					["lucide-bath"] = "rbxassetid://10709773963",
					["lucide-battery"] = "rbxassetid://10709774640",
					["lucide-battery-charging"] = "rbxassetid://10709774068",
					["lucide-battery-full"] = "rbxassetid://10709774206",
					["lucide-battery-low"] = "rbxassetid://10709774370",
					["lucide-battery-medium"] = "rbxassetid://10709774513",
					["lucide-beaker"] = "rbxassetid://10709774756",
					["lucide-bed"] = "rbxassetid://10709775036",
					["lucide-bed-double"] = "rbxassetid://10709774864",
					["lucide-bed-single"] = "rbxassetid://10709774968",
					["lucide-beer"] = "rbxassetid://10709775167",
					["lucide-bell"] = "rbxassetid://10709775704",
					["lucide-bell-minus"] = "rbxassetid://10709775241",
					["lucide-bell-off"] = "rbxassetid://10709775320",
					["lucide-bell-plus"] = "rbxassetid://10709775448",
					["lucide-bell-ring"] = "rbxassetid://10709775560",
					["lucide-bike"] = "rbxassetid://10709775894",
					["lucide-binary"] = "rbxassetid://10709776050",
					["lucide-bitcoin"] = "rbxassetid://10709776126",
					["lucide-bluetooth"] = "rbxassetid://10709776655",
					["lucide-bluetooth-connected"] = "rbxassetid://10709776240",
					["lucide-bluetooth-off"] = "rbxassetid://10709776344",
					["lucide-bluetooth-searching"] = "rbxassetid://10709776501",
					["lucide-bold"] = "rbxassetid://10747813908",
					["lucide-bomb"] = "rbxassetid://10709781460",
					["lucide-bone"] = "rbxassetid://10709781605",
					["lucide-book"] = "rbxassetid://10709781824",
					["lucide-book-open"] = "rbxassetid://10709781717",
					["lucide-bookmark"] = "rbxassetid://10709782154",
					["lucide-bookmark-minus"] = "rbxassetid://10709781919",
					["lucide-bookmark-plus"] = "rbxassetid://10709782044",
					["lucide-bot"] = "rbxassetid://10709782230",
					["lucide-box"] = "rbxassetid://10709782497",
					["lucide-box-select"] = "rbxassetid://10709782342",
					["lucide-boxes"] = "rbxassetid://10709782582",
					["lucide-briefcase"] = "rbxassetid://10709782662",
					["lucide-brush"] = "rbxassetid://10709782758",
					["lucide-bug"] = "rbxassetid://10709782845",
					["lucide-building"] = "rbxassetid://10709783051",
					["lucide-building-2"] = "rbxassetid://10709782939",
					["lucide-bus"] = "rbxassetid://10709783137",
					["lucide-cake"] = "rbxassetid://10709783217",
					["lucide-calculator"] = "rbxassetid://10709783311",
					["lucide-calendar"] = "rbxassetid://10709789505",
					["lucide-calendar-check"] = "rbxassetid://10709783474",
					["lucide-calendar-check-2"] = "rbxassetid://10709783392",
					["lucide-calendar-clock"] = "rbxassetid://10709783577",
					["lucide-calendar-days"] = "rbxassetid://10709783673",
					["lucide-calendar-heart"] = "rbxassetid://10709783835",
					["lucide-calendar-minus"] = "rbxassetid://10709783959",
					["lucide-calendar-off"] = "rbxassetid://10709788784",
					["lucide-calendar-plus"] = "rbxassetid://10709788937",
					["lucide-calendar-range"] = "rbxassetid://10709789053",
					["lucide-calendar-search"] = "rbxassetid://10709789200",
					["lucide-calendar-x"] = "rbxassetid://10709789407",
					["lucide-calendar-x-2"] = "rbxassetid://10709789329",
					["lucide-camera"] = "rbxassetid://10709789686",
					["lucide-camera-off"] = "rbxassetid://10747822677",
					["lucide-car"] = "rbxassetid://10709789810",
					["lucide-carrot"] = "rbxassetid://10709789960",
					["lucide-cast"] = "rbxassetid://10709790097",
					["lucide-charge"] = "rbxassetid://10709790202",
					["lucide-check"] = "rbxassetid://10709790644",
					["lucide-check-circle"] = "rbxassetid://10709790387",
					["lucide-check-circle-2"] = "rbxassetid://10709790298",
					["lucide-check-square"] = "rbxassetid://10709790537",
					["lucide-chef-hat"] = "rbxassetid://10709790757",
					["lucide-cherry"] = "rbxassetid://10709790875",
					["lucide-chevron-down"] = "rbxassetid://10709790948",
					["lucide-chevron-first"] = "rbxassetid://10709791015",
					["lucide-chevron-last"] = "rbxassetid://10709791130",
					["lucide-chevron-left"] = "rbxassetid://10709791281",
					["lucide-chevron-right"] = "rbxassetid://10709791437",
					["lucide-chevron-up"] = "rbxassetid://10709791523",
					["lucide-chevrons-down"] = "rbxassetid://10709796864",
					["lucide-chevrons-down-up"] = "rbxassetid://10709791632",
					["lucide-chevrons-left"] = "rbxassetid://10709797151",
					["lucide-chevrons-left-right"] = "rbxassetid://10709797006",
					["lucide-chevrons-right"] = "rbxassetid://10709797382",
					["lucide-chevrons-right-left"] = "rbxassetid://10709797274",
					["lucide-chevrons-up"] = "rbxassetid://10709797622",
					["lucide-chevrons-up-down"] = "rbxassetid://10709797508",
					["lucide-chrome"] = "rbxassetid://10709797725",
					["lucide-circle"] = "rbxassetid://10709798174",
					["lucide-circle-dot"] = "rbxassetid://10709797837",
					["lucide-circle-ellipsis"] = "rbxassetid://10709797985",
					["lucide-circle-slashed"] = "rbxassetid://10709798100",
					["lucide-citrus"] = "rbxassetid://10709798276",
					["lucide-clapperboard"] = "rbxassetid://10709798350",
					["lucide-clipboard"] = "rbxassetid://10709799288",
					["lucide-clipboard-check"] = "rbxassetid://10709798443",
					["lucide-clipboard-copy"] = "rbxassetid://10709798574",
					["lucide-clipboard-edit"] = "rbxassetid://10709798682",
					["lucide-clipboard-list"] = "rbxassetid://10709798792",
					["lucide-clipboard-signature"] = "rbxassetid://10709798890",
					["lucide-clipboard-type"] = "rbxassetid://10709798999",
					["lucide-clipboard-x"] = "rbxassetid://10709799124",
					["lucide-clock"] = "rbxassetid://10709805144",
					["lucide-clock-1"] = "rbxassetid://10709799535",
					["lucide-clock-10"] = "rbxassetid://10709799718",
					["lucide-clock-11"] = "rbxassetid://10709799818",
					["lucide-clock-12"] = "rbxassetid://10709799962",
					["lucide-clock-2"] = "rbxassetid://10709803876",
					["lucide-clock-3"] = "rbxassetid://10709803989",
					["lucide-clock-4"] = "rbxassetid://10709804164",
					["lucide-clock-5"] = "rbxassetid://10709804291",
					["lucide-clock-6"] = "rbxassetid://10709804435",
					["lucide-clock-7"] = "rbxassetid://10709804599",
					["lucide-clock-8"] = "rbxassetid://10709804784",
					["lucide-clock-9"] = "rbxassetid://10709804996",
					["lucide-cloud"] = "rbxassetid://10709806740",
					["lucide-cloud-cog"] = "rbxassetid://10709805262",
					["lucide-cloud-drizzle"] = "rbxassetid://10709805371",
					["lucide-cloud-fog"] = "rbxassetid://10709805477",
					["lucide-cloud-hail"] = "rbxassetid://10709805596",
					["lucide-cloud-lightning"] = "rbxassetid://10709805727",
					["lucide-cloud-moon"] = "rbxassetid://10709805942",
					["lucide-cloud-moon-rain"] = "rbxassetid://10709805838",
					["lucide-cloud-off"] = "rbxassetid://10709806060",
					["lucide-cloud-rain"] = "rbxassetid://10709806277",
					["lucide-cloud-rain-wind"] = "rbxassetid://10709806166",
					["lucide-cloud-snow"] = "rbxassetid://10709806374",
					["lucide-cloud-sun"] = "rbxassetid://10709806631",
					["lucide-cloud-sun-rain"] = "rbxassetid://10709806475",
					["lucide-cloudy"] = "rbxassetid://10709806859",
					["lucide-clover"] = "rbxassetid://10709806995",
					["lucide-code"] = "rbxassetid://10709810463",
					["lucide-code-2"] = "rbxassetid://10709807111",
					["lucide-codepen"] = "rbxassetid://10709810534",
					["lucide-codesandbox"] = "rbxassetid://10709810676",
					["lucide-coffee"] = "rbxassetid://10709810814",
					["lucide-cog"] = "rbxassetid://10709810948",
					["lucide-coins"] = "rbxassetid://10709811110",
					["lucide-columns"] = "rbxassetid://10709811261",
					["lucide-command"] = "rbxassetid://10709811365",
					["lucide-compass"] = "rbxassetid://10709811445",
					["lucide-component"] = "rbxassetid://10709811595",
					["lucide-concierge-bell"] = "rbxassetid://10709811706",
					["lucide-connection"] = "rbxassetid://10747361219",
					["lucide-contact"] = "rbxassetid://10709811834",
					["lucide-contrast"] = "rbxassetid://10709811939",
					["lucide-cookie"] = "rbxassetid://10709812067",
					["lucide-copy"] = "rbxassetid://10709812159",
					["lucide-copyleft"] = "rbxassetid://10709812251",
					["lucide-copyright"] = "rbxassetid://10709812311",
					["lucide-corner-down-left"] = "rbxassetid://10709812396",
					["lucide-corner-down-right"] = "rbxassetid://10709812485",
					["lucide-corner-left-down"] = "rbxassetid://10709812632",
					["lucide-corner-left-up"] = "rbxassetid://10709812784",
					["lucide-corner-right-down"] = "rbxassetid://10709812939",
					["lucide-corner-right-up"] = "rbxassetid://10709813094",
					["lucide-corner-up-left"] = "rbxassetid://10709813185",
					["lucide-corner-up-right"] = "rbxassetid://10709813281",
					["lucide-cpu"] = "rbxassetid://10709813383",
					["lucide-croissant"] = "rbxassetid://10709818125",
					["lucide-crop"] = "rbxassetid://10709818245",
					["lucide-cross"] = "rbxassetid://10709818399",
					["lucide-crosshair"] = "rbxassetid://10709818534",
					["lucide-crown"] = "rbxassetid://10709818626",
					["lucide-cup-soda"] = "rbxassetid://10709818763",
					["lucide-curly-braces"] = "rbxassetid://10709818847",
					["lucide-currency"] = "rbxassetid://10709818931",
					["lucide-database"] = "rbxassetid://10709818996",
					["lucide-delete"] = "rbxassetid://10709819059",
					["lucide-diamond"] = "rbxassetid://10709819149",
					["lucide-dice-1"] = "rbxassetid://10709819266",
					["lucide-dice-2"] = "rbxassetid://10709819361",
					["lucide-dice-3"] = "rbxassetid://10709819508",
					["lucide-dice-4"] = "rbxassetid://10709819670",
					["lucide-dice-5"] = "rbxassetid://10709819801",
					["lucide-dice-6"] = "rbxassetid://10709819896",
					["lucide-dices"] = "rbxassetid://10723343321",
					["lucide-diff"] = "rbxassetid://10723343416",
					["lucide-disc"] = "rbxassetid://10723343537",
					["lucide-divide"] = "rbxassetid://10723343805",
					["lucide-divide-circle"] = "rbxassetid://10723343636",
					["lucide-divide-square"] = "rbxassetid://10723343737",
					["lucide-dollar-sign"] = "rbxassetid://10723343958",
					["lucide-download"] = "rbxassetid://10723344270",
					["lucide-download-cloud"] = "rbxassetid://10723344088",
					["lucide-droplet"] = "rbxassetid://10723344432",
					["lucide-droplets"] = "rbxassetid://10734883356",
					["lucide-drumstick"] = "rbxassetid://10723344737",
					["lucide-edit"] = "rbxassetid://10734883598",
					["lucide-edit-2"] = "rbxassetid://10723344885",
					["lucide-edit-3"] = "rbxassetid://10723345088",
					["lucide-egg"] = "rbxassetid://10723345518",
					["lucide-egg-fried"] = "rbxassetid://10723345347",
					["lucide-electricity"] = "rbxassetid://10723345749",
					["lucide-electricity-off"] = "rbxassetid://10723345643",
					["lucide-equal"] = "rbxassetid://10723345990",
					["lucide-equal-not"] = "rbxassetid://10723345866",
					["lucide-eraser"] = "rbxassetid://10723346158",
					["lucide-euro"] = "rbxassetid://10723346372",
					["lucide-expand"] = "rbxassetid://10723346553",
					["lucide-external-link"] = "rbxassetid://10723346684",
					["lucide-eye"] = "rbxassetid://10723346959",
					["lucide-eye-off"] = "rbxassetid://10723346871",
					["lucide-factory"] = "rbxassetid://10723347051",
					["lucide-fan"] = "rbxassetid://10723354359",
					["lucide-fast-forward"] = "rbxassetid://10723354521",
					["lucide-feather"] = "rbxassetid://10723354671",
					["lucide-figma"] = "rbxassetid://10723354801",
					["lucide-file"] = "rbxassetid://10723374641",
					["lucide-file-archive"] = "rbxassetid://10723354921",
					["lucide-file-audio"] = "rbxassetid://10723355148",
					["lucide-file-audio-2"] = "rbxassetid://10723355026",
					["lucide-file-axis-3d"] = "rbxassetid://10723355272",
					["lucide-file-badge"] = "rbxassetid://10723355622",
					["lucide-file-badge-2"] = "rbxassetid://10723355451",
					["lucide-file-bar-chart"] = "rbxassetid://10723355887",
					["lucide-file-bar-chart-2"] = "rbxassetid://10723355746",
					["lucide-file-box"] = "rbxassetid://10723355989",
					["lucide-file-check"] = "rbxassetid://10723356210",
					["lucide-file-check-2"] = "rbxassetid://10723356100",
					["lucide-file-clock"] = "rbxassetid://10723356329",
					["lucide-file-code"] = "rbxassetid://10723356507",
					["lucide-file-cog"] = "rbxassetid://10723356830",
					["lucide-file-cog-2"] = "rbxassetid://10723356676",
					["lucide-file-diff"] = "rbxassetid://10723357039",
					["lucide-file-digit"] = "rbxassetid://10723357151",
					["lucide-file-down"] = "rbxassetid://10723357322",
					["lucide-file-edit"] = "rbxassetid://10723357495",
					["lucide-file-heart"] = "rbxassetid://10723357637",
					["lucide-file-image"] = "rbxassetid://10723357790",
					["lucide-file-input"] = "rbxassetid://10723357933",
					["lucide-file-json"] = "rbxassetid://10723364435",
					["lucide-file-json-2"] = "rbxassetid://10723364361",
					["lucide-file-key"] = "rbxassetid://10723364605",
					["lucide-file-key-2"] = "rbxassetid://10723364515",
					["lucide-file-line-chart"] = "rbxassetid://10723364725",
					["lucide-file-lock"] = "rbxassetid://10723364957",
					["lucide-file-lock-2"] = "rbxassetid://10723364861",
					["lucide-file-minus"] = "rbxassetid://10723365254",
					["lucide-file-minus-2"] = "rbxassetid://10723365086",
					["lucide-file-output"] = "rbxassetid://10723365457",
					["lucide-file-pie-chart"] = "rbxassetid://10723365598",
					["lucide-file-plus"] = "rbxassetid://10723365877",
					["lucide-file-plus-2"] = "rbxassetid://10723365766",
					["lucide-file-question"] = "rbxassetid://10723365987",
					["lucide-file-scan"] = "rbxassetid://10723366167",
					["lucide-file-search"] = "rbxassetid://10723366550",
					["lucide-file-search-2"] = "rbxassetid://10723366340",
					["lucide-file-signature"] = "rbxassetid://10723366741",
					["lucide-file-spreadsheet"] = "rbxassetid://10723366962",
					["lucide-file-symlink"] = "rbxassetid://10723367098",
					["lucide-file-terminal"] = "rbxassetid://10723367244",
					["lucide-file-text"] = "rbxassetid://10723367380",
					["lucide-file-type"] = "rbxassetid://10723367606",
					["lucide-file-type-2"] = "rbxassetid://10723367509",
					["lucide-file-up"] = "rbxassetid://10723367734",
					["lucide-file-video"] = "rbxassetid://10723373884",
					["lucide-file-video-2"] = "rbxassetid://10723367834",
					["lucide-file-volume"] = "rbxassetid://10723374172",
					["lucide-file-volume-2"] = "rbxassetid://10723374030",
					["lucide-file-warning"] = "rbxassetid://10723374276",
					["lucide-file-x"] = "rbxassetid://10723374544",
					["lucide-file-x-2"] = "rbxassetid://10723374378",
					["lucide-files"] = "rbxassetid://10723374759",
					["lucide-film"] = "rbxassetid://10723374981",
					["lucide-filter"] = "rbxassetid://10723375128",
					["lucide-fingerprint"] = "rbxassetid://10723375250",
					["lucide-flag"] = "rbxassetid://10723375890",
					["lucide-flag-off"] = "rbxassetid://10723375443",
					["lucide-flag-triangle-left"] = "rbxassetid://10723375608",
					["lucide-flag-triangle-right"] = "rbxassetid://10723375727",
					["lucide-flame"] = "rbxassetid://10723376114",
					["lucide-flashlight"] = "rbxassetid://10723376471",
					["lucide-flashlight-off"] = "rbxassetid://10723376365",
					["lucide-flask-conical"] = "rbxassetid://10734883986",
					["lucide-flask-round"] = "rbxassetid://10723376614",
					["lucide-flip-horizontal"] = "rbxassetid://10723376884",
					["lucide-flip-horizontal-2"] = "rbxassetid://10723376745",
					["lucide-flip-vertical"] = "rbxassetid://10723377138",
					["lucide-flip-vertical-2"] = "rbxassetid://10723377026",
					["lucide-flower"] = "rbxassetid://10747830374",
					["lucide-flower-2"] = "rbxassetid://10723377305",
					["lucide-focus"] = "rbxassetid://10723377537",
					["lucide-folder"] = "rbxassetid://10723387563",
					["lucide-folder-archive"] = "rbxassetid://10723384478",
					["lucide-folder-check"] = "rbxassetid://10723384605",
					["lucide-folder-clock"] = "rbxassetid://10723384731",
					["lucide-folder-closed"] = "rbxassetid://10723384893",
					["lucide-folder-cog"] = "rbxassetid://10723385213",
					["lucide-folder-cog-2"] = "rbxassetid://10723385036",
					["lucide-folder-down"] = "rbxassetid://10723385338",
					["lucide-folder-edit"] = "rbxassetid://10723385445",
					["lucide-folder-heart"] = "rbxassetid://10723385545",
					["lucide-folder-input"] = "rbxassetid://10723385721",
					["lucide-folder-key"] = "rbxassetid://10723385848",
					["lucide-folder-lock"] = "rbxassetid://10723386005",
					["lucide-folder-minus"] = "rbxassetid://10723386127",
					["lucide-folder-open"] = "rbxassetid://10723386277",
					["lucide-folder-output"] = "rbxassetid://10723386386",
					["lucide-folder-plus"] = "rbxassetid://10723386531",
					["lucide-folder-search"] = "rbxassetid://10723386787",
					["lucide-folder-search-2"] = "rbxassetid://10723386674",
					["lucide-folder-symlink"] = "rbxassetid://10723386930",
					["lucide-folder-tree"] = "rbxassetid://10723387085",
					["lucide-folder-up"] = "rbxassetid://10723387265",
					["lucide-folder-x"] = "rbxassetid://10723387448",
					["lucide-folders"] = "rbxassetid://10723387721",
					["lucide-form-input"] = "rbxassetid://10723387841",
					["lucide-forward"] = "rbxassetid://10723388016",
					["lucide-frame"] = "rbxassetid://10723394389",
					["lucide-framer"] = "rbxassetid://10723394565",
					["lucide-frown"] = "rbxassetid://10723394681",
					["lucide-fuel"] = "rbxassetid://10723394846",
					["lucide-function-square"] = "rbxassetid://10723395041",
					["lucide-gamepad"] = "rbxassetid://10723395457",
					["lucide-gamepad-2"] = "rbxassetid://10723395215",
					["lucide-gauge"] = "rbxassetid://10723395708",
					["lucide-gavel"] = "rbxassetid://10723395896",
					["lucide-gem"] = "rbxassetid://10723396000",
					["lucide-ghost"] = "rbxassetid://10723396107",
					["lucide-gift"] = "rbxassetid://10723396402",
					["lucide-gift-card"] = "rbxassetid://10723396225",
					["lucide-git-branch"] = "rbxassetid://10723396676",
					["lucide-git-branch-plus"] = "rbxassetid://10723396542",
					["lucide-git-commit"] = "rbxassetid://10723396812",
					["lucide-git-compare"] = "rbxassetid://10723396954",
					["lucide-git-fork"] = "rbxassetid://10723397049",
					["lucide-git-merge"] = "rbxassetid://10723397165",
					["lucide-git-pull-request"] = "rbxassetid://10723397431",
					["lucide-git-pull-request-closed"] = "rbxassetid://10723397268",
					["lucide-git-pull-request-draft"] = "rbxassetid://10734884302",
					["lucide-glass"] = "rbxassetid://10723397788",
					["lucide-glass-2"] = "rbxassetid://10723397529",
					["lucide-glass-water"] = "rbxassetid://10723397678",
					["lucide-glasses"] = "rbxassetid://10723397895",
					["lucide-globe"] = "rbxassetid://10723404337",
					["lucide-globe-2"] = "rbxassetid://10723398002",
					["lucide-grab"] = "rbxassetid://10723404472",
					["lucide-graduation-cap"] = "rbxassetid://10723404691",
					["lucide-grape"] = "rbxassetid://10723404822",
					["lucide-grid"] = "rbxassetid://10723404936",
					["lucide-grip-horizontal"] = "rbxassetid://10723405089",
					["lucide-grip-vertical"] = "rbxassetid://10723405236",
					["lucide-hammer"] = "rbxassetid://10723405360",
					["lucide-hand"] = "rbxassetid://10723405649",
					["lucide-hand-metal"] = "rbxassetid://10723405508",
					["lucide-hard-drive"] = "rbxassetid://10723405749",
					["lucide-hard-hat"] = "rbxassetid://10723405859",
					["lucide-hash"] = "rbxassetid://10723405975",
					["lucide-haze"] = "rbxassetid://10723406078",
					["lucide-headphones"] = "rbxassetid://10723406165",
					["lucide-heart"] = "rbxassetid://10723406885",
					["lucide-heart-crack"] = "rbxassetid://10723406299",
					["lucide-heart-handshake"] = "rbxassetid://10723406480",
					["lucide-heart-off"] = "rbxassetid://10723406662",
					["lucide-heart-pulse"] = "rbxassetid://10723406795",
					["lucide-help-circle"] = "rbxassetid://10723406988",
					["lucide-hexagon"] = "rbxassetid://10723407092",
					["lucide-highlighter"] = "rbxassetid://10723407192",
					["lucide-history"] = "rbxassetid://10723407335",
					["lucide-home"] = "rbxassetid://10723407389",
					["lucide-hourglass"] = "rbxassetid://10723407498",
					["lucide-ice-cream"] = "rbxassetid://10723414308",
					["lucide-image"] = "rbxassetid://10723415040",
					["lucide-image-minus"] = "rbxassetid://10723414487",
					["lucide-image-off"] = "rbxassetid://10723414677",
					["lucide-image-plus"] = "rbxassetid://10723414827",
					["lucide-import"] = "rbxassetid://10723415205",
					["lucide-inbox"] = "rbxassetid://10723415335",
					["lucide-indent"] = "rbxassetid://10723415494",
					["lucide-indian-rupee"] = "rbxassetid://10723415642",
					["lucide-infinity"] = "rbxassetid://10723415766",
					["lucide-info"] = "rbxassetid://10723415903",
					["lucide-inspect"] = "rbxassetid://10723416057",
					["lucide-italic"] = "rbxassetid://10723416195",
					["lucide-japanese-yen"] = "rbxassetid://10723416363",
					["lucide-joystick"] = "rbxassetid://10723416527",
					["lucide-key"] = "rbxassetid://10723416652",
					["lucide-keyboard"] = "rbxassetid://10723416765",
					["lucide-lamp"] = "rbxassetid://10723417513",
					["lucide-lamp-ceiling"] = "rbxassetid://10723416922",
					["lucide-lamp-desk"] = "rbxassetid://10723417016",
					["lucide-lamp-floor"] = "rbxassetid://10723417131",
					["lucide-lamp-wall-down"] = "rbxassetid://10723417240",
					["lucide-lamp-wall-up"] = "rbxassetid://10723417356",
					["lucide-landmark"] = "rbxassetid://10723417608",
					["lucide-languages"] = "rbxassetid://10723417703",
					["lucide-laptop"] = "rbxassetid://10723423881",
					["lucide-laptop-2"] = "rbxassetid://10723417797",
					["lucide-lasso"] = "rbxassetid://10723424235",
					["lucide-lasso-select"] = "rbxassetid://10723424058",
					["lucide-laugh"] = "rbxassetid://10723424372",
					["lucide-layers"] = "rbxassetid://10723424505",
					["lucide-layout"] = "rbxassetid://10723425376",
					["lucide-layout-dashboard"] = "rbxassetid://10723424646",
					["lucide-layout-grid"] = "rbxassetid://10723424838",
					["lucide-layout-list"] = "rbxassetid://10723424963",
					["lucide-layout-template"] = "rbxassetid://10723425187",
					["lucide-leaf"] = "rbxassetid://10723425539",
					["lucide-library"] = "rbxassetid://10723425615",
					["lucide-life-buoy"] = "rbxassetid://10723425685",
					["lucide-lightbulb"] = "rbxassetid://10723425852",
					["lucide-lightbulb-off"] = "rbxassetid://10723425762",
					["lucide-line-chart"] = "rbxassetid://10723426393",
					["lucide-link"] = "rbxassetid://10723426722",
					["lucide-link-2"] = "rbxassetid://10723426595",
					["lucide-link-2-off"] = "rbxassetid://10723426513",
					["lucide-list"] = "rbxassetid://10723433811",
					["lucide-list-checks"] = "rbxassetid://10734884548",
					["lucide-list-end"] = "rbxassetid://10723426886",
					["lucide-list-minus"] = "rbxassetid://10723426986",
					["lucide-list-music"] = "rbxassetid://10723427081",
					["lucide-list-ordered"] = "rbxassetid://10723427199",
					["lucide-list-plus"] = "rbxassetid://10723427334",
					["lucide-list-start"] = "rbxassetid://10723427494",
					["lucide-list-video"] = "rbxassetid://10723427619",
					["lucide-list-x"] = "rbxassetid://10723433655",
					["lucide-loader"] = "rbxassetid://10723434070",
					["lucide-loader-2"] = "rbxassetid://10723433935",
					["lucide-locate"] = "rbxassetid://10723434557",
					["lucide-locate-fixed"] = "rbxassetid://10723434236",
					["lucide-locate-off"] = "rbxassetid://10723434379",
					["lucide-lock"] = "rbxassetid://10723434711",
					["lucide-log-in"] = "rbxassetid://10723434830",
					["lucide-log-out"] = "rbxassetid://10723434906",
					["lucide-luggage"] = "rbxassetid://10723434993",
					["lucide-magnet"] = "rbxassetid://10723435069",
					["lucide-mail"] = "rbxassetid://10734885430",
					["lucide-mail-check"] = "rbxassetid://10723435182",
					["lucide-mail-minus"] = "rbxassetid://10723435261",
					["lucide-mail-open"] = "rbxassetid://10723435342",
					["lucide-mail-plus"] = "rbxassetid://10723435443",
					["lucide-mail-question"] = "rbxassetid://10723435515",
					["lucide-mail-search"] = "rbxassetid://10734884739",
					["lucide-mail-warning"] = "rbxassetid://10734885015",
					["lucide-mail-x"] = "rbxassetid://10734885247",
					["lucide-mails"] = "rbxassetid://10734885614",
					["lucide-map"] = "rbxassetid://10734886202",
					["lucide-map-pin"] = "rbxassetid://10734886004",
					["lucide-map-pin-off"] = "rbxassetid://10734885803",
					["lucide-maximize"] = "rbxassetid://10734886735",
					["lucide-maximize-2"] = "rbxassetid://10734886496",
					["lucide-medal"] = "rbxassetid://10734887072",
					["lucide-megaphone"] = "rbxassetid://10734887454",
					["lucide-megaphone-off"] = "rbxassetid://10734887311",
					["lucide-meh"] = "rbxassetid://10734887603",
					["lucide-menu"] = "rbxassetid://10734887784",
					["lucide-message-circle"] = "rbxassetid://10734888000",
					["lucide-message-square"] = "rbxassetid://10734888228",
					["lucide-mic"] = "rbxassetid://10734888864",
					["lucide-mic-2"] = "rbxassetid://10734888430",
					["lucide-mic-off"] = "rbxassetid://10734888646",
					["lucide-microscope"] = "rbxassetid://10734889106",
					["lucide-microwave"] = "rbxassetid://10734895076",
					["lucide-milestone"] = "rbxassetid://10734895310",
					["lucide-minimize"] = "rbxassetid://10734895698",
					["lucide-minimize-2"] = "rbxassetid://10734895530",
					["lucide-minus"] = "rbxassetid://10734896206",
					["lucide-minus-circle"] = "rbxassetid://10734895856",
					["lucide-minus-square"] = "rbxassetid://10734896029",
					["lucide-monitor"] = "rbxassetid://10734896881",
					["lucide-monitor-off"] = "rbxassetid://10734896360",
					["lucide-monitor-speaker"] = "rbxassetid://10734896512",
					["lucide-moon"] = "rbxassetid://10734897102",
					["lucide-more-horizontal"] = "rbxassetid://10734897250",
					["lucide-more-vertical"] = "rbxassetid://10734897387",
					["lucide-mountain"] = "rbxassetid://10734897956",
					["lucide-mountain-snow"] = "rbxassetid://10734897665",
					["lucide-mouse"] = "rbxassetid://10734898592",
					["lucide-mouse-pointer"] = "rbxassetid://10734898476",
					["lucide-mouse-pointer-2"] = "rbxassetid://10734898194",
					["lucide-mouse-pointer-click"] = "rbxassetid://10734898355",
					["lucide-move"] = "rbxassetid://10734900011",
					["lucide-move-3d"] = "rbxassetid://10734898756",
					["lucide-move-diagonal"] = "rbxassetid://10734899164",
					["lucide-move-diagonal-2"] = "rbxassetid://10734898934",
					["lucide-move-horizontal"] = "rbxassetid://10734899414",
					["lucide-move-vertical"] = "rbxassetid://10734899821",
					["lucide-music"] = "rbxassetid://10734905958",
					["lucide-music-2"] = "rbxassetid://10734900215",
					["lucide-music-3"] = "rbxassetid://10734905665",
					["lucide-music-4"] = "rbxassetid://10734905823",
					["lucide-navigation"] = "rbxassetid://10734906744",
					["lucide-navigation-2"] = "rbxassetid://10734906332",
					["lucide-navigation-2-off"] = "rbxassetid://10734906144",
					["lucide-navigation-off"] = "rbxassetid://10734906580",
					["lucide-network"] = "rbxassetid://10734906975",
					["lucide-newspaper"] = "rbxassetid://10734907168",
					["lucide-octagon"] = "rbxassetid://10734907361",
					["lucide-option"] = "rbxassetid://10734907649",
					["lucide-outdent"] = "rbxassetid://10734907933",
					["lucide-package"] = "rbxassetid://10734909540",
					["lucide-package-2"] = "rbxassetid://10734908151",
					["lucide-package-check"] = "rbxassetid://10734908384",
					["lucide-package-minus"] = "rbxassetid://10734908626",
					["lucide-package-open"] = "rbxassetid://10734908793",
					["lucide-package-plus"] = "rbxassetid://10734909016",
					["lucide-package-search"] = "rbxassetid://10734909196",
					["lucide-package-x"] = "rbxassetid://10734909375",
					["lucide-paint-bucket"] = "rbxassetid://10734909847",
					["lucide-paintbrush"] = "rbxassetid://10734910187",
					["lucide-paintbrush-2"] = "rbxassetid://10734910030",
					["lucide-palette"] = "rbxassetid://10734910430",
					["lucide-palmtree"] = "rbxassetid://10734910680",
					["lucide-paperclip"] = "rbxassetid://10734910927",
					["lucide-party-popper"] = "rbxassetid://10734918735",
					["lucide-pause"] = "rbxassetid://10734919336",
					["lucide-pause-circle"] = "rbxassetid://10735024209",
					["lucide-pause-octagon"] = "rbxassetid://10734919143",
					["lucide-pen-tool"] = "rbxassetid://10734919503",
					["lucide-pencil"] = "rbxassetid://10734919691",
					["lucide-percent"] = "rbxassetid://10734919919",
					["lucide-person-standing"] = "rbxassetid://10734920149",
					["lucide-phone"] = "rbxassetid://10734921524",
					["lucide-phone-call"] = "rbxassetid://10734920305",
					["lucide-phone-forwarded"] = "rbxassetid://10734920508",
					["lucide-phone-incoming"] = "rbxassetid://10734920694",
					["lucide-phone-missed"] = "rbxassetid://10734920845",
					["lucide-phone-off"] = "rbxassetid://10734921077",
					["lucide-phone-outgoing"] = "rbxassetid://10734921288",
					["lucide-pie-chart"] = "rbxassetid://10734921727",
					["lucide-piggy-bank"] = "rbxassetid://10734921935",
					["lucide-pin"] = "rbxassetid://10734922324",
					["lucide-pin-off"] = "rbxassetid://10734922180",
					["lucide-pipette"] = "rbxassetid://10734922497",
					["lucide-pizza"] = "rbxassetid://10734922774",
					["lucide-plane"] = "rbxassetid://10734922971",
					["lucide-play"] = "rbxassetid://10734923549",
					["lucide-play-circle"] = "rbxassetid://10734923214",
					["lucide-plus"] = "rbxassetid://10734924532",
					["lucide-plus-circle"] = "rbxassetid://10734923868",
					["lucide-plus-square"] = "rbxassetid://10734924219",
					["lucide-podcast"] = "rbxassetid://10734929553",
					["lucide-pointer"] = "rbxassetid://10734929723",
					["lucide-pound-sterling"] = "rbxassetid://10734929981",
					["lucide-power"] = "rbxassetid://10734930466",
					["lucide-power-off"] = "rbxassetid://10734930257",
					["lucide-printer"] = "rbxassetid://10734930632",
					["lucide-puzzle"] = "rbxassetid://10734930886",
					["lucide-quote"] = "rbxassetid://10734931234",
					["lucide-radio"] = "rbxassetid://10734931596",
					["lucide-radio-receiver"] = "rbxassetid://10734931402",
					["lucide-rectangle-horizontal"] = "rbxassetid://10734931777",
					["lucide-rectangle-vertical"] = "rbxassetid://10734932081",
					["lucide-recycle"] = "rbxassetid://10734932295",
					["lucide-redo"] = "rbxassetid://10734932822",
					["lucide-redo-2"] = "rbxassetid://10734932586",
					["lucide-refresh-ccw"] = "rbxassetid://10734933056",
					["lucide-refresh-cw"] = "rbxassetid://10734933222",
					["lucide-refrigerator"] = "rbxassetid://10734933465",
					["lucide-regex"] = "rbxassetid://10734933655",
					["lucide-repeat"] = "rbxassetid://10734933966",
					["lucide-repeat-1"] = "rbxassetid://10734933826",
					["lucide-reply"] = "rbxassetid://10734934252",
					["lucide-reply-all"] = "rbxassetid://10734934132",
					["lucide-rewind"] = "rbxassetid://10734934347",
					["lucide-rocket"] = "rbxassetid://10734934585",
					["lucide-rocking-chair"] = "rbxassetid://10734939942",
					["lucide-rotate-3d"] = "rbxassetid://10734940107",
					["lucide-rotate-ccw"] = "rbxassetid://10734940376",
					["lucide-rotate-cw"] = "rbxassetid://10734940654",
					["lucide-rss"] = "rbxassetid://10734940825",
					["lucide-ruler"] = "rbxassetid://10734941018",
					["lucide-russian-ruble"] = "rbxassetid://10734941199",
					["lucide-sailboat"] = "rbxassetid://10734941354",
					["lucide-save"] = "rbxassetid://10734941499",
					["lucide-scale"] = "rbxassetid://10734941912",
					["lucide-scale-3d"] = "rbxassetid://10734941739",
					["lucide-scaling"] = "rbxassetid://10734942072",
					["lucide-scan"] = "rbxassetid://10734942565",
					["lucide-scan-face"] = "rbxassetid://10734942198",
					["lucide-scan-line"] = "rbxassetid://10734942351",
					["lucide-scissors"] = "rbxassetid://10734942778",
					["lucide-screen-share"] = "rbxassetid://10734943193",
					["lucide-screen-share-off"] = "rbxassetid://10734942967",
					["lucide-scroll"] = "rbxassetid://10734943448",
					["lucide-search"] = "rbxassetid://10734943674",
					["lucide-send"] = "rbxassetid://10734943902",
					["lucide-separator-horizontal"] = "rbxassetid://10734944115",
					["lucide-separator-vertical"] = "rbxassetid://10734944326",
					["lucide-server"] = "rbxassetid://10734949856",
					["lucide-server-cog"] = "rbxassetid://10734944444",
					["lucide-server-crash"] = "rbxassetid://10734944554",
					["lucide-server-off"] = "rbxassetid://10734944668",
					["lucide-settings"] = "rbxassetid://10734950309",
					["lucide-settings-2"] = "rbxassetid://10734950020",
					["lucide-share"] = "rbxassetid://10734950813",
					["lucide-share-2"] = "rbxassetid://10734950553",
					["lucide-sheet"] = "rbxassetid://10734951038",
					["lucide-shield"] = "rbxassetid://10734951847",
					["lucide-shield-alert"] = "rbxassetid://10734951173",
					["lucide-shield-check"] = "rbxassetid://10734951367",
					["lucide-shield-close"] = "rbxassetid://10734951535",
					["lucide-shield-off"] = "rbxassetid://10734951684",
					["lucide-shirt"] = "rbxassetid://10734952036",
					["lucide-shopping-bag"] = "rbxassetid://10734952273",
					["lucide-shopping-cart"] = "rbxassetid://10734952479",
					["lucide-shovel"] = "rbxassetid://10734952773",
					["lucide-shower-head"] = "rbxassetid://10734952942",
					["lucide-shrink"] = "rbxassetid://10734953073",
					["lucide-shrub"] = "rbxassetid://10734953241",
					["lucide-shuffle"] = "rbxassetid://10734953451",
					["lucide-sidebar"] = "rbxassetid://10734954301",
					["lucide-sidebar-close"] = "rbxassetid://10734953715",
					["lucide-sidebar-open"] = "rbxassetid://10734954000",
					["lucide-sigma"] = "rbxassetid://10734954538",
					["lucide-signal"] = "rbxassetid://10734961133",
					["lucide-signal-high"] = "rbxassetid://10734954807",
					["lucide-signal-low"] = "rbxassetid://10734955080",
					["lucide-signal-medium"] = "rbxassetid://10734955336",
					["lucide-signal-zero"] = "rbxassetid://10734960878",
					["lucide-siren"] = "rbxassetid://10734961284",
					["lucide-skip-back"] = "rbxassetid://10734961526",
					["lucide-skip-forward"] = "rbxassetid://10734961809",
					["lucide-skull"] = "rbxassetid://10734962068",
					["lucide-slack"] = "rbxassetid://10734962339",
					["lucide-slash"] = "rbxassetid://10734962600",
					["lucide-slice"] = "rbxassetid://10734963024",
					["lucide-sliders"] = "rbxassetid://10734963400",
					["lucide-sliders-horizontal"] = "rbxassetid://10734963191",
					["lucide-smartphone"] = "rbxassetid://10734963940",
					["lucide-smartphone-charging"] = "rbxassetid://10734963671",
					["lucide-smile"] = "rbxassetid://10734964441",
					["lucide-smile-plus"] = "rbxassetid://10734964188",
					["lucide-snowflake"] = "rbxassetid://10734964600",
					["lucide-sofa"] = "rbxassetid://10734964852",
					["lucide-sort-asc"] = "rbxassetid://10734965115",
					["lucide-sort-desc"] = "rbxassetid://10734965287",
					["lucide-speaker"] = "rbxassetid://10734965419",
					["lucide-sprout"] = "rbxassetid://10734965572",
					["lucide-square"] = "rbxassetid://10734965702",
					["lucide-star"] = "rbxassetid://10734966248",
					["lucide-star-half"] = "rbxassetid://10734965897",
					["lucide-star-off"] = "rbxassetid://10734966097",
					["lucide-stethoscope"] = "rbxassetid://10734966384",
					["lucide-sticker"] = "rbxassetid://10734972234",
					["lucide-sticky-note"] = "rbxassetid://10734972463",
					["lucide-stop-circle"] = "rbxassetid://10734972621",
					["lucide-stretch-horizontal"] = "rbxassetid://10734972862",
					["lucide-stretch-vertical"] = "rbxassetid://10734973130",
					["lucide-strikethrough"] = "rbxassetid://10734973290",
					["lucide-subscript"] = "rbxassetid://10734973457",
					["lucide-sun"] = "rbxassetid://10734974297",
					["lucide-sun-dim"] = "rbxassetid://10734973645",
					["lucide-sun-medium"] = "rbxassetid://10734973778",
					["lucide-sun-moon"] = "rbxassetid://10734973999",
					["lucide-sun-snow"] = "rbxassetid://10734974130",
					["lucide-sunrise"] = "rbxassetid://10734974522",
					["lucide-sunset"] = "rbxassetid://10734974689",
					["lucide-superscript"] = "rbxassetid://10734974850",
					["lucide-swiss-franc"] = "rbxassetid://10734975024",
					["lucide-switch-camera"] = "rbxassetid://10734975214",
					["lucide-sword"] = "rbxassetid://10734975486",
					["lucide-swords"] = "rbxassetid://10734975692",
					["lucide-syringe"] = "rbxassetid://10734975932",
					["lucide-table"] = "rbxassetid://10734976230",
					["lucide-table-2"] = "rbxassetid://10734976097",
					["lucide-tablet"] = "rbxassetid://10734976394",
					["lucide-tag"] = "rbxassetid://10734976528",
					["lucide-tags"] = "rbxassetid://10734976739",
					["lucide-target"] = "rbxassetid://10734977012",
					["lucide-tent"] = "rbxassetid://10734981750",
					["lucide-terminal"] = "rbxassetid://10734982144",
					["lucide-terminal-square"] = "rbxassetid://10734981995",
					["lucide-text-cursor"] = "rbxassetid://10734982395",
					["lucide-text-cursor-input"] = "rbxassetid://10734982297",
					["lucide-thermometer"] = "rbxassetid://10734983134",
					["lucide-thermometer-snowflake"] = "rbxassetid://10734982571",
					["lucide-thermometer-sun"] = "rbxassetid://10734982771",
					["lucide-thumbs-down"] = "rbxassetid://10734983359",
					["lucide-thumbs-up"] = "rbxassetid://10734983629",
					["lucide-ticket"] = "rbxassetid://10734983868",
					["lucide-timer"] = "rbxassetid://10734984606",
					["lucide-timer-off"] = "rbxassetid://10734984138",
					["lucide-timer-reset"] = "rbxassetid://10734984355",
					["lucide-toggle-left"] = "rbxassetid://10734984834",
					["lucide-toggle-right"] = "rbxassetid://10734985040",
					["lucide-tornado"] = "rbxassetid://10734985247",
					["lucide-toy-brick"] = "rbxassetid://10747361919",
					["lucide-train"] = "rbxassetid://10747362105",
					["lucide-trash"] = "rbxassetid://10747362393",
					["lucide-trash-2"] = "rbxassetid://10747362241",
					["lucide-tree-deciduous"] = "rbxassetid://10747362534",
					["lucide-tree-pine"] = "rbxassetid://10747362748",
					["lucide-trees"] = "rbxassetid://10747363016",
					["lucide-trending-down"] = "rbxassetid://10747363205",
					["lucide-trending-up"] = "rbxassetid://10747363465",
					["lucide-triangle"] = "rbxassetid://10747363621",
					["lucide-trophy"] = "rbxassetid://10747363809",
					["lucide-truck"] = "rbxassetid://10747364031",
					["lucide-tv"] = "rbxassetid://10747364593",
					["lucide-tv-2"] = "rbxassetid://10747364302",
					["lucide-type"] = "rbxassetid://10747364761",
					["lucide-umbrella"] = "rbxassetid://10747364971",
					["lucide-underline"] = "rbxassetid://10747365191",
					["lucide-undo"] = "rbxassetid://10747365484",
					["lucide-undo-2"] = "rbxassetid://10747365359",
					["lucide-unlink"] = "rbxassetid://10747365771",
					["lucide-unlink-2"] = "rbxassetid://10747397871",
					["lucide-unlock"] = "rbxassetid://10747366027",
					["lucide-upload"] = "rbxassetid://10747366434",
					["lucide-upload-cloud"] = "rbxassetid://10747366266",
					["lucide-usb"] = "rbxassetid://10747366606",
					["lucide-user"] = "rbxassetid://10747373176",
					["lucide-user-check"] = "rbxassetid://10747371901",
					["lucide-user-cog"] = "rbxassetid://10747372167",
					["lucide-user-minus"] = "rbxassetid://10747372346",
					["lucide-user-plus"] = "rbxassetid://10747372702",
					["lucide-user-x"] = "rbxassetid://10747372992",
					["lucide-users"] = "rbxassetid://10747373426",
					["lucide-utensils"] = "rbxassetid://10747373821",
					["lucide-utensils-crossed"] = "rbxassetid://10747373629",
					["lucide-venetian-mask"] = "rbxassetid://10747374003",
					["lucide-verified"] = "rbxassetid://10747374131",
					["lucide-vibrate"] = "rbxassetid://10747374489",
					["lucide-vibrate-off"] = "rbxassetid://10747374269",
					["lucide-video"] = "rbxassetid://10747374938",
					["lucide-video-off"] = "rbxassetid://10747374721",
					["lucide-view"] = "rbxassetid://10747375132",
					["lucide-voicemail"] = "rbxassetid://10747375281",
					["lucide-volume"] = "rbxassetid://10747376008",
					["lucide-volume-1"] = "rbxassetid://10747375450",
					["lucide-volume-2"] = "rbxassetid://10747375679",
					["lucide-volume-x"] = "rbxassetid://10747375880",
					["lucide-wallet"] = "rbxassetid://10747376205",
					["lucide-wand"] = "rbxassetid://10747376565",
					["lucide-wand-2"] = "rbxassetid://10747376349",
					["lucide-watch"] = "rbxassetid://10747376722",
					["lucide-waves"] = "rbxassetid://10747376931",
					["lucide-webcam"] = "rbxassetid://10747381992",
					["lucide-wifi"] = "rbxassetid://10747382504",
					["lucide-wifi-off"] = "rbxassetid://10747382268",
					["lucide-wind"] = "rbxassetid://10747382750",
					["lucide-wrap-text"] = "rbxassetid://10747383065",
					["lucide-wrench"] = "rbxassetid://10747383470",
					["lucide-x"] = "rbxassetid://10747384394",
					["lucide-x-circle"] = "rbxassetid://10747383819",
					["lucide-x-octagon"] = "rbxassetid://10747384037",
					["lucide-x-square"] = "rbxassetid://10747384217",
					["lucide-zoom-in"] = "rbxassetid://10747384552",
					["lucide-zoom-out"] = "rbxassetid://10747384679",
				},
			}
		end,
		[30] = function()
			local aa, ab, ac, ad, ae = b(30)
			local af = {
				SingleMotor = ac(ab.SingleMotor),
				GroupMotor = ac(ab.GroupMotor),
				Instant = ac(ab.Instant),
				Linear = ac(ab.Linear),
				Spring = ac(ab.Spring),
				isMotor = ac(ab.isMotor),
			}
			return af
		end,
		[31] = function()
			local aa, ab, ac, ad, ae = b(31)
			local af, ag, ah, ai = game:GetService("RunService"), ac(ab.Parent.Signal), function() end, {}
			ai.__index = ai
			function ai.new()
				return setmetatable({ _onStep = ag.new(), _onStart = ag.new(), _onComplete = ag.new() }, ai)
			end
			function ai.onStep(aj, c)
				return aj._onStep:connect(c)
			end
			function ai.onStart(aj, c)
				return aj._onStart:connect(c)
			end
			function ai.onComplete(aj, c)
				return aj._onComplete:connect(c)
			end
			function ai.start(aj)
				if not aj._connection then
					aj._connection = af.RenderStepped:Connect(function(c)
						aj:step(c)
					end)
				end
			end
			function ai.stop(aj)
				if aj._connection then
					aj._connection:Disconnect()
					aj._connection = nil
				end
			end
			ai.destroy = ai.stop
			ai.step = ah
			ai.getValue = ah
			ai.setGoal = ah
			function ai.__tostring(aj)
				return "Motor"
			end
			return ai
		end,
		[32] = function()
			local aa, ab, ac, ad, ae = b(32)
			return function()
				local af, ag = game:GetService("RunService"), ac(ab.Parent.BaseMotor)
				describe("connection management", function()
					local ah = ag.new()
					it("should hook up connections on :start()", function()
						ah:start()
						expect(typeof(ah._connection)).to.equal("RBXScriptConnection")
					end)
					it("should remove connections on :stop() or :destroy()", function()
						ah:stop()
						expect(ah._connection).to.equal(nil)
					end)
				end)
				it("should call :step() with deltaTime", function()
					local ah, ai = (ag.new())
					function ah.step(aj, ...)
						ai = { ... }
						ah:stop()
					end
					ah:start()
					local aj = af.RenderStepped:Wait()
					af.RenderStepped:Wait()
					expect(ai).to.be.ok()
					expect(ai[1]).to.equal(aj)
				end)
			end
		end,
		[33] = function()
			local aa, ab, ac, ad, ae = b(33)
			local af, ag, ah = ac(ab.Parent.BaseMotor), ac(ab.Parent.SingleMotor), ac(ab.Parent.isMotor)
			local ai = setmetatable({}, af)
			ai.__index = ai
			local aj = function(aj)
				if ah(aj) then
					return aj
				end
				local c = typeof(aj)
				if c == "number" then
					return ag.new(aj, false)
				elseif c == "table" then
					return ai.new(aj, false)
				end
				error(("Unable to convert %q to motor; type %s is unsupported"):format(aj, c), 2)
			end
			function ai.new(c, d)
				assert(c, "Missing argument #1: initialValues")
				assert(typeof(c) == "table", "initialValues must be a table!")
				assert(
					not c.step,
					[[initialValues contains disallowed property "step". Did you mean to put a table of values here?]]
				)
				local e = setmetatable(af.new(), ai)
				if d ~= nil then
					e._useImplicitConnections = d
				else
					e._useImplicitConnections = true
				end
				e._complete = true
				e._motors = {}
				for f, g in pairs(c) do
					e._motors[f] = aj(g)
				end
				return e
			end
			function ai.step(c, d)
				if c._complete then
					return true
				end
				local e = true
				for f, g in pairs(c._motors) do
					local h = g:step(d)
					if not h then
						e = false
					end
				end
				c._onStep:fire(c:getValue())
				if e then
					if c._useImplicitConnections then
						c:stop()
					end
					c._complete = true
					c._onComplete:fire()
				end
				return e
			end
			function ai.setGoal(c, d)
				assert(
					not d.step,
					[[goals contains disallowed property "step". Did you mean to put a table of goals here?]]
				)
				c._complete = false
				c._onStart:fire()
				for e, f in pairs(d) do
					local g = assert(c._motors[e], ("Unknown motor for key %s"):format(e))
					g:setGoal(f)
				end
				if c._useImplicitConnections then
					c:start()
				end
			end
			function ai.getValue(c)
				local d = {}
				for e, f in pairs(c._motors) do
					d[e] = f:getValue()
				end
				return d
			end
			function ai.__tostring(c)
				return "Motor(Group)"
			end
			return ai
		end,
		[34] = function()
			local aa, ab, ac, ad, ae = b(34)
			return function()
				local af, ag, ah = ac(ab.Parent.GroupMotor), ac(ab.Parent.Instant), ac(ab.Parent.Spring)
				it("should complete when all child motors are complete", function()
					local ai = af.new({ A = 1, B = 2 }, false)
					expect(ai._complete).to.equal(true)
					ai:setGoal({ A = ag.new(3), B = ah.new(4, { frequency = 7.5, dampingRatio = 1 }) })
					expect(ai._complete).to.equal(false)
					ai:step(1.6666666666666665E-2)
					expect(ai._complete).to.equal(false)
					for aj = 1, 30 do
						ai:step(1.6666666666666665E-2)
					end
					expect(ai._complete).to.equal(true)
				end)
				it("should start when the goal is set", function()
					local ai, aj = af.new({ A = 0 }, false), false
					ai:onStart(function()
						aj = not aj
					end)
					ai:setGoal({ A = ag.new(1) })
					expect(aj).to.equal(true)
					ai:setGoal({ A = ag.new(1) })
					expect(aj).to.equal(false)
				end)
				it("should properly return all values", function()
					local ai = af.new({ A = 1, B = 2 }, false)
					local aj = ai:getValue()
					expect(aj.A).to.equal(1)
					expect(aj.B).to.equal(2)
				end)
				it("should error when a goal is given to GroupMotor.new", function()
					local ai = pcall(function()
						af.new(ag.new(0))
					end)
					expect(ai).to.equal(false)
				end)
				it([[should error when a single goal is provided to GroupMotor:step]], function()
					local ai = pcall(function()
						af.new({ a = 1 }):setGoal(ag.new(0))
					end)
					expect(ai).to.equal(false)
				end)
			end
		end,
		[35] = function()
			local aa, ab, ac, ad, ae = b(35)
			local af = {}
			af.__index = af
			function af.new(ag)
				return setmetatable({ _targetValue = ag }, af)
			end
			function af.step(ag)
				return { complete = true, value = ag._targetValue }
			end
			return af
		end,
		[36] = function()
			local aa, ab, ac, ad, ae = b(36)
			return function()
				local af = ac(ab.Parent.Instant)
				it("should return a completed state with the provided value", function()
					local ag = af.new(1.23)
					local ah = ag:step(0.1, { value = 0, complete = false })
					expect(ah.complete).to.equal(true)
					expect(ah.value).to.equal(1.23)
				end)
			end
		end,
		[37] = function()
			local aa, ab, ac, ad, ae = b(37)
			local af = {}
			af.__index = af
			function af.new(ag, ah)
				assert(ag, "Missing argument #1: targetValue")
				ah = ah or {}
				return setmetatable({ _targetValue = ag, _velocity = ah.velocity or 1 }, af)
			end
			function af.step(ag, ah, ai)
				local aj, c, d = ah.value, ag._velocity, ag._targetValue
				local e = ai * c
				local f = e >= math.abs(d - aj)
				aj = aj + e * (d > aj and 1 or -1)
				if f then
					aj = ag._targetValue
					c = 0
				end
				return { complete = f, value = aj, velocity = c }
			end
			return af
		end,
		[38] = function()
			local aa, ab, ac, ad, ae = b(38)
			return function()
				local af, ag = ac(ab.Parent.SingleMotor), ac(ab.Parent.Linear)
				describe("completed state", function()
					local ah, ai = af.new(0, false), ag.new(1, { velocity = 1 })
					ah:setGoal(ai)
					for aj = 1, 60 do
						ah:step(1.6666666666666665E-2)
					end
					it("should complete", function()
						expect(ah._state.complete).to.equal(true)
					end)
					it("should be exactly the goal value when completed", function()
						expect(ah._state.value).to.equal(1)
					end)
				end)
				describe("uncompleted state", function()
					local ah, ai = af.new(0, false), ag.new(1, { velocity = 1 })
					ah:setGoal(ai)
					for aj = 1, 59 do
						ah:step(1.6666666666666665E-2)
					end
					it("should be uncomplete", function()
						expect(ah._state.complete).to.equal(false)
					end)
				end)
				describe("negative velocity", function()
					local ah, ai = af.new(1, false), ag.new(0, { velocity = 1 })
					ah:setGoal(ai)
					for aj = 1, 60 do
						ah:step(1.6666666666666665E-2)
					end
					it("should complete", function()
						expect(ah._state.complete).to.equal(true)
					end)
					it("should be exactly the goal value when completed", function()
						expect(ah._state.value).to.equal(0)
					end)
				end)
			end
		end,
		[39] = function()
			local aa, ab, ac, ad, ae = b(39)
			local af = {}
			af.__index = af
			function af.new(ag, ah)
				return setmetatable({ signal = ag, connected = true, _handler = ah }, af)
			end
			function af.disconnect(ag)
				if ag.connected then
					ag.connected = false
					for ah, ai in pairs(ag.signal._connections) do
						if ai == ag then
							table.remove(ag.signal._connections, ah)
							return
						end
					end
				end
			end
			local ag = {}
			ag.__index = ag
			function ag.new()
				return setmetatable({ _connections = {}, _threads = {} }, ag)
			end
			function ag.fire(ah, ...)
				for ai, aj in pairs(ah._connections) do
					aj._handler(...)
				end
				for c, d in pairs(ah._threads) do
					coroutine.resume(d, ...)
				end
				ah._threads = {}
			end
			function ag.connect(ah, aj)
				local c = af.new(ah, aj)
				table.insert(ah._connections, c)
				return c
			end
			function ag.wait(ah)
				table.insert(ah._threads, coroutine.running())
				return coroutine.yield()
			end
			return ag
		end,
		[40] = function()
			local aa, ab, ac, ad, ae = b(40)
			return function()
				local af = ac(ab.Parent.Signal)
				it("should invoke all connections, instantly", function()
					local ag, ah, aj = (af.new())
					ag:connect(function(c)
						ah = c
					end)
					ag:connect(function(c)
						aj = c
					end)
					ag:fire("hello")
					expect(ah).to.equal("hello")
					expect(aj).to.equal("hello")
				end)
				it("should return values when :wait() is called", function()
					local ag = af.new()
					spawn(function()
						ag:fire(123, "hello")
					end)
					local ah, aj = ag:wait()
					expect(ah).to.equal(123)
					expect(aj).to.equal("hello")
				end)
				it("should properly handle disconnections", function()
					local ag, ah = af.new(), false
					local aj = ag:connect(function()
						ah = true
					end)
					aj:disconnect()
					ag:fire()
					expect(ah).to.equal(false)
				end)
			end
		end,
		[41] = function()
			local aa, ab, ac, ad, ae = b(41)
			local af = ac(ab.Parent.BaseMotor)
			local ag = setmetatable({}, af)
			ag.__index = ag
			function ag.new(ah, aj)
				assert(ah, "Missing argument #1: initialValue")
				assert(typeof(ah) == "number", "initialValue must be a number!")
				local c = setmetatable(af.new(), ag)
				if aj ~= nil then
					c._useImplicitConnections = aj
				else
					c._useImplicitConnections = true
				end
				c._goal = nil
				c._state = { complete = true, value = ah }
				return c
			end
			function ag.step(ah, aj)
				if ah._state.complete then
					return true
				end
				local c = ah._goal:step(ah._state, aj)
				ah._state = c
				ah._onStep:fire(c.value)
				if c.complete then
					if ah._useImplicitConnections then
						ah:stop()
					end
					ah._onComplete:fire()
				end
				return c.complete
			end
			function ag.getValue(ah)
				return ah._state.value
			end
			function ag.setGoal(ah, aj)
				ah._state.complete = false
				ah._goal = aj
				ah._onStart:fire()
				if ah._useImplicitConnections then
					ah:start()
				end
			end
			function ag.__tostring(ah)
				return "Motor(Single)"
			end
			return ag
		end,
		[42] = function()
			local aa, ab, ac, ad, ae = b(42)
			return function()
				local af, ag = ac(ab.Parent.SingleMotor), ac(ab.Parent.Instant)
				it("should assign new state on step", function()
					local ah = af.new(0, false)
					ah:setGoal(ag.new(5))
					ah:step(1.6666666666666665E-2)
					expect(ah._state.complete).to.equal(true)
					expect(ah._state.value).to.equal(5)
				end)
				it([[should invoke onComplete listeners when the goal is completed]], function()
					local ah, aj = af.new(0, false), false
					ah:onComplete(function()
						aj = true
					end)
					ah:setGoal(ag.new(5))
					ah:step(1.6666666666666665E-2)
					expect(aj).to.equal(true)
				end)
				it("should start when the goal is set", function()
					local ah, aj = af.new(0, false), false
					ah:onStart(function()
						aj = not aj
					end)
					ah:setGoal(ag.new(5))
					expect(aj).to.equal(true)
					ah:setGoal(ag.new(5))
					expect(aj).to.equal(false)
				end)
			end
		end,
		[43] = function()
			local aa, ab, ac, ad, ae = b(43)
			local af, ag, ah, aj = 0.001, 0.001, 0.0001, {}
			aj.__index = aj
			function aj.new(c, d)
				assert(c, "Missing argument #1: targetValue")
				d = d or {}
				return setmetatable(
					{ _targetValue = c, _frequency = d.frequency or 4, _dampingRatio = d.dampingRatio or 1 },
					aj
				)
			end
			function aj.step(c, d, e)
				local f, g, h, i, j =
					c._dampingRatio, c._frequency * 2 * math.pi, c._targetValue, d.value, d.velocity or 0
				local k, l, m, n = i - h, (math.exp(-f * g * e))
				if f == 1 then
					m = (k * (1 + g * e) + j * e) * l + h
					n = (j * (1 - g * e) - k * (g * g * e)) * l
				elseif f < 1 then
					local o = math.sqrt(1 - f * f)
					local p, s, t = math.cos(g * o * e), (math.sin(g * o * e))
					if o > ah then
						t = s / o
					else
						local u = e * g
						t = u + ((u * u) * (o * o) * (o * o) / 20 - o * o) * (u * u * u) / 6
					end
					local u
					if g * o > ah then
						u = s / (g * o)
					else
						local v = g * o
						u = e + ((e * e) * (v * v) * (v * v) / 20 - v * v) * (e * e * e) / 6
					end
					m = (k * (p + f * t) + j * u) * l + h
					n = (j * (p - t * f) - k * (t * g)) * l
				else
					local o = math.sqrt(f * f - 1)
					local p, s = -g * (f - o), -g * (f + o)
					local t = (j - k * p) / (2 * g * o)
					local u = k - t
					local v, w = u * math.exp(p * e), t * math.exp(s * e)
					m = v + w + h
					n = v * p + w * s
				end
				local o = math.abs(n) < af and math.abs(m - h) < ag
				return { complete = o, value = o and h or m, velocity = n }
			end
			return aj
		end,
		[44] = function()
			local aa, ab, ac, ad, ae = b(44)
			return function()
				local af, ag = ac(ab.Parent.SingleMotor), ac(ab.Parent.Spring)
				describe("completed state", function()
					local ah, aj = af.new(0, false), ag.new(1, { frequency = 2, dampingRatio = 0.75 })
					ah:setGoal(aj)
					for c = 1, 100 do
						ah:step(1.6666666666666665E-2)
					end
					it("should complete", function()
						expect(ah._state.complete).to.equal(true)
					end)
					it("should be exactly the goal value when completed", function()
						expect(ah._state.value).to.equal(1)
					end)
				end)
				it("should inherit velocity", function()
					local ah = af.new(0, false)
					ah._state = { complete = false, value = 0, velocity = -5 }
					local aj = ag.new(1, { frequency = 2, dampingRatio = 1 })
					ah:setGoal(aj)
					ah:step(1.6666666666666665E-2)
					expect(ah._state.velocity < 0).to.equal(true)
				end)
			end
		end,
		[45] = function()
			local aa, ab, ac, ad, ae = b(45)
			local af = function(af)
				local ag = tostring(af):match("^Motor%((.+)%)$")
				if ag then
					return true, ag
				else
					return false
				end
			end
			return af
		end,
		[46] = function()
			local aa, ab, ac, ad, ae = b(46)
			return function()
				local af, ag, ah = ac(ab.Parent.isMotor), ac(ab.Parent.SingleMotor), ac(ab.Parent.GroupMotor)
				local aj, c = ag.new(0), ah.new({})
				it("should properly detect motors", function()
					expect(af(aj)).to.equal(true)
					expect(af(c)).to.equal(true)
				end)
				it("shouldn't detect things that aren't motors", function()
					expect(af({})).to.equal(false)
				end)
				it("should return the proper motor type", function()
					local d, e = af(aj)
					local f, g = af(c)
					expect(e).to.equal("Single")
					expect(g).to.equal("Group")
				end)
			end
		end,
		[47] = function()
			local aa, ab, ac, ad, ae = b(47)
			local af = { Names = { "Dark", "Darker", "Light", "Aqua", "Amethyst", "Rose" } }
			for ag, ah in next, ab:GetChildren() do
				local aj = ac(ah)
				af[aj.Name] = aj
			end
			return af
		end,
		[48] = function()
			local aa, ab, ac, ad, ae = b(48)
			return {
				Name = "Amethyst",
				Accent = Color3.fromRGB(97, 62, 167),
				AcrylicMain = Color3.fromRGB(20, 20, 20),
				AcrylicBorder = Color3.fromRGB(110, 90, 130),
				AcrylicGradient = ColorSequence.new(Color3.fromRGB(85, 57, 139), Color3.fromRGB(40, 25, 65)),
				AcrylicNoise = 0.92,
				TitleBarLine = Color3.fromRGB(95, 75, 110),
				Tab = Color3.fromRGB(160, 140, 180),
				Element = Color3.fromRGB(140, 120, 160),
				ElementBorder = Color3.fromRGB(60, 50, 70),
				InElementBorder = Color3.fromRGB(100, 90, 110),
				ElementTransparency = 0.87,
				ToggleSlider = Color3.fromRGB(140, 120, 160),
				ToggleToggled = Color3.fromRGB(0, 0, 0),
				SliderRail = Color3.fromRGB(140, 120, 160),
				DropdownFrame = Color3.fromRGB(170, 160, 200),
				DropdownHolder = Color3.fromRGB(60, 45, 80),
				DropdownBorder = Color3.fromRGB(50, 40, 65),
				DropdownOption = Color3.fromRGB(140, 120, 160),
				Keybind = Color3.fromRGB(140, 120, 160),
				Input = Color3.fromRGB(140, 120, 160),
				InputFocused = Color3.fromRGB(20, 10, 30),
				InputIndicator = Color3.fromRGB(170, 150, 190),
				Dialog = Color3.fromRGB(60, 45, 80),
				DialogHolder = Color3.fromRGB(45, 30, 65),
				DialogHolderLine = Color3.fromRGB(40, 25, 60),
				DialogButton = Color3.fromRGB(60, 45, 80),
				DialogButtonBorder = Color3.fromRGB(95, 80, 110),
				DialogBorder = Color3.fromRGB(85, 70, 100),
				DialogInput = Color3.fromRGB(70, 55, 85),
				DialogInputLine = Color3.fromRGB(175, 160, 190),
				Text = Color3.fromRGB(240, 240, 240),
				SubText = Color3.fromRGB(170, 170, 170),
				Hover = Color3.fromRGB(140, 120, 160),
				HoverChange = 0.04,
			}
		end,
		[49] = function()
			local aa, ab, ac, ad, ae = b(49)
			return {
				Name = "Aqua",
				Accent = Color3.fromRGB(60, 165, 165),
				AcrylicMain = Color3.fromRGB(20, 20, 20),
				AcrylicBorder = Color3.fromRGB(50, 100, 100),
				AcrylicGradient = ColorSequence.new(Color3.fromRGB(60, 140, 140), Color3.fromRGB(40, 80, 80)),
				AcrylicNoise = 0.92,
				TitleBarLine = Color3.fromRGB(60, 120, 120),
				Tab = Color3.fromRGB(140, 180, 180),
				Element = Color3.fromRGB(110, 160, 160),
				ElementBorder = Color3.fromRGB(40, 70, 70),
				InElementBorder = Color3.fromRGB(80, 110, 110),
				ElementTransparency = 0.84,
				ToggleSlider = Color3.fromRGB(110, 160, 160),
				ToggleToggled = Color3.fromRGB(0, 0, 0),
				SliderRail = Color3.fromRGB(110, 160, 160),
				DropdownFrame = Color3.fromRGB(160, 200, 200),
				DropdownHolder = Color3.fromRGB(40, 80, 80),
				DropdownBorder = Color3.fromRGB(40, 65, 65),
				DropdownOption = Color3.fromRGB(110, 160, 160),
				Keybind = Color3.fromRGB(110, 160, 160),
				Input = Color3.fromRGB(110, 160, 160),
				InputFocused = Color3.fromRGB(20, 10, 30),
				InputIndicator = Color3.fromRGB(130, 170, 170),
				Dialog = Color3.fromRGB(40, 80, 80),
				DialogHolder = Color3.fromRGB(30, 60, 60),
				DialogHolderLine = Color3.fromRGB(25, 50, 50),
				DialogButton = Color3.fromRGB(40, 80, 80),
				DialogButtonBorder = Color3.fromRGB(80, 110, 110),
				DialogBorder = Color3.fromRGB(50, 100, 100),
				DialogInput = Color3.fromRGB(45, 90, 90),
				DialogInputLine = Color3.fromRGB(130, 170, 170),
				Text = Color3.fromRGB(240, 240, 240),
				SubText = Color3.fromRGB(170, 170, 170),
				Hover = Color3.fromRGB(110, 160, 160),
				HoverChange = 0.04,
			}
		end,
		[50] = function()
			local aa, ab, ac, ad, ae = b(50)
			return {
				Name = "Dark",
				Accent = Color3.fromRGB(96, 205, 255),
				AcrylicMain = Color3.fromRGB(60, 60, 60),
				AcrylicBorder = Color3.fromRGB(90, 90, 90),
				AcrylicGradient = ColorSequence.new(Color3.fromRGB(40, 40, 40), Color3.fromRGB(40, 40, 40)),
				AcrylicNoise = 0.9,
				TitleBarLine = Color3.fromRGB(75, 75, 75),
				Tab = Color3.fromRGB(120, 120, 120),
				Element = Color3.fromRGB(120, 120, 120),
				ElementBorder = Color3.fromRGB(35, 35, 35),
				InElementBorder = Color3.fromRGB(90, 90, 90),
				ElementTransparency = 0.87,
				ToggleSlider = Color3.fromRGB(120, 120, 120),
				ToggleToggled = Color3.fromRGB(0, 0, 0),
				SliderRail = Color3.fromRGB(120, 120, 120),
				DropdownFrame = Color3.fromRGB(160, 160, 160),
				DropdownHolder = Color3.fromRGB(45, 45, 45),
				DropdownBorder = Color3.fromRGB(35, 35, 35),
				DropdownOption = Color3.fromRGB(120, 120, 120),
				Keybind = Color3.fromRGB(120, 120, 120),
				Input = Color3.fromRGB(160, 160, 160),
				InputFocused = Color3.fromRGB(10, 10, 10),
				InputIndicator = Color3.fromRGB(150, 150, 150),
				Dialog = Color3.fromRGB(45, 45, 45),
				DialogHolder = Color3.fromRGB(35, 35, 35),
				DialogHolderLine = Color3.fromRGB(30, 30, 30),
				DialogButton = Color3.fromRGB(45, 45, 45),
				DialogButtonBorder = Color3.fromRGB(80, 80, 80),
				DialogBorder = Color3.fromRGB(70, 70, 70),
				DialogInput = Color3.fromRGB(55, 55, 55),
				DialogInputLine = Color3.fromRGB(160, 160, 160),
				Text = Color3.fromRGB(240, 240, 240),
				SubText = Color3.fromRGB(170, 170, 170),
				Hover = Color3.fromRGB(120, 120, 120),
				HoverChange = 0.07,
			}
		end,
		[51] = function()
			local aa, ab, ac, ad, ae = b(51)
			return {
				Name = "Darker",
				Accent = Color3.fromRGB(72, 138, 182),
				AcrylicMain = Color3.fromRGB(30, 30, 30),
				AcrylicBorder = Color3.fromRGB(60, 60, 60),
				AcrylicGradient = ColorSequence.new(Color3.fromRGB(25, 25, 25), Color3.fromRGB(15, 15, 15)),
				AcrylicNoise = 0.94,
				TitleBarLine = Color3.fromRGB(65, 65, 65),
				Tab = Color3.fromRGB(100, 100, 100),
				Element = Color3.fromRGB(70, 70, 70),
				ElementBorder = Color3.fromRGB(25, 25, 25),
				InElementBorder = Color3.fromRGB(55, 55, 55),
				ElementTransparency = 0.82,
				DropdownFrame = Color3.fromRGB(120, 120, 120),
				DropdownHolder = Color3.fromRGB(35, 35, 35),
				DropdownBorder = Color3.fromRGB(25, 25, 25),
				Dialog = Color3.fromRGB(35, 35, 35),
				DialogHolder = Color3.fromRGB(25, 25, 25),
				DialogHolderLine = Color3.fromRGB(20, 20, 20),
				DialogButton = Color3.fromRGB(35, 35, 35),
				DialogButtonBorder = Color3.fromRGB(55, 55, 55),
				DialogBorder = Color3.fromRGB(50, 50, 50),
				DialogInput = Color3.fromRGB(45, 45, 45),
				DialogInputLine = Color3.fromRGB(120, 120, 120),
			}
		end,
		[52] = function()
			local aa, ab, ac, ad, ae = b(52)
			return {
				Name = "Light",
				Accent = Color3.fromRGB(0, 103, 192),
				AcrylicMain = Color3.fromRGB(200, 200, 200),
				AcrylicBorder = Color3.fromRGB(120, 120, 120),
				AcrylicGradient = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255)),
				AcrylicNoise = 0.96,
				TitleBarLine = Color3.fromRGB(160, 160, 160),
				Tab = Color3.fromRGB(90, 90, 90),
				Element = Color3.fromRGB(255, 255, 255),
				ElementBorder = Color3.fromRGB(180, 180, 180),
				InElementBorder = Color3.fromRGB(150, 150, 150),
				ElementTransparency = 0.65,
				ToggleSlider = Color3.fromRGB(40, 40, 40),
				ToggleToggled = Color3.fromRGB(255, 255, 255),
				SliderRail = Color3.fromRGB(40, 40, 40),
				DropdownFrame = Color3.fromRGB(200, 200, 200),
				DropdownHolder = Color3.fromRGB(240, 240, 240),
				DropdownBorder = Color3.fromRGB(200, 200, 200),
				DropdownOption = Color3.fromRGB(150, 150, 150),
				Keybind = Color3.fromRGB(120, 120, 120),
				Input = Color3.fromRGB(200, 200, 200),
				InputFocused = Color3.fromRGB(100, 100, 100),
				InputIndicator = Color3.fromRGB(80, 80, 80),
				Dialog = Color3.fromRGB(255, 255, 255),
				DialogHolder = Color3.fromRGB(240, 240, 240),
				DialogHolderLine = Color3.fromRGB(228, 228, 228),
				DialogButton = Color3.fromRGB(255, 255, 255),
				DialogButtonBorder = Color3.fromRGB(190, 190, 190),
				DialogBorder = Color3.fromRGB(140, 140, 140),
				DialogInput = Color3.fromRGB(250, 250, 250),
				DialogInputLine = Color3.fromRGB(160, 160, 160),
				Text = Color3.fromRGB(0, 0, 0),
				SubText = Color3.fromRGB(40, 40, 40),
				Hover = Color3.fromRGB(50, 50, 50),
				HoverChange = 0.16,
			}
		end,
		[53] = function()
			local aa, ab, ac, ad, ae = b(53)
			return {
				Name = "Rose",
				Accent = Color3.fromRGB(180, 55, 90),
				AcrylicMain = Color3.fromRGB(40, 40, 40),
				AcrylicBorder = Color3.fromRGB(130, 90, 110),
				AcrylicGradient = ColorSequence.new(Color3.fromRGB(190, 60, 135), Color3.fromRGB(165, 50, 70)),
				AcrylicNoise = 0.92,
				TitleBarLine = Color3.fromRGB(140, 85, 105),
				Tab = Color3.fromRGB(180, 140, 160),
				Element = Color3.fromRGB(200, 120, 170),
				ElementBorder = Color3.fromRGB(110, 70, 85),
				InElementBorder = Color3.fromRGB(120, 90, 90),
				ElementTransparency = 0.86,
				ToggleSlider = Color3.fromRGB(200, 120, 170),
				ToggleToggled = Color3.fromRGB(0, 0, 0),
				SliderRail = Color3.fromRGB(200, 120, 170),
				DropdownFrame = Color3.fromRGB(200, 160, 180),
				DropdownHolder = Color3.fromRGB(120, 50, 75),
				DropdownBorder = Color3.fromRGB(90, 40, 55),
				DropdownOption = Color3.fromRGB(200, 120, 170),
				Keybind = Color3.fromRGB(200, 120, 170),
				Input = Color3.fromRGB(200, 120, 170),
				InputFocused = Color3.fromRGB(20, 10, 30),
				InputIndicator = Color3.fromRGB(170, 150, 190),
				Dialog = Color3.fromRGB(120, 50, 75),
				DialogHolder = Color3.fromRGB(95, 40, 60),
				DialogHolderLine = Color3.fromRGB(90, 35, 55),
				DialogButton = Color3.fromRGB(120, 50, 75),
				DialogButtonBorder = Color3.fromRGB(155, 90, 115),
				DialogBorder = Color3.fromRGB(100, 70, 90),
				DialogInput = Color3.fromRGB(135, 55, 80),
				DialogInputLine = Color3.fromRGB(190, 160, 180),
				Text = Color3.fromRGB(240, 240, 240),
				SubText = Color3.fromRGB(170, 170, 170),
				Hover = Color3.fromRGB(200, 120, 170),
				HoverChange = 0.04,
			}
		end,
	}
	do
		local ab, ac, ad, ae, af, ag, ah, aj, c, e, f, g, h, i, j, k =
			task,
			setmetatable,
			error,
			newproxy,
			getmetatable,
			next,
			table,
			unpack,
			coroutine,
			script,
			type,
			require,
			pcall,
			getfenv,
			setfenv,
			rawget
		local l, m, n, o, p, s, t, u, v, w, x =
			ah.insert, ah.remove, ah.freeze or function(l)
				return l
			end, ab and ab.defer or function(l, ...)
				local m = c.create(l)
				c.resume(m, ...)
				return m
			end, "0.0.0-venv", {}, {}, {}, {}, {}, {}
		local y, z =
			{
				GetChildren = function(y)
					local z, A = x[y], {}
					for B in ag, z do
						l(A, B)
					end
					return A
				end,
				FindFirstChild = function(y, z)
					if not z then
						ad("Argument 1 missing or nil", 2)
					end
					for A in ag, x[y] do
						if A.Name == z then
							return A
						end
					end
					return
				end,
				GetFullName = function(y)
					local z, A = y.Name, y.Parent
					while A do
						z = A.Name .. "." .. z
						A = A.Parent
					end
					return "VirtualEnv." .. z
				end,
			}, {}
		for A, B in ag, y do
			z[A] = function(C, ...)
				if not x[C] then
					ad("Expected ':' not '.' calling member function " .. A, 1)
				end
				return B(C, ...)
			end
		end
		local C = function(C, D, E)
			local F, G, H, I, J =
				ac({}, { __mode = "k" }), function(F)
					ad(F .. " is not a valid (virtual) member of " .. C .. ' "' .. D .. '"', 1)
				end, function(F)
					ad("Unable to assign (virtual) property " .. F .. ". Property is read only", 1)
				end, (ae(true))
			local K = af(I)
			K.__index = function(L, M)
				if M == "ClassName" then
					return C
				elseif M == "Name" then
					return D
				elseif M == "Parent" then
					return E
				elseif C == "StringValue" and M == "Value" then
					return J
				else
					local N = z[M]
					if N then
						return N
					end
				end
				for N in ag, F do
					if N.Name == M then
						return N
					end
				end
				G(M)
			end
			K.__newindex = function(L, M, N)
				if M == "ClassName" then
					H(M)
				elseif M == "Name" then
					D = N
				elseif M == "Parent" then
					if N == I then
						return
					end
					if E ~= nil then
						x[E][I] = nil
					end
					E = N
					if N ~= nil then
						x[N][I] = true
					end
				elseif C == "StringValue" and M == "Value" then
					J = N
				else
					G(M)
				end
			end
			K.__tostring = function()
				return D
			end
			x[I] = F
			if E ~= nil then
				x[E][I] = true
			end
			return I
		end
		local function D(E, F)
			local G, H, I, J = E[1], E[2], E[3], E[4]
			local K = m(I, 1)
			local L = C(H, K, F)
			s[G] = L
			if I then
				for M, N in ag, I do
					L[M] = N
				end
			end
			if J then
				for M, N in ag, J do
					D(N, L)
				end
			end
			return L
		end
		local E = {}
		for F, G in ag, a do
			l(E, D(G))
		end
		for H, I in ag, aa do
			local J = s[H]
			t[J] = I
			local K = J.ClassName
			if K == "LocalScript" or K == "Script" then
				l(v, J)
			end
		end
		local J = function(J)
			local K, L = J.ClassName, u[J]
			if L and K == "ModuleScript" then
				return aj(L)
			end
			local M = t[J]
			if not M then
				return
			end
			if K == "LocalScript" or K == "Script" then
				M()
				return
			else
				local N = { M() }
				u[J] = N
				return aj(N)
			end
		end
		function b(K)
			local L = s[K]
			local M = t[L]
			if not M then
				return
			end
			local N, O, P, Q, R, S, T =
				false, n({
					Version = p,
					Script = e,
					Shared = w,
					GetScript = function()
						return e
					end,
					GetShared = function()
						return w
					end,
				}), L, function(N, ...)
					if x[N] and N.ClassName == "ModuleScript" and t[N] then
						return J(N)
					end
					return g(N, ...)
				end
			local U, V =
				function(U, ...)
					if not N then
						T()
					end
					if f(U) == "number" and U >= 0 then
						if U == 0 then
							return S
						else
							U = U + 1
							local V, W = h(i, U)
							if V and W == R then
								return S
							end
						end
					end
					return i(U, ...)
				end, function(U, V, ...)
					if not N then
						T()
					end
					if f(U) == "number" and U >= 0 then
						if U == 0 then
							return j(S, V)
						else
							U = U + 1
							local W, X = h(i, U)
							if W and X == R then
								return j(S, V)
							end
						end
					end
					return j(U, V, ...)
				end
			function T()
				R = i(0)
				local W = { maui = O, script = P, require = Q, getfenv = U, setfenv = V }
				S = ac({}, {
					__index = function(X, Y)
						local Z = k(S, Y)
						if Z ~= nil then
							return Z
						end
						local _ = W[Y]
						if _ ~= nil then
							return _
						end
						return R[Y]
					end,
				})
				j(M, S)
				N = true
			end
			return O, P, Q, U, V
		end
		for K, L in ag, v do
			o(J, L)
		end
		do
			local M
			for N, O in ag, E do
				if O.ClassName == "ModuleScript" and O.Name == "MainModule" then
					M = O
					break
				end
			end
			if M then
				return J(M)
			end
		end
	end
end

local function CreateFluent(): (any?, string?)
	local Loaded, Library = pcall(LoadUpstream)

	if not Loaded then
		return nil, tostring(Library)
	end

	return AdaptFluent(Library), nil
end

local PendingResume = getgenv().UnnamedScriptResumePending
getgenv().UnnamedScriptResumePending = nil
local StartupOptions = { Resume = PendingResume }
local FarmSettings = table.clone(FarmSettingsDefaults)

for SettingName, SavedSetting in pairs(PendingResume and PendingResume.FarmSettings or {}) do
	FarmSettings[SettingName] = SavedSetting
end

if typeof(FarmSettings.StopKey) == "string" then
	FarmSettings.StopKey = Enum.KeyCode[FarmSettings.StopKey]
end

if typeof(FarmSettings.ToggleKey) == "string" then
	FarmSettings.ToggleKey = Enum.KeyCode[FarmSettings.ToggleKey]
end

type Candidate = {
	Pack: number,
	Position: Vector3,
	Distance: number,
	Health: number,
	Names: { string },
	Models: { Instance },
	Score: number,
	Boss: boolean,
	SpawnObject: boolean,
	Healer: boolean,
	Spawner: boolean,
	Summoned: boolean,
	Immune: boolean,
	Regenerating: boolean,
	Shielded: boolean,
	BossHealthRatio: number,
	MemberCount: number,
	SummonerPack: number?,
}
type Job = {
	QuestId: string?,
	Kind: string,
	World: string?,
	MissionId: string?,
	EnemyId: string?,
	NpcId: string?,
	SpotId: string?,
	CampId: string?,
	MaterialId: string?,
	CurrencyId: string?,
	DropKind: string?,
	DropChance: number?,
	DropAmount: number?,
	RaidId: string?,
	TowerId: string?,
	RaidTier: number?,
}

local function CreateFarmSession(): (any?, string?)
	if game.GameId ~= FarmSettings.UniverseId then
		return nil, "This file targets Anime Champions X (10778033190)"
	end

	if typeof(getgenv) ~= "function" then
		return nil, "Potassium getgenv unavailable"
	end

	local Environment = getgenv()
	local Previous = Environment["Unnamed Script"]

	if typeof(Previous) == "table" and typeof(Previous.UnloadScript) == "function" then
		local PreviousSessionUnloaded, Removed, Message = pcall(Previous.UnloadScript)

		if not PreviousSessionUnloaded or not Removed then
			return nil, "Previous session teardown failed: " .. tostring(Message or Removed)
		end
	end

	local Players = game:GetService("Players")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	local CollectionService = game:GetService("CollectionService")
	local HttpService = game:GetService("HttpService")
	local LocalPlayer = Players.LocalPlayer

	if not LocalPlayer then
		return nil, "LocalPlayer unavailable"
	end

	local ClientServices = ReplicatedStorage:FindFirstChild("Client")

	ClientServices = ClientServices and ClientServices:FindFirstChild("services")
	if not ClientServices then
		return nil, "Anime Champions X client services unavailable"
	end

	local Modules = {}

	local function RequireClientModule(ModuleName: string, Target: Instance?): (any?, string?)
		if not Target or not Target.Parent then
			return nil, "Missing module: " .. ModuleName
		end

		local ClientModuleLoaded, ClientModule = pcall(require, Target)

		if not ClientModuleLoaded then
			return nil, ModuleName .. ": " .. tostring(ClientModule)
		end

		Modules[ModuleName] = ClientModule
		return ClientModule, nil
	end

	local Required = {
		Fusion = ReplicatedStorage.Packages.Fusion,
		Network = ReplicatedStorage.Network,
		World = ReplicatedStorage.Shared.ecs.world,
		Components = ReplicatedStorage.Shared.Components,
		Packs = ReplicatedStorage.Shared.combat.Packs,
		Replicator = ReplicatedStorage.Client.replicator,
		Quests = ReplicatedStorage.Config.Quests,
		QuestLogic = ReplicatedStorage.Shared.QuestLogic,
		QuestGo = ReplicatedStorage.Shared.QuestGo,
		Overworld = ReplicatedStorage.Config.OverworldMode,
		Bosses = ReplicatedStorage.Config.Bosses,
		Missions = ReplicatedStorage.Config.Missions,
		Repairs = ReplicatedStorage.Config.Repairs,
		RepairRules = ReplicatedStorage.Shared.RepairRules,
		Ranking = ReplicatedStorage.Shared.ChampionRanking,
		CharacterClasses = ReplicatedStorage.Config.CharacterClasses,
		ElementConfig = ReplicatedStorage.Config.ElementConfig,
		CharacterDefs = ReplicatedStorage.Shared.CharacterDefs,
		ItemDefs = ReplicatedStorage.Shared.ItemDefs,
		EnemyDrops = ReplicatedStorage.Shared.EnemyDrops,
		LevelConfig = ReplicatedStorage.Config.LevelConfig,
		LevelCap = ReplicatedStorage.Shared.ChampionLevelCap,
		EvolveRules = ReplicatedStorage.Shared.EvolveRules,
		ChampionRules = ReplicatedStorage.Shared.ChampionRules,
		ChampionConfig = ReplicatedStorage.Config.ChampionConfig,
		ShinyRules = ReplicatedStorage.Shared.ShinyTransferRules,
		TraitDefs = ReplicatedStorage.Shared.TraitDefs,
		Recipes = ReplicatedStorage.Config.CraftingRecipes,
		BannerConfig = ReplicatedStorage.Config.BannerConfig,
		RaidRun = ReplicatedStorage.Config.RaidRun,
		TowerMode = ReplicatedStorage.Config.TowerMode,
		RaidRunRules = ReplicatedStorage.Shared.RaidRunRules,
		CombatConfig = ReplicatedStorage.Config.CombatConfig,
		ChestClaimants = ReplicatedStorage.Shared.ChestClaimants,
		QuestItems = ReplicatedStorage.Config.QuestItems,
		PlayerData = ClientServices.ClientDataService,
		Context = ClientServices.ClientQuestContext,
		Abilities = ClientServices.ClientChampionAbilityService,
		Roster = ClientServices.ClientRosterService,
		Lobby = ClientServices.ClientLobbyService,
		Travel = ClientServices.ClientOverworldTravelService,
		Results = ClientServices.ClientMatchResultsService,
		Offers = ClientServices.ClientRaidOfferService,
		Globals = ClientServices.ClientUIService.UIGlobals,
		UI = ClientServices.ClientUIService,
		HubWarp = ClientServices.ClientHubWarpService,
		NpcModels = ReplicatedStorage.Client.npc.NpcModels,
		MilestoneLogic = ReplicatedStorage.Shared.MilestoneLogic,
		DiscoveryRewards = ReplicatedStorage.Shared.DiscoveryRewards,
		SeasonLogic = ReplicatedStorage.Shared.SeasonPassLogic,
		Season = ClientServices.ClientSeasonLiveService,
		Npc = ClientServices.ClientNpcService,
		Dialogue = ClientServices.ClientDialogueService,
		Merchants = ReplicatedStorage.Config.MerchantCatalog,
		Boosts = ClientServices.ClientBoostService,
		Countdown = ReplicatedStorage.Shared.CountdownPack,
	}

	for ModuleName, Target in pairs(Required) do
		local ClientModule, Message = RequireClientModule(ModuleName, Target)

		if not ClientModule then
			return nil, Message
		end
	end

	local Peek = Modules.Fusion.peek

	if Peek(Modules.PlayerData.Status) ~= "ready" then
		local Waiting = coroutine.running()
		local Settled = false
		local Waiter = task.defer(function(): ()
			local PlayerDataLoaded, Error = pcall(Modules.PlayerData.WaitUntilReady)

			if Settled then
				return
			end

			Settled = true
			task.spawn(Waiting, PlayerDataLoaded, Error)
		end)

		task.delay(45, function(): ()
			if Settled then
				return
			end

			Settled = true
			pcall(task.cancel, Waiter)
			task.spawn(Waiting, false, "Data service readiness timed out")
		end)
		local PlayerDataLoaded, Error = coroutine.yield()

		if not PlayerDataLoaded then
			return nil, tostring(Error)
		end
	end

	local Network = Modules.Network
	local World = Modules.World
	local Components = Modules.Components
	local Packs = Modules.Packs
	local SummonActions = {
		[Components.ActionCoffinHatch] = true,
		[Components.ActionSummonCoffin] = true,
		[Components.ActionDeployPhone] = true,
		[Components.ActionEarlyDeployPhone] = true,
		[Components.ActionBackupDeployPhone] = true,
		[Components.ActionSummonReinforcements] = true,
		[Components.ActionQueenAntSummon] = true,
		[Components.ActionCurseKingSummon] = true,
		[Components.ActionCurseSpiritSummon] = true,
	}
	local HealActions = {
		[Components.ActionTeamHeal] = true,
		[Components.ActionHealingJutsu] = true,
		[Components.ActionMedkitThrow] = true,
		[Components.ActionSnakeHeal] = true,
		[Components.ActionKunoichiHeal] = true,
	}
	local State = {
		Enabled = false,
		Destroyed = false,
		Busy = false,
		Recovering = false,
		RetreatUntil = 0,
		RetreatCount = 0,
		RaidRetreats = 0,
		LastRetreatReason = "",
		TeamHealthRatio = nil :: number?,
		AliveChampions = 0,
		FightPack = nil :: number?,
		FightWindowAt = 0,
		FightTeamRatio = 0,
		FightEnemyHealth = 0,
		EncounterTargetAt = 0,
		EncounterReason = "",
		EncounterSwitches = 0,
		ResetCount = 0,
		Status = "Disabled",
		LastError = "",
		StartedAt = 0,
		ElapsedBefore = 0,
		Queued = false,
		Runs = 0,
		LastRun = "",
		ResultSnapshot = nil,
		TowerClaimedRunId = nil,
		LastRaidBaseId = "",
		LastRaidWildcardId = "",
		LastRaidAction = "",
		CardChoice = "",
		DirectorChoice = "",
		DirectorReason = "",
		ProgressionAction = "",
		RaidWins = 0,
		RaidLosses = 0,
		RaidStartedAt = 0,
		LastRaidSeconds = 0,
		ResultReceivedAt = 0,
		RaidChestRequestedAt = 0,
		AdaptiveTier = FarmSettings.RaidTier,
		RaidTierRecords = {},
		RaidTierReviewedAt = 0,
		LastRaidTier = 0,
		ProgressionGoal = nil,
		ProgressionPurchase = nil,
		FailureMemory = {},
		BossReadyAt = {} :: { [string]: number },
		UnavailableUntil = {} :: { [string]: number },
		Orders = 0,
		GoldSpent = 0,
		Pulls = 0,
		MaterialsUsed = 0,
		CurrencyRoute = nil :: Job?,
		CurrencyRouteAt = 0,
		CurrencyEarnedAtStart = 0,
		CurrencyStartedAt = 0,
		CurrencyLastEarned = 0,
		CurrencyLastAt = 0,
		CurrencyRates = {} :: { [string]: { Earned: number, Seconds: number, LastAt: number } },
		CurrencyMissionUntil = {} :: { [string]: number },
		CurrencyMissionRunCount = 0,
		CurrencyReadFailures = {} :: { [string]: boolean },
		MerchantSpent = 0,
		KeyChests = 0,
		RaidChestRequests = 0,
		Target = nil :: Candidate?,
		TargetHealth = 0,
		TargetChangedAt = 0,
		Job = nil :: Job?,
		Connections = {} :: { RBXScriptConnection },
		Cooldowns = {} :: { [string]: number },
		Skipped = {} :: { [number]: number },
		History = {} :: { string },
		Webhook = {
			Pending = {},
			LastMaterialCount = {},
			Sending = false,
			Sent = 0,
			Failed = 0,
			LastError = "",
			NextAt = 0,
			Epoch = 0,
			LastProgressAt = os.clock(),
		},
		Features = {
			Combat = false,
			SmartRetreat = false,
			SmartTarget = false,
			Abilities = false,
			Quests = false,
			Rewards = false,
			Loot = false,
			ContinueRuns = false,
			Repairs = false,
			EquipBest = false,
			Summon = false,
			Feed = false,
			Evolve = false,
			Craft = false,
			Traits = false,
			Ascend = false,
			Shiny = false,
			Dismantle = false,
			Boosters = false,
			Merchant = false,
			ProgressionSpend = false,
			Upgrades = false,
			AutoProgression = false,
		},
		Worker = nil :: thread?,
		Snapshot = {} :: { Candidate },
	}
	local ScriptSession = { FarmSettings = FarmSettings, State = State }
	local Window = nil
	local Fluent = nil
	local ActivityParagraph = nil
	local TowerProgressParagraph = nil
	local ErrorParagraph = nil
	local SessionParagraph = nil
	local DecisionParagraph = nil
	local UpgradeParagraph = nil
	local GoalPurchaseParagraph = nil
	local RaidRecordParagraph = nil
	local MaterialProgressParagraph = nil
	local SpendingParagraph = nil
	local WebhookStatusParagraph = nil
	local CurrencyParagraph = nil
	local IncomeParagraph = nil
	local RetreatStatusParagraph = nil
	local RetreatProfileParagraph = nil
	local EncounterProfileParagraph = nil
	local EncounterTargetParagraph = nil
	local AutomationToggle = nil
	local Toggles = {}
	local SuppressCallbacks = false
	local RetreatProfiles = {
		Conservative = {
			Health = 0.45,
			Resume = 0.85,
			WindowSeconds = 10,
			TeamLoss = 0.12,
			EnemyProgress = 0.06,
			PauseSeconds = 5,
			RaidHealth = 0.35,
			RaidLimit = 2,
			SkipSeconds = 20,
		},
		Balanced = {
			Health = 0.3,
			Resume = 0.75,
			WindowSeconds = 12,
			TeamLoss = 0.2,
			EnemyProgress = 0.05,
			PauseSeconds = 3,
			RaidHealth = 0.25,
			RaidLimit = 1,
			SkipSeconds = 12,
		},
		Aggressive = {
			Health = 0.15,
			Resume = 0.55,
			WindowSeconds = 18,
			TeamLoss = 0.3,
			EnemyProgress = 0.03,
			PauseSeconds = 2,
			RaidHealth = 0.15,
			RaidLimit = 1,
			SkipSeconds = 8,
		},
	}
	local EncounterProfiles = {
		Balanced = {
			FinishHealth = 0.2,
			TeamPressure = 0.45,
			AddCount = 2,
			Radius = 160,
			SwitchSeconds = 1.5,
			Coffins = true,
			Healers = true,
			Summons = true,
		},
		["Boss rush"] = {
			FinishHealth = 1,
			TeamPressure = 0.2,
			AddCount = 99,
			Radius = 100,
			SwitchSeconds = 1,
			Coffins = false,
			Healers = false,
			Summons = false,
		},
		Survival = {
			FinishHealth = 0.1,
			TeamPressure = 0.7,
			AddCount = 1,
			Radius = 220,
			SwitchSeconds = 1,
			Coffins = true,
			Healers = true,
			Summons = true,
		},
	}

	local function ReadRetreatProfile(): any
		if FarmSettings.RetreatPreset ~= "Custom" then
			return RetreatProfiles[FarmSettings.RetreatPreset] or RetreatProfiles.Balanced
		end

		return {
			Health = FarmSettings.RecoveryHealth,
			Resume = math.clamp(math.max(FarmSettings.ResumeHealth, FarmSettings.RecoveryHealth + 0.05), 0, 1),
			WindowSeconds = FarmSettings.RetreatWindowSeconds,
			TeamLoss = FarmSettings.RetreatTeamLoss,
			EnemyProgress = FarmSettings.RetreatEnemyProgress,
			PauseSeconds = FarmSettings.RetreatPauseSeconds,
			RaidHealth = FarmSettings.RaidRetreatHealth,
			RaidLimit = FarmSettings.RaidRetreatLimit,
			SkipSeconds = FarmSettings.RetreatSkipSeconds,
		}
	end

	local function ReadEncounterProfile(): any
		if FarmSettings.EncounterPreset ~= "Custom" then
			return EncounterProfiles[FarmSettings.EncounterPreset] or EncounterProfiles.Balanced
		end

		return {
			FinishHealth = math.clamp(FarmSettings.EncounterFinishHealth, 0, 1),
			TeamPressure = math.clamp(FarmSettings.EncounterTeamPressure, 0, 1),
			AddCount = math.max(1, FarmSettings.EncounterAddCount),
			Radius = math.max(30, FarmSettings.EncounterRadius),
			SwitchSeconds = math.max(0, FarmSettings.EncounterSwitchSeconds),
			Coffins = FarmSettings.EncounterCoffins,
			Healers = FarmSettings.EncounterHealers,
			Summons = FarmSettings.EncounterSummons,
		}
	end

	local function RecordSessionMessage(Message: string): ()
		table.insert(State.History, string.format("%s  %s", os.date("%H:%M:%S"), Message))
		if #State.History > 60 then
			table.remove(State.History, 1)
		end
	end

	local function ReadWebhookMention(EventId: string): (string, string)
		local AllowedMentions = '{"parse":[]}'

		if not table.find(FarmSettings.WebhookPingEvents or {}, EventId) then
			return "", AllowedMentions
		end

		local Mode = FarmSettings.WebhookPingMode
		if Mode == "Everyone" or Mode == "Here" then
			return Mode == "Everyone" and "@everyone " or "@here ", '{"parse":["everyone"]}'
		end

		local Id = Mode == "User" and FarmSettings.WebhookUserId or FarmSettings.WebhookRoleId
		if typeof(Id) ~= "string" or not string.match(Id, "^%d+$") then
			return "", AllowedMentions
		end

		if Mode == "User" then
			return "<@" .. Id .. "> ", '{"parse":[],"users":["' .. Id .. '"]}'
		end

		if Mode == "Role" then
			return "<@&" .. Id .. "> ", '{"parse":[],"roles":["' .. Id .. '"]}'
		end

		return "", AllowedMentions
	end

	local function IsDiscordWebhookUrl(Url: any): boolean
		return typeof(Url) == "string"
			and (
				string.match(Url, "^https://discord%.com/api/webhooks/%d+/%S+$") ~= nil
				or string.match(Url, "^https://discordapp%.com/api/webhooks/%d+/%S+$") ~= nil
			)
	end

	local function SendQueuedWebhooks(): ()
		local Epoch = State.Webhook.Epoch

		while
			#State.Webhook.Pending > 0
			and FarmSettings.WebhookEnabled
			and not State.Destroyed
			and State.Webhook.Epoch == Epoch
		do
			local Notice = table.remove(State.Webhook.Pending, 1)
			local WaitSeconds = math.max(0, State.Webhook.NextAt - os.clock())

			if WaitSeconds > 0 then
				task.wait(WaitSeconds)
			end

			if not FarmSettings.WebhookEnabled or State.Destroyed or State.Webhook.Epoch ~= Epoch then
				break
			end

			local Ping, AllowedMentions = ReadWebhookMention(Notice.EventId)
			local Encoded, MessageJson = pcall(
				HttpService.JSONEncode,
				HttpService,
				string.sub(Ping .. "**" .. Notice.Title .. "**\n" .. Notice.Text, 1, 1900)
			)

			if not Encoded then
				State.Webhook.Failed += 1
				State.Webhook.LastError = "Message could not be encoded: " .. tostring(MessageJson)
				continue
			end

			local Body = '{"content":'
				.. MessageJson
				.. ',"username":"Unnamed Script","allowed_mentions":'
				.. AllowedMentions
				.. "}"

			local Attempts = 0
			local Delivered = false
			while
				Attempts < 3
				and FarmSettings.WebhookEnabled
				and not State.Destroyed
				and State.Webhook.Epoch == Epoch
			do
				Attempts += 1
				local Sent, Reply = pcall(request, {
					Url = FarmSettings.WebhookUrl,
					Method = "POST",
					Headers = { ["Content-Type"] = "application/json" },
					Body = Body,
				})
				local Code = Sent and typeof(Reply) == "table" and Reply.StatusCode or nil

				if Sent and typeof(Reply) == "table" and (Code == 200 or Code == 204) then
					Delivered = true
					break
				end

				if Code == 429 and Attempts < 3 then
					local Decoded, Limit = pcall(HttpService.JSONDecode, HttpService, Reply.Body or "")
					local RetrySeconds = Decoded and typeof(Limit) == "table" and tonumber(Limit.retry_after) or 3

					task.wait(math.clamp(RetrySeconds or 3, 1, 60))
				elseif Attempts < 3 and (not Code or Code >= 500) then
					task.wait(3)
				else
					State.Webhook.LastError = Sent and "Send failed: HTTP " .. tostring(Code or "unknown")
						or "Network request failed"
					break
				end
			end

			State.Webhook.NextAt = os.clock() + math.max(1, FarmSettings.WebhookSeconds or 2)
			if Delivered then
				State.Webhook.Sent += 1
				State.Webhook.LastError = ""
			else
				State.Webhook.Failed += 1
				if State.Webhook.LastError == "" then
					State.Webhook.LastError = "Report could not be delivered"
				end
			end
		end

		State.Webhook.Sending = false
		if #State.Webhook.Pending > 0 and FarmSettings.WebhookEnabled and not State.Destroyed then
			State.Webhook.Sending = true
			task.spawn(SendQueuedWebhooks)
		end
	end

	local function QueueWebhookReport(EventId: string, Title: string, Message: string): (boolean?, string?)
		if not FarmSettings.WebhookEnabled then
			return false, nil
		end

		if EventId ~= "Test" and not (FarmSettings.WebhookEvents or {})[EventId] then
			return false, nil
		end

		if not IsDiscordWebhookUrl(FarmSettings.WebhookUrl) then
			State.Webhook.LastError = "Enter a Discord webhook URL"
			return nil, State.Webhook.LastError
		end

		if typeof(request) ~= "function" then
			State.Webhook.LastError = "Executor request is unavailable"
			return nil, State.Webhook.LastError
		end

		if #State.Webhook.Pending >= 30 then
			State.Webhook.Failed += 1
			State.Webhook.LastError = "Too many reports waiting to send"
			return nil, State.Webhook.LastError
		end

		table.insert(State.Webhook.Pending, {
			EventId = EventId,
			Title = Title,
			Text = string.sub(Message, 1, 1600),
		})
		if not State.Webhook.Sending then
			State.Webhook.Sending = true
			task.spawn(SendQueuedWebhooks)
		end

		return true, nil
	end

	local function SummarizeRunRewards(Snapshot: any): string
		local Rewards = {}

		for _, Reward in ipairs(Snapshot.rewards or {}) do
			if Reward.itemId and Reward.amount then
				table.insert(Rewards, tostring(Reward.amount) .. " " .. tostring(Reward.itemId))
			end
		end

		return #Rewards > 0 and table.concat(Rewards, ", ") or "No listed rewards"
	end

	local RewardTitles = {
		ClaimDailyBonus = "Daily bonus claimed",
		ClaimAllMilestones = "Milestones claimed",
		ClaimAllDiscoveries = "Discoveries claimed",
		ClaimFreeProduct = "Free reward claimed",
		ClaimAllSeasonPass = "Season rewards claimed",
		ClaimSeasonRepeatable = "Season reward claimed",
	}

	local function RecordRunResult(RunCounts: any, Snapshot: any): boolean
		if
			not Snapshot
			or Snapshot.status == "ongoing"
			or typeof(Snapshot.runId) ~= "string"
			or RunCounts.LastRun == Snapshot.runId
		then
			return false
		end

		RunCounts.LastRun = Snapshot.runId
		RunCounts.Runs += 1
		return true
	end

	local function RecordFarmError(Message: string): ()
		local Changed = State.LastError ~= Message

		State.LastError = Message
		RecordSessionMessage(Message)
		if Changed then
			QueueWebhookReport("Errors", "Automation error", Message)
		end
	end

	local function ReadPlayerField(PlayerField: string): any
		local Source = Modules.PlayerData.Fusion[PlayerField]

		return Source and Peek(Source) or nil
	end

	local function FormatRaidRerollBalance(): string
		local InventoryRead, Inventory = pcall(ReadPlayerField, "Items")

		if not InventoryRead or typeof(Inventory) ~= "table" then
			return "Raid medals unavailable | Rerolls unavailable"
		end

		local MedalCount = math.max(0, math.floor(tonumber(Inventory.raid_medal) or 0))
		local TokenCount = math.max(0, math.floor(tonumber(Inventory.trait_tokens) or 0))
		local MerchantRead, RaidMerchant = pcall(Modules.Merchants.get, "RaidMerchant")

		if MerchantRead and typeof(RaidMerchant) == "table" and typeof(RaidMerchant.offers) == "table" then
			for _, Offer in ipairs(RaidMerchant.offers) do
				local Price = tonumber(Offer.price)
				local PackSize = tonumber(Offer.packSize) or 1

				if Offer.itemId == "trait_tokens" and Price and Price > 0 and PackSize > 0 then
					local MedalRerolls = math.floor(MedalCount / Price) * PackSize

					return string.format(
						"Raid medals %d | Rerolls %d owned + %d from medals = %d potential (%d medals for %d)",
						MedalCount,
						TokenCount,
						MedalRerolls,
						TokenCount + MedalRerolls,
						Price,
						PackSize
					)
				end
			end
		end

		return string.format("Raid medals %d | Rerolls %d owned | rate unavailable", MedalCount, TokenCount)
	end

	local function ReadTeamScore(): number
		local Champions = ReadPlayerField("Champions") or {}
		local TeamScore = 0

		for _, Uid in ipairs(ReadPlayerField("EquippedChampions") or {}) do
			local Champion = Champions[Uid]

			if Champion then
				local Ranked, Score = pcall(Modules.Ranking.score, Champion)

				if Ranked and typeof(Score) == "number" then
					TeamScore += Score
				end
			end
		end

		return TeamScore
	end

	local function ObjectiveKey(FarmObjective: Job): string
		return table.concat({
			FarmObjective.Kind,
			FarmObjective.Kind == "mission" and "" or FarmObjective.World or "",
			FarmObjective.MissionId or FarmObjective.EnemyId or FarmObjective.CampId or FarmObjective.RaidId or "",
		}, ":")
	end

	local function RecordObjectiveFailure(FarmObjective: Job, Reason: string): ()
		local Key = ObjectiveKey(FarmObjective)
		local Previous = State.FailureMemory[Key]
		local TeamScore = ReadTeamScore()
		local Improved = Previous and Previous.TeamScore > 0 and TeamScore > Previous.TeamScore * 1.15
		local FailureCount = Improved and 1 or (Previous and Previous.Count or 0) + 1
		local FirstWait = FarmObjective.Kind == "mission" and math.max(900, FarmSettings.FailureWaitSeconds)
			or FarmSettings.FailureWaitSeconds
		local WaitSeconds = math.min(FarmSettings.FailureMaximumSeconds, FirstWait * 2 ^ math.min(FailureCount - 1, 8))

		State.FailureMemory[Key] = {
			Count = FailureCount,
			Until = os.time() + WaitSeconds,
			TeamScore = TeamScore,
			Reason = Reason,
			LastAt = os.time(),
		}
		RecordSessionMessage(string.format("%s paused for %ds: %s", Key, WaitSeconds, Reason))
	end

	local function ObjectivePaused(FarmObjective: Job): (boolean, string?)
		local Key = ObjectiveKey(FarmObjective)
		local Failure = State.FailureMemory[Key]

		if not Failure then
			return false, nil
		end

		if Failure.TeamScore > 0 and ReadTeamScore() > Failure.TeamScore * 1.15 then
			State.FailureMemory[Key] = nil
			return false, nil
		end

		if Failure.Until <= os.time() then
			return false, nil
		end

		return true, Failure.Reason
	end

	local function ClearObjectiveFailure(FarmObjective: Job): ()
		State.FailureMemory[ObjectiveKey(FarmObjective)] = nil
	end

	local function RaidCooldownSeconds(): number
		local EndsAt = ReadPlayerField("RaidCooldownEndsAt")

		if typeof(EndsAt) ~= "number" or EndsAt ~= EndsAt then
			return 0
		end

		return math.max(0, EndsAt - workspace:GetServerTimeNow())
	end

	local function RaidTeamAllowed(RaidOffer: any): boolean
		local Wildcard = Modules.RaidRun.getWildcard(RaidOffer.wildcardId)

		if not Wildcard then
			return false
		end

		local BannedClasses = {}

		for _, Modifier in ipairs(Wildcard.modifiers or {}) do
			if Modifier.kind == "classBan" then
				BannedClasses[Modifier.class] = true
			end
		end

		if not next(BannedClasses) then
			return true
		end

		local Champions = ReadPlayerField("Champions") or {}

		for _, Uid in ipairs(ReadPlayerField("EquippedChampions") or {}) do
			local Champion = Champions[Uid]

			if Champion and BannedClasses[Modules.CharacterDefs.get(Champion.id).class] then
				return false
			end
		end

		return true
	end

	local function ReadRaidChestRewards(BaseId: string, Tier: number): { [string]: number }
		local RewardsRead, Rewards = pcall(Modules.RaidRun.chestAmounts, BaseId, Tier)
		local Amounts = {}

		if not RewardsRead or typeof(Rewards) ~= "table" then
			RecordFarmError("Raid chest estimate: " .. tostring(Rewards))
			return Amounts
		end

		for _, Reward in ipairs(Rewards) do
			if typeof(Reward.itemId) == "string" and typeof(Reward.amount) == "number" then
				Amounts[Reward.itemId] = (Amounts[Reward.itemId] or 0) + Reward.amount
			end
		end

		return Amounts
	end

	local function RaidTierReturn(BaseId: string, Tier: number): number
		if BaseId == "" then
			return 0
		end

		local Rewards = ReadRaidChestRewards(BaseId, Tier)
		local Weights = FarmSettings.RaidRewardWeights
		local Record = State.RaidTierRecords[tostring(Tier)]

		if Record and Record.Wins > 0 and Record.Gems + Record.Medals + Record.TraitTokens > 0 then
			Rewards = {
				gems = Record.Gems > 0 and Record.Gems / Record.Wins or Rewards.gems,
				raid_medal = Record.Medals > 0 and Record.Medals / Record.Wins or Rewards.raid_medal,
				trait_tokens = Record.TraitTokens > 0 and Record.TraitTokens / Record.Wins or Rewards.trait_tokens,
			}
		end

		local RewardScore = (Rewards.gems or 0) * (Weights.Gems or 0)
			+ (Rewards.raid_medal or 0) * (Weights.Medals or 0)
			+ (Rewards.trait_tokens or 0) * (Weights.TraitTokens or 0)
		local Attempts = Record and Record.Attempts or 0
		local Wins = Record and Record.Wins or 0
		local WinChance = (Wins + 1) / (Attempts + 2)
		local AverageSeconds = Attempts > 0 and Record.Seconds / Attempts or 240
		local CycleSeconds = math.max(240, AverageSeconds)

		return RewardScore * WinChance * 3600 / CycleSeconds
	end

	local function SelectRewardTier(BaseId: string, OpenedTier: number): number
		if BaseId == "" then
			return State.AdaptiveTier
		end

		local HighestTier = math.clamp(FarmSettings.RaidTier, 1, OpenedTier)
		local CurrentTier = math.clamp(State.AdaptiveTier, 1, HighestTier)
		local CurrentRecord = State.RaidTierRecords[tostring(CurrentTier)]
		local HigherTier = CurrentTier + 1

		if HigherTier <= HighestTier and CurrentRecord and CurrentRecord.Wins >= 3 then
			local HigherRecord = State.RaidTierRecords[tostring(HigherTier)]
			local Reviewed = not HigherRecord
				or (
					os.time() - (HigherRecord.LastLossAt or 0) >= FarmSettings.RaidReviewSeconds
					and ReadTeamScore() > (HigherRecord.TeamScore or 0) * 1.15
				)

			if Reviewed and os.time() - State.RaidTierReviewedAt >= FarmSettings.RaidReviewSeconds then
				State.RaidTierReviewedAt = os.time()
				return HigherTier
			end
		end

		local BestTier = CurrentTier
		local BestReturn = RaidTierReturn(BaseId, CurrentTier)

		for Tier = math.max(1, CurrentTier - 1), math.min(HighestTier, CurrentTier + 1) do
			local Record = State.RaidTierRecords[tostring(Tier)]

			if Tier > CurrentTier and (not Record or Record.Attempts == 0) then
				continue
			end

			local ReturnPerHour = RaidTierReturn(BaseId, Tier)

			if ReturnPerHour > BestReturn * 1.05 then
				BestTier = Tier
				BestReturn = ReturnPerHour
			end
		end

		return BestTier
	end

	local function RecordRaidTierOutcome(Snapshot: any): ()
		if Snapshot.status ~= "victory" and Snapshot.status ~= "defeat" then
			return
		end

		if typeof(Snapshot.activityId) == "string" then
			local Parsed, Base, ActivityTier = pcall(Modules.RaidRun.parseActivityId, Snapshot.activityId)

			if Parsed and Base and typeof(ActivityTier) == "number" then
				State.LastRaidBaseId = Base.id
				State.LastRaidTier = ActivityTier
			end
		end

		local Tier = State.LastRaidTier > 0 and State.LastRaidTier or State.AdaptiveTier
		local Record = State.RaidTierRecords[tostring(Tier)]
			or {
				Attempts = 0,
				Wins = 0,
				Losses = 0,
				Seconds = 0,
				Gems = 0,
				Medals = 0,
				TraitTokens = 0,
			}
		local Duration = tonumber(Snapshot.clearTimeSeconds) or State.LastRaidSeconds

		Record.Attempts += 1
		Record.Seconds += math.max(1, Duration)
		Record.TeamScore = ReadTeamScore()
		Record.LastAt = os.time()
		if Snapshot.status == "victory" then
			Record.Wins += 1
		elseif Snapshot.status == "defeat" then
			Record.Losses += 1
			Record.LastLossAt = os.time()
		end

		for _, Reward in ipairs(Snapshot.rewards or {}) do
			if Reward.itemId == "gems" then
				Record.Gems += tonumber(Reward.amount) or 0
			elseif Reward.itemId == "raid_medal" then
				Record.Medals += tonumber(Reward.amount) or 0
			elseif Reward.itemId == "trait_tokens" then
				Record.TraitTokens += tonumber(Reward.amount) or 0
			end
		end

		State.RaidTierRecords[tostring(Tier)] = Record
	end

	local function ReservedMaterialCount(MaterialId: string): number
		if FarmSettings.MaterialId == MaterialId then
			return FarmSettings.MaterialTarget
		end

		if FarmSettings.MaterialId == "Selected evolution" then
			local Champion = (ReadPlayerField("Champions") or {})[FarmSettings.Champion]
			local Recipe = Champion and Modules.EvolveRules.recipeFor(Champion.id)

			for _, Requirement in ipairs(Recipe and Recipe.requirements or {}) do
				if Requirement.item_id == MaterialId then
					return Requirement.amount
				end
			end
		end

		return 0
	end

	local function GetGoldReserve(): number
		return math.max(FarmSettings.GoldReserve, ReservedMaterialCount("gold"))
	end

	local function AcquireActionCooldown(ActionName: string, Interval: number): boolean
		local Now = os.clock()

		if Now < (State.Cooldowns[ActionName] or 0) then
			return false
		end

		State.Cooldowns[ActionName] = Now + Interval
		return true
	end

	local function InvokeGameRequest(RemoteName: string, ...: any): (any?, string?)
		local Remote = Network[RemoteName]

		if not Remote or typeof(Remote.InvokeServer) ~= "function" then
			return nil, "Missing remote function: " .. RemoteName
		end

		local RequestCompleted, ServerReply, Message = pcall(Remote.InvokeServer, Remote, ...)

		if not RequestCompleted then
			return nil, RemoteName .. ": " .. tostring(ServerReply)
		end

		if ServerReply == false or ServerReply == nil then
			return nil, RemoteName .. ": " .. tostring(Message or "server declined")
		end

		if typeof(ServerReply) == "table" and ServerReply.success == false then
			return nil, RemoteName .. ": " .. tostring(ServerReply.reason or "server declined")
		end

		if RewardTitles[RemoteName] then
			QueueWebhookReport("Rewards", RewardTitles[RemoteName], "Your rewards were collected")
		end

		return ServerReply, nil
	end

	local function SendGameEvent(RemoteName: string, ...: any): (boolean?, string?)
		local Remote = Network[RemoteName]

		if not Remote or typeof(Remote.FireServer) ~= "function" then
			return nil, "Missing remote event: " .. RemoteName
		end

		local GameEventSent, Message = pcall(Remote.FireServer, Remote, ...)

		if not GameEventSent then
			return nil, RemoteName .. ": " .. tostring(Message)
		end

		return true, nil
	end

	local function FindCharacterRoot(): (BasePart?, string?)
		local Character = LocalPlayer.Character

		if not Character or not Character.Parent then
			return nil, "Waiting for character"
		end

		local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
		local Humanoid = Character:FindFirstChildOfClass("Humanoid")

		if not HumanoidRootPart or not HumanoidRootPart:IsA("BasePart") or not HumanoidRootPart.Parent then
			return nil, "Waiting for HumanoidRootPart"
		end

		if not Humanoid or Humanoid.Health <= 0 then
			return nil, "Waiting for respawn"
		end

		return HumanoidRootPart, nil
	end

	local function ApproachPosition(Position: Vector3, Distance: number): (boolean?, string?)
		local HumanoidRootPart, Message = FindCharacterRoot()

		if not HumanoidRootPart then
			return nil, Message
		end

		local FlatOffset =
			Vector3.new(HumanoidRootPart.Position.X - Position.X, 0, HumanoidRootPart.Position.Z - Position.Z)

		if FlatOffset.Magnitude <= Distance + 2 and math.abs(HumanoidRootPart.Position.Y - Position.Y) < 12 then
			return true, nil
		end

		local Character = LocalPlayer.Character

		if not Character or not Character.Parent or not HumanoidRootPart.Parent then
			return nil, "Character changed"
		end

		local Offset = HumanoidRootPart.Position - Position

		Offset = Vector3.new(Offset.X, 0, Offset.Z)
		local Direction = Offset.Magnitude > 0.1 and Offset.Unit or Vector3.new(0, 0, 1)
		local Destination = Position + Direction * Distance + Vector3.new(0, 3, 0)

		if FarmSettings.Movement == "Walk" then
			local Humanoid = Character:FindFirstChildOfClass("Humanoid")

			if not Humanoid then
				return nil, "Humanoid unavailable"
			end

			local WalkStarted, Error = pcall(Humanoid.MoveTo, Humanoid, Destination)

			if not WalkStarted then
				return nil, tostring(Error)
			end
		else
			local CharacterMoved, Error = pcall(
				Character.PivotTo,
				Character,
				CFrame.lookAt(Destination, Vector3.new(Position.X, Destination.Y, Position.Z))
			)

			if not CharacterMoved then
				return nil, tostring(Error)
			end
		end

		return false, nil
	end

	local function FindInstancePosition(WorldInstance: Instance): Vector3?
		if not WorldInstance.Parent or not WorldInstance:IsDescendantOf(workspace) then
			return nil
		end

		if WorldInstance:IsA("BasePart") then
			return WorldInstance.Position
		end

		if WorldInstance:IsA("Model") then
			return WorldInstance:GetPivot().Position
		end

		return nil
	end

	local function ReadCurrentWorld(): string?
		return LocalPlayer:GetAttribute(Modules.Overworld.CurrentWorldAttribute)
	end

	local function IsInPrivateRun(): boolean
		local Mode = Peek(Modules.Globals.GamemodeId)

		return Mode ~= nil and Mode ~= "overworld"
	end

	local function SetActivityText(Message: string): ()
		State.Status = Message
	end

	local function StopCombatOrders(): ()
		State.Target = nil
		State.Snapshot = {}
		State.FightPack = nil
		State.FightWindowAt = 0
		local GameEventSent, Message = SendGameEvent("RetreatUnits")

		if not GameEventSent then
			RecordFarmError(Message or "Retreat failed")
		end

		local HumanoidRootPart = FindCharacterRoot()
		local Character = LocalPlayer.Character
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

		if HumanoidRootPart and Humanoid and Humanoid.Parent then
			local Moved, Error = pcall(Humanoid.MoveTo, Humanoid, HumanoidRootPart.Position)

			if not Moved then
				RecordFarmError(tostring(Error))
			end
		end
	end

	local function BeginRetreat(Target: Candidate?, Reason: string): boolean
		if not State.Features.SmartRetreat or State.Recovering or os.clock() < State.RetreatUntil then
			return false
		end

		local PrivateRun = IsInPrivateRun()
		local Profile = ReadRetreatProfile()

		if PrivateRun and State.RaidRetreats >= Profile.RaidLimit then
			return false
		end

		if Target and not PrivateRun then
			State.Skipped[Target.Pack] = os.clock() + Profile.SkipSeconds
		end

		State.RetreatUntil = os.clock() + Profile.PauseSeconds
		State.Recovering = not PrivateRun
		State.FightWindowAt = 0
		State.RetreatCount += 1
		if PrivateRun then
			State.RaidRetreats += 1
		end

		StopCombatOrders()
		State.LastRetreatReason = Reason
		SetActivityText("Pulling back: " .. Reason)
		RecordSessionMessage("Retreat: " .. Reason)
		return true
	end

	local function SaveTeleportResume(): (boolean?, string?)
		if typeof(writefile) ~= "function" then
			return nil, "writefile unavailable for teleport resume"
		end

		local TeleportSettings = {}

		for SettingName, FarmSetting in pairs(FarmSettings) do
			if typeof(FarmSetting) == "EnumItem" then
				TeleportSettings[SettingName] = FarmSetting.Name
			else
				TeleportSettings[SettingName] = FarmSetting
			end
		end

		local Elapsed = State.ElapsedBefore + (State.Enabled and os.clock() - State.StartedAt or 0)
		local ResumeSaved, Error = pcall(
			writefile,
			FarmSettings.ResumePath,
			HttpService:JSONEncode({
				GameId = game.GameId,
				UserId = LocalPlayer.UserId,
				Expires = os.time() + 3600,
				Enabled = State.Enabled
					and FarmSettings.ResumeAfterTeleport
					and not State.Destroyed
					and (FarmSettings.MaxRuns == 0 or State.Runs < FarmSettings.MaxRuns),
				FarmSettings = TeleportSettings,
				Features = State.Features,
				Runs = State.Runs,
				Orders = State.Orders,
				GoldSpent = State.GoldSpent,
				Pulls = State.Pulls,
				MaterialsUsed = State.MaterialsUsed,
				RetreatCount = State.RetreatCount,
				LastRun = State.LastRun,
				LastRaidBaseId = State.LastRaidBaseId,
				LastRaidWildcardId = State.LastRaidWildcardId,
				LastRaidAction = State.LastRaidAction,
				LastRaidTier = State.LastRaidTier,
				AdaptiveTier = State.AdaptiveTier,
				RaidTierRecords = State.RaidTierRecords,
				RaidTierReviewedAt = State.RaidTierReviewedAt,
				RaidWins = State.RaidWins,
				RaidLosses = State.RaidLosses,
				ElapsedBefore = Elapsed,
				MerchantSpent = State.MerchantSpent,
				KeyChests = State.KeyChests,
				RaidChestRequests = State.RaidChestRequests,
				CurrencyRoute = State.CurrencyRoute,
				CurrencyRouteAt = State.CurrencyRouteAt,
				CurrencyEarnedAtStart = State.CurrencyEarnedAtStart,
				CurrencyStartedAt = State.CurrencyStartedAt,
				CurrencyLastEarned = State.CurrencyLastEarned,
				CurrencyLastAt = State.CurrencyLastAt,
				CurrencyRates = State.CurrencyRates,
				CurrencyMissionUntil = State.CurrencyMissionUntil,
				CurrencyMissionRunCount = State.CurrencyMissionRunCount,
				CurrencyReadFailures = State.CurrencyReadFailures,
				FailureMemory = State.FailureMemory,
			})
		)

		if not ResumeSaved then
			return nil, tostring(Error)
		end

		return true, nil
	end

	local function QueueTeleportResume(): (boolean?, string?)
		if not FarmSettings.ResumeAfterTeleport or State.Queued then
			return true, nil
		end

		if typeof(queueonteleport) ~= "function" then
			return nil, "queueonteleport unavailable; disable teleport resume for local farming"
		end

		if typeof(isfile) ~= "function" or not isfile(FarmSettings.RuntimePath) then
			return nil, "Install the direct script in the Potassium workspace for teleport resume"
		end

		local SourceRead, Source = pcall(readfile, FarmSettings.RuntimePath)

		if not SourceRead then
			return nil, "Teleport source unavailable: " .. tostring(Source)
		end

		local Code = string.format(
			[==[
local SessionCreated, ScriptSession, Message = pcall(function()
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	if getgenv()["Unnamed Script"] then
		return
	end
	local HttpService = game:GetService("HttpService")
	local Saved = HttpService:JSONDecode(readfile(%q))
	local LocalPlayer = game:GetService("Players").LocalPlayer
	if
		not Saved.Enabled
		or Saved.Expires < os.time()
		or Saved.GameId ~= game.GameId
		or not LocalPlayer
		or Saved.UserId ~= LocalPlayer.UserId
	then
		return
	end
	getgenv().UnnamedScriptResumePending = Saved
]==],
			FarmSettings.ResumePath
		) .. "\n" .. Source .. [==[
end)
if not SessionCreated or not ScriptSession then
	warn("Unnamed Script resume: " .. tostring(Message or ScriptSession))
end
]==]
		local ResumeQueued, Error = pcall(queueonteleport, Code)

		if not ResumeQueued then
			return nil, tostring(Error)
		end

		State.Queued = true
		return true, nil
	end

	function ScriptSession.SetAutomationEnabled(Enabled: boolean): (boolean?, string?)
		if State.Destroyed then
			return nil, "Session was destroyed"
		end

		if Enabled == State.Enabled then
			return true, nil
		end

		if Enabled then
			if FarmSettings.MaxRuns > 0 and State.Runs >= FarmSettings.MaxRuns then
				return nil, "Run limit reached; reset session counters or raise the limit"
			end

			local Armed, Error = QueueTeleportResume()

			if not Armed then
				RecordFarmError(Error or "Teleport resume unavailable")
				return nil, Error
			end

			if FarmSettings.Mode == "Coins" or FarmSettings.Mode == "Gems" then
				for _, FeatureName in ipairs({
					"Combat",
					"Abilities",
					"EquipBest",
					"SmartRetreat",
					"ContinueRuns",
					"Rewards",
				}) do
					State.Features[FeatureName] = true
				end
			end
		end

		State.ResetCount += 1
		State.Enabled = Enabled
		State.Busy = false
		if State.Worker and State.Worker ~= coroutine.running() and coroutine.status(State.Worker) ~= "dead" then
			local WorkerCancelled, Message = pcall(task.cancel, State.Worker)

			if not WorkerCancelled then
				RecordFarmError("Cancel: " .. tostring(Message))
			end
		end

		State.Worker = nil
		if Enabled then
			State.StartedAt = os.clock()
			SetActivityText("Planning")
		else
			State.ElapsedBefore += os.clock() - State.StartedAt
			State.CurrencyLastAt = 0
			State.Recovering = false
			State.RetreatUntil = 0
			State.FightWindowAt = 0
			StopCombatOrders()
			SetActivityText("Disabled")
		end

		if AutomationToggle then
			SuppressCallbacks = true
			local ToggleUpdated, Message = pcall(AutomationToggle.Set, AutomationToggle, Enabled, false)

			SuppressCallbacks = false
			if not ToggleUpdated then
				RecordFarmError("Toggle update: " .. tostring(Message))
			end
		end

		RecordSessionMessage(Enabled and "Enabled" or "Disabled")
		QueueWebhookReport(
			"Session",
			Enabled and "Automation started" or "Automation stopped",
			string.format("%s | place %d", FarmSettings.Mode, game.PlaceId)
		)
		local Saved, SaveError = SaveTeleportResume()

		if not Saved and FarmSettings.ResumeAfterTeleport then
			RecordFarmError(SaveError or "Resume save failed")
		end

		return true, nil
	end

	function ScriptSession.SetFeatureEnabled(FeatureName: string, Enabled: boolean): (boolean?, string?)
		if State.Features[FeatureName] == nil then
			return nil, "Unknown feature: " .. FeatureName
		end

		if State.Features[FeatureName] == Enabled then
			return true, nil
		end

		State.Features[FeatureName] = Enabled
		if not Enabled and FeatureName == "Combat" then
			StopCombatOrders()
		end

		if not Enabled and FeatureName == "SmartRetreat" then
			State.Recovering = false
			State.RetreatUntil = 0
			State.FightWindowAt = 0
		end

		if not Enabled and FeatureName == "SmartTarget" then
			State.EncounterReason = ""
			State.EncounterTargetAt = 0
		end

		if Toggles[FeatureName] then
			SuppressCallbacks = true
			local ToggleUpdated, Error = pcall(Toggles[FeatureName].Set, Toggles[FeatureName], Enabled, false)

			SuppressCallbacks = false
			if not ToggleUpdated then
				RecordFarmError("Feature toggle: " .. tostring(Error))
			end
		end

		return true, nil
	end

	function ScriptSession.SetWebhookEnabled(Enabled: boolean): (boolean?, string?)
		if typeof(Enabled) ~= "boolean" then
			return nil, "Choose on or off for reports"
		end

		if Enabled and typeof(request) ~= "function" then
			return nil, "Executor request is unavailable"
		end

		if Enabled and not IsDiscordWebhookUrl(FarmSettings.WebhookUrl) then
			return nil, "Enter a Discord webhook URL"
		end

		local WasEnabled = FarmSettings.WebhookEnabled

		FarmSettings.WebhookEnabled = Enabled
		if Enabled and not WasEnabled then
			State.Webhook.LastProgressAt = os.clock()
		end

		if not Enabled then
			State.Webhook.Epoch += 1
			table.clear(State.Webhook.Pending)
		end

		return true, nil
	end

	function ScriptSession.SendWebhookTest(): (boolean?, string?)
		return QueueWebhookReport("Test", "Test report", "Your reports are connected")
	end

	local EnemyTraits = {}

	local function ReadEnemyTraits(EnemyId: string): any
		if EnemyTraits[EnemyId] then
			return EnemyTraits[EnemyId]
		end

		local Found, Definition = pcall(Modules.CharacterDefs.get, EnemyId)

		if not Found or not Definition then
			local Traits = { Boss = false, SpawnObject = false, Healer = false, Spawner = false }

			EnemyTraits[EnemyId] = Traits
			RecordFarmError("Enemy definition unavailable: " .. EnemyId)
			return Traits
		end

		local Traits = {
			Boss = Definition.class == "Boss",
			SpawnObject = Definition.object == true,
			Healer = Definition.class == "Support",
			Spawner = false,
		}

		for _, ActionId in ipairs(Definition.actions or {}) do
			Traits.Healer = Traits.Healer or HealActions[ActionId] == true
			Traits.Spawner = Traits.Spawner or SummonActions[ActionId] == true
		end

		EnemyTraits[EnemyId] = Traits
		return Traits
	end

	function ScriptSession.PreviewEnemyThreat(EnemyId: string): any
		return table.clone(ReadEnemyTraits(EnemyId))
	end

	local function IsBossEncounter(): boolean
		if IsInPrivateRun() or FarmSettings.Mode == "Bosses" or (State.Job and State.Job.Kind == "boss") then
			return true
		end

		local EnemyId = State.Job and State.Job.EnemyId or FarmSettings.Enemy

		return EnemyId ~= nil and EnemyId ~= "Any" and ReadEnemyTraits(EnemyId).Boss
	end

	local function CollectEnemyPacks(EnemyOverride: string?): { Candidate }
		local HumanoidRootPart = FindCharacterRoot()

		if not HumanoidRootPart then
			return {}
		end

		local EnemyPacks = {}
		local BossEncounter = State.Features.SmartTarget and IsBossEncounter()

		for Pack, Summary in pairs(Packs.activeSummaries()) do
			if Summary.team ~= "enemy" or not Summary.centroid or not Packs.isLivePack(Pack) then
				continue
			end

			if (State.Skipped[Pack] or 0) > os.clock() then
				continue
			end

			local Names, Models, Health = {}, {}, 0
			local Boss, SpawnObject, Healer, Spawner, Summoned, Immune = false, false, false, false, false, false
			local Regenerating, Shielded = false, false
			local BossHealth, BossMaxHealth = 0, 0
			local SummonerPack = nil

			for _, Entity in ipairs(Summary.members) do
				if
					not World:contains(Entity)
					or World:has(Entity, Components.Sealed)
					or not World:has(Entity, Components.Targetable)
				then
					continue
				end

				local Model = World:get(Entity, Components.CharacterModel)
				local Remaining = World:get(Entity, Components.CurrentHealth) or 0

				if Remaining <= 0 or not Model or not Model.Parent or not Model:IsDescendantOf(workspace) then
					continue
				end

				local EnemyId = World:get(Entity, Components.Character) or Model.Name
				local Traits = ReadEnemyTraits(EnemyId)
				local Summoner = World:get(Entity, Components.SummonedBy)

				table.insert(Models, Model)
				table.insert(Names, EnemyId)
				Health += Remaining
				Boss = Boss or Traits.Boss
				SpawnObject = SpawnObject or Traits.SpawnObject
				Healer = Healer or Traits.Healer
				Spawner = Spawner or Traits.Spawner
				Summoned = Summoned or Summoner ~= nil
				if Traits.Boss then
					BossHealth += Remaining
					BossMaxHealth += World:get(Entity, Components.MaxHealth) or Remaining
					Immune = Immune or World:has(Entity, Components.DamageImmune)
					Regenerating = Regenerating or World:has(Entity, Components.Regenerating)
					Shielded = Shielded or World:has(Entity, Components.Shielded)
				end

				if typeof(Summoner) == "number" and World:contains(Summoner) then
					SummonerPack = Packs.packOf(Summoner) or SummonerPack
				end
			end

			if #Models == 0 then
				continue
			end

			if
				not IsInPrivateRun()
				and ObjectivePaused({
					Kind = "kill",
					World = ReadCurrentWorld(),
					EnemyId = Names[1],
				})
			then
				continue
			end

			local Distance = (Summary.centroid - HumanoidRootPart.Position).Magnitude

			if Distance > FarmSettings.FarmRadius and not IsInPrivateRun() then
				continue
			end

			local Enemy = EnemyOverride
				or (IsInPrivateRun() and "Any")
				or (State.Job and State.Job.EnemyId or FarmSettings.Enemy)

			local Score = Distance

			if FarmSettings.TargetOrder == "Quick kills" then
				Score = Health + Distance
			elseif FarmSettings.TargetOrder == "Bosses first" or FarmSettings.TargetOrder == "Support first" then
				if FarmSettings.TargetOrder == "Bosses first" and Boss then
					Score = Distance - 1000000
				end

				if FarmSettings.TargetOrder == "Support first" and Healer then
					Score = Distance - 1000000
				end
			end

			table.insert(EnemyPacks, {
				Pack = Pack,
				Position = Summary.centroid,
				Distance = Distance,
				Health = Health,
				Names = Names,
				Models = Models,
				Score = Score,
				Boss = Boss,
				SpawnObject = SpawnObject,
				Healer = Healer,
				Spawner = Spawner,
				Summoned = Summoned,
				Immune = Immune,
				Regenerating = Regenerating,
				Shielded = Shielded,
				BossHealthRatio = BossMaxHealth > 0 and BossHealth / BossMaxHealth or 1,
				MemberCount = #Models,
				SummonerPack = SummonerPack,
			})
		end

		local Enemy = EnemyOverride
			or (IsInPrivateRun() and "Any")
			or (State.Job and State.Job.EnemyId or FarmSettings.Enemy)

		if Enemy and Enemy ~= "Any" then
			local Anchors = {}

			for _, EnemyPack in ipairs(EnemyPacks) do
				if table.find(EnemyPack.Names, Enemy) then
					table.insert(Anchors, EnemyPack)
				end
			end

			local Nearby = {}
			local Radius = ReadEncounterProfile().Radius

			for _, EnemyPack in ipairs(EnemyPacks) do
				if table.find(EnemyPack.Names, Enemy) then
					table.insert(Nearby, EnemyPack)
				elseif
					not EnemyOverride
					and BossEncounter
					and (EnemyPack.Summoned or EnemyPack.SpawnObject or EnemyPack.Healer or EnemyPack.Spawner)
				then
					for _, Anchor in ipairs(Anchors) do
						if
							EnemyPack.SummonerPack == Anchor.Pack
							or (EnemyPack.Position - Anchor.Position).Magnitude <= Radius
						then
							table.insert(Nearby, EnemyPack)
							break
						end
					end
				end
			end

			EnemyPacks = Nearby
		end

		table.sort(EnemyPacks, function(Left: Candidate, Right: Candidate): boolean
			return Left.Score < Right.Score
		end)
		return EnemyPacks
	end

	local function RankEncounterAdd(EnemyPack: Candidate): number
		local Threat = EnemyPack.SpawnObject and 100 or 0

		Threat += EnemyPack.Spawner and 70 or 0
		Threat += EnemyPack.Healer and 60 or 0
		Threat += EnemyPack.Summoned and 30 or 0
		return Threat - EnemyPack.Distance / 100 - EnemyPack.Health / 100000
	end

	local function SelectEncounterTarget(EnemyPacks: { Candidate }, TeamRatio: number?): (Candidate?, string, boolean)
		local Profile = ReadEncounterProfile()
		local BossPack = nil

		for _, EnemyPack in ipairs(EnemyPacks) do
			if EnemyPack.Boss and (not BossPack or EnemyPack.Distance < BossPack.Distance) then
				BossPack = EnemyPack
			end
		end

		if not BossPack then
			return nil, "No boss in this fight", false
		end

		local NearbyAdds = {}
		local SpawnedCount = 0

		for _, EnemyPack in ipairs(EnemyPacks) do
			if EnemyPack.Pack == BossPack.Pack or EnemyPack.Boss then
				continue
			end

			if
				EnemyPack.SummonerPack ~= BossPack.Pack
				and (EnemyPack.Position - BossPack.Position).Magnitude > Profile.Radius
			then
				continue
			end

			if EnemyPack.Summoned then
				SpawnedCount += EnemyPack.MemberCount
			end

			table.insert(NearbyAdds, EnemyPack)
		end

		table.sort(NearbyAdds, function(Left: Candidate, Right: Candidate): boolean
			return RankEncounterAdd(Left) > RankEncounterAdd(Right)
		end)

		if BossPack.Immune then
			return NearbyAdds[1], NearbyAdds[1] and "Boss protected; clearing its allies" or "Boss protected", true
		end

		if BossPack.BossHealthRatio <= Profile.FinishHealth then
			return BossPack, "Boss close to defeat", true
		end

		for _, EnemyPack in ipairs(NearbyAdds) do
			if Profile.Coffins and EnemyPack.SpawnObject then
				return EnemyPack, "Destroying a spawning object", true
			end
		end

		for _, EnemyPack in ipairs(NearbyAdds) do
			if
				Profile.Healers
				and EnemyPack.Healer
				and (BossPack.Regenerating or (TeamRatio or 1) <= Profile.TeamPressure)
			then
				return EnemyPack, "Clearing a healer", true
			end
		end

		if Profile.Summons and (SpawnedCount >= Profile.AddCount or (TeamRatio or 1) <= Profile.TeamPressure) then
			for _, EnemyPack in ipairs(NearbyAdds) do
				if EnemyPack.Summoned or EnemyPack.Spawner then
					return EnemyPack, "Clearing summoned enemies", false
				end
			end
		end

		if BossPack.Shielded and NearbyAdds[1] and Profile.Summons then
			return NearbyAdds[1], "Boss shielded; clearing its allies", false
		end

		return BossPack, "Focusing the boss", false
	end

	function ScriptSession.PreviewEncounterChoice(
		EnemyPacks: { Candidate },
		TeamRatio: number?
	): (Candidate?, string, boolean)
		return SelectEncounterTarget(EnemyPacks, TeamRatio)
	end

	local function IsPackAlive(Target: Candidate): boolean
		if not Packs.isLivePack(Target.Pack) or not Packs.hasActiveMember(Target.Pack) then
			return false
		end

		for _, Model in ipairs(Target.Models) do
			if Model.Parent and Model:IsDescendantOf(workspace) then
				return true
			end
		end

		return false
	end

	local function SendCombatOrders(): (boolean?, string?)
		if not State.Features.Combat or FarmSettings.Mode == "Upgrades" then
			return false, nil
		end

		if os.clock() < State.RetreatUntil then
			SetActivityText("Taking a short break before the next fight")
			return true, nil
		end

		State.Snapshot = CollectEnemyPacks()
		local CurrentTarget = nil

		for _, EnemyPack in ipairs(State.Snapshot) do
			if State.Target and EnemyPack.Pack == State.Target.Pack then
				CurrentTarget = EnemyPack
				break
			end
		end

		local Target = CurrentTarget or State.Snapshot[1]

		if State.Features.SmartTarget and IsBossEncounter() then
			local Preferred, Reason, Urgent = SelectEncounterTarget(State.Snapshot, State.TeamHealthRatio)

			if Reason == "Boss protected" then
				State.EncounterReason = Reason
				SetActivityText("Waiting for a boss opening")
				return true, nil
			end

			if Preferred then
				local HoldSeconds = ReadEncounterProfile().SwitchSeconds
				local Holding = CurrentTarget
					and CurrentTarget.Pack ~= Preferred.Pack
					and not Urgent
					and os.clock() - State.EncounterTargetAt < HoldSeconds

				Target = Holding and CurrentTarget or Preferred
				if not Holding then
					State.EncounterReason = Reason
				end
			end
		end

		if not Target then
			State.Target = nil
			return false, nil
		end

		if not State.Target or State.Target.Pack ~= Target.Pack or Target.Health < State.TargetHealth then
			State.TargetChangedAt = os.clock()
		end

		if not State.Target or State.Target.Pack ~= Target.Pack then
			if State.Target then
				State.EncounterSwitches += 1
				if State.Features.SmartTarget and State.EncounterReason ~= "" then
					RecordSessionMessage(State.EncounterReason .. ": " .. table.concat(Target.Names, ", "))
				end
			end

			State.EncounterTargetAt = os.clock()
		end

		State.TargetHealth = Target.Health
		State.Target = Target
		if os.clock() - State.TargetChangedAt > FarmSettings.TargetStallSeconds then
			State.Skipped[Target.Pack] = os.clock() + FarmSettings.TargetSkipSeconds
			if IsInPrivateRun() and State.Job and State.Job.Kind == "mission" then
				RecordObjectiveFailure(State.Job, "fight stopped progressing")
			elseif not IsInPrivateRun() and Target.Names[1] then
				RecordObjectiveFailure({
					Kind = "kill",
					World = ReadCurrentWorld(),
					EnemyId = Target.Names[1],
				}, "fight stopped progressing")
			end
			StopCombatOrders()
			RecordSessionMessage("Skipped a fight that stopped progressing")
			return true, nil
		end

		if State.Features.SmartRetreat and State.TeamHealthRatio then
			local Profile = ReadRetreatProfile()
			local Now = os.clock()

			if
				IsInPrivateRun()
				and State.AliveChampions > 0
				and State.TeamHealthRatio <= Profile.RaidHealth
				and BeginRetreat(Target, "team health is low in the raid")
			then
				return true, nil
			end

			if State.FightPack ~= Target.Pack or State.FightWindowAt == 0 then
				State.FightPack = Target.Pack
				State.FightWindowAt = Now
				State.FightTeamRatio = State.TeamHealthRatio
				State.FightEnemyHealth = Target.Health
			elseif Now - State.FightWindowAt >= Profile.WindowSeconds then
				local TeamLoss = State.FightTeamRatio - State.TeamHealthRatio
				local EnemyProgress = (State.FightEnemyHealth - Target.Health) / math.max(1, State.FightEnemyHealth)

				if
					TeamLoss >= Profile.TeamLoss
					and EnemyProgress <= Profile.EnemyProgress
					and BeginRetreat(Target, "team is losing this fight")
				then
					return true, nil
				end

				State.FightWindowAt = Now
				State.FightTeamRatio = State.TeamHealthRatio
				State.FightEnemyHealth = Target.Health
			end
		end

		SetActivityText("Fighting " .. table.concat(Target.Names, ", "))
		if not IsPackAlive(Target) then
			State.Target = nil
			return true, nil
		end

		local Moved, Message = ApproachPosition(Target.Position, FarmSettings.ApproachDistance)

		if Message then
			return nil, Message
		end

		if not Moved then
			return true, nil
		end

		local HumanoidRootPart = FindCharacterRoot()
		local Centroid = Packs.activeCentroid(Target.Pack)

		if not HumanoidRootPart or not Centroid or not IsPackAlive(Target) then
			return true, nil
		end

		if
			(Vector3.new(HumanoidRootPart.Position.X, 0, HumanoidRootPart.Position.Z) - Vector3.new(
				Centroid.X,
				0,
				Centroid.Z
			)).Magnitude > Modules.CombatConfig.ATTACK_ORDER.MAX_DISTANCE
		then
			return true, nil
		end

		if AcquireActionCooldown("Order", FarmSettings.OrderSeconds) then
			local ServerEntity = Modules.Replicator:get_server_entity(Target.Pack)

			if not ServerEntity then
				return nil, "Target pack has no server entity"
			end

			local GameEventSent, Error = SendGameEvent("EngagePack", ServerEntity)

			if not GameEventSent then
				return nil, Error
			end

			State.Orders += 1
		end

		if State.Features.Abilities and AcquireActionCooldown("Abilities", 0.65) then
			for SlotIndex, Uid in ipairs(Peek(Modules.Roster.ActiveRoster) or {}) do
				if not State.Enabled or not IsPackAlive(Target) then
					break
				end

				if Modules.Abilities.IsReady(Uid) then
					Modules.Abilities.ActivateBySlotIndex(SlotIndex)
				end
			end
		end

		return true, nil
	end

	local function TravelToWorld(WorldId: string): (boolean?, string?)
		if IsInPrivateRun() then
			return nil, "Finish the current run before travelling"
		end

		if ReadCurrentWorld() == WorldId then
			return true, nil
		end

		if
			WorldId ~= Modules.Overworld.CITY_ID
			and not Modules.Overworld.isWorldUnlocked(ReadPlayerField("ClearedBosses"), WorldId)
		then
			return nil, "World locked: " .. WorldId
		end

		SetActivityText("Travelling to " .. WorldId)
		if AcquireActionCooldown("Travel", 7) and not Peek(Modules.Travel.Busy) then
			local Accepted = Modules.Travel.Travel(WorldId)

			if not Accepted then
				return nil, "Travel busy or character unavailable"
			end
		end

		return false, nil
	end

	local function ResolveQuestObjective(QuestId: string, QuestContext: any): Job?
		local Quest = Modules.Quests.getQuest(QuestId)

		if not Quest then
			return nil
		end

		local Evaluation = Modules.QuestLogic.evaluateQuest(Quest, QuestContext, QuestContext.questProgress[QuestId])
		local _, Objective = Modules.QuestLogic.nextObjective(Quest, Evaluation)

		if not Objective then
			return nil
		end

		local FarmObjective: FarmObjective = {
			QuestId = QuestId,
			Kind = Objective.kind,
			World = Modules.Quests.worldOf(QuestId),
			NpcId = Modules.Quests.giverOf(QuestId),
		}

		if Objective.kind == "mission" then
			FarmObjective.MissionId = Objective.missionId
		end

		if Objective.kind == "boss" then
			FarmObjective.World = Objective.worldId
		end

		if Objective.kind == "kill" or Objective.kind == "collect" then
			FarmObjective.EnemyId = Objective.enemyId
			FarmObjective.World = Objective.enemyWorld or FarmObjective.World
			if FarmObjective.EnemyId then
				local BossWorld = Modules.Bosses.worldOfBoss(FarmObjective.EnemyId)

				if BossWorld then
					FarmObjective.Kind = "boss"
					FarmObjective.World = BossWorld
				end
			end
		end

		if Objective.kind == "event" and Objective.event == "weekly_challenge_win" then
			FarmObjective.Kind = "raid"
		end

		return FarmObjective
	end

	local function SelectQuestObjective(): Job?
		local QuestContext = Peek(Modules.Context)
		local QuestIds = {}

		for QuestId in pairs(QuestContext.questProgress or {}) do
			table.insert(QuestIds, QuestId)
		end

		table.sort(QuestIds)
		for _, QuestId in ipairs(QuestIds) do
			if Modules.QuestLogic.getQuestState(QuestId, QuestContext) == "in_progress" then
				local FarmObjective = ResolveQuestObjective(QuestId, QuestContext)

				if FarmObjective and FarmObjective.Kind == "mission" then
					local MissionId = FarmObjective.MissionId
					local AvailableAt = MissionId and State.CurrencyMissionUntil[MissionId] or 0

					if AvailableAt > os.time() then
						continue
					end
				end

				if FarmObjective and FarmObjective.Kind == "raid" and RaidCooldownSeconds() > 0 then
					continue
				end

				if FarmObjective and FarmObjective.Kind == "boss" then
					local Gate = FarmObjective.World and Modules.Repairs.forBossGate(FarmObjective.World)

					if Gate and not (ReadPlayerField("Repaired") or {})[Gate.id] then
						local Gold = (ReadPlayerField("Items") or {}).gold or 0

						if
							not State.Features.Repairs
							or Gold - Gate.price < GetGoldReserve()
							or State.GoldSpent + Gate.price > FarmSettings.GoldBudget
						then
							continue
						end
					end
				end

				if
					FarmObjective
					and (
						FarmObjective.Kind == "boss"
						or FarmObjective.Kind == "mission"
						or FarmObjective.Kind == "kill"
						or FarmObjective.Kind == "collect"
						or FarmObjective.Kind == "find"
						or FarmObjective.Kind == "raid"
					)
				then
					return FarmObjective
				end
			end
		end

		return nil
	end

	local function ObserveBossRespawns(): ()
		for _, Marker in ipairs(CollectionService:GetTagged(Modules.Overworld.BossRespawnTag)) do
			if Marker.Parent and Marker:IsDescendantOf(workspace) then
				local CampId = Marker:GetAttribute(Modules.Overworld.BossCampAttribute)
				local WorldId = Marker:GetAttribute(Modules.Overworld.BossWorldAttribute)
				local RespawnAt = Marker:GetAttribute(Modules.Overworld.BossRespawnAtAttribute)

				if typeof(CampId) == "string" and typeof(WorldId) == "string" and typeof(RespawnAt) == "number" then
					State.BossReadyAt[WorldId .. ":" .. CampId] = RespawnAt
				end
			end
		end
	end

	local function FindBossCampPosition(WorldId: string, CampId: string): Vector3?
		for _, Marker in ipairs(CollectionService:GetTagged(Modules.Overworld.BossRespawnTag)) do
			if Marker.Parent and Marker:IsDescendantOf(workspace)
				and Marker:GetAttribute(Modules.Overworld.BossWorldAttribute) == WorldId
				and Marker:GetAttribute(Modules.Overworld.BossCampAttribute) == CampId then
				return FindInstancePosition(Marker)
			end
		end

		return nil
	end

	local function FindEnemyWorld(EnemyId: string): string?
		for _, WorldId in ipairs(Modules.Overworld.getReleasedWorldIds()) do
			if Modules.Overworld.isWorldEnemy(WorldId, EnemyId) then
				return WorldId
			end
		end

		return nil
	end

	local function FindMaterialSource(MaterialId: string): Job?
		local function FindMaterialDrop(Drops: any): any?
			for _, Drop in ipairs(Drops or {}) do
				if (Drop.item or Drop.itemId) == MaterialId then
					return Drop
				end
			end

			return nil
		end

		local Routes = {}
		local CurrentWorld = ReadCurrentWorld()

		local function AddEnemyRoute(EnemyId: string, WorldId: string, DropKind: string, CampId: string?): ()
			for _, Route in ipairs(Modules.EnemyDrops.of(EnemyId)) do
				if Route.worldId ~= WorldId or Route.kind ~= DropKind then
					continue
				end

				local Drop = FindMaterialDrop(Route.drops)

				if Drop then
					table.insert(Routes, {
						Kind = Route.kind == "clear" and "boss" or "kill",
						World = WorldId,
						EnemyId = EnemyId,
						CampId = CampId,
						MaterialId = MaterialId,
						DropKind = Route.kind,
						DropChance = Drop.chance,
						DropAmount = Drop.min or Drop.amount,
					})
				end
			end
		end

		for _, WorldId in ipairs(Modules.Overworld.getReleasedWorldIds()) do
			if Modules.Overworld.isWorldUnlocked(ReadPlayerField("ClearedBosses"), WorldId) then
				for _, EnemyId in ipairs(Modules.Overworld.getWorldEnemyIds(WorldId)) do
					AddEnemyRoute(EnemyId, WorldId, "kill", nil)
				end

				for CampId, Camp in pairs(Modules.Overworld.getCamps(WorldId)) do
					if Camp.bossCharacterId then
						AddEnemyRoute(Camp.bossCharacterId, WorldId, "chest", CampId)
					end

					for _, EnemyId in ipairs((Camp.pack and Camp.pack.characterIds) or {}) do
						AddEnemyRoute(EnemyId, WorldId, "kill", CampId)
					end
				end

				local Boss = Modules.Bosses.get(WorldId)

				if Boss and Boss.featuredEnemyId then
					AddEnemyRoute(Boss.featuredEnemyId, WorldId, "clear", nil)
				end
			end
		end

		table.sort(Routes, function(Left: Job, Right: Job): boolean
			if (Left.DropChance or 0) ~= (Right.DropChance or 0) then
				return (Left.DropChance or 0) > (Right.DropChance or 0)
			end

			local LeftScore = (Left.World == CurrentWorld and 2 or 0) + (Left.DropKind == "chest" and 1 or 0)
			local RightScore = (Right.World == CurrentWorld and 2 or 0) + (Right.DropKind == "chest" and 1 or 0)

			return LeftScore > RightScore
		end)

		if Routes[1] then
			return Routes[1]
		end

		for _, RaidOffer in ipairs(RaidCooldownSeconds() <= 0 and Peek(Modules.Offers.OfferedPairs) or {}) do
			if not RaidTeamAllowed(RaidOffer) then
				continue
			end

			local RaidBase = Modules.RaidRun.getBase(RaidOffer.baseId)

			if RaidBase and RaidBase.rewards then
				for _, RewardKind in ipairs({ "stageClear", "boss" }) do
					local Drop = FindMaterialDrop(RaidBase.rewards[RewardKind])

					if Drop then
						return {
							Kind = "raid",
							RaidId = RaidOffer.baseId,
							MaterialId = MaterialId,
							DropKind = RewardKind == "stageClear" and "raid clear" or "raid boss",
							DropAmount = Drop.amount,
						}
					end
				end
			end
		end

		for _, Mission in ipairs(Modules.Missions.getAll()) do
			if
				FindMaterialDrop(Mission.rewards)
				and not Modules.QuestLogic.missionRefusal(Mission.id, Peek(Modules.Context))
			then
				return { Kind = "mission", World = Mission.worldId, MissionId = Mission.id, MaterialId = MaterialId }
			end
		end

		local QuestContext = Peek(Modules.Context)

		for LineId, Line in pairs(Modules.Quests.getAllLines()) do
			local CurrentIndex = ((QuestContext.claimedQuestlines or {})[LineId] or 0) + 1
			local CurrentQuestId = Line.quests[CurrentIndex]

			if not CurrentQuestId then
				continue
			end

			for QuestIndex = CurrentIndex, #Line.quests do
				local Quest = Modules.Quests.getQuest(Line.quests[QuestIndex])

				for _, Objective in ipairs(Quest.objectives or {}) do
					if Objective.kind == "mission" then
						local Mission = Modules.Missions.get(Objective.missionId)

						if Mission and FindMaterialDrop(Mission.rewards) then
							local QuestState = Modules.QuestLogic.getQuestState(CurrentQuestId, QuestContext)
							local FarmObjective = QuestState == "in_progress"
									and ResolveQuestObjective(CurrentQuestId, QuestContext)
								or { Kind = "quest", QuestId = CurrentQuestId }

							if FarmObjective then
								FarmObjective.MaterialId = MaterialId
								return FarmObjective
							end
						end
					end
				end
			end
		end

		return nil
	end

	local function SelectMaterialObjective(): (Job?, string)
		local MaterialId = FarmSettings.MaterialId
		local TargetCount = FarmSettings.MaterialTarget

		if MaterialId == "Selected evolution" then
			local Champion = (ReadPlayerField("Champions") or {})[FarmSettings.Champion]
			local Recipe = Champion and Modules.EvolveRules.recipeFor(Champion.id)

			if not Recipe then
				return nil, "Select a champion with an evolution"
			end

			for _, Requirement in ipairs(Recipe.requirements) do
				if
					Requirement.item_id ~= "gold"
					and ((ReadPlayerField("Items") or {})[Requirement.item_id] or 0) < Requirement.amount
				then
					MaterialId = Requirement.item_id
					TargetCount = Requirement.amount
					break
				end
			end

			if MaterialId == "Selected evolution" then
				for _, Requirement in ipairs(Recipe.requirements) do
					if
						Requirement.item_id == "gold"
						and ((ReadPlayerField("Items") or {}).gold or 0) < Requirement.amount
					then
						MaterialId = "gold"
						TargetCount = Requirement.amount
						break
					end
				end

				if MaterialId == "Selected evolution" then
					return nil, "Evolution materials collected"
				end
			end
		end

		local Owned = (ReadPlayerField("Items") or {})[MaterialId] or 0

		if Owned >= TargetCount then
			return nil, MaterialId .. " goal complete"
		end

		local FarmObjective = FindMaterialSource(MaterialId)

		if not FarmObjective then
			for MerchantId, Merchant in pairs(Modules.Merchants.getAll()) do
				for _, Offer in ipairs(Merchant.offers) do
					if Offer.itemId == MaterialId then
						return nil,
							string.format(
								"%s sells %s for %d %s; select its offer under Shops & upgrades",
								Merchant.displayName or MerchantId,
								MaterialId,
								Offer.price,
								Merchant.currencyId
							)
					end
				end
			end

			return nil, "No verified source for " .. MaterialId
		end

		return FarmObjective, string.format("%s %d/%d", MaterialId, Owned, TargetCount)
	end

	function ScriptSession.PreviewMaterialGoal(): (Job?, string?)
		return SelectMaterialObjective()
	end

	local SelectCurrencyObjective: (string, boolean?) -> (Job?, string?)
	local SelectProgressionObjective: (boolean?) -> (Job?, string?)

	local function SelectPriorityObjective(Preview: boolean?, OnlyPriority: string?): (Job?, string?)
		ObserveBossRespawns()
		local CurrentWorld = ReadCurrentWorld()
		local Seen = {}
		local Explanation = "No priority is available"

		for PriorityIndex, Priority in ipairs(FarmSettings.Priorities or {}) do
			if OnlyPriority and Priority ~= OnlyPriority then
				continue
			end

			if Seen[Priority] then
				continue
			end

			Seen[Priority] = true
			local FarmObjective = nil
			local Reason = Priority

			if Priority == "Target" and FarmSettings.Enemy ~= "Any" then
				local WorldId = FindEnemyWorld(FarmSettings.Enemy)
				local BossWorld = Modules.Bosses.worldOfBoss(FarmSettings.Enemy)

				if BossWorld then
					FarmObjective = { Kind = "boss", World = BossWorld, EnemyId = FarmSettings.Enemy }
				elseif WorldId and Modules.Overworld.isWorldUnlocked(ReadPlayerField("ClearedBosses"), WorldId) then
					FarmObjective = { Kind = "kill", World = WorldId, EnemyId = FarmSettings.Enemy }
					for CampId, Camp in pairs(Modules.Overworld.getCamps(WorldId)) do
						if Camp.bossCharacterId == FarmSettings.Enemy then
							FarmObjective.CampId = CampId
							break
						end
					end
				end
			elseif Priority == "Materials" then
				FarmObjective, Reason = SelectMaterialObjective()
			elseif Priority == "Progression" and State.Features.AutoProgression then
				FarmObjective, Reason = SelectProgressionObjective(Preview)
			elseif Priority == "Coins" then
				FarmObjective, Reason = SelectCurrencyObjective("gold", Preview)
			elseif Priority == "Gems" then
				FarmObjective, Reason = SelectCurrencyObjective("gems", Preview)
			elseif Priority == "Raids" then
				local Offered = Peek(Modules.Offers.OfferedPairs) or {}
				local Standing = Peek(Modules.Offers.Standing)
				local RaidTier = FarmSettings.AdaptiveRaidTier and State.AdaptiveTier or FarmSettings.RaidTier

				if Standing and RaidTier <= Standing.opened_tier and RaidCooldownSeconds() <= 0 then
					for _, RaidOffer in ipairs(Offered) do
						if
							RaidTeamAllowed(RaidOffer)
							and (FarmSettings.Raid == "Rotation" or RaidOffer.baseId == FarmSettings.Raid)
						then
							FarmObjective = { Kind = "raid" }
							break
						end
					end
				elseif RaidCooldownSeconds() > 0 then
					Reason = string.format("Raids ready in %ds", math.ceil(RaidCooldownSeconds()))
				end
			elseif Priority == "Quests" and State.Features.Quests then
				FarmObjective = SelectQuestObjective()
			elseif Priority == "Missions" and FarmSettings.Mission ~= "" then
				if not Modules.QuestLogic.missionRefusal(FarmSettings.Mission, Peek(Modules.Context)) then
					FarmObjective = { Kind = "mission", MissionId = FarmSettings.Mission }
				end
			elseif Priority == "Bosses" then
				local WorldId = FarmSettings.World == "Current" and CurrentWorld or FarmSettings.World

				if WorldId and Modules.Bosses.get(WorldId) then
					FarmObjective = { Kind = "boss", World = WorldId }
				end
			elseif Priority == "Mobs" then
				FarmObjective = { Kind = "kill", World = CurrentWorld, EnemyId = "Any" }
			end

			if FarmObjective and FarmObjective.CampId then
				local ReadyAt = State.BossReadyAt[FarmObjective.World .. ":" .. FarmObjective.CampId] or 0

				if ReadyAt > workspace:GetServerTimeNow() then
					FarmObjective = nil
					Reason = Priority .. " waits for boss respawn"
				end
			end

			if
				FarmObjective
				and FarmObjective.Kind == "kill"
				and typeof(FarmObjective.EnemyId) == "string"
				and FarmObjective.EnemyId ~= "Any"
			then
				local Away = FarmObjective.World ~= CurrentWorld
				local EnemyId = FarmObjective.EnemyId
				local Waiting = os.clock() < (State.UnavailableUntil[EnemyId] or 0)

				if Waiting or (not Away and #CollectEnemyPacks(EnemyId) == 0) then
					FarmObjective = nil
					Reason = Priority .. " waits for " .. EnemyId
					if not Waiting and not Preview then
						State.UnavailableUntil[EnemyId] = os.clock() + 5
					end
				end
			end

			if FarmObjective then
				local Paused, FailureReason = ObjectivePaused(FarmObjective)

				if Paused then
					Explanation = Priority .. " waits after " .. tostring(FailureReason)
					continue
				end

				local Choice = string.format("%d. %s", PriorityIndex, Priority)

				if not Preview and State.DirectorChoice ~= Choice then
					if State.Target then
						StopCombatOrders()
					end

					State.DirectorChoice = Choice
					State.DirectorReason = Reason
					RecordSessionMessage("Priority " .. Choice .. ": " .. Reason)
				end

				return FarmObjective, Reason
			end

			Explanation = Reason
		end

		if not Preview and not OnlyPriority then
			State.DirectorChoice = ""
			State.DirectorReason = Explanation
		end

		return nil, Explanation
	end

	local function ReadCurrencyEarned(CurrencyId: string): number?
		local Stats = ReadPlayerField("Stats")

		if not Stats then
			return nil
		end

		return CurrencyId == "gems" and Stats.TotalGemsEarned or Stats.TotalGoldEarned
	end

	local function CurrencyRouteKey(FarmObjective: Job): string
		return table.concat({
			FarmObjective.CurrencyId or "",
			FarmObjective.Kind,
			FarmObjective.World or "",
			FarmObjective.CampId or FarmObjective.RaidId or FarmObjective.MissionId or "",
			FarmObjective.Kind == "raid" and tostring(FarmObjective.RaidTier or State.AdaptiveTier) or "",
		}, ":")
	end

	local function EstimateCurrencyDrops(Drops: any, CurrencyId: string): number
		local ExpectedAmount = 0

		for _, Drop in ipairs(Drops or {}) do
			if (Drop.item or Drop.itemId) == CurrencyId then
				local Minimum = Drop.min or Drop.amount or 0
				local Maximum = Drop.max or Drop.amount or Minimum

				ExpectedAmount += (Minimum + Maximum) * 0.5 * (Drop.chance or 1)
			end
		end

		return ExpectedAmount
	end

	local function RecordCurrencyReadError(Label: string, Error: any): ()
		if State.CurrencyReadFailures[Label] then
			return
		end

		State.CurrencyReadFailures[Label] = true
		RecordFarmError(Label .. ": " .. tostring(Error))
	end

	local function SampleCurrencyIncome(): ()
		if not State.Enabled then
			return
		end

		local CurrencyId = (State.Job and State.Job.CurrencyId)
			or (IsInPrivateRun() and State.CurrencyRoute and State.CurrencyRoute.CurrencyId)
			or (FarmSettings.Mode == "Coins" and "gold" or "gems")
		local TotalEarned = ReadCurrencyEarned(CurrencyId)
		local CurrentTime = os.time()

		if not TotalEarned then
			return
		end

		if State.CurrencyStartedAt == 0 then
			State.CurrencyStartedAt = CurrentTime
			State.CurrencyEarnedAtStart = ReadCurrencyEarned("gems") or 0
		end

		if
			State.CurrencyLastAt > 0
			and State.CurrencyRoute
			and State.CurrencyRoute.CurrencyId == CurrencyId
			and (
				FarmSettings.Mode == "Coins"
				or FarmSettings.Mode == "Gems"
				or (FarmSettings.Mode == "Smart" and State.Job and State.Job.CurrencyId == CurrencyId)
				or (FarmSettings.Mode == "Smart" and IsInPrivateRun())
			)
		then
			local ElapsedSeconds = math.max(0, CurrentTime - State.CurrencyLastAt)
			local EarnedCurrency = math.max(0, TotalEarned - State.CurrencyLastEarned)
			local RouteKey = CurrencyRouteKey(State.CurrencyRoute)
			local CurrencyYield = State.CurrencyRates[RouteKey] or { Earned = 0, Seconds = 0, LastAt = CurrentTime }

			CurrencyYield.Earned += EarnedCurrency
			CurrencyYield.Seconds += ElapsedSeconds
			CurrencyYield.LastAt = CurrentTime
			if CurrencyYield.Seconds > 300 then
				CurrencyYield.Earned *= 300 / CurrencyYield.Seconds
				CurrencyYield.Seconds = 300
			end

			State.CurrencyRates[RouteKey] = CurrencyYield
		end

		State.CurrencyLastEarned = TotalEarned
		State.CurrencyLastAt = CurrentTime
	end

	SelectCurrencyObjective = function(CurrencyId: string, Preview: boolean?): (Job?, string?)
		if not Preview then
			ObserveBossRespawns()
		end

		local Items = ReadPlayerField("Items") or {}
		local TargetCount = CurrencyId == "gems" and FarmSettings.GemTarget or FarmSettings.CoinTarget

		if TargetCount > 0 and (Items[CurrencyId] or 0) >= TargetCount then
			return nil, "Currency goal reached"
		end

		local CurrencyRoutes = {}
		local RouteMode = CurrencyId == "gems" and FarmSettings.GemRoute or "Smart"
		local ClearedBosses = ReadPlayerField("ClearedBosses") or {}
		local CurrentRoute = State.CurrencyRoute

		if
			CurrentRoute
			and CurrentRoute.CurrencyId == CurrencyId
			and CurrentRoute.Kind == "mission"
			and State.Runs == State.CurrencyMissionRunCount
			and not ObjectivePaused(CurrentRoute)
		then
			return CurrentRoute, "Finishing " .. (CurrentRoute.MissionId or "mission")
		end

		if CurrencyId == "gems" and (RouteMode == "Smart" or RouteMode == "Missions") then
			local QuestContext = Peek(Modules.Context)
			local BestMission = nil
			local BestGems = 0

			for _, Mission in ipairs(Modules.Missions.getAll()) do
				local Gems = EstimateCurrencyDrops(Mission.rewards, "gems")

				local MissionObjective = { Kind = "mission", World = Mission.worldId, MissionId = Mission.id }

				if
					Gems > BestGems
					and (State.CurrencyMissionUntil[Mission.id] or 0) < os.time()
					and not ObjectivePaused(MissionObjective)
				then
					local MissionRead, Refusal = pcall(Modules.QuestLogic.missionRefusal, Mission.id, QuestContext)

					if MissionRead and not Refusal then
						BestMission = Mission
						BestGems = Gems
					elseif not MissionRead and not Preview then
						RecordCurrencyReadError("Mission " .. Mission.id, Refusal)
					end
				end
			end

			if BestMission then
				local MissionObjective = {
					Kind = "mission",
					World = BestMission.worldId,
					MissionId = BestMission.id,
					CurrencyId = CurrencyId,
				}

				if not Preview then
					State.CurrencyMissionUntil[BestMission.id] = os.time() + 900
					State.CurrencyMissionRunCount = State.Runs
					State.CurrencyRoute = MissionObjective
					State.CurrencyRouteAt = os.time()
				end

				return MissionObjective, string.format("%s offers %d gems", BestMission.id, BestGems)
			end
		end

		if RouteMode ~= "Missions" and RouteMode ~= "Raids" then
			for WorldIndex, WorldId in ipairs(Modules.Overworld.getReleasedWorldIds()) do
				if
					WorldId ~= Modules.Overworld.CITY_ID
					and not Modules.Overworld.isWorldUnlocked(ClearedBosses, WorldId)
				then
					continue
				end

				local WorldPriority = WorldIndex * 3
				local DropsRead, KillDrops = pcall(Modules.Overworld.getKillDrops, WorldId)

				if DropsRead then
					WorldPriority += EstimateCurrencyDrops(KillDrops, CurrencyId)
				elseif not Preview then
					RecordCurrencyReadError("World drops " .. WorldId, KillDrops)
				end

				table.insert(CurrencyRoutes, {
					Objective = { Kind = "kill", World = WorldId, EnemyId = "Any", CurrencyId = CurrencyId },
					TrialPriority = WorldPriority,
				})

				local BestCampRoute = nil
				local BestChestRate = 0

				for CampId, Camp in pairs(Modules.Overworld.getCamps(WorldId)) do
					if Camp.bossCharacterId then
						local ReadyAt = State.BossReadyAt[WorldId .. ":" .. CampId] or 0
						local ChestReward = 0

						for _, Route in ipairs(Modules.EnemyDrops.of(Camp.bossCharacterId)) do
							if Route.worldId == WorldId and Route.kind == "chest" then
								ChestReward = math.max(ChestReward, EstimateCurrencyDrops(Route.drops, CurrencyId))
							end
						end

						if ChestReward > 0 and ReadyAt <= workspace:GetServerTimeNow() then
							local RespawnRead, RespawnSeconds =
								pcall(Modules.Overworld.getCampRespawnSeconds, WorldId, CampId)
							local WaitSeconds = RespawnRead and tonumber(RespawnSeconds) or 180
							if not tonumber(RespawnSeconds) and not Preview then
								RecordCurrencyReadError(
									"Boss return " .. CampId,
									tostring(RespawnSeconds) .. "; using 180 seconds"
								)
							end
							local ChestRate = ChestReward / math.max(30, WaitSeconds)

							if ChestRate > BestChestRate then
								BestCampRoute = {
									Kind = "kill",
									World = WorldId,
									EnemyId = Camp.bossCharacterId,
									CampId = CampId,
									CurrencyId = CurrencyId,
								}
								BestChestRate = ChestRate
							end
						end
					end
				end

				if BestCampRoute then
					table.insert(CurrencyRoutes, { Objective = BestCampRoute, TrialPriority = BestChestRate * 8 })
				end
			end
		end

		if CurrencyId == "gems" and (RouteMode == "Smart" or RouteMode == "Raids") and RaidCooldownSeconds() <= 0 then
			local Standing = Peek(Modules.Offers.Standing)
			local Offered = Peek(Modules.Offers.OfferedPairs) or {}
			local RaidTier = FarmSettings.AdaptiveRaidTier and State.AdaptiveTier or FarmSettings.RaidTier
			local RaidOffer = nil
			local OfferKeys = Peek(Modules.Offers.Keys)
			local OfferDay = Peek(Modules.Offers.Day)

			for _, OfferedRaid in ipairs(Offered) do
				if RaidTeamAllowed(OfferedRaid) then
					RaidOffer = RaidOffer or OfferedRaid

					if OfferKeys and (OfferKeys.freeChestDays or {})[OfferedRaid.baseId] ~= OfferDay then
						RaidOffer = OfferedRaid
						break
					end
				end
			end

			if Standing and RaidTier <= Standing.opened_tier and RaidOffer then
				local GemsRead, RaidGems = pcall(Modules.RaidRun.chestGems, RaidOffer.baseId, RaidTier)
				local TrialPriority = GemsRead and tonumber(RaidGems) or nil
				if not TrialPriority and not Preview then
					RecordCurrencyReadError("Raid chest gems", tostring(RaidGems) .. "; using baseline estimate")
				end

				local Record = State.RaidTierRecords[tostring(RaidTier)]
				local Attempts = Record and Record.Attempts or 0
				local Wins = Record and Record.Wins or 0
				local WinChance = (Wins + 1) / (Attempts + 2)

				table.insert(CurrencyRoutes, {
					Objective = {
						Kind = "raid",
						RaidId = RaidOffer.baseId,
						RaidTier = RaidTier,
						CurrencyId = CurrencyId,
					},
					TrialPriority = TrialPriority and TrialPriority * WinChance / 240 or 3,
				})
			end
		end

		local RaidChoice = nil
		local BestObservedRate = 0

		for _, CandidateRoute in ipairs(CurrencyRoutes) do
			if CandidateRoute.Objective.Kind == "raid" then
				RaidChoice = CandidateRoute
			else
				local CurrencyYield = State.CurrencyRates[CurrencyRouteKey(CandidateRoute.Objective)]

				if CurrencyYield and CurrencyYield.Seconds >= 30 then
					BestObservedRate = math.max(BestObservedRate, CurrencyYield.Earned / CurrencyYield.Seconds)
				end
			end
		end

		if RaidChoice and RaidChoice.TrialPriority > BestObservedRate * 1.15 then
			if not Preview then
				State.CurrencyRoute = RaidChoice.Objective
				State.CurrencyRouteAt = os.time()
				State.CurrencyLastEarned = ReadCurrencyEarned(CurrencyId) or 0
				State.CurrencyLastAt = os.time()
			end

			return RaidChoice.Objective, "Raid pays more than measured farms"
		end

		table.sort(CurrencyRoutes, function(Left: any, Right: any): boolean
			return Left.TrialPriority > Right.TrialPriority
		end)

		if #CurrencyRoutes == 0 then
			return nil, "No unlocked currency route"
		end

		if CurrentRoute and not Preview and os.time() - State.CurrencyRouteAt < FarmSettings.CurrencyRouteSeconds then
			for _, CandidateRoute in ipairs(CurrencyRoutes) do
				if
					CurrencyRouteKey(CandidateRoute.Objective) == CurrencyRouteKey(CurrentRoute)
					and not ObjectivePaused(CurrentRoute)
				then
					return CurrentRoute, "Measuring " .. CurrentRoute.Kind .. " in " .. (CurrentRoute.World or "raid")
				end
			end
		end

		local ChosenRoute = nil
		local BestEarnedPerSecond = -1

		for _, CandidateRoute in ipairs(CurrencyRoutes) do
			if ObjectivePaused(CandidateRoute.Objective) then
				continue
			end

			local CurrencyYield = State.CurrencyRates[CurrencyRouteKey(CandidateRoute.Objective)]

			if not CurrencyYield or CurrencyYield.Seconds < 30 or os.time() - (CurrencyYield.LastAt or 0) >= 1800 then
				ChosenRoute = CandidateRoute.Objective
				break
			end

			local EarnedPerSecond = CurrencyYield.Earned / CurrencyYield.Seconds

			if EarnedPerSecond > BestEarnedPerSecond then
				BestEarnedPerSecond = EarnedPerSecond
				ChosenRoute = CandidateRoute.Objective
			end
		end

		if not ChosenRoute then
			return nil, "No currency route is ready"
		end

		if not Preview then
			State.CurrencyRoute = ChosenRoute
			State.CurrencyRouteAt = os.time()
			State.CurrencyLastEarned = ReadCurrencyEarned(CurrencyId) or 0
			State.CurrencyLastAt = os.time()
		end

		return ChosenRoute, string.format("%s in %s", ChosenRoute.Kind, ChosenRoute.World or "raid")
	end

	local function SelectFarmObjective(): Job?
		if FarmSettings.Mode == "Coins" then
			return SelectCurrencyObjective("gold")
		end

		if FarmSettings.Mode == "Gems" then
			return SelectCurrencyObjective("gems")
		end

		if FarmSettings.Mode == "Smart" then
			return SelectPriorityObjective()
		end

		if FarmSettings.Mode == "Upgrades" then
			return nil
		end

		if FarmSettings.Mode == "Mobs" then
			return {
				Kind = "kill",
				World = FarmSettings.World == "Current" and ReadCurrentWorld() or FarmSettings.World,
			}
		end

		if FarmSettings.Mode == "Bosses" then
			return {
				Kind = "boss",
				World = FarmSettings.World == "Current" and ReadCurrentWorld() or FarmSettings.World,
			}
		end

		if FarmSettings.Mode == "Missions" then
			return { Kind = "mission", MissionId = FarmSettings.Mission }
		end

		if FarmSettings.Mode == "Raids" then
			return { Kind = "raid" }
		end

		if FarmSettings.Mode == "Tower" then
			return { Kind = "tower", TowerId = FarmSettings.TowerId }
		end

		return SelectQuestObjective()
			or { Kind = "kill", World = FarmSettings.World == "Current" and ReadCurrentWorld() or FarmSettings.World }
	end

	function ScriptSession.PreviewSmartPlan(): (Job?, string?)
		return SelectPriorityObjective(true)
	end

	local function AdvanceQuestProgress(): (boolean?, string?)
		if not State.Features.Quests or IsInPrivateRun() or not AcquireActionCooldown("Quests", 2) then
			return false, nil
		end

		local QuestContext = Peek(Modules.Context)

		for QuestId in pairs(QuestContext.questProgress or {}) do
			if Modules.QuestLogic.getQuestState(QuestId, QuestContext) ~= "claimable" then
				continue
			end

			local Npc = Modules.QuestLogic.handInNpc(QuestId, QuestContext)

			SetActivityText("Claiming " .. QuestId)
			if Npc then
				local Target = Modules.QuestGo.target(QuestId, QuestContext)

				if Target and Target.worldId and Target.worldId ~= ReadCurrentWorld() then
					local Arrived, Error = TravelToWorld(Target.worldId)

					if not Arrived then
						return true, Error
					end
				end

				local Model = Modules.NpcModels.shown(Npc)
				local Position = Model and Model.Parent and FindInstancePosition(Model)

				if Position then
					local Arrived, Error = ApproachPosition(Position, 9)

					if not Arrived then
						return true, Error
					end
				end

				local Claimed, Error = InvokeGameRequest("ClaimNpcOffer", Npc, QuestId)

				if Claimed then
					QueueWebhookReport("Quests", "Quest completed", QuestId)
				end

				return Claimed, Error
			end

			local Claimed, Error = InvokeGameRequest("ClaimQuest", QuestId)

			if Claimed then
				QueueWebhookReport("Quests", "Quest completed", QuestId)
			end

			return Claimed, Error
		end

		local Lines = Modules.Quests.getAllLines()
		local Ids = {}

		for QuestId in pairs(Lines) do
			table.insert(Ids, QuestId)
		end

		table.sort(Ids)
		for _, LineId in ipairs(Ids) do
			local Line = Lines[LineId]
			local QuestId = Line.quests[((QuestContext.claimedQuestlines or {})[LineId] or 0) + 1]

			if not QuestId then
				continue
			end

			local Offer = Modules.QuestLogic.getOffer(QuestId, QuestContext)

			if not Offer or not Offer.available then
				continue
			end

			local Target = Modules.QuestGo.target(QuestId, QuestContext)

			if Target and Target.worldId and ReadCurrentWorld() ~= Target.worldId then
				local Arrived, Error = TravelToWorld(Target.worldId)

				if not Arrived then
					return true, Error
				end
			end

			local Model = Modules.NpcModels.shown(Offer.npcId)

			if not Model or not Model.Parent then
				continue
			end

			local Position = FindInstancePosition(Model)

			if not Position then
				continue
			end

			local Arrived, Error = ApproachPosition(Position, 9)

			if not Arrived then
				return true, Error
			end

			local Met, MetError = SendGameEvent("MeetNpc", Offer.npcId)

			if not Met then
				return nil, MetError
			end

			SetActivityText("Accepting " .. QuestId)
			return InvokeGameRequest("AcceptNpcQuest", Offer.npcId, QuestId)
		end

		return false, nil
	end

	local function PurchaseRepair(RepairId: string): (boolean?, string?)
		local Repaired = ReadPlayerField("Repaired") or {}

		if Repaired[RepairId] then
			return true, nil
		end

		if not State.Features.Repairs then
			return nil, "Enable repairs to unlock " .. RepairId
		end

		local RepairDefinition = Modules.Repairs.get(RepairId)

		if not RepairDefinition then
			return nil, "Repair missing: " .. RepairId
		end

		local Plan, PlanError = Modules.RepairRules.planRepair(
			Repaired,
			ReadPlayerField("ClearedBosses"),
			ReadPlayerField("Items"),
			RepairId
		)

		if not Plan then
			return nil, PlanError
		end

		if RepairDefinition.requires and not Repaired[RepairDefinition.requires] then
			return nil, "Repair prerequisite: " .. RepairDefinition.requires
		end

		if
			RepairDefinition.requiredWorld
			and not Modules.Overworld.isWorldUnlocked(ReadPlayerField("ClearedBosses"), RepairDefinition.requiredWorld)
		then
			return nil, "Repair world locked: " .. RepairDefinition.requiredWorld
		end

		local Currency = Modules.Repairs.currencyOf(RepairDefinition)

		if Currency ~= "gold" then
			return nil, "Repair requires separately selected currency: " .. Currency
		end

		local Price = RepairDefinition.price
		local Gold = (ReadPlayerField("Items") or {}).gold or 0

		if not Price or Gold - Price < GetGoldReserve() or State.GoldSpent + Price > FarmSettings.GoldBudget then
			return nil, "Repair gold reserve or budget reached: " .. RepairId
		end

		if not AcquireActionCooldown("Repair:" .. RepairId, 8) then
			return false, nil
		end

		SetActivityText("Repairing " .. RepairDefinition.label)
		local RepairPurchased, Error = InvokeGameRequest("RepairObject", RepairId)

		if not RepairPurchased then
			return nil, Error
		end

		State.GoldSpent += Price
		return false, nil
	end

	function ScriptSession.PreviewSpendingPlan(): any
		local Gold = (ReadPlayerField("Items") or {}).gold or 0
		local Reserve = GetGoldReserve()
		local BudgetLeft = math.max(0, FarmSettings.GoldBudget - State.GoldSpent)
		local Spendable = math.max(0, math.min(Gold - Reserve, BudgetLeft))
		local Upgrade = FarmSettings.UpgradeId ~= "" and Modules.Repairs.get(FarmSettings.UpgradeId)
		local Price = Upgrade and Upgrade.price or 0

		return {
			Gold = Gold,
			Reserve = Reserve,
			Spendable = Spendable,
			UpgradeId = FarmSettings.UpgradeId,
			UpgradePrice = Price,
			UpgradeGap = math.max(0, Price - Spendable),
		}
	end

	local function AdvanceFarmObjective(FarmObjectiveOverride: Job?): (boolean?, string?)
		if IsInPrivateRun() then
			return false, nil
		end

		State.Job = FarmObjectiveOverride or SelectFarmObjective()
		local FarmObjective = State.Job

		if not FarmObjective then
			return false, nil
		end

		if FarmObjective.World and FarmObjective.World ~= ReadCurrentWorld() then
			local Arrived, Error = TravelToWorld(FarmObjective.World)

			return true, Error
		end

		if FarmObjective.Kind == "tower" then
			local TowerId = FarmObjective.TowerId or "infinite"
			local Tower = Modules.TowerMode.getTower(TowerId)

			if not Tower then
				return nil, "Tower unavailable: " .. TowerId
			end

			local Checked, Open = pcall(Modules.TowerMode.isOpen, TowerId, Peek(Modules.Context))
			if not Checked then
				return nil, tostring(Open)
			end
			if not Open then
				return nil, "Tower is locked: " .. TowerId
			end
			if not AcquireActionCooldown("StartTower", 8) then
				return true, nil
			end

			SetActivityText("Entering " .. TowerId .. " tower")
			return InvokeGameRequest("Tower_Start", TowerId)
		end

		if FarmObjective.Kind == "boss" then
			local BossWorldId = FarmObjective.World

			if not BossWorldId or BossWorldId == Modules.Overworld.CITY_ID then
				return nil, "Select a world with a boss"
			end

			local Gate = nil

			for _, BossGate in ipairs(CollectionService:GetTagged("BossGate")) do
				if
					BossGate.Parent
					and BossGate:IsDescendantOf(workspace)
					and BossGate:GetAttribute("WorldId") == BossWorldId
				then
					Gate = BossGate
					break
				end
			end

			if Gate then
				local Position = FindInstancePosition(Gate)

				if Position then
					local Arrived, Error = ApproachPosition(Position, 10)

					if not Arrived then
						return true, Error
					end
				end
			end

			local GateRepair = Modules.Repairs.forBossGate(BossWorldId)

			if GateRepair and not (ReadPlayerField("Repaired") or {})[GateRepair.id] then
				local Repaired, Error = PurchaseRepair(GateRepair.id)

				if not Repaired then
					if Error then
						SetActivityText(Error)
					end

					State.Job = { Kind = "kill", World = BossWorldId }
					return false, nil
				end
			end

			if AcquireActionCooldown("ChallengeBoss", 10) then
				SetActivityText("Challenging " .. Modules.Bosses.getName(BossWorldId))
				return InvokeGameRequest("ChallengeBoss", BossWorldId)
			end

			return true, nil
		end

		if FarmObjective.Kind == "mission" then
			if not FarmObjective.MissionId or FarmObjective.MissionId == "" then
				return nil, "Choose a mission"
			end

			local MissionDefinition = Modules.Missions.get(FarmObjective.MissionId)

			if not MissionDefinition then
				return nil, "Mission unavailable: " .. FarmObjective.MissionId
			end

			local Refusal = Modules.QuestLogic.missionRefusal(FarmObjective.MissionId, Peek(Modules.Context))

			if Refusal then
				return nil, Refusal
			end

			if MissionDefinition.worldId and ReadCurrentWorld() ~= MissionDefinition.worldId then
				local Arrived, Error = TravelToWorld(MissionDefinition.worldId)

				if not Arrived then
					return true, Error
				end
			end

			local Lobby = Peek(Modules.Lobby.CurrentLobby)

			if not Lobby then
				if AcquireActionCooldown("OpenMission", 5) then
					Modules.Lobby.OpenMission(FarmObjective.MissionId)
				end
			elseif Lobby.leaderUserId ~= LocalPlayer.UserId then
				return nil, "Current party is led by another player"
			elseif Lobby.gamemodeData.missionId ~= FarmObjective.MissionId then
				if AcquireActionCooldown("OpenMission", 5) then
					Modules.Lobby.OpenMission(FarmObjective.MissionId)
				end
			elseif Lobby.state == "selecting" and AcquireActionCooldown("ReadyLobby", 6) then
				Modules.Lobby.ToggleReady()
			end

			SetActivityText("Starting " .. FarmObjective.MissionId)
			return true, nil
		end

		if FarmObjective.Kind == "raid" then
			if RaidCooldownSeconds() > 0 then
				return false, nil
			end

			local Offered = {}

			for _, RaidOffer in ipairs(Peek(Modules.Offers.OfferedPairs) or {}) do
				if RaidTeamAllowed(RaidOffer) then
					table.insert(Offered, RaidOffer)
				end
			end

			local Pair = nil
			local Keys = Peek(Modules.Offers.Keys)
			local Day = Peek(Modules.Offers.Day)
			if FarmObjective.RaidId then
				for _, RaidOffer in ipairs(Offered) do
					if RaidOffer.baseId == FarmObjective.RaidId then
						Pair = RaidOffer
						break
					end
				end
			end

			if
				not Pair
				and FarmSettings.Raid == "Rotation"
				and Keys
				and State.LastRaidAction ~= "Retry raid"
			then
				for _, RaidOffer in ipairs(Offered) do
					if
						(Keys.freeChestDays or {})[RaidOffer.baseId] ~= Day
						and (State.LastRaidAction ~= "Next raid" or RaidOffer.baseId ~= State.LastRaidBaseId)
					then
						Pair = RaidOffer
						break
					end
				end
			end

			if not Pair then
				for _, RaidOffer in ipairs(Offered) do
					local MatchesRetry = State.LastRaidAction ~= "Retry raid" or State.LastRaidBaseId == ""

					if RaidOffer.baseId == State.LastRaidBaseId then
						MatchesRetry = true
					end

					if
						(
							FarmSettings.Raid == "Rotation"
							or RaidOffer.baseId == FarmSettings.Raid
						)
						and MatchesRetry
						and (State.LastRaidAction ~= "Next raid" or RaidOffer.baseId ~= State.LastRaidBaseId)
					then
						Pair = RaidOffer
						break
					end
				end
			end

			if not Pair and State.LastRaidAction == "Next raid" then
				for _, RaidOffer in ipairs(Offered) do
					if
						FarmSettings.Raid == "Rotation"
						or RaidOffer.baseId == FarmSettings.Raid
					then
						Pair = RaidOffer
						break
					end
				end
			end

			if not Pair then
				return nil, "Selected raid is outside the current rotation"
			end

			local Standing = Peek(Modules.Offers.Standing)
			local RaidTier = FarmSettings.AdaptiveRaidTier and State.AdaptiveTier or FarmSettings.RaidTier

			if not Standing or RaidTier > Standing.opened_tier then
				return nil, "Raid tier locked"
			end

			local RaidSelectionChanged = State.LastRaidTier ~= RaidTier
				or State.LastRaidBaseId ~= Pair.baseId
				or State.LastRaidWildcardId ~= Pair.wildcardId
			State.LastRaidTier = RaidTier
			State.LastRaidBaseId = Pair.baseId
			State.LastRaidWildcardId = Pair.wildcardId
			if RaidSelectionChanged and FarmSettings.ResumeAfterTeleport then
				local Saved, SaveError = SaveTeleportResume()

				if not Saved then
					RecordFarmError(SaveError or "Raid selection save failed")
				end
			end

			local Lobby = Peek(Modules.Lobby.CurrentLobby)

			if
				not Lobby
				or Lobby.gamemodeId ~= "raid"
				or Lobby.gamemodeData.baseId ~= Pair.baseId
				or Lobby.gamemodeData.tier ~= RaidTier
			then
				if Lobby and Lobby.leaderUserId ~= LocalPlayer.UserId then
					return nil, "Current party is led by another player"
				end

				if AcquireActionCooldown("ChooseRaid", 6) then
					Modules.Lobby.SetChosenChallenge(Pair.baseId, RaidTier)
				end
			elseif Lobby.state == "selecting" and AcquireActionCooldown("ReadyLobby", 6) then
				Modules.Lobby.ToggleReady()
			end

			SetActivityText(string.format("Starting %s tier %d", Pair.baseId, RaidTier))
			return true, nil
		end

		if FarmObjective.Kind == "find" then
			for _, QuestItemModel in ipairs(CollectionService:GetTagged("QuestItem")) do
				if not QuestItemModel.Parent or not QuestItemModel:IsDescendantOf(workspace) then
					continue
				end

				local Spot = QuestItemModel:GetAttribute(Modules.QuestItems.ID_ATTRIBUTE)

				if not Spot or Modules.QuestLogic.spotFound(FarmObjective.QuestId, Spot, Peek(Modules.Context)) then
					continue
				end

				local Quests = Modules.QuestLogic.questsFinding(Spot)

				if not table.find(Quests, FarmObjective.QuestId) then
					continue
				end

				local Position = FindInstancePosition(QuestItemModel)

				if not Position then
					continue
				end

				local Arrived, Error = ApproachPosition(Position, 7)

				if not Arrived then
					return true, Error
				end

				SetActivityText("Collecting " .. Spot)
				return InvokeGameRequest("FindQuestItem", Spot)
			end
		end

		return false, nil
	end

	local function OpenEligibleChests(): (boolean?, string?)
		if
			not State.Features.Loot
			and not (State.Job and State.Job.CampId and (State.Job.MaterialId or State.Job.CurrencyId))
		then
			return false, nil
		end

		local HumanoidRootPart = FindCharacterRoot()

		if not HumanoidRootPart then
			return false, nil
		end

		local MaterialCampPosition = State.Job and State.Job.MaterialId and State.Job.CampId
			and FindBossCampPosition(State.Job.World, State.Job.CampId) or nil
		local Chests = CollectionService:GetTagged("Chest")

		if MaterialCampPosition then
			table.sort(Chests, function(Left: Instance, Right: Instance): boolean
				local LeftPosition = FindInstancePosition(Left)
				local RightPosition = FindInstancePosition(Right)
				local LeftDistance = LeftPosition and (LeftPosition - MaterialCampPosition).Magnitude or math.huge
				local RightDistance = RightPosition and (RightPosition - MaterialCampPosition).Magnitude or math.huge

				return LeftDistance < RightDistance
			end)
		end

		for _, Chest in ipairs(Chests) do
			if not Chest.Parent or not Chest:IsDescendantOf(workspace) then
				continue
			end

			local ChestId = Chest:GetAttribute("ChestId")
			local Position = FindInstancePosition(Chest)

			if not ChestId or not Position then
				continue
			end

			if
				not Modules.ChestClaimants.mayClaim(
					Chest:GetAttribute(Modules.ChestClaimants.ATTRIBUTE),
					LocalPlayer.UserId
				)
			then
				continue
			end

			local ChestKeyId = Chest:GetAttribute(Modules.ChestClaimants.KEY_ATTRIBUTE)

			if
				ChestKeyId
				and not Modules.ChestClaimants.opensFor(
					Chest:GetAttribute(Modules.ChestClaimants.FREE_ATTRIBUTE),
					LocalPlayer.UserId,
					(ReadPlayerField("Items") or {})[ChestKeyId]
				)
			then
				continue
			end

			local NeedsKey = ChestKeyId
				and not Modules.ChestClaimants.opensFor(
					Chest:GetAttribute(Modules.ChestClaimants.FREE_ATTRIBUTE),
					LocalPlayer.UserId,
					0
				)

			if NeedsKey and State.Job and State.Job.CurrencyId and not State.Features.Loot then
				continue
			end

			if
				NeedsKey
				and (
					(FarmSettings.KeyChestLimit > 0 and State.KeyChests >= FarmSettings.KeyChestLimit)
					or ((ReadPlayerField("Items") or {})[ChestKeyId] or 0) <= FarmSettings.KeyReserve
				)
			then
				continue
			end

			local MaterialChest = MaterialCampPosition
				and (Position - MaterialCampPosition).Magnitude <= 100

			if (Position - HumanoidRootPart.Position).Magnitude > 150
				and not IsInPrivateRun() and not MaterialChest then
				continue
			end

			if not AcquireActionCooldown("Chest:" .. tostring(ChestId), 8) then
				continue
			end

			SetActivityText("Opening chest")
			local Arrived, Error = ApproachPosition(Position, 9)

			if not Arrived then
				State.Cooldowns["Chest:" .. tostring(ChestId)] = 0
				return true, Error
			end

			local MaterialId = State.Job and State.Job.MaterialId
			if MaterialId and State.Webhook.LastMaterialCount[MaterialId] == nil then
				State.Webhook.LastMaterialCount[MaterialId] = (ReadPlayerField("Items") or {})[MaterialId] or 0
			end

			local Sent, Message = SendGameEvent("OpenChest", ChestId)
			if Sent and IsInPrivateRun() then
				State.RaidChestRequestedAt = os.clock()
				State.RaidChestRequests += 1
			end

			if Sent and NeedsKey then
				State.KeyChests += 1
			end

			if Sent and MaterialId then
				task.delay(2, function(): ()
					if State.Destroyed then
						return
					end

					local Current = (ReadPlayerField("Items") or {})[MaterialId] or 0
					local Previous = State.Webhook.LastMaterialCount[MaterialId] or Current

					State.Webhook.LastMaterialCount[MaterialId] = Current
					if Current > Previous then
						QueueWebhookReport(
							"Materials",
							"Material collected",
							string.format("%s +%d (%d total)", MaterialId, Current - Previous, Current)
						)
					end
				end)
			end

			return Sent, Message
		end

		return false, nil
	end

	local function HasRaidChestToClaim(): boolean
		for _, Chest in ipairs(CollectionService:GetTagged("Chest")) do
			if Chest.Parent and Chest:IsDescendantOf(workspace) then
				local ClaimRead, Claimable = pcall(
					Modules.ChestClaimants.mayClaim,
					Chest:GetAttribute(Modules.ChestClaimants.ATTRIBUTE),
					LocalPlayer.UserId
				)

				if ClaimRead and Claimable then
					return true
				end
			end
		end

		return false
	end

	local CardScores = {
		Smart = {
			second_wind = 90,
			giant_slayer = 85,
			showdown = 75,
			grievous_wounds = 70,
			double_dose = 65,
			no_respite = 65,
			killer_instinct = 62,
			mend = 55,
			overload = 67,
			quickcast = 63,
			elemental_fury = 70,
			hold_the_line = 50,
			shatter = 65,
			deadeye = 60,
			finisher = 68,
			behind_the_shield = 62,
			triage = 50,
		},
		Damage = {
			giant_slayer = 95,
			finisher = 90,
			showdown = 85,
			elemental_fury = 82,
			overload = 80,
			killer_instinct = 78,
			shatter = 76,
			deadeye = 74,
			behind_the_shield = 72,
			double_dose = 70,
		},
		Survival = {
			second_wind = 100,
			mend = 90,
			hold_the_line = 84,
			triage = 78,
			no_respite = 72,
			grievous_wounds = 70,
		},
	}

	local function ScoreRaidCard(CardId: string, Intermission: any): (number, string)
		local Boon = Modules.RaidRun.getBoon(CardId)

		if not Boon then
			return -100, "unknown card"
		end

		local Preset = CardScores[FarmSettings.CardMode] or CardScores.Smart
		local Score = FarmSettings.CardMode == "Custom" and 0 or (Preset[CardId] or 40)
		local Reason = Boon.line or Boon.name or CardId
		local Taken = Intermission.taken or Intermission.cardsTaken or {}
		local Champions = ReadPlayerField("Champions") or {}
		local TeamClasses = {}
		local TeamElements = {}
		local TeamCount = 0

		for _, Uid in ipairs(ReadPlayerField("EquippedChampions") or {}) do
			local Champion = Champions[Uid]

			if Champion then
				local Definition = Modules.CharacterDefs.get(Champion.id)
				TeamCount += 1

				if Definition.class then
					TeamClasses[Definition.class] = (TeamClasses[Definition.class] or 0) + 1
				end

				if Definition.element then
					TeamElements[Definition.element] = (TeamElements[Definition.element] or 0) + 1
				end
			end
		end

		local WantedClass = Boon.class or (Boon.needs and Boon.needs.class)

		if WantedClass and TeamClasses[WantedClass] then
			Score += math.min(32, TeamClasses[WantedClass] * 11)
			Reason ..= " Matches your " .. WantedClass .. " team."
		elseif WantedClass then
			Score -= 45
		end

		if Boon.element and TeamElements[Boon.element] then
			Score += math.min(25, TeamElements[Boon.element] * 10)
		end

		if Boon.threat and typeof(Intermission.threats) == "table" and Intermission.threats[Boon.threat] then
			Score += 35
			Reason ..= " Answers the next threat."
		end

		if Boon.bossOnly and typeof(Intermission.roundIndex) == "number" then
			local RaidBase = Modules.RaidRun.getBase(State.LastRaidBaseId)
			local RoundCount = RaidBase and #(RaidBase.rounds or {}) or 0

			if RoundCount > 0 then
				Score += math.floor(30 * math.clamp(Intermission.roundIndex / RoundCount, 0, 1))
			end
		end

		for _, PartnerId in ipairs(Boon.combosWith or {}) do
			if Taken[PartnerId] or table.find(Taken, PartnerId) then
				Score += 20
			end
		end

		if Boon.restores and (FarmSettings.CardMode == "Survival" or State.RaidLosses > 0) then
			Score += 15 + math.min(State.RaidLosses, 3) * 5
			Reason ..= " Helps after a difficult run."
		end

		if Boon.restores and TeamCount > 0 and State.TeamHealthRatio then
			Score += math.floor((1 - math.clamp(State.TeamHealthRatio, 0, 1)) * 70)
		end

		if CardId == "mend" and State.LastRaidWildcardId == "weak_supports" and TeamClasses.Support then
			Score += 35
			Reason ..= " Helps your healers in this raid."
		end

		if Taken[CardId] or table.find(Taken, CardId) then
			Score -= 30
		end

		Score += FarmSettings.CardWeights[CardId] or 0

		for PriorityIndex, Wanted in ipairs(FarmSettings.CardPriority) do
			if Wanted == CardId then
				Score += 100 - PriorityIndex
				break
			end
		end

		return Score, Reason
	end

	local function SelectRaidCard(Intermission: any): (string?, string?)
		local BestId = nil
		local BestScore = -math.huge
		local BestReason = nil

		for _, CardId in ipairs(Intermission.cards or {}) do
			local Score, Reason = ScoreRaidCard(CardId, Intermission)

			if Score > BestScore then
				BestId = CardId
				BestScore = Score
				BestReason = Reason
			end
		end

		return BestId, BestReason
	end

	function ScriptSession.RankRaidCards(CardIds: { string }, Taken: { string }?): { any }
		local RankedCards = {}

		for _, CardId in ipairs(CardIds) do
			local Score, Reason = ScoreRaidCard(CardId, { taken = Taken or {} })

			table.insert(RankedCards, { CardId = CardId, Score = Score, Effect = Reason })
		end

		table.sort(RankedCards, function(Left, Right): boolean
			return Left.Score > Right.Score
		end)

		return RankedCards
	end

	local function AdvanceRunProgress(): (boolean?, string?)
		if not State.Features.ContinueRuns then
			return false, nil
		end

		if IsInPrivateRun() and Peek(Modules.Globals.GamemodeId) == "raid" then
			local RaidFolder = ReplicatedStorage:FindFirstChild("GamemodeState")
			local ActivityRead, ActivityId = pcall(function(): any
				return RaidFolder and RaidFolder:GetAttribute("ActivityId")
			end)

			if ActivityRead and typeof(ActivityId) == "string" then
				local Parsed, Base, ActivityTier = pcall(Modules.RaidRun.parseActivityId, ActivityId)

				if Parsed and Base and typeof(ActivityTier) == "number" then
					State.LastRaidBaseId = Base.id
					State.LastRaidTier = ActivityTier

					if State.LastRaidWildcardId == "" then
						for _, RaidOffer in ipairs(Peek(Modules.Offers.OfferedPairs) or {}) do
							if RaidOffer.baseId == Base.id then
								State.LastRaidWildcardId = RaidOffer.wildcardId
								break
							end
						end
					end
				end
			end

			if RaidFolder and State.LastRaidWildcardId == "" then
				local ModifiersRaw = RaidFolder:GetAttribute("StageModifiers")
				local Decoded, Modifiers = pcall(HttpService.JSONDecode, HttpService, ModifiersRaw or "[]")

				if Decoded and typeof(Modifiers) == "table" then
					for _, Modifier in ipairs(Modifiers) do
						if Modifier.kind == "classHealing" and Modifier.class == "Support" then
							State.LastRaidWildcardId = "weak_supports"
							break
						end
					end
				end
			end
		end

		if IsInPrivateRun() and Peek(Modules.Globals.GamemodeId) == "raid" and State.RaidStartedAt == 0 then
			State.RaidStartedAt = os.clock()
		end

		if IsInPrivateRun() and Peek(Modules.Globals.CurrentWindowId) == "Dialogue" then
			if AcquireActionCooldown("Dialogue", 0.8) then
				Modules.Dialogue.Advance()
			end

			SetActivityText("Continuing mission dialogue")
			return true, nil
		end

		if IsInPrivateRun() and State.Features.Quests and Peek(Modules.Globals.CurrentWindowId) == "QuestOffer" then
			if AcquireActionCooldown("QuestOffer", 2) then
				Modules.Npc.AcceptOffer()
			end

			return true, nil
		end

		local Raw = Peek(Modules.Globals.RaidIntermission)

		if Raw and Raw ~= "" then
			local IntermissionDecoded, Intermission = pcall(HttpService.JSONDecode, HttpService, Raw)

			if not IntermissionDecoded then
				return nil, "Invalid raid intermission: " .. tostring(Intermission)
			end

			if not AcquireActionCooldown("Intermission", 1.5) then
				return true, nil
			end

			local Card, Reason = SelectRaidCard(Intermission)
			if Card and not Intermission.gateAt then
				local Sent, Error = SendGameEvent("Raid_VoteCard", Card)

				if not Sent then
					return nil, Error
				end

				if State.CardChoice ~= Card then
					State.CardChoice = Card
					RecordSessionMessage("Raid card " .. Card .. ": " .. tostring(Reason))
				end
			end

			SetActivityText("Raid intermission")
			if Intermission.gateAt then
				return SendGameEvent("Raid_ReadyNextStage")
			end

			return true, nil
		end

		if Peek(Modules.Results.HasMatchResults) and not Peek(Modules.Results.MatchOngoing) then
			if
				State.ResultSnapshot
				and State.ResultSnapshot.gamemodeId == "raid"
				and State.ResultSnapshot.status == "victory"
				and (
					os.clock() - State.ResultReceivedAt < 3
					or (os.clock() - State.ResultReceivedAt < 30 and HasRaidChestToClaim())
				)
			then
				return true, nil
			end

			if AcquireActionCooldown("ResultVote", 5) then
				RecordRunResult(State, State.ResultSnapshot)
				if State.ResultSnapshot and State.ResultSnapshot.gamemodeId == "tower" then
					SetActivityText("Tower run ended")
					ScriptSession.SetAutomationEnabled(false)
					return true, nil
				end

				local Vote = (FarmSettings.Mode == "Progression" or FarmSettings.Mode == "Smart") and "lobby"
					or FarmSettings.ResultVote

				if State.ResultSnapshot and State.ResultSnapshot.gamemodeId == "raid" then
					local AfterRaid = State.ResultSnapshot.status == "victory" and FarmSettings.AfterRaid
						or FarmSettings.AfterRaidDefeat
					State.LastRaidAction = AfterRaid

					if AfterRaid == "Stop automation" then
						ScriptSession.SetAutomationEnabled(false)
						return true, nil
					end

					Vote = AfterRaid == "Next activity" and FarmSettings.Mode ~= "Smart" and "next" or "lobby"
					if Vote == "next" and not State.ResultSnapshot.nextActivityId then
						Vote = "lobby"
					end
				end

				Modules.Results.SetVote(Vote)
				SetActivityText("Run ended: " .. Vote)
				if
					(FarmSettings.MaxRuns > 0 and State.Runs >= FarmSettings.MaxRuns)
					or (
						State.ResultSnapshot
						and State.ResultSnapshot.gamemodeId == "raid"
						and State.LastRaidAction == "Return to lobby"
					)
				then
					ScriptSession.SetAutomationEnabled(false)
				end
			end

			return true, nil
		end

		if IsInPrivateRun() and Peek(Modules.Globals.SceneHold) and AcquireActionCooldown("Scene", 1) then
			return SendGameEvent("StageScene_Continue")
		end

		if Peek(Modules.Globals.GamemodeId) == "defense" and AcquireActionCooldown("DefenseWave", 3) then
			return SendGameEvent("Defense_RequestNextWave")
		end

		return false, nil
	end

	local function EnterNextArena(): (boolean?, string?)
		if not IsInPrivateRun() or not State.Features.ContinueRuns then
			return false, nil
		end

		local StateFolder = ReplicatedStorage:FindFirstChild("GamemodeState")

		if not StateFolder then
			return nil, "GamemodeState unavailable"
		end

		local Current = StateFolder:GetAttribute("CurrentArena")
		local Maximum = StateFolder:GetAttribute("MaxArena")
		local Remaining = StateFolder:GetAttribute("EnemiesRemaining")

		if typeof(Current) ~= "number" or typeof(Maximum) ~= "number" or Remaining ~= 0 or Current >= Maximum then
			return false, nil
		end

		local Maps = workspace:FindFirstChild("Maps")

		if not Maps then
			return nil, "Run maps unavailable"
		end

		for _, Map in ipairs(Maps:GetChildren()) do
			if not Map.Parent then
				continue
			end

			local Arenas = Map:FindFirstChild("Arenas")
			local NextArena = Arenas and Arenas:FindFirstChild(tostring(Current + 1))
			local Center = NextArena and NextArena:FindFirstChild("Center")

			if Center and Center.Parent and Center:IsA("BasePart") and Center:IsDescendantOf(workspace) then
				SetActivityText("Advancing to arena " .. tostring(Current + 1))
				local Arrived, Error = ApproachPosition(Center.Position, 2)

				return true, Error
			end
		end

		return nil, "Next arena has no replicated Center marker"
	end

	local function ClaimEarnedRewards(): (boolean?, string?)
		if not State.Features.Rewards or not AcquireActionCooldown("Rewards", 12) then
			return false, nil
		end

		local QuestContext = Peek(Modules.Context)
		local Bonus = Modules.QuestLogic.getDailyBonusProgress(QuestContext)

		if Bonus and Bonus.state == "claimable" then
			return InvokeGameRequest("ClaimDailyBonus")
		end

		local Milestones = Modules.MilestoneLogic.allReadyTiers({
			stats = ReadPlayerField("Stats") or {},
			discoveredCharacters = ReadPlayerField("DiscoveredCharacters") or {},
			claimedMilestones = ReadPlayerField("ClaimedMilestones") or {},
		})

		if #Milestones > 0 then
			return InvokeGameRequest("ClaimAllMilestones")
		end

		local Discoveries = Modules.DiscoveryRewards.ready(
			ReadPlayerField("DiscoveredCharacters") or {},
			ReadPlayerField("ClaimedDiscoveries") or {}
		)

		if #Discoveries.ids > 0 then
			return InvokeGameRequest("ClaimAllDiscoveries")
		end

		if Modules.Countdown.claimable(ReadPlayerField("CountdownPack"), ReadPlayerField("TutorialStep")) then
			return SendGameEvent("CountdownPack_Claim")
		end

		for ProductId, Available in pairs(ReadPlayerField("FreeClaims") or {}) do
			if Available and not (ReadPlayerField("PurchasedPacks") or {})[ProductId] then
				return InvokeGameRequest("ClaimFreeProduct", ProductId)
			end
		end

		local Season = Peek(Modules.Season.Season)

		if Season then
			local Progress = Modules.SeasonLogic.progressFrom(Season, ReadPlayerField("SeasonPass"))

			if #Modules.SeasonLogic.claimableCells(Season, Progress) > 0 then
				return InvokeGameRequest("ClaimAllSeasonPass")
			end

			if
				Modules.SeasonLogic.claimableRepeatables(
					Season,
					ReadPlayerField("SeasonPass"),
					workspace:GetServerTimeNow()
				) > 0
			then
				for _, Repeatable in ipairs(Season.repeatables) do
					if
						Modules.SeasonLogic.repeatableStanding(Season, ReadPlayerField("SeasonPass"), Repeatable).claims
						> 0
					then
						return InvokeGameRequest("ClaimSeasonRepeatable", Repeatable.id)
					end
				end
			end
		end

		return false, nil
	end

	local function ApplyResourceChoices(): (boolean?, string?)
		local Items = ReadPlayerField("Items") or {}

		if State.Features.Boosters and AcquireActionCooldown("Booster", 8) then
			if State.MaterialsUsed >= FarmSettings.MaterialBudget then
				State.Features.Boosters = false
				return nil, "Material budget reached"
			end

			if not Modules.ItemDefs.isTimedBoost(FarmSettings.Booster) then
				return nil, "Selected item is not a timed booster"
			end

			local BoosterDefinition = Modules.ItemDefs.get(FarmSettings.Booster)

			if not Modules.ItemDefs.isReleased(FarmSettings.Booster) then
				return nil, "Timed boosters are unreleased in this build"
			end

			local Remaining = Modules.Boosts.Remaining
			local Active = Remaining and BoosterDefinition.boost and Remaining[BoosterDefinition.boost.kind]

			if not Active then
				return nil, "Selected booster has no published remaining-time value"
			end

			if Peek(Active) <= 0 and (Items[FarmSettings.Booster] or 0) > 0 then
				local BoosterReply, Error = InvokeGameRequest("UseBooster", FarmSettings.Booster)

				if not BoosterReply then
					return nil, Error
				end

				State.MaterialsUsed += 1
				return true, nil
			end
		end

		if IsInPrivateRun() then
			return false, nil
		end

		if State.Features.Upgrades and AcquireActionCooldown("Upgrade", 8) then
			if FarmSettings.UpgradeId == "" then
				return nil, "Select a permanent upgrade"
			end

			local Changed, Error = PurchaseRepair(FarmSettings.UpgradeId)

			if Changed then
				State.Features.Upgrades = false
			end

			return Changed, Error
		end

		if State.Features.Merchant and AcquireActionCooldown("Merchant", 4) then
			local MerchantId, OfferIndex = string.match(FarmSettings.MerchantOffer, "^([^:]+):(%d+)$")
			local Merchant = MerchantId and Modules.Merchants.get(MerchantId)
			local Offer = Merchant and Merchant.offers[tonumber(OfferIndex)]

			if not Offer then
				return nil, "Select a merchant offer"
			end

			if not Modules.Merchants.isOpen(Merchant, workspace:GetServerTimeNow()) then
				return nil, "Selected merchant is closed"
			end

			if not Modules.Merchants.isOfferUnlocked(Offer, ReadPlayerField("ClearedBosses")) then
				return nil, "Selected merchant offer is locked"
			end

			local PackSize = Modules.Merchants.getPackSize(Offer)
			local PackPrice = Modules.Merchants.getTotalPrice(Offer, PackSize)
			local Reserve = Merchant.currencyId == "gold" and GetGoldReserve() or FarmSettings.MerchantReserve
			local AvailableCurrency = math.max(0, (Items[Merchant.currencyId] or 0) - Reserve)
			local AvailableBudget = math.max(0, FarmSettings.MerchantBudget - State.MerchantSpent)
			local PackCount = math.min(
				math.floor(AvailableCurrency / PackPrice),
				math.floor(AvailableBudget / PackPrice),
				Modules.Merchants.getMaxPurchaseQuantity(Offer) / PackSize
			)

			if Merchant.currencyId == "gold" then
				PackCount = math.min(PackCount, math.floor((FarmSettings.GoldBudget - State.GoldSpent) / PackPrice))
			end

			local Buys = ReadPlayerField("MerchantWeeklyBuys") or {}
			local Remaining = Modules.Merchants.weeklyLeft(
				Offer,
				Buys[Modules.Merchants.weeklyKey(MerchantId, Offer.itemId)],
				Modules.Quests.dailyWeekOf(workspace:GetServerTimeNow())
			)

			if Remaining then
				PackCount = math.min(PackCount, math.floor(Remaining / PackSize))
			end

			if PackCount < 1 then
				return false, nil
			end

			local Quantity = PackCount * PackSize
			local Price = Modules.Merchants.getTotalPrice(Offer, Quantity)
			local PurchaseReply, Error =
				InvokeGameRequest("PurchaseMerchantOffer", MerchantId, tonumber(OfferIndex), Quantity)

			if not PurchaseReply then
				return nil, Error
			end

			State.MerchantSpent += Price
			if Merchant.currencyId == "gold" then
				State.GoldSpent += Price
			end

			return true, nil
		end

		return false, nil
	end

	local function BestChampionUids(Champions: { [string]: any }): { [string]: string }
		local BestById = {}
		local Scores = {}

		for Uid, Champion in pairs(Champions) do
			local Ranked, Score = pcall(Modules.Ranking.score, Champion)

			if Ranked and (not Scores[Champion.id] or Score > Scores[Champion.id]) then
				BestById[Champion.id] = Uid
				Scores[Champion.id] = Score
			end
		end

		return BestById
	end

	local function SelectProgressionTeam(Champions: { [string]: any }, SlotCount: number): { string }
		local BestById = BestChampionUids(Champions)
		local Selected = {}
		local Ranked = {}

		for _, ChampionId in ipairs({ "water_goddess", "wood_sage" }) do
			local Uid = BestById[ChampionId]

			if Uid and #Selected < SlotCount then
				table.insert(Selected, Uid)
			end
		end

		for Uid, Champion in pairs(Champions) do
			local Scored, Score = pcall(Modules.Ranking.score, Champion)

			if Scored then
				table.insert(Ranked, { Uid = Uid, Score = Score })
			end
		end

		table.sort(Ranked, function(Left, Right): boolean
			if Left.Score == Right.Score then
				return Left.Uid < Right.Uid
			end

			return Left.Score > Right.Score
		end)

		for _, RankedChampion in ipairs(Ranked) do
			if #Selected >= SlotCount then
				break
			end

			if not table.find(Selected, RankedChampion.Uid) then
				table.insert(Selected, RankedChampion.Uid)

				if Modules.ChampionRules.teamBlock(Champions, Selected) then
					table.remove(Selected)
				end
			end
		end

		local WoodUid = BestById.wood_sage
		local SoloUid = BestById.solo_hunter
		local WoodIndex = WoodUid and table.find(Selected, WoodUid)
		local SoloIndex = SoloUid and table.find(Selected, SoloUid)

		if WoodIndex and SoloIndex and WoodIndex + 1 ~= SoloIndex then
			table.remove(Selected, WoodIndex)
			SoloIndex = table.find(Selected, SoloUid)
			table.insert(Selected, SoloIndex, WoodUid)
		end

		return Selected
	end

	local function SelectChampionTeam(): { string }
		local Champions = ReadPlayerField("Champions") or {}
		local Equipped = ReadPlayerField("EquippedChampions") or {}
		local SlotCount = ReadPlayerField("EquipSlots") or 1

		if State.Features.AutoProgression then
			return SelectProgressionTeam(Champions, SlotCount)
		end

		if FarmSettings.TeamPreset == "Attack Slot 2" then
			local BestById = BestChampionUids(Champions)
			local Selected = {}

			for _, ChampionId in ipairs(FarmSettings.AttackTeamSlot2 or {}) do
				local Uid = BestById[ChampionId]

				if Uid and #Selected < SlotCount then
					table.insert(Selected, Uid)

					if Modules.ChampionRules.teamBlock(Champions, Selected) then
						table.remove(Selected)
					end
				end
			end

			if #Selected == SlotCount then
				return Selected
			end

			return SelectProgressionTeam(Champions, SlotCount)
		end

		if FarmSettings.TeamPreset == "Balanced" then
			return Modules.Ranking.pickBest(Champions, SlotCount, Equipped)
		end

		local TargetElement = nil

		if FarmSettings.TeamPreset == "Target" and FarmSettings.Enemy ~= "Any" then
			local Found, Definition = pcall(Modules.CharacterDefs.get, FarmSettings.Enemy)

			if Found and Definition then
				TargetElement = Definition.element
			end
		end

		local Ranked = {}

		for Uid, Champion in pairs(Champions) do
			local Definition = Modules.CharacterDefs.get(Champion.id)
			local Role = Definition.class and Modules.CharacterClasses.getTeamRole(Definition.class)
			local Multiplier = 1

			if FarmSettings.TeamPreset == "Damage" and Role == "DPS" then
				Multiplier = 1.3
			elseif FarmSettings.TeamPreset == "Survival" and Role == "Tank" then
				Multiplier = 1.35
			elseif FarmSettings.TeamPreset == "Survival" and Role == "Support" then
				Multiplier = 1.25
			elseif
				FarmSettings.TeamPreset == "Target"
				and TargetElement
				and Definition.element
				and table.find(Modules.ElementConfig.strongAgainst(Definition.element), TargetElement)
			then
				Multiplier = 1.5
			end

			table.insert(Ranked, { Uid = Uid, Score = Modules.Ranking.score(Champion) * Multiplier })
		end

		table.sort(Ranked, function(Left, Right): boolean
			if Left.Score == Right.Score then
				return Left.Uid < Right.Uid
			end

			return Left.Score > Right.Score
		end)
		local Best = {}

		for _, RankedChampion in ipairs(Ranked) do
			if #Best >= SlotCount then
				break
			end

			table.insert(Best, RankedChampion.Uid)
			if Modules.ChampionRules.teamBlock(Champions, Best) then
				table.remove(Best)
			end
		end

		return Best
	end

	local function EquipBestChampions(): (boolean?, string?)
		local Equipped = ReadPlayerField("EquippedChampions") or {}
		local Best = SelectChampionTeam()

		if table.concat(Best, ",") == table.concat(Equipped, ",") then
			return false, nil
		end

		return SendGameEvent("SetEquippedChampions", Best)
	end

	function ScriptSession.PreviewTeam(): { string }
		return SelectChampionTeam()
	end

	local function SelectProgressionBanner(Champions: { [string]: any }): string
		local BestById = BestChampionUids(Champions)
		local WaterUid = BestById.water_goddess
		local Water = WaterUid and Champions[WaterUid]

		if Water and (Water.stars or 0) < 2 then
			return "city"
		end

		for _, BannerId in ipairs(FarmSettings.ProgressionBannerOrder) do
			local ChampionId = FarmSettings.ProgressionBannerTargets[BannerId]

			if ChampionId and not BestById[ChampionId] then
				return BannerId
			end
		end

		for _, BannerId in ipairs(FarmSettings.ProgressionBannerOrder) do
			local ChampionId = FarmSettings.ProgressionBannerTargets[BannerId]
			local Uid = ChampionId and BestById[ChampionId]

			if Uid and (Champions[Uid].stars or 0) < 2 then
				return BannerId
			end
		end

		return FarmSettings.ProgressionBannerOrder[1] or "city"
	end

	local function SelectProgressionFeed(
		Champions: { [string]: any },
		Equipped: { string },
		Items: { [string]: number }
	): (string?, number)
		local FruitId = FarmSettings.Fruit
		local Stock = Items[FruitId] or 0

		if Stock < 1 then
			return nil, 0
		end

		local FoodRead, Food = pcall(Modules.ItemDefs.getFood, FruitId)

		if not FoodRead or not Food or typeof(Food.xp) ~= "number" or Food.xp <= 0 then
			return nil, 0
		end

		local HardCap = Modules.LevelCap.hardForCleared(ReadPlayerField("ClearedBosses"))
		local FeedCap = math.min(HardCap, Food.maxLevel)
		local BestById = BestChampionUids(Champions)
		local TargetUid = nil
		local TargetLevel = math.huge
		local TargetAmount = 0

		for Uid, Champion in pairs(Champions) do
			local Definition = Modules.CharacterDefs.get(Champion.id)
			local Priority = table.find(Equipped, Uid) ~= nil
				or (Definition.rarity == "Secret" and BestById[Champion.id] == Uid)

			if Priority then
				local Level = Modules.LevelConfig.resolve(Champion).level

				if Level < FeedCap and Level < TargetLevel then
					local RequiredXP = Modules.LevelConfig.getTotalXPRequiredForLevel(Champion, FeedCap)
					local MissingXP = math.max(0, RequiredXP - (Champion.total_xp or 0))
					local Amount = math.min(Stock, math.ceil(MissingXP / Food.xp), FarmSettings.ProgressionFeedBatch)

					if Amount > 0 then
						TargetUid = Uid
						TargetLevel = Level
						TargetAmount = Amount
					end
				end
			end
		end

		return TargetUid, TargetAmount
	end

	local function SelectProgressionAscension(
		Champions: { [string]: any },
		Equipped: { string }
	): (string?, { string }?)
		local BestById = BestChampionUids(Champions)
		local function IsEquipped(Uid: string): boolean
			return table.find(Equipped, Uid) ~= nil
		end

		for _, ChampionId in ipairs(FarmSettings.ProgressionAscendOrder) do
			local TargetUid = BestById[ChampionId]
			local Target = TargetUid and Champions[TargetUid]

			if Target and (Target.stars or 0) < 2 then
				local Available = { [TargetUid] = Target }

				for Uid, Copy in pairs(Champions) do
					if
						Uid ~= TargetUid
						and Copy.id == ChampionId
						and (Copy.stars or 0) == 0
						and not Copy.locked
						and not Copy.shiny
						and not IsEquipped(Uid)
						and not next(Copy.traits or {})
					then
						Available[Uid] = Copy
					end
				end

				local Filled, Copies = pcall(Modules.ChampionRules.autoFill, Available, TargetUid, IsEquipped)

				if Filled and #Copies > 0 then
					local Planned, Plan =
						pcall(Modules.ChampionRules.planStarUp, Champions, TargetUid, Copies, IsEquipped)

					if Planned and Plan then
						return TargetUid, Copies
					end
				end
			end
		end

		return nil, nil
	end

	local function SelectProgressionDismantle(Champions: { [string]: any }, Equipped: { string }): { string }
		local Capacity = ReadPlayerField("ChampionStorageCapacity") or 0
		local ChampionCount = 0

		for _ in pairs(Champions) do
			ChampionCount += 1
		end

		if Capacity == 0 or ChampionCount < Capacity - FarmSettings.ProgressionStorageMargin then
			return {}
		end

		local ById = {}
		local Selected = {}

		for Uid, Champion in pairs(Champions) do
			ById[Champion.id] = ById[Champion.id] or {}
			table.insert(ById[Champion.id], Uid)
		end

		for ChampionId, Uids in pairs(ById) do
			local Definition = Modules.CharacterDefs.get(ChampionId)
			local Rarity = Definition.rarity

			if Rarity == "Rare" or Rarity == "Epic" or (Rarity == "Legendary" and ChampionCount >= Capacity - 2) then
				table.sort(Uids, function(Left, Right): boolean
					local LeftScore = Modules.Ranking.score(Champions[Left])
					local RightScore = Modules.Ranking.score(Champions[Right])

					if LeftScore == RightScore then
						return Left < Right
					end

					return LeftScore > RightScore
				end)

				local PreserveCount = FarmSettings.ProgressionPreserveCopies[ChampionId] or 1

				for Index = PreserveCount + 1, #Uids do
					local Uid = Uids[Index]
					local Champion = Champions[Uid]

					if
						not table.find(Equipped, Uid)
						and not Champion.locked
						and not Champion.shiny
						and (Champion.stars or 0) == 0
						and not next(Champion.traits or {})
					then
						table.insert(Selected, Uid)
					end
				end
			end
		end

		table.sort(Selected)

		while #Selected > 20 do
			table.remove(Selected)
		end

		return Selected
	end

	local function SelectUpgradeGoal(
		Champions: { [string]: any },
		Equipped: { string },
		Items: { [string]: number }
	): any
		local BestById = BestChampionUids(Champions)
		local BannerId = SelectProgressionBanner(Champions)
		local ChampionId = FarmSettings.ProgressionGoal

		if ChampionId == "Auto" then
			ChampionId = BestById.water_goddess
					and (Champions[BestById.water_goddess].stars or 0) < 2
					and "water_goddess"
				or FarmSettings.ProgressionBannerTargets[BannerId]
		else
			for CandidateId, Banner in pairs(Modules.BannerConfig) do
				if
					typeof(Banner) == "table"
					and (
						table.find(Banner.legendaries or {}, ChampionId)
						or table.find(Banner.mythics or {}, ChampionId)
						or table.find(Banner.secrets or {}, ChampionId)
					)
				then
					BannerId = CandidateId
					break
				end
			end
		end

		if not ChampionId then
			return { Kind = "complete", Reason = "No upgrade target remains" }
		end

		local Uid = BestById[ChampionId]
		local Champion = Uid and Champions[Uid]
		local Goal = {
			Kind = "summon",
			ChampionId = ChampionId,
			BannerId = BannerId,
			Uid = Uid,
			Stars = Champion and Champion.stars or 0,
			TargetStars = FarmSettings.ProgressionGoalStars,
			MissingCopies = 1,
			Reason = "Find " .. ChampionId,
		}

		if not Champion then
			return Goal
		end

		if (Champion.stars or 0) < Goal.TargetStars then
			local CostRead, StarCost = pcall(Modules.ChampionConfig.getStarUpCost, ChampionId, Champion.stars or 0)

			if not CostRead or typeof(StarCost) ~= "number" then
				Goal.Kind = "hold"
				Goal.Reason = "Star cost unavailable: " .. tostring(StarCost)
				return Goal
			end

			local OwnedWorth = 0

			for CopyUid, Copy in pairs(Champions) do
				if
					CopyUid ~= Uid
					and Copy.id == ChampionId
					and not Copy.locked
					and not Copy.shiny
					and not table.find(Equipped, CopyUid)
					and not next(Copy.traits or {})
				then
					local WorthRead, Worth = pcall(Modules.ChampionConfig.getStarWorth, ChampionId, Copy.stars or 0)

					if WorthRead and typeof(Worth) == "number" then
						OwnedWorth += Worth
					end
				end
			end

			Goal.MissingCopies = math.max(0, StarCost - OwnedWorth)
			Goal.Kind = Goal.MissingCopies > 0 and "copies" or "ascend"
			Goal.Reason = string.format(
				"%s %d/%d stars; %d copy worth missing",
				ChampionId,
				Champion.stars or 0,
				Goal.TargetStars,
				Goal.MissingCopies
			)
			return Goal
		end

		local Recipe = Modules.EvolveRules.recipeFor(ChampionId)

		if Recipe then
			for _, Requirement in ipairs(Recipe.requirements) do
				local Missing = math.max(0, Requirement.amount - (Items[Requirement.item_id] or 0))

				if Missing > 0 then
					Goal.Kind = "material"
					Goal.MaterialId = Requirement.item_id
					Goal.MaterialMissing = Missing
					Goal.Reason = string.format("%s needs %d %s", ChampionId, Missing, Requirement.item_id)
					return Goal
				end
			end

			Goal.Kind = "evolve"
			Goal.Reason = "Evolve " .. ChampionId
			return Goal
		end

		Goal.Kind = "complete"
		Goal.Reason = ChampionId .. " goal complete"
		return Goal
	end

	SelectProgressionObjective = function(Preview: boolean?): (Job?, string?)
		local Goal = State.ProgressionGoal

		if not Goal then
			return nil, "Upgrade goal unavailable"
		end

		if Goal.Kind == "material" then
			local FarmObjective = FindMaterialSource(Goal.MaterialId)

			return FarmObjective, Goal.Reason
		end

		if Goal.Kind == "copies" or Goal.Kind == "summon" then
			local FarmObjective = SelectCurrencyObjective("gems", Preview)

			return FarmObjective, Goal.Reason
		end

		return nil, Goal.Reason
	end

	local function SelectProgressionPurchase(Goal: any): any
		if not State.Features.ProgressionSpend then
			return { Kind = "hold", Reason = "Planned purchases disabled" }
		end

		local WantedId = Goal.Kind == "material" and Goal.MaterialId or nil
		local Missing = Goal.Kind == "material" and Goal.MaterialMissing or 0

		if Goal.Kind == "complete" and Goal.Uid == FarmSettings.Champion and State.Features.Traits then
			local Champion = (ReadPlayerField("Champions") or {})[Goal.Uid]
			local Wanted = false

			for _, TraitId in pairs(Champion and Champion.traits or {}) do
				Wanted = Wanted or table.find(FarmSettings.WantedTraits, TraitId) ~= nil
			end

			if not Wanted then
				WantedId = "trait_tokens"
				Missing = math.max(0, 10 - ((ReadPlayerField("Items") or {}).trait_tokens or 0))
			end
		end

		if not WantedId or Missing < 1 then
			return { Kind = "hold", Reason = "Current upgrade needs no shop purchase" }
		end

		local Items = ReadPlayerField("Items") or {}
		local Best = nil
		local BestCost = math.huge

		for MerchantId, Merchant in pairs(Modules.Merchants.getAll()) do
			if Modules.Merchants.isOpen(Merchant, workspace:GetServerTimeNow()) then
				for OfferIndex, Offer in ipairs(Merchant.offers) do
					if
						Offer.itemId ~= WantedId
						or not Modules.Merchants.isOfferUnlocked(Offer, ReadPlayerField("ClearedBosses"))
					then
						continue
					end

					local Quantity = Modules.Merchants.getPackSize(Offer)
					local Price = Modules.Merchants.getTotalPrice(Offer, Quantity)
					local Reserve = Merchant.currencyId == "gold" and GetGoldReserve()
						or Merchant.currencyId == "raid_medal" and FarmSettings.ProgressionMerchantReserve
						or 0
					local WeeklyBuys = ReadPlayerField("MerchantWeeklyBuys") or {}
					local WeeklyLeft = Modules.Merchants.weeklyLeft(
						Offer,
						WeeklyBuys[Modules.Merchants.weeklyKey(MerchantId, Offer.itemId)],
						Modules.Quests.dailyWeekOf(workspace:GetServerTimeNow())
					)

					if
						(WeeklyLeft == nil or WeeklyLeft >= Quantity)
						and (Items[Merchant.currencyId] or 0) - Price >= Reserve
						and State.MerchantSpent + Price <= FarmSettings.ProgressionMerchantBudget
						and (Merchant.currencyId ~= "gold" or State.GoldSpent + Price <= FarmSettings.GoldBudget)
						and Price / Quantity < BestCost
					then
						Best = {
							Kind = "buy",
							MerchantId = MerchantId,
							OfferIndex = OfferIndex,
							Quantity = Quantity,
							Price = Price,
							CurrencyId = Merchant.currencyId,
							ItemId = WantedId,
							Reason = "Buy " .. WantedId .. " for " .. Goal.ChampionId,
						}
						BestCost = Price / Quantity
					end
				end
			end
		end

		return Best or { Kind = "hold", Reason = "No affordable shop offer for " .. WantedId }
	end

	local function SelectProgressionAction(): any
		local Champions = ReadPlayerField("Champions") or {}
		local Equipped = ReadPlayerField("EquippedChampions") or {}
		local Items = ReadPlayerField("Items") or {}

		if
			game.PlaceId == FarmSettings.ProgressionPlaceId
			and game.PlaceVersion ~= FarmSettings.ProgressionPlaceVersion
		then
			return { Kind = "stop", Reason = "Game updated; review the progression plan" }
		end

		local Goal = SelectUpgradeGoal(Champions, Equipped, Items)

		State.ProgressionGoal = Goal
		State.ProgressionPurchase = SelectProgressionPurchase(Goal)

		local FeedUid, FeedAmount = SelectProgressionFeed(Champions, Equipped, Items)

		if FeedUid then
			return { Kind = "feed", Uid = FeedUid, Amount = FeedAmount }
		end

		local AscendUid, Copies = SelectProgressionAscension(Champions, Equipped)

		if AscendUid then
			return { Kind = "ascend", Uid = AscendUid, Copies = Copies }
		end

		local DismantleUids = SelectProgressionDismantle(Champions, Equipped)

		if #DismantleUids > 0 then
			return { Kind = "dismantle", Copies = DismantleUids }
		end

		if State.ProgressionPurchase.Kind == "buy" then
			return State.ProgressionPurchase
		end

		if Goal.Kind == "evolve" then
			return { Kind = "evolve", Uid = Goal.Uid, BannerId = Goal.BannerId }
		end

		if Goal.Kind == "material" or Goal.Kind == "hold" or Goal.Kind == "complete" then
			return { Kind = "farm", BannerId = Goal.BannerId }
		end

		local BannerId = Goal.BannerId or SelectProgressionBanner(Champions)
		local Banner = Modules.BannerConfig[BannerId]
		local Capacity = ReadPlayerField("ChampionStorageCapacity") or 0
		local ChampionCount = 0

		for _ in pairs(Champions) do
			ChampionCount += 1
		end

		if
			Banner
			and (ReadPlayerField("UnlockedBanners") or {})[BannerId]
			and ChampionCount < Capacity
			and (Items[Banner.pullCurrency] or 0) - Banner.pullCost >= FarmSettings.ProgressionGemReserve
		then
			return { Kind = "summon", BannerId = BannerId }
		end

		return { Kind = "farm", BannerId = BannerId }
	end

	function ScriptSession.PreviewProgression(): any
		return SelectProgressionAction()
	end

	local function AdvanceAutoProgression(): (boolean?, string?)
		if not State.Features.AutoProgression then
			return false, nil
		end

		local Plan = SelectProgressionAction()
		State.ProgressionAction = Plan.Kind
		FarmSettings.Banner = Plan.BannerId or FarmSettings.Banner

		if Plan.Kind == "stop" then
			ScriptSession.SetAutomationEnabled(false)
			return true, Plan.Reason
		end

		if Plan.Kind == "farm" or not AcquireActionCooldown("Auto" .. Plan.Kind, 3) then
			return false, nil
		end

		local Sent, Error = nil, nil

		if Plan.Kind == "feed" then
			SetActivityText("Training " .. (ReadPlayerField("Champions") or {})[Plan.Uid].id)
			Sent, Error = InvokeGameRequest("FeedChampion", Plan.Uid, { [FarmSettings.Fruit] = Plan.Amount })

			if Sent then
				State.MaterialsUsed += Plan.Amount
			end
		elseif Plan.Kind == "ascend" then
			SetActivityText("Ascending " .. (ReadPlayerField("Champions") or {})[Plan.Uid].id)
			Sent, Error = InvokeGameRequest("FuseChampion", Plan.Uid, Plan.Copies)

			if Sent then
				State.MaterialsUsed += #Plan.Copies
			end
		elseif Plan.Kind == "dismantle" then
			SetActivityText("Making room for new champions")
			Sent, Error = InvokeGameRequest("DismantleChampions", Plan.Copies)

			if Sent then
				State.MaterialsUsed += #Plan.Copies
			end
		elseif Plan.Kind == "buy" then
			SetActivityText("Buying " .. Plan.ItemId)
			Sent, Error = InvokeGameRequest("PurchaseMerchantOffer", Plan.MerchantId, Plan.OfferIndex, Plan.Quantity)

			if Sent then
				State.MerchantSpent += Plan.Price
				if Plan.CurrencyId == "gold" then
					State.GoldSpent += Plan.Price
				end
			end
		elseif Plan.Kind == "evolve" then
			local Items = ReadPlayerField("Items") or {}
			local Planned, Evolution =
				pcall(Modules.EvolveRules.plan, ReadPlayerField("Champions") or {}, Items, Plan.Uid)

			if not Planned or not Evolution then
				return nil, "Evolution plan: " .. tostring(Evolution)
			end

			local Gold = -(Evolution.itemDeltas.gold or 0)

			if
				(Items.gold or 0) - Gold < GetGoldReserve()
				or State.GoldSpent + Gold > FarmSettings.GoldBudget
				or State.MaterialsUsed >= FarmSettings.MaterialBudget
			then
				return false, nil
			end

			SetActivityText("Evolving " .. State.ProgressionGoal.ChampionId)
			Sent, Error = InvokeGameRequest("EvolveChampion", Plan.Uid)

			if Sent then
				State.GoldSpent += Gold
				State.MaterialsUsed += 1
			end
		elseif Plan.Kind == "summon" then
			SetActivityText("Summoning from " .. Plan.BannerId)
			Sent, Error = InvokeGameRequest("PullFromBanner", Plan.BannerId, 1)

			if Sent then
				State.Pulls += 1
			end
		end

		return Sent, Error
	end

	local function PullSelectedBanner(): (boolean?, string?)
		if not State.Features.Summon or IsInPrivateRun() then
			return false, nil
		end

		if not AcquireActionCooldown("Summon", 3) then
			return false, nil
		end

		local Items = ReadPlayerField("Items") or {}
		local Banner = Modules.BannerConfig[FarmSettings.Banner]

		if not Banner then
			return nil, "Unknown banner: " .. FarmSettings.Banner
		end

		if not (ReadPlayerField("UnlockedBanners") or {})[FarmSettings.Banner] then
			return nil, "Banner locked: " .. FarmSettings.Banner
		end

		local ChampionCount = 0

		for _ in pairs(ReadPlayerField("Champions") or {}) do
			ChampionCount += 1
		end

		if ChampionCount >= (ReadPlayerField("ChampionStorageCapacity") or 0) then
			State.Features.Summon = false
			return nil, "Champion storage full; summoning stopped"
		end

		if State.Pulls >= FarmSettings.SummonBudget then
			State.Features.Summon = false
			return nil, "Summon budget reached"
		end

		if (Items[Banner.pullCurrency] or 0) - Banner.pullCost < FarmSettings.GemReserve then
			return nil, "Summon currency reserve reached"
		end

		SetActivityText("Summoning from " .. FarmSettings.Banner)
		local SummonReply, Error = InvokeGameRequest("PullFromBanner", FarmSettings.Banner, 1)

		if not SummonReply then
			return nil, Error
		end

		State.Pulls += 1
		if State.Pulls % math.max(1, FarmSettings.WebhookSummonEvery or 10) == 0 then
			QueueWebhookReport(
				"Summons",
				"Banner pulls completed",
				string.format("%d pulls from %s this session", State.Pulls, FarmSettings.Banner)
			)
		end
		return true, nil
	end

	local function ApplyChampionUpgrades(): (boolean?, string?)
		if IsInPrivateRun() or (State.Target and IsPackAlive(State.Target)) then
			return false, nil
		end

		State.Target = nil
		if State.Features.EquipBest and AcquireActionCooldown("EquipBest", 8) then
			local Changed, Error = EquipBestChampions()

			if Changed or Error then
				return Changed, Error
			end
		end

		local Advanced, ProgressionError = AdvanceAutoProgression()

		if Advanced or ProgressionError then
			return Advanced, ProgressionError
		end

		local Items = ReadPlayerField("Items") or {}

		local Summoned, SummonError = PullSelectedBanner()

		if Summoned or SummonError then
			return Summoned, SummonError
		end

		local Champion = (ReadPlayerField("Champions") or {})[FarmSettings.Champion]

		if
			State.Features.Feed
			or State.Features.Evolve
			or State.Features.Traits
			or State.Features.Ascend
			or State.Features.Shiny
		then
			if not Champion then
				return nil, "Choose an existing champion UID"
			end
		end

		if State.Features.Feed and AcquireActionCooldown("Feed", 3) then
			if State.MaterialsUsed >= FarmSettings.MaterialBudget then
				State.Features.Feed = false
				return nil, "Material budget reached"
			end

			if not Modules.ItemDefs.isFeedable(FarmSettings.Fruit) or (Items[FarmSettings.Fruit] or 0) < 1 then
				return nil, "Selected feed fruit unavailable"
			end

			local Level = Modules.LevelConfig.resolve(Champion).level

			if Level >= Modules.LevelCap.hardForCleared(ReadPlayerField("ClearedBosses")) then
				return false, nil
			end

			local FeedReply, Error =
				InvokeGameRequest("FeedChampion", FarmSettings.Champion, { [FarmSettings.Fruit] = 1 })

			if not FeedReply then
				return nil, Error
			end

			State.MaterialsUsed += 1
			return true, nil
		end

		if State.Features.Evolve and AcquireActionCooldown("Evolve", 5) then
			local Recipe = Modules.EvolveRules.recipeFor(Champion.id)

			if not Recipe then
				State.Features.Evolve = false
				return false, nil
			end

			for _, Requirement in ipairs(Recipe.requirements) do
				if (Items[Requirement.item_id] or 0) < Requirement.amount then
					return false, nil
				end
			end

			local Plan, Error = Modules.EvolveRules.plan(ReadPlayerField("Champions"), Items, FarmSettings.Champion)

			if not Plan then
				return nil, Error
			end

			local Gold = -(Plan.itemDeltas.gold or 0)

			if
				Gold > 0
				and (
					(Items.gold or 0) - Gold < FarmSettings.GoldReserve
					or State.GoldSpent + Gold > FarmSettings.GoldBudget
				)
			then
				return nil, "Evolution gold budget reached"
			end

			if State.MaterialsUsed >= FarmSettings.MaterialBudget then
				State.Features.Evolve = false
				return nil, "Material budget reached"
			end

			local EvolutionReply, Message = InvokeGameRequest("EvolveChampion", FarmSettings.Champion)

			if not EvolutionReply then
				return nil, Message
			end

			State.GoldSpent += Gold
			State.MaterialsUsed += 1
			State.Features.Evolve = false
			QueueWebhookReport("Evolution", "Champion evolved", tostring(Champion.id))
			return true, nil
		end

		local Champions = ReadPlayerField("Champions") or {}
		local Equipped = ReadPlayerField("EquippedChampions") or {}

		local function IsEquipped(Uid: string): boolean
			return table.find(Equipped, Uid) ~= nil
		end

		if State.Features.Ascend and AcquireActionCooldown("Ascend", 4) then
			local Available = { [FarmSettings.Champion] = Champion }

			for _, Uid in ipairs(FarmSettings.ConsumeUids) do
				if Champions[Uid] then
					Available[Uid] = Champions[Uid]
				end
			end

			local Copies = Modules.ChampionRules.autoFill(Available, FarmSettings.Champion, IsEquipped)
			local Plan, Error = Modules.ChampionRules.planStarUp(Champions, FarmSettings.Champion, Copies, IsEquipped)

			if not Plan then
				return nil, Error
			end

			if State.MaterialsUsed + #Copies > FarmSettings.MaterialBudget then
				return nil, "Copy consumption budget reached"
			end

			local AscensionReply, Message = InvokeGameRequest("FuseChampion", FarmSettings.Champion, Copies)

			if not AscensionReply then
				return nil, Message
			end

			State.MaterialsUsed += #Copies
			return true, nil
		end

		if State.Features.Shiny and AcquireActionCooldown("Shiny", 4) then
			local Plan, Error =
				Modules.ShinyRules.plan(Champions, Items, FarmSettings.ShinySource, FarmSettings.Champion, IsEquipped)

			if not Plan then
				return nil, Error
			end

			local Gold = -(Plan.itemDeltas.gold or 0)

			if (Items.gold or 0) - Gold < GetGoldReserve() or State.GoldSpent + Gold > FarmSettings.GoldBudget then
				return nil, "Shiny transfer gold budget reached"
			end

			if State.MaterialsUsed >= FarmSettings.MaterialBudget then
				return nil, "Material budget reached"
			end

			local ShinyTransferReply, Message =
				InvokeGameRequest("TransferShiny", FarmSettings.ShinySource, FarmSettings.Champion)

			if not ShinyTransferReply then
				return nil, Message
			end

			State.MaterialsUsed += 1
			State.GoldSpent += Gold
			State.Features.Shiny = false
			return true, nil
		end

		if State.Features.Dismantle and AcquireActionCooldown("Dismantle", 4) then
			local Selected = {}

			for _, Uid in ipairs(FarmSettings.ConsumeUids) do
				local Champion = Champions[Uid]

				if
					Uid ~= FarmSettings.Champion
					and Champion
					and not Modules.ChampionRules.consumeBlock(Champion, IsEquipped(Uid))
				then
					table.insert(Selected, Uid)
				end
			end

			if #Selected == 0 then
				return nil, "Select unequipped, unlocked champions to dismantle"
			end

			if State.MaterialsUsed + #Selected > FarmSettings.MaterialBudget then
				return nil, "Champion consumption budget reached"
			end

			local DismantleReply, Message = InvokeGameRequest("DismantleChampions", Selected)

			if not DismantleReply then
				return nil, Message
			end

			State.MaterialsUsed += #Selected
			State.Features.Dismantle = false
			return true, nil
		end

		if State.Features.Craft and AcquireActionCooldown("Craft", 3) then
			local Recipe = nil

			for _, CraftingRecipe in pairs(Modules.Recipes) do
				if CraftingRecipe.Id == FarmSettings.Recipe then
					Recipe = CraftingRecipe
					break
				end
			end

			if not Recipe then
				return nil, "Choose a crafting recipe"
			end

			if State.MaterialsUsed >= FarmSettings.MaterialBudget then
				State.Features.Craft = false
				return nil, "Material budget reached"
			end

			for _, Ingredient in ipairs(Recipe.Ingredients) do
				if (Items[Ingredient.Id] or 0) < Ingredient.Count then
					return nil, "Missing ingredient: " .. Ingredient.Id
				end

				if
					Ingredient.Id ~= "gold"
					and (Items[Ingredient.Id] or 0) - Ingredient.Count < ReservedMaterialCount(Ingredient.Id)
				then
					return nil, "Material reserved for goal: " .. Ingredient.Id
				end
			end

			local Gold = 0

			for _, Ingredient in ipairs(Recipe.Ingredients) do
				if Ingredient.Id == "gold" then
					Gold += Ingredient.Count
				end
			end

			if
				Gold > 0
				and ((Items.gold or 0) - Gold < GetGoldReserve() or State.GoldSpent + Gold > FarmSettings.GoldBudget)
			then
				return nil, "Crafting gold budget reached"
			end

			local CraftingReply, Error = InvokeGameRequest("CraftRecipe", Recipe.Id, 1)

			if not CraftingReply then
				return nil, Error
			end

			State.MaterialsUsed += 1
			State.GoldSpent += Gold
			return true, nil
		end

		if State.Features.Traits and AcquireActionCooldown("Traits", 3) then
			local Traits = Champion.traits or {}

			if table.find(FarmSettings.WantedTraits, Traits[FarmSettings.TraitSlot]) then
				State.Features.Traits = false
				return true, nil
			end

			if not Modules.TraitDefs.isSlotUnlocked(Champion, FarmSettings.TraitSlot) then
				return nil, "Selected trait slot requires more stars"
			end

			if #FarmSettings.WantedTraits == 0 then
				return nil, "Select at least one wanted trait"
			end

			if
				State.MaterialsUsed >= FarmSettings.MaterialBudget
				or (Items[Modules.TraitDefs.REROLL_CURRENCY] or 0) < Modules.TraitDefs.REROLL_COST
			then
				State.Features.Traits = false
				return nil, "Trait token budget reached"
			end

			local TraitReply, Error =
				InvokeGameRequest("RerollChampionTrait", FarmSettings.Champion, FarmSettings.TraitSlot)

			if not TraitReply then
				return nil, Error
			end

			State.MaterialsUsed += 1
			QueueWebhookReport(
				"Traits",
				"Trait rerolled",
				string.format("%s: %s", tostring(Champion.id), tostring(TraitReply.traitId))
			)
			if table.find(FarmSettings.WantedTraits, TraitReply.traitId) then
				State.Features.Traits = false
			end

			return true, nil
		end

		return false, nil
	end

	local function RecoverChampionTeam(): (boolean?, string?)
		local HumanoidRootPart, Error = FindCharacterRoot()

		if not HumanoidRootPart then
			SetActivityText(Error or "Waiting for character")
			return true, nil
		end

		local Health, MaxHealth, AliveChampions = 0, 0, 0
		local ActiveRoster = Peek(Modules.Roster.ActiveRoster) or {}

		for Entity, Uid in World:query(Components.ChampionUID) do
			local Model = World:get(Entity, Components.CharacterModel)

			if Model and Model.Parent and Model:IsDescendantOf(workspace) and table.find(ActiveRoster, Uid) then
				local CurrentHealth = World:get(Entity, Components.CurrentHealth) or 0

				Health += CurrentHealth
				MaxHealth += World:get(Entity, Components.MaxHealth) or 0
				if CurrentHealth > 0 then
					AliveChampions += 1
				end
			end
		end

		State.AliveChampions = AliveChampions
		if MaxHealth == 0 then
			State.TeamHealthRatio = nil
			return false, nil
		end

		local Ratio = Health / MaxHealth
		State.TeamHealthRatio = Ratio
		if not State.Features.SmartRetreat then
			return false, nil
		end

		local Profile = ReadRetreatProfile()

		if Ratio <= Profile.Health and not IsInPrivateRun() and not State.Recovering then
			BeginRetreat(State.Target, "team health is low")
		end

		if State.Recovering then
			if Ratio >= Profile.Resume and os.clock() >= State.RetreatUntil then
				State.Recovering = false
				RecordSessionMessage("Team recovered")
				return false, nil
			end

			SetActivityText(string.format("Recovering team: %d%%", math.floor(Ratio * 100)))
			return true, nil
		end

		return false, nil
	end

	local function AdvanceSmartPriority(): (boolean?, string?)
		if IsInPrivateRun() then
			local Advanced, Error = EnterNextArena()

			if Advanced or Error then
				return Advanced, Error
			end

			if State.Features.Combat then
				return SendCombatOrders()
			end

			return true, nil
		end

		for _, Priority in ipairs(FarmSettings.Priorities or {}) do
			local Advanced = false
			local Error = nil

			if Priority == "Rewards" and State.Features.Rewards then
				Advanced, Error = ClaimEarnedRewards()
			elseif Priority == "Loot" and State.Features.Loot then
				Advanced, Error = OpenEligibleChests()
			elseif Priority == "Training" then
				Advanced, Error = ApplyChampionUpgrades()
			elseif Priority == "Upgrades" then
				Advanced, Error = ApplyResourceChoices()
			elseif Priority == "Quests" and State.Features.Quests then
				Advanced, Error = AdvanceQuestProgress()
			end

			if Error and (Priority == "Training" or Priority == "Upgrades") then
				local Detail = Priority .. ": " .. Error

				if State.LastError ~= Detail then
					RecordFarmError(Detail)
				end

				Error = nil
			end

			if Advanced or Error then
				return Advanced, Error
			end

			if
				Priority ~= "Target"
				and Priority ~= "Materials"
				and Priority ~= "Coins"
				and Priority ~= "Gems"
				and Priority ~= "Raids"
				and Priority ~= "Quests"
				and Priority ~= "Missions"
				and Priority ~= "Bosses"
				and Priority ~= "Mobs"
			then
				continue
			end

			if not State.Features.Combat then
				continue
			end

			if Priority == "Materials" then
				local MaterialObjective = SelectMaterialObjective()

				if MaterialObjective and MaterialObjective.QuestId and State.Features.Quests then
					Advanced, Error = AdvanceQuestProgress()
					if Advanced or Error then
						return Advanced, Error
					end
				end

				if MaterialObjective and MaterialObjective.CampId then
					State.Job = MaterialObjective
					Advanced, Error = OpenEligibleChests()
					if Advanced or Error then
						return Advanced, Error
					end

					ObserveBossRespawns()
					local CampKey = MaterialObjective.World .. ":" .. MaterialObjective.CampId
					local ReadyAt = State.BossReadyAt[CampKey] or 0
					local WaitSeconds = ReadyAt - workspace:GetServerTimeNow()

					if
						ReadyAt > 0
						and WaitSeconds > -15
						and WaitSeconds <= FarmSettings.MaterialBossWaitSeconds
						and #CollectEnemyPacks(MaterialObjective.EnemyId) == 0
					then
						if MaterialObjective.World ~= ReadCurrentWorld() then
							local Arrived, TravelError = TravelToWorld(MaterialObjective.World)

							return true, TravelError
						end

						if State.Target then
							StopCombatOrders()
						end

						local CampPosition = FindBossCampPosition(MaterialObjective.World, MaterialObjective.CampId)

						if CampPosition then
							local Arrived, ApproachError = ApproachPosition(CampPosition, 12)

							if not Arrived then
								return true, ApproachError
							end
					end

						SetActivityText(
							string.format(
								"Waiting %ds for %s",
								math.max(0, math.ceil(WaitSeconds)),
								MaterialObjective.EnemyId
							)
						)
						return true, nil
					end
				end
			end

			local FarmObjective = SelectPriorityObjective(false, Priority)

			if FarmObjective then
				if (Priority == "Coins" or Priority == "Gems") and FarmObjective.CampId then
					State.Job = FarmObjective
					Advanced, Error = OpenEligibleChests()

					if Advanced or Error then
						return Advanced, Error
					end
				end

				Advanced, Error = AdvanceFarmObjective(FarmObjective)
				if Advanced or Error then
					return Advanced, Error
				end

				if FarmObjective.Kind == "kill" or FarmObjective.Kind == "collect" then
					Advanced, Error = SendCombatOrders()
					if Advanced or Error then
						return Advanced, Error
					end
				end
			end
		end

		State.DirectorChoice = ""
		State.DirectorReason = "No selected job is ready"
		SetActivityText("Waiting for a ready job")
		return true, nil
	end

	local Steps = {
		{
			Name = "Recovery",
			Guard = function(): boolean
				return true
			end,
			AdvanceStep = RecoverChampionTeam,
		},
		{
			Name = "Summon",
			Guard = function(): boolean
				return State.Features.Summon and not IsInPrivateRun()
			end,
			AdvanceStep = PullSelectedBanner,
		},
		{
			Name = "RaidLoot",
			Guard = function(): boolean
				return IsInPrivateRun() and State.Features.Loot
			end,
			AdvanceStep = OpenEligibleChests,
		},
		{
			Name = "Continue",
			Guard = function(): boolean
				return State.Features.ContinueRuns
			end,
			AdvanceStep = AdvanceRunProgress,
		},
		{
			Name = "Smart",
			Guard = function(): boolean
				return FarmSettings.Mode == "Smart"
			end,
			AdvanceStep = AdvanceSmartPriority,
		},
		{
			Name = "Loot",
			Guard = function(): boolean
				return State.Features.Loot
					or (
						State.Job ~= nil
						and State.Job.CampId ~= nil
						and (State.Job.MaterialId ~= nil or State.Job.CurrencyId ~= nil)
					)
			end,
			AdvanceStep = OpenEligibleChests,
		},
		{
			Name = "Rewards",
			Guard = function(): boolean
				return State.Features.Rewards
			end,
			AdvanceStep = ClaimEarnedRewards,
		},
		{
			Name = "Resources",
			Guard = function(): boolean
				return State.Features.Boosters or State.Features.Merchant or State.Features.Upgrades
			end,
			AdvanceStep = ApplyResourceChoices,
		},
		{
			Name = "Economy",
			Guard = function(): boolean
				return true
			end,
			AdvanceStep = ApplyChampionUpgrades,
		},
		{
			Name = "Quests",
			Guard = function(): boolean
				return State.Features.Quests
			end,
			AdvanceStep = AdvanceQuestProgress,
		},
		{
			Name = "Plan",
			Guard = function(): boolean
				return State.Features.Combat
			end,
			AdvanceStep = AdvanceFarmObjective,
		},
		{
			Name = "Arena",
			Guard = function(): boolean
				return State.Features.ContinueRuns
			end,
			AdvanceStep = EnterNextArena,
		},
		{
			Name = "Combat",
			Guard = function(): boolean
				return State.Features.Combat
			end,
			AdvanceStep = SendCombatOrders,
		},
	}

	local function ScheduleFarmTick(): ()
		if State.Destroyed or not State.Enabled or State.Busy then
			return
		end

		local CurrencyId = FarmSettings.Mode == "Coins" and "gold" or FarmSettings.Mode == "Gems" and "gems" or nil
		local TargetCount = CurrencyId == "gold" and FarmSettings.CoinTarget or FarmSettings.GemTarget

		if CurrencyId and TargetCount > 0 and ((ReadPlayerField("Items") or {})[CurrencyId] or 0) >= TargetCount then
			ScriptSession.SetAutomationEnabled(false)
			return
		end

		if
			FarmSettings.SessionMinutes > 0
			and State.ElapsedBefore + os.clock() - State.StartedAt >= FarmSettings.SessionMinutes * 60
		then
			ScriptSession.SetAutomationEnabled(false)
			return
		end

		State.Busy = true
		local ResetCountAtStart = State.ResetCount
		local Worker = coroutine.create(function(): ()
			local FarmTickCompleted, Message = pcall(function(): ()
				for _, Step in ipairs(Steps) do
					if not State.Enabled or State.ResetCount ~= ResetCountAtStart then
						return
					end

					if not Step.Guard() then
						continue
					end

					local Handled, Error = Step.AdvanceStep()

					if Error then
						local Detail = Step.Name .. ": " .. Error

						if State.LastError ~= Detail then
							RecordFarmError(Detail)
						end

						State.Cooldowns["ErrorBackoff"] = os.clock() + 2
					end

					if Handled or Error then
						return
					end
				end

				SetActivityText("Waiting for a target or enabled activity")
			end)

			if not FarmTickCompleted then
				RecordFarmError("Scheduler: " .. tostring(Message))
			end

			if State.ResetCount == ResetCountAtStart then
				State.Busy = false
				State.Worker = nil
			end
		end)

		State.Worker = Worker
		task.spawn(Worker)
		task.delay(FarmSettings.RequestTimeout, function(): ()
			if State.Worker ~= Worker or not State.Busy or State.ResetCount ~= ResetCountAtStart then
				return
			end

			RecordFarmError("Request timed out; stopped to avoid repeating an uncertain action")
			ScriptSession.SetAutomationEnabled(false)
		end)
	end

	function ScriptSession.StartFullRoutine(): (boolean?, string?)
		for _, FeatureName in ipairs({
			"Combat",
			"SmartTarget",
			"SmartRetreat",
			"Abilities",
			"Quests",
			"Rewards",
			"Loot",
			"ContinueRuns",
			"EquipBest",
			"Repairs",
		}) do
			State.Features[FeatureName] = true
			if Toggles[FeatureName] then
				SuppressCallbacks = true
				local ToggleUpdated, Error = pcall(Toggles[FeatureName].Set, Toggles[FeatureName], true, false)

				SuppressCallbacks = false
				if not ToggleUpdated then
					RecordFarmError(tostring(Error))
				end
			end
		end

		return ScriptSession.SetAutomationEnabled(true)
	end

	function ScriptSession.UnloadScript(): (boolean?, string?)
		if State.Destroyed then
			return true, nil
		end

		ScriptSession.SetAutomationEnabled(false)
		State.Destroyed = true
		local Errors = {}

		for _, Connection in ipairs(State.Connections) do
			local ConnectionRemoved, Error = pcall(Connection.Disconnect, Connection)

			if not ConnectionRemoved then
				table.insert(Errors, tostring(Error))
			end
		end

		table.clear(State.Connections)
		if Window then
			local WindowDestroyed, Error = pcall(Window.Destroy, Window)

			if not WindowDestroyed then
				table.insert(Errors, tostring(Error))
			end
		end

		if Environment["Unnamed Script"] == ScriptSession then
			Environment["Unnamed Script"] = nil
		end

		if #Errors > 0 then
			return nil, table.concat(Errors, "; ")
		end

		return true, nil
	end

	function ScriptSession.GetDiagnostics(): any
		return {
			UniverseId = game.GameId,
			PlaceId = game.PlaceId,
			PlaceVersion = game.PlaceVersion,
			Enabled = State.Enabled,
			Status = State.Status,
			Error = State.LastError,
			Mode = FarmSettings.Mode,
			World = ReadCurrentWorld(),
			Gamemode = Peek(Modules.Globals.GamemodeId),
			Orders = State.Orders,
			RetreatCount = State.RetreatCount,
			RaidRetreats = State.RaidRetreats,
			LastRetreatReason = State.LastRetreatReason,
			TeamHealthRatio = State.TeamHealthRatio,
			RetreatPreset = FarmSettings.RetreatPreset,
			TargetOrder = FarmSettings.TargetOrder,
			EncounterPreset = FarmSettings.EncounterPreset,
			EncounterReason = State.EncounterReason,
			EncounterSwitches = State.EncounterSwitches,
			Runs = State.Runs,
			LastRaidBaseId = State.LastRaidBaseId,
			LastRaidWildcardId = State.LastRaidWildcardId,
			LastRaidAction = State.LastRaidAction,
			LastRaidTier = State.LastRaidTier,
			AdaptiveTier = State.AdaptiveTier,
			RaidTierRecords = table.clone(State.RaidTierRecords),
			RaidTierReviewedAt = State.RaidTierReviewedAt,
			RaidWins = State.RaidWins,
			RaidLosses = State.RaidLosses,
			RaidChestRequests = State.RaidChestRequests,
			RaidCooldownSeconds = RaidCooldownSeconds(),
			LastRaidSeconds = State.LastRaidSeconds,
			DirectorChoice = State.DirectorChoice,
			DirectorReason = State.DirectorReason,
			Priorities = table.clone(FarmSettings.Priorities),
			MaterialId = FarmSettings.MaterialId,
			MaterialTarget = FarmSettings.MaterialTarget,
			TeamPreset = FarmSettings.TeamPreset,
			ProgressionAction = State.ProgressionAction,
			ProgressionGoal = State.ProgressionGoal,
			ProgressionPurchase = State.ProgressionPurchase,
			FailureMemory = table.clone(State.FailureMemory),
			ProgressionBanner = FarmSettings.Banner,
			CardChoice = State.CardChoice,
			CardMode = FarmSettings.CardMode,
			AfterRaid = FarmSettings.AfterRaid,
			AfterRaidDefeat = FarmSettings.AfterRaidDefeat,
			GoldSpent = State.GoldSpent,
			Pulls = State.Pulls,
			MaterialsUsed = State.MaterialsUsed,
			MerchantSpent = State.MerchantSpent,
			KeyChests = State.KeyChests,
			CurrencyRoute = State.CurrencyRoute,
			CurrencyRates = table.clone(State.CurrencyRates),
			Webhook = {
				Enabled = FarmSettings.WebhookEnabled,
				Sent = State.Webhook.Sent,
				Failed = State.Webhook.Failed,
				Pending = #State.Webhook.Pending,
				LastError = State.Webhook.LastError,
			},
			GemIncomePerHour = State.CurrencyStartedAt > 0 and math.floor(
				math.max(0, (ReadCurrencyEarned("gems") or 0) - State.CurrencyEarnedAtStart)
					* 3600
					/ math.max(1, os.time() - State.CurrencyStartedAt)
			) or 0,
			Features = table.clone(State.Features),
			History = table.clone(State.History),
		}
	end

	function ScriptSession.VerifyRuntime(): (any?, string?)
		local RuntimeInspected, Report = pcall(function(): any
			local QuestContext = Peek(Modules.Context)
			local Jobs = {}

			for QuestId in pairs(QuestContext.questProgress or {}) do
				local FarmObjective = ResolveQuestObjective(QuestId, QuestContext)

				if FarmObjective then
					Jobs[QuestId] = FarmObjective
				end
			end

			local Observation = {
				Packs = #CollectEnemyPacks(),
				BossEncounter = IsBossEncounter(),
				Jobs = Jobs,
				DataReady = Peek(Modules.PlayerData.Status) == "ready",
				RaidOffers = #(Peek(Modules.Offers.OfferedPairs) or {}),
				RemoteCount = 0,
				MissingRemotes = {},
				TraitSlots = Modules.TraitDefs.slotIds(),
			}

			for _, RemoteName in ipairs({
				"EngagePack",
				"UseChampionAbility",
				"RetreatUnits",
				"ClaimQuest",
				"ClaimNpcOffer",
				"AcceptNpcQuest",
				"FindQuestItem",
				"ChallengeBoss",
				"OpenChest",
				"Raid_VoteCard",
				"Raid_ReadyNextStage",
				"ClaimAllMilestones",
				"ClaimAllDiscoveries",
				"ClaimAllSeasonPass",
				"PullFromBanner",
				"FeedChampion",
				"EvolveChampion",
				"FuseChampion",
				"TransferShiny",
				"CraftRecipe",
				"RerollChampionTrait",
				"PurchaseMerchantOffer",
				"UseBooster",
				"RepairObject",
			}) do
				if Network[RemoteName] then
					Observation.RemoteCount += 1
				else
					table.insert(Observation.MissingRemotes, RemoteName)
				end
			end

			local Season = Peek(Modules.Season.Season)

			if Season then
				local Progress = Modules.SeasonLogic.progressFrom(Season, ReadPlayerField("SeasonPass"))

				Observation.SeasonClaims = #Modules.SeasonLogic.claimableCells(Season, Progress)
				Observation.RepeatableClaims = Modules.SeasonLogic.claimableRepeatables(
					Season,
					ReadPlayerField("SeasonPass"),
					workspace:GetServerTimeNow()
				)
			end

			Observation.MilestoneClaims = #Modules.MilestoneLogic.allReadyTiers({
				stats = ReadPlayerField("Stats") or {},
				discoveredCharacters = ReadPlayerField("DiscoveredCharacters") or {},
				claimedMilestones = ReadPlayerField("ClaimedMilestones") or {},
			})
			Observation.DiscoveryClaims = #Modules.DiscoveryRewards.ready(
				ReadPlayerField("DiscoveredCharacters") or {},
				ReadPlayerField("ClaimedDiscoveries") or {}
			).ids
			Observation.SuggestedTeam = Modules.Ranking.pickBest(
				ReadPlayerField("Champions") or {},
				ReadPlayerField("EquipSlots") or 1,
				ReadPlayerField("EquippedChampions") or {}
			)
			local RunCounts = { Runs = 0, LastRun = "" }

			RecordRunResult(RunCounts, { status = "ongoing", runId = "check" })
			RecordRunResult(RunCounts, { status = "victory", runId = "check" })
			RecordRunResult(RunCounts, { status = "victory", runId = "check" })
			Observation.ResultDeduplication = RunCounts.Runs == 1
			return Observation
		end)

		if not RuntimeInspected then
			return nil, tostring(Report)
		end

		return Report, nil
	end

	local Loaded, Library, LibraryError = pcall(CreateFluent)

	if not Loaded or not Library then
		return nil, "FluentModified: " .. tostring(LibraryError or Library)
	end

	Fluent = Library
	local Built, BuildError = pcall(function(): ()
		Window = Fluent:CreateWindow({
			Title = "Unnamed Script",
			ToggleKey = FarmSettings.ToggleKey,
		})
		local Home = Window:Tab({ Title = "Automation", Icon = "play" })

		ActivityParagraph =
			Home:Paragraph({ Title = "Disabled", Desc = "Select an activity, then start. End stops all automation." })
		SessionParagraph = Home:Paragraph({ Title = "Session", Desc = "0 orders | 0 runs | 0 pulls" })
		AutomationToggle = Home:Toggle({
			Title = "Enable automation",
			Value = false,
			Callback = function(Enabled: boolean): ()
				if not SuppressCallbacks then
					ScriptSession.SetAutomationEnabled(Enabled)
				end
			end,
		})
		local ActivityDropdown = Home:Dropdown({
			Title = "Activity",
			Values = {
				"Smart",
				"Progression",
				"Mobs",
				"Bosses",
				"Missions",
				"Raids",
				"Tower",
				"Coins",
				"Gems",
				"Upgrades",
			},
			Value = FarmSettings.Mode,
			Callback = function(ActivityName: string): ()
				FarmSettings.Mode = ActivityName
				State.Target = nil
				State.Job = nil
				State.CurrencyRoute = nil
			end,
		})
		Home:Button({
			Title = "Start full routine",
			Desc = "Combat, quests, rewards, run continuation, equip best and gold gate repairs within your budget",
			Callback = function(): ()
				ScriptSession.StartFullRoutine()
			end,
		})
		Home:Button({
			Title = "Stop everything",
			Callback = function(): ()
				ScriptSession.SetAutomationEnabled(false)
			end,
		})

		local function AddFeatureToggle(Tab: any, FeatureName: string, Title: string, Description: string): ()
			Toggles[FeatureName] = Tab:Toggle({
				Title = Title,
				Desc = Description,
				Value = false,
				Callback = function(Enabled: boolean): ()
					if not SuppressCallbacks then
						ScriptSession.SetFeatureEnabled(FeatureName, Enabled)
					end
				end,
			})
		end

		local function AddSettingsSlider(
			Tab: any,
			SettingName: string,
			Title: string,
			Minimum: number,
			Maximum: number,
			Step: number,
			OnChange: (() -> ())?
		): ()
			Tab:Slider({
				Title = Title,
				Step = Step,
				Value = { Min = Minimum, Max = Maximum, Default = FarmSettings[SettingName] },
				Callback = function(SettingNumber: number): ()
					FarmSettings[SettingName] = tonumber(SettingNumber) or FarmSettings[SettingName]
					if OnChange then
						OnChange()
					end
				end,
			})
		end

		local CurrencyTab = Window:Tab({ Title = "Coins & gems", Icon = "gem" })
		local CurrencyChoices = CurrencyTab:Section("Choose a farm")
		IncomeParagraph =
			CurrencyChoices:Paragraph({ Title = "Gem income / hour", Desc = "Starts measuring when you farm" })
		CurrencyParagraph = CurrencyChoices:Paragraph({ Title = "Current farm", Desc = "No currency farm selected" })

		local function StartCurrencyFarm(CurrencyId: string): ()
			FarmSettings.Mode = CurrencyId == "gems" and "Gems" or "Coins"
			State.Job = nil
			State.CurrencyRoute = nil
			State.CurrencyRouteAt = 0
			State.CurrencyStartedAt = 0
			State.CurrencyLastAt = 0
			if CurrencyId == "gems" and FarmSettings.RaidTier == 1 and not FarmSettings.AdaptiveRaidTier then
				local StandingRead, Standing = pcall(Peek, Modules.Offers.Standing)
				local HighestRaidTier = tonumber(ReadPlayerField("HighestRaidTier")) or 1

				if StandingRead and Standing then
					FarmSettings.RaidTier = math.clamp(HighestRaidTier, 1, Standing.opened_tier)
					State.AdaptiveTier = FarmSettings.RaidTier
					FarmSettings.AdaptiveRaidTier = true
				elseif not StandingRead then
					RecordCurrencyReadError("Raid standing", Standing)
				end
			end

			if ActivityDropdown and typeof(ActivityDropdown.SetValue) == "function" then
				local Updated, Error = pcall(ActivityDropdown.SetValue, ActivityDropdown, FarmSettings.Mode)

				if not Updated then
					RecordFarmError("Activity choice: " .. tostring(Error))
				end
			end

			for _, FeatureName in ipairs({
				"Combat",
				"Abilities",
				"EquipBest",
				"SmartRetreat",
				"ContinueRuns",
				"Rewards",
			}) do
				local Enabled, Error = ScriptSession.SetFeatureEnabled(FeatureName, true)

				if not Enabled then
					RecordFarmError(Error or "Could not enable " .. FeatureName)
					return
				end
			end

			local Started, Error = ScriptSession.SetAutomationEnabled(true)

			if not Started then
				RecordFarmError(Error or "Could not start currency farm")
			end
		end

		CurrencyChoices:Button({
			Title = "Start coin farm",
			Desc = "Farms gold where your team earns it fastest",
			Callback = function(): ()
				StartCurrencyFarm("gold")
			end,
		})
		CurrencyChoices:Button({
			Title = "Start gem farm",
			Desc = "Tries unlocked farms and keeps the best earner",
			Callback = function(): ()
				StartCurrencyFarm("gems")
			end,
		})
		CurrencyChoices:Button({
			Title = "Stop currency farm",
			Callback = function(): ()
				if FarmSettings.Mode == "Coins" or FarmSettings.Mode == "Gems" then
					ScriptSession.SetAutomationEnabled(false)
				end
			end,
		})

		local CurrencySettings = CurrencyTab:Section("Farm preferences")
		CurrencySettings:Dropdown({
			Title = "Gem farm choice",
			Desc = "Smart compares farms as your team fights",
			Values = { "Smart", "Enemies", "Raids", "Missions" },
			Value = FarmSettings.GemRoute,
			Callback = function(RouteName: string): ()
				FarmSettings.GemRoute = RouteName
				State.CurrencyRoute = nil
			end,
		})
		AddSettingsSlider(CurrencySettings, "CoinTarget", "Stop at this much gold (0 = endless)", 0, 100000000, 1000)
		AddSettingsSlider(CurrencySettings, "GemTarget", "Stop at this many gems (0 = endless)", 0, 1000000, 100)
		AddSettingsSlider(CurrencySettings, "CurrencyRouteSeconds", "Time to measure each farm", 60, 600, 30)

		local SmartTab = Window:Tab({ Title = "Smart planning", Icon = "list-ordered" })
		local PriorityChoices = SmartTab:Section("What to do next")
		local PriorityPresets = {
			["Target then raids"] = {
				"Rewards",
				"Training",
				"Loot",
				"Target",
				"Raids",
				"Progression",
				"Materials",
				"Quests",
				"Upgrades",
				"Bosses",
				"Mobs",
			},
			Progression = {
				"Rewards",
				"Training",
				"Loot",
				"Quests",
				"Progression",
				"Bosses",
				"Mobs",
				"Raids",
				"Materials",
				"Missions",
				"Upgrades",
			},
			["Raid medals"] = {
				"Rewards",
				"Training",
				"Loot",
				"Raids",
				"Quests",
				"Bosses",
				"Mobs",
				"Materials",
				"Upgrades",
			},
			["Champion growth"] = {
				"Rewards",
				"Training",
				"Loot",
				"Materials",
				"Bosses",
				"Mobs",
				"Raids",
				"Quests",
				"Upgrades",
			},
			["Daily rewards"] = {
				"Rewards",
				"Training",
				"Loot",
				"Quests",
				"Raids",
				"Materials",
				"Bosses",
				"Mobs",
				"Upgrades",
			},
			["Gem income"] = { "Rewards", "Gems", "Quests", "Mobs" },
			["Coin income"] = { "Rewards", "Coins", "Mobs" },
		}
		local PriorityParagraph = PriorityChoices:Paragraph({
			Title = "Current order",
			Desc = table.concat(FarmSettings.Priorities, " > "),
		})
		local PriorityPreviewParagraph =
			PriorityChoices:Paragraph({ Title = "Next farm job", Desc = "Press preview to check" })

		local PresetDropdown = PriorityChoices:Dropdown({
			Title = "Plan preset",
			Values = {
				"Target then raids",
				"Progression",
				"Raid medals",
				"Champion growth",
				"Daily rewards",
				"Gem income",
				"Coin income",
				"Custom",
			},
			Value = FarmSettings.PriorityPreset,
			Callback = function(PresetName: string): ()
				FarmSettings.PriorityPreset = PresetName
				if PriorityPresets[PresetName] then
					FarmSettings.Priorities = table.clone(PriorityPresets[PresetName])
					PriorityParagraph:SetDesc(table.concat(FarmSettings.Priorities, " > "))
				end
			end,
		})
		PriorityChoices:Input({
			Title = "Enter your own order",
			Desc = "Example: Target > Raids > Materials > Quests > Mobs",
			Value = "",
			Callback = function(OrderText: string): ()
				if OrderText == "" then
					return
				end

				local Allowed = {
					Target = true,
					Materials = true,
					Progression = true,
					Coins = true,
					Gems = true,
					Raids = true,
					Rewards = true,
					Training = true,
					Loot = true,
					Upgrades = true,
					Quests = true,
					Missions = true,
					Bosses = true,
					Mobs = true,
				}
				local Order = {}
				local Seen = {}

				for Word in string.gmatch(OrderText, "[^>,]+") do
					local Priority = string.match(Word, "^%s*(.-)%s*$")

					if not Allowed[Priority] or Seen[Priority] then
						RecordFarmError(
							"Use each job once: Target, Progression, Materials, Coins, Gems, Raids, Quests, Missions, Bosses, Mobs, "
								.. "Rewards, Training, Loot, Upgrades"
						)
						return
					end

					Seen[Priority] = true
					table.insert(Order, Priority)
				end

				if #Order == 0 then
					return
				end

				FarmSettings.Priorities = Order
				FarmSettings.PriorityPreset = "Custom"
				PriorityParagraph:SetDesc(table.concat(Order, " > "))
				if PresetDropdown and typeof(PresetDropdown.SetValue) == "function" then
					PresetDropdown:SetValue("Custom")
				end
			end,
		})
		PriorityChoices:Button({
			Title = "Preview next farm job",
			Callback = function(): ()
				local FarmObjective, Reason = SelectPriorityObjective(true)
				local Label = FarmObjective and FarmObjective.Kind or "Waiting"

				PriorityPreviewParagraph:SetDesc(Label .. ": " .. tostring(Reason))
			end,
		})
		DecisionParagraph = PriorityChoices:Paragraph({ Title = "Recent decisions", Desc = "No decisions yet" })
		UpgradeParagraph = PriorityChoices:Paragraph({ Title = "Next upgrade", Desc = "Checking your team" })
		GoalPurchaseParagraph = PriorityChoices:Paragraph({ Title = "Shop decision", Desc = "No purchase planned" })
		RaidRecordParagraph = PriorityChoices:Paragraph({ Title = "Raid tier", Desc = "No raid measured yet" })
		local MaterialChoices = SmartTab:Section("Material routes")
		local MaterialIds = { "Selected evolution" }

		for _, MaterialId in ipairs(Modules.ItemDefs.ids()) do
			local Definition = Modules.ItemDefs.get(MaterialId)

			if Definition and Modules.ItemDefs.isReleased(MaterialId) then
				table.insert(MaterialIds, MaterialId)
			end
		end

		MaterialChoices:Dropdown({
			Title = "Material to collect",
			Desc = "Selected evolution follows your chosen champion",
			Values = MaterialIds,
			Value = FarmSettings.MaterialId,
			Callback = function(MaterialId: string): ()
				FarmSettings.MaterialId = MaterialId
			end,
		})
		AddSettingsSlider(MaterialChoices, "MaterialTarget", "Stop at this amount", 1, 1000, 1)
		AddSettingsSlider(MaterialChoices, "MaterialBossWaitSeconds", "Wait for boss (seconds)", 0, 300, 10)
		MaterialProgressParagraph =
			MaterialChoices:Paragraph({ Title = "Material route", Desc = "Choose a material to see its route" })
		MaterialChoices:Paragraph({
			Title = "Selected target",
			Desc = "Pick an enemy under Combat & worlds. The next job starts while it is away.",
		})
		local SmartChoices = SmartTab:Section("Adaptive choices")

		SmartChoices:Toggle({
			Title = "Adjust raid tier",
			Desc = "Picks the raid tier with the best measured return",
			Value = FarmSettings.AdaptiveRaidTier,
			Callback = function(Enabled: boolean): ()
				FarmSettings.AdaptiveRaidTier = Enabled
				if Enabled then
					State.AdaptiveTier = FarmSettings.RaidTier
				end
			end,
		})
		AddSettingsSlider(SmartChoices, "SlowRaidSeconds", "Slow raid after seconds (0 = off)", 0, 900, 30)
		SmartChoices:Dropdown({
			Title = "Team style",
			Desc = "Choose your saved attack team or a fighting style",
			Values = { "Attack Slot 2", "Balanced", "Damage", "Survival", "Target" },
			Value = FarmSettings.TeamPreset,
			Callback = function(TeamPreset: string): ()
				FarmSettings.TeamPreset = TeamPreset
			end,
		})
		local FailureChoices = SmartTab:Section("Failed fights")
		AddSettingsSlider(FailureChoices, "FailureWaitSeconds", "First retry wait", 30, 900, 30)
		AddSettingsSlider(FailureChoices, "FailureMaximumSeconds", "Longest retry wait", 300, 7200, 300)
		local SpendingChoices = SmartTab:Section("Spending plan")

		SpendingParagraph = SpendingChoices:Paragraph({
			Title = "Gold for your goal",
			Desc = "Choose an upgrade under Shops & upgrades to see its cost",
		})

		local CombatTab = Window:Tab({ Title = "Combat & worlds", Icon = "swords" })
		local CombatOrders = CombatTab:Section("Combat orders")

		AddFeatureToggle(CombatOrders, "Combat", "Farm enemy packs", "Walks into fights and engages packs for you")
		AddFeatureToggle(CombatOrders, "Abilities", "Use ready abilities", "Fires abilities the moment they are ready")
		AddFeatureToggle(CombatOrders, "EquipBest", "Equip best team", "Equips your strongest team automatically")
		local TargetChoices = CombatTab:Section("Targets & movement")
		local Worlds = { "Current" }

		for _, WorldId in ipairs(Modules.Overworld.getReleasedWorldIds()) do
			table.insert(Worlds, WorldId)
		end

		TargetChoices:Dropdown({
			Title = "World",
			Values = Worlds,
			Value = FarmSettings.World,
			Callback = function(WorldId: string): ()
				FarmSettings.World = WorldId
				State.Target = nil
			end,
		})
		local Enemies = { "Any" }
		local Seen = {}

		for _, WorldId in ipairs(Modules.Overworld.getReleasedWorldIds()) do
			for _, Enemy in ipairs(Modules.Overworld.getWorldEnemyIds(WorldId)) do
				if not Seen[Enemy] then
					Seen[Enemy] = true
					table.insert(Enemies, Enemy)
				end
			end
		end

		table.sort(Enemies)
		TargetChoices:Dropdown({
			Title = "Enemy filter",
			Values = Enemies,
			Value = FarmSettings.Enemy,
			Callback = function(EnemyId: string): ()
				FarmSettings.Enemy = EnemyId
				State.Target = nil
			end,
		})
		TargetChoices:Dropdown({
			Title = "Movement",
			Values = { "Pivot", "Walk" },
			Value = FarmSettings.Movement,
			Callback = function(MovementMode: string): ()
				FarmSettings.Movement = MovementMode
			end,
		})
		AddSettingsSlider(TargetChoices, "ApproachDistance", "Distance from pack (studs)", 10, 80, 1)
		AddSettingsSlider(TargetChoices, "FarmRadius", "Search radius (studs)", 100, 5000, 50)
		AddSettingsSlider(TargetChoices, "TargetStallSeconds", "Skip stalled pack after seconds", 15, 180, 5)

		local RetreatTab = Window:Tab({ Title = "Retreat & targets", Icon = "shield" })
		local RetreatChoices = RetreatTab:Section("Auto retreat")

		AddFeatureToggle(
			RetreatChoices,
			"SmartRetreat",
			"Pull back from bad fights",
			"Withdraws your team when health or fight progress turns poor"
		)
		local RetreatStyleDropdown = RetreatChoices:Dropdown({
			Title = "Retreat style",
			Desc = "Conservative pulls back sooner; aggressive stays longer",
			Values = { "Conservative", "Balanced", "Aggressive", "Custom" },
			Value = FarmSettings.RetreatPreset,
			Callback = function(RetreatPreset: string): ()
				FarmSettings.RetreatPreset = RetreatPreset
			end,
		})
		RetreatProfileParagraph = RetreatChoices:Paragraph({
			Title = "Current retreat settings",
			Desc = "Select a style to see its health limits",
		})
		RetreatStatusParagraph = RetreatChoices:Paragraph({ Title = "Retreats this session", Desc = "0" })
		local CustomRetreatChoices = RetreatTab:Section("Custom health limits")
		local RetreatUiMounted = false
		local function SelectCustomRetreat(): ()
			if not RetreatUiMounted then
				return
			end

			FarmSettings.RetreatPreset = "Custom"
			if RetreatStyleDropdown and typeof(RetreatStyleDropdown.SetValue) == "function" then
				RetreatStyleDropdown:SetValue("Custom")
			end
		end

		local function AddRetreatPercent(SettingName: string, Title: string, Maximum: number): ()
			CustomRetreatChoices:Slider({
				Title = Title,
				Step = 5,
				Value = { Min = 0, Max = Maximum, Default = math.floor(FarmSettings[SettingName] * 100 + 0.5) },
				Callback = function(Percent: number): ()
					FarmSettings[SettingName] = math.clamp(Percent / 100, 0, 1)
					SelectCustomRetreat()
				end,
			})
		end

		AddRetreatPercent("RecoveryHealth", "Pull back below team health (%)", 90)
		AddRetreatPercent("ResumeHealth", "Resume above team health (%)", 100)
		AddRetreatPercent("RetreatTeamLoss", "Team health lost in a poor fight (%)", 50)
		AddRetreatPercent("RetreatEnemyProgress", "Enemy health lost in a poor fight (%)", 50)
		AddSettingsSlider(
			CustomRetreatChoices,
			"RetreatWindowSeconds",
			"Judge a fight after seconds",
			5,
			40,
			1,
			SelectCustomRetreat
		)
		local RaidRetreatChoices = RetreatTab:Section("Raid recovery")

		RaidRetreatChoices:Slider({
			Title = "Pull back below raid team health (%)",
			Step = 5,
			Value = { Min = 0, Max = 60, Default = math.floor(FarmSettings.RaidRetreatHealth * 100 + 0.5) },
			Callback = function(Percent: number): ()
				FarmSettings.RaidRetreatHealth = math.clamp(Percent / 100, 0, 1)
				SelectCustomRetreat()
			end,
		})
		AddSettingsSlider(RaidRetreatChoices, "RaidRetreatLimit", "Pullbacks per raid", 0, 5, 1, SelectCustomRetreat)
		AddSettingsSlider(
			RaidRetreatChoices,
			"RetreatPauseSeconds",
			"Seconds before fighting again",
			1,
			10,
			1,
			SelectCustomRetreat
		)
		AddSettingsSlider(
			RaidRetreatChoices,
			"RetreatSkipSeconds",
			"Avoid a bad pack for seconds",
			5,
			60,
			1,
			SelectCustomRetreat
		)
		RetreatUiMounted = true
		local BossChoices = RetreatTab:Section("Boss fights")

		AddFeatureToggle(
			BossChoices,
			"SmartTarget",
			"Choose boss threats",
			"Targets coffins, healers and summoned enemies when needed"
		)
		local EncounterPresetDropdown = BossChoices:Dropdown({
			Title = "Boss fight style",
			Desc = "Balanced, rush the boss, protect your team or customize",
			Values = { "Balanced", "Boss rush", "Survival", "Custom" },
			Value = FarmSettings.EncounterPreset,
			Callback = function(EncounterPreset: string): ()
				FarmSettings.EncounterPreset = EncounterPreset
			end,
		})
		EncounterProfileParagraph =
			BossChoices:Paragraph({ Title = "Current fight plan", Desc = "Select a style to see its choices" })
		EncounterTargetParagraph = BossChoices:Paragraph({ Title = "Last fight choice", Desc = "No boss fight yet" })
		local CustomBossChoices = RetreatTab:Section("Custom boss choices")
		local EncounterUiMounted = false
		local function SelectCustomEncounter(): ()
			if not EncounterUiMounted then
				return
			end

			FarmSettings.EncounterPreset = "Custom"
			if EncounterPresetDropdown and typeof(EncounterPresetDropdown.SetValue) == "function" then
				EncounterPresetDropdown:SetValue("Custom")
			end
		end

		for _, BossSetting in ipairs({
			{ Name = "EncounterCoffins", Title = "Clear coffins and objects" },
			{ Name = "EncounterHealers", Title = "Clear healers under pressure" },
			{ Name = "EncounterSummons", Title = "Clear large summoned groups" },
		}) do
			CustomBossChoices:Toggle({
				Title = BossSetting.Title,
				Value = FarmSettings[BossSetting.Name],
				Callback = function(Enabled: boolean): ()
					FarmSettings[BossSetting.Name] = Enabled
					SelectCustomEncounter()
				end,
			})
		end

		for _, BossSetting in ipairs({
			{ Name = "EncounterFinishHealth", Title = "Finish boss below health (%)" },
			{ Name = "EncounterTeamPressure", Title = "Protect team below health (%)" },
		}) do
			CustomBossChoices:Slider({
				Title = BossSetting.Title,
				Step = 5,
				Value = { Min = 0, Max = 100, Default = math.floor(FarmSettings[BossSetting.Name] * 100 + 0.5) },
				Callback = function(Percent: number): ()
					FarmSettings[BossSetting.Name] = math.clamp(Percent / 100, 0, 1)
					SelectCustomEncounter()
				end,
			})
		end

		AddSettingsSlider(
			CustomBossChoices,
			"EncounterAddCount",
			"Clear after this many summons",
			1,
			20,
			1,
			SelectCustomEncounter
		)
		AddSettingsSlider(
			CustomBossChoices,
			"EncounterRadius",
			"Nearby boss threats (studs)",
			40,
			400,
			10,
			SelectCustomEncounter
		)
		AddSettingsSlider(
			CustomBossChoices,
			"EncounterSwitchSeconds",
			"Stay on a new fight for seconds",
			0,
			8,
			0.5,
			SelectCustomEncounter
		)
		EncounterUiMounted = true
		local FightChoices = RetreatTab:Section("Fight selection")

		FightChoices:Dropdown({
			Title = "Which fight first",
			Desc = "Choose nearby, weak, boss or support enemy packs",
			Values = { "Nearest", "Quick kills", "Bosses first", "Support first" },
			Value = FarmSettings.TargetOrder,
			Callback = function(TargetOrder: string): ()
				FarmSettings.TargetOrder = TargetOrder
				State.Target = nil
			end,
		})
		AddSettingsSlider(FightChoices, "OrderSeconds", "Seconds between fight orders", 0.5, 5, 0.5)
		AddSettingsSlider(FightChoices, "TargetSkipSeconds", "Skip a stalled pack for seconds", 5, 120, 5)

		local TowerTab = Window:Tab({ Title = "Tower", Icon = "flag" })
		local TowerSetup = TowerTab:Section("Tower climb")
		TowerProgressParagraph = TowerSetup:Paragraph({
			Title = "Tower progress",
			Desc = "Start a climb to see your floor",
		})
		TowerSetup:Dropdown({
			Title = "Tower",
			Values = Modules.TowerMode.towerIds(),
			Value = FarmSettings.TowerId,
			Callback = function(TowerId: string): ()
				FarmSettings.TowerId = TowerId
			end,
		})
		TowerSetup:Toggle({
			Title = "Claim tower rewards",
			Desc = "Collects eligible rewards when the climb ends",
			Value = FarmSettings.TowerAutoClaim == true,
			Callback = function(Enabled: boolean): ()
				FarmSettings.TowerAutoClaim = Enabled
			end,
		})
		TowerSetup:Button({
			Title = "Start tower climb",
			Desc = "Climbs floors with your equipped team",
			Callback = function(): ()
				FarmSettings.Mode = "Tower"
				State.Job = nil
				for _, FeatureName in ipairs({ "Combat", "SmartTarget", "SmartRetreat", "Abilities", "ContinueRuns" }) do
					local Enabled, Error = ScriptSession.SetFeatureEnabled(FeatureName, true)
					if not Enabled then
						RecordFarmError(Error or "Could not enable " .. FeatureName)
						return
					end
				end

				local Selected, SelectError = pcall(ActivityDropdown.SetValue, ActivityDropdown, "Tower")
				if not Selected then
					RecordFarmError("Tower selection: " .. tostring(SelectError))
				end

				local Started, StartError = ScriptSession.SetAutomationEnabled(true)
				if not Started then
					RecordFarmError(StartError or "Could not start tower climb")
				end
			end,
		})
		TowerSetup:Button({
			Title = "Stop tower climb",
			Callback = function(): ()
				if FarmSettings.Mode == "Tower" then
					ScriptSession.SetAutomationEnabled(false)
				end
			end,
		})

		local RunsTab = Window:Tab({ Title = "Missions & raids", Icon = "flag" })
		local RunSetup = RunsTab:Section("Run setup")

		AddFeatureToggle(
			RunSetup,
			"ContinueRuns",
			"Advance and repeat runs",
			"Votes on results, raid cards and the next stage"
		)
		local MissionNames, MissionIds = {}, {}

		for _, Mission in ipairs(Modules.Missions.getAll()) do
			local MissionLabel = Mission.id

			table.insert(MissionNames, MissionLabel)
			MissionIds[MissionLabel] = Mission.id
		end

		table.sort(MissionNames)
		if not MissionIds[FarmSettings.Mission] then
			FarmSettings.Mission = MissionNames[1] or ""
			for _, MissionId in ipairs(MissionNames) do
				if Modules.QuestLogic.holdsMission(MissionId, Peek(Modules.Context)) then
					FarmSettings.Mission = MissionId
					break
				end
			end
		end

		RunSetup:Dropdown({
			Title = "Mission",
			Values = MissionNames,
			Value = FarmSettings.Mission,
			Callback = function(MissionLabel: string): ()
				FarmSettings.Mission = MissionIds[MissionLabel]
			end,
		})
		local Raids = { "Rotation" }

		for _, RaidId in ipairs(Modules.RaidRun.getBaseIds()) do
			table.insert(Raids, RaidId)
		end

		RunSetup:Dropdown({
			Title = "Raid",
			Values = Raids,
			Value = FarmSettings.Raid,
			Callback = function(RaidId: string): ()
				FarmSettings.Raid = RaidId
			end,
		})
		AddSettingsSlider(RunSetup, "RaidTier", "Raid tier", 1, 20, 1)
		local RaidRewardChoices = RunsTab:Section("Raid reward goals")
		AddSettingsSlider(RaidRewardChoices, "RaidReviewSeconds", "Retry a hard tier after", 300, 7200, 300)
		for _, Reward in ipairs({
			{ Key = "Gems", Title = "Value gems", Maximum = 5, Step = 0.25 },
			{ Key = "Medals", Title = "Value raid medals", Maximum = 100, Step = 5 },
			{ Key = "TraitTokens", Title = "Value rerolls", Maximum = 1000, Step = 50 },
		}) do
			RaidRewardChoices:Slider({
				Title = Reward.Title,
				Step = Reward.Step,
				Value = {
					Min = 0,
					Max = Reward.Maximum,
					Default = FarmSettings.RaidRewardWeights[Reward.Key],
				},
				Callback = function(Weight: number): ()
					FarmSettings.RaidRewardWeights[Reward.Key] = tonumber(Weight) or 0
				end,
			})
		end
		local CardChoices = RunsTab:Section("Raid cards")
		local CardNames = { "None" }
		local CardDescriptions = {}

		for _, BoonId in ipairs(Modules.RaidRun.getBoonIds()) do
			table.insert(CardNames, BoonId)
			local Boon = Modules.RaidRun.getBoon(BoonId)
			CardDescriptions[BoonId] = Boon and Boon.line or "Description unavailable"
		end

		CardChoices:Dropdown({
			Title = "Card scoring",
			Values = { "Smart", "Damage", "Survival", "Custom" },
			Value = FarmSettings.CardMode,
			Callback = function(CardMode: string): ()
				FarmSettings.CardMode = CardMode
			end,
		})
		local CardParagraph = CardChoices:Paragraph({
			Title = "Card effects",
			Desc = "Choose a card below to read its effect. Smart weighs all offered cards.",
		})
		CardChoices:Dropdown({
			Title = "Priority raid card",
			Values = CardNames,
			Value = FarmSettings.CardPriority[1] or "None",
			Callback = function(BoonId: string): ()
				FarmSettings.CardPriority = BoonId == "None" and {} or { BoonId }
				CardParagraph:SetTitle(BoonId == "None" and "Card effects" or BoonId)
				CardParagraph:SetDesc(CardDescriptions[BoonId] or "No priority override")
			end,
		})
		local ScoreEdits = {}

		for CardId, Points in pairs(FarmSettings.CardWeights) do
			table.insert(ScoreEdits, string.format("%s=%d", CardId, Points))
		end

		table.sort(ScoreEdits)
		CardChoices:Input({
			Title = "Card score adjustments",
			Desc = "id=points, id=points. Custom uses only these scores; other presets add them.",
			Value = table.concat(ScoreEdits, ", "),
			Callback = function(ScoreText: string): ()
				local CardWeights = {}

				for CardId, Points in string.gmatch(ScoreText, "([%w_]+)%s*=%s*([%-]?%d+)") do
					if Modules.RaidRun.getBoon(CardId) then
						CardWeights[CardId] = tonumber(Points)
					end
				end

				FarmSettings.CardWeights = CardWeights
			end,
		})
		local RunOutcomes = RunsTab:Section("After each run")
		RunOutcomes:Dropdown({
			Title = "After a raid victory",
			Desc = "Retry and next raid return to the lobby, then launch the chosen raid",
			Values = { "Retry raid", "Next raid", "Next activity", "Return to lobby", "Stop automation" },
			Value = FarmSettings.AfterRaid,
			Callback = function(AfterRaid: string): ()
				FarmSettings.AfterRaid = AfterRaid
			end,
		})
		RunOutcomes:Dropdown({
			Title = "After a raid defeat",
			Values = { "Retry raid", "Next raid", "Next activity", "Return to lobby", "Stop automation" },
			Value = FarmSettings.AfterRaidDefeat,
			Callback = function(AfterRaid: string): ()
				FarmSettings.AfterRaidDefeat = AfterRaid
			end,
		})
		RunOutcomes:Dropdown({
			Title = "After a mission or boss",
			Values = { "retry", "lobby", "next" },
			Value = FarmSettings.ResultVote,
			Callback = function(Vote: string): ()
				FarmSettings.ResultVote = Vote
			end,
		})
		AddSettingsSlider(RunOutcomes, "MaxRuns", "Stop after runs (0 = unlimited)", 0, 100, 1)
		AddSettingsSlider(RunOutcomes, "SessionMinutes", "Stop after minutes (0 = unlimited)", 0, 240, 5)

		local QuestTab = Window:Tab({ Title = "Quests & rewards", Icon = "clipboard-list" })
		local QuestChoices = QuestTab:Section("Quest rewards")

		AddFeatureToggle(
			QuestChoices,
			"Quests",
			"Accept and claim quests",
			"Uses the current quest line, offers and objective rules"
		)
		AddFeatureToggle(
			QuestChoices,
			"Rewards",
			"Claim earned rewards",
			"Daily bonus, milestones and champion discoveries"
		)
		local ChestChoices = QuestTab:Section("Chests & keys")
		AddFeatureToggle(
			ChestChoices,
			"Loot",
			"Open nearby eligible chests",
			"Checks claim eligibility and key availability"
		)
		AddSettingsSlider(ChestChoices, "KeyChestLimit", "Key chests per session (0 = no limit)", 0, 50, 1)
		AddSettingsSlider(ChestChoices, "KeyReserve", "Keep raid keys", 0, 50, 1)
		local RepairChoices = QuestTab:Section("Gate repairs")
		AddFeatureToggle(
			RepairChoices,
			"Repairs",
			"Repair progression gates",
			"Spends gold within the reserve and session budget"
		)
		AddSettingsSlider(RepairChoices, "GoldReserve", "Keep gold", 0, 1000000, 10000)
		AddSettingsSlider(RepairChoices, "GoldBudget", "Repair spending limit", 0, 10000000, 25000)

		local WebhookTab = Window:Tab({ Title = "Webhooks", Icon = "bell" })
		local WebhookConnection = WebhookTab:Section("Discord reports")

		WebhookConnection:Input({
			Title = "Webhook URL",
			Desc = "Paste the destination from your Discord channel",
			Value = "",
			Callback = function(Url: string): ()
				if Url ~= "" then
					FarmSettings.WebhookUrl = string.match(Url, "^%s*(.-)%s*$") or ""
				end
			end,
		})
		local WebhookToggle = nil

		WebhookToggle = WebhookConnection:Toggle({
			Title = "Send webhook reports",
			Desc = "Posts the events you choose to your channel",
			Value = FarmSettings.WebhookEnabled,
			Callback = function(Enabled: boolean): ()
				local Changed, Error = ScriptSession.SetWebhookEnabled(Enabled)

				if not Changed then
					State.Webhook.LastError = Error or "Reports could not be changed"
					if WebhookToggle then
						WebhookToggle:Set(false, false)
					end
				end
			end,
		})
		WebhookConnection:Button({
			Title = "Clear webhook URL",
			Callback = function(): ()
				ScriptSession.SetWebhookEnabled(false)
				FarmSettings.WebhookUrl = ""
				WebhookToggle:Set(false, false)
			end,
		})
		WebhookConnection:Button({
			Title = "Send test report",
			Callback = function(): ()
				local Queued, Error = ScriptSession.SendWebhookTest()

				if not Queued then
					State.Webhook.LastError = Error or "Turn on reports first"
				end
			end,
		})
		WebhookStatusParagraph = WebhookConnection:Paragraph({
			Title = "Delivery",
			Desc = "Reports are off",
		})
		AddSettingsSlider(WebhookConnection, "WebhookSeconds", "Seconds between reports", 1, 15, 1)

		local WebhookEventChoices = WebhookTab:Section("Events to report")
		local WebhookEventLabels = {
			{ Id = "RaidWin", Title = "Raid wins", Desc = "Hear when a raid is won" },
			{ Id = "RaidDefeat", Title = "Raid losses", Desc = "Hear when a raid is lost" },
			{ Id = "BossWin", Title = "Boss wins", Desc = "Hear when a boss is beaten" },
			{ Id = "BossDefeat", Title = "Boss losses", Desc = "Hear when a boss fight is lost" },
			{ Id = "OtherRun", Title = "Other runs", Desc = "Hear about other finished activities" },
			{ Id = "Quests", Title = "Quest claims", Desc = "Hear when a quest reward is collected" },
			{ Id = "Evolution", Title = "Evolutions", Desc = "Hear when a champion evolves" },
			{ Id = "Summons", Title = "Banner pulls", Desc = "Get a count after several pulls" },
			{ Id = "Traits", Title = "Trait rolls", Desc = "Hear which trait a champion received" },
			{ Id = "Rewards", Title = "Other rewards", Desc = "Hear about daily and milestone claims" },
			{ Id = "Materials", Title = "Goal materials", Desc = "Hear when your chosen material drops" },
			{ Id = "Progress", Title = "Progress updates", Desc = "See your balances and current fight" },
			{ Id = "Errors", Title = "Errors", Desc = "Hear when the farm needs attention" },
			{ Id = "Session", Title = "Farm start and stop", Desc = "Hear when the farm changes" },
		}

		for _, Event in ipairs(WebhookEventLabels) do
			local EventId = Event.Id

			WebhookEventChoices:Toggle({
				Title = Event.Title,
				Desc = Event.Desc,
				Value = FarmSettings.WebhookEvents[EventId] == true,
				Callback = function(Enabled: boolean): ()
					FarmSettings.WebhookEvents[EventId] = Enabled
				end,
			})
		end
		AddSettingsSlider(WebhookEventChoices, "WebhookSummonEvery", "Pulls between reports", 1, 50, 1)
		AddSettingsSlider(WebhookEventChoices, "WebhookProgressMinutes", "Minutes between updates", 5, 60, 5)

		local WebhookPings = WebhookTab:Section("Who to ping")
		WebhookPings:Dropdown({
			Title = "Ping target",
			Values = { "None", "User", "Role", "Everyone", "Here" },
			Value = FarmSettings.WebhookPingMode,
			Callback = function(Mode: string): ()
				FarmSettings.WebhookPingMode = Mode
			end,
		})
		WebhookPings:Input({
			Title = "Discord user ID",
			Desc = "Used when ping target is User",
			Value = FarmSettings.WebhookUserId,
			Callback = function(Id: string): ()
				FarmSettings.WebhookUserId = string.match(Id, "^%s*(.-)%s*$") or ""
			end,
		})
		WebhookPings:Input({
			Title = "Discord role ID",
			Desc = "Used when ping target is Role",
			Value = FarmSettings.WebhookRoleId,
			Callback = function(Id: string): ()
				FarmSettings.WebhookRoleId = string.match(Id, "^%s*(.-)%s*$") or ""
			end,
		})
		local PingLabels = {}
		local PingIds = {}
		local SelectedPings = {}

		for _, Event in ipairs(WebhookEventLabels) do
			table.insert(PingLabels, Event.Title)
			PingIds[Event.Title] = Event.Id
			if table.find(FarmSettings.WebhookPingEvents, Event.Id) then
				table.insert(SelectedPings, Event.Title)
			end
		end

		WebhookPings:Dropdown({
			Title = "Ping on these events",
			Values = PingLabels,
			Value = SelectedPings,
			Multi = true,
			Callback = function(Selected: { string }): ()
				local EventIds = {}

				for _, Title in ipairs(Selected) do
					if PingIds[Title] then
						table.insert(EventIds, PingIds[Title])
					end
				end

				FarmSettings.WebhookPingEvents = EventIds
			end,
		})

		local TeamTab = Window:Tab({ Title = "Summon & upgrades", Icon = "users" })
		local ProgressionChoices = TeamTab:Section("Unattended growth")
		AddFeatureToggle(
			ProgressionChoices,
			"AutoProgression",
			"Auto progression",
			"Trains your team and summons as gems come in"
		)
		local UpgradeGoals = { "Auto" }

		for _, ChampionId in ipairs(FarmSettings.ProgressionAscendOrder) do
			table.insert(UpgradeGoals, ChampionId)
		end

		ProgressionChoices:Dropdown({
			Title = "Next champion",
			Values = UpgradeGoals,
			Value = FarmSettings.ProgressionGoal,
			Callback = function(ChampionId: string): ()
				FarmSettings.ProgressionGoal = ChampionId
			end,
		})
		AddFeatureToggle(
			ProgressionChoices,
			"ProgressionSpend",
			"Goal purchases",
			"Buys supplies when your next upgrade needs them"
		)
		AddSettingsSlider(ProgressionChoices, "ProgressionMerchantReserve", "Keep raid medals", 0, 10000, 100)
		AddSettingsSlider(ProgressionChoices, "ProgressionMerchantBudget", "Shop spending limit", 0, 10000, 100)
		local SummonChoices = TeamTab:Section("Summoning")

		SummonChoices:Paragraph({
			Title = "Selected champion only",
			Desc = "Feeding, evolution and trait rolls use the selected UID. Material limits apply per session.",
		})
		AddFeatureToggle(
			SummonChoices,
			"Summon",
			"Auto summon",
			"One pull per request; stops at the gem reserve, pull limit or full storage"
		)
		local Banners = {}

		for BannerId, BannerDefinition in pairs(Modules.BannerConfig) do
			if typeof(BannerDefinition) == "table" and BannerDefinition.pullCost then
				table.insert(Banners, BannerId)
			end
		end

		table.sort(Banners)
		SummonChoices:Dropdown({
			Title = "Banner",
			Values = Banners,
			Value = FarmSettings.Banner,
			Callback = function(BannerId: string): ()
				FarmSettings.Banner = BannerId
			end,
		})
		AddSettingsSlider(SummonChoices, "GemReserve", "Keep summon currency", 0, 10000, 50)
		AddSettingsSlider(SummonChoices, "SummonBudget", "Maximum pulls", 1, 1000, 1)
		local TrainingChoices = TeamTab:Section("Champion training")
		local ChampionNames, ChampionIds = {}, {}

		for Uid, Champion in pairs(ReadPlayerField("Champions") or {}) do
			local ChampionLabel = Modules.CharacterDefs.get(Champion.id).displayName .. " | " .. Uid

			table.insert(ChampionNames, ChampionLabel)
			ChampionIds[ChampionLabel] = Uid
		end

		table.sort(ChampionNames)
		if FarmSettings.Champion == "" and #ChampionNames > 0 then
			FarmSettings.Champion = ChampionIds[ChampionNames[1]]
		end

		local SelectedChampion = nil

		for ChampionLabel, Uid in pairs(ChampionIds) do
			if Uid == FarmSettings.Champion then
				SelectedChampion = ChampionLabel
				break
			end
		end

		TrainingChoices:Dropdown({
			Title = "Champion",
			Values = ChampionNames,
			Value = SelectedChampion,
			Callback = function(ChampionLabel: string): ()
				FarmSettings.Champion = ChampionIds[ChampionLabel]
			end,
		})
		AddFeatureToggle(
			TrainingChoices,
			"Feed",
			"Feed selected champion",
			"One selected fruit at a time, up to the level cap"
		)
		local Fruits = {}

		for _, FruitId in ipairs(Modules.ItemDefs.ids()) do
			if Modules.ItemDefs.isFeedable(FruitId) then
				table.insert(Fruits, FruitId)
			end
		end

		TrainingChoices:Dropdown({
			Title = "Fruit",
			Values = Fruits,
			Value = FarmSettings.Fruit,
			Callback = function(FruitId: string): ()
				FarmSettings.Fruit = FruitId
			end,
		})
		AddFeatureToggle(
			TrainingChoices,
			"Evolve",
			"Evolve selected champion",
			"Uses the game's configured evolution costs"
		)
		AddFeatureToggle(
			TrainingChoices,
			"Traits",
			"Reroll selected trait slot",
			"Stops at a wanted trait or the material budget"
		)
		TrainingChoices:Dropdown({
			Title = "Trait slot",
			Values = Modules.TraitDefs.slotIds(),
			Value = FarmSettings.TraitSlot,
			Callback = function(TraitSlotId: string): ()
				FarmSettings.TraitSlot = TraitSlotId
			end,
		})
		AddSettingsSlider(TrainingChoices, "MaterialBudget", "Fruit / craft / trait action limit", 1, 100, 1)
		local TraitDefs, TraitError = RequireClientModule("TraitDefs", ReplicatedStorage.Shared.TraitDefs)

		if TraitDefs then
			local TraitNames = {}

			for _, TraitId in ipairs(TraitDefs.ids()) do
				table.insert(TraitNames, TraitId)
			end

			TrainingChoices:Dropdown({
				Title = "Stop on traits",
				Values = TraitNames,
				Value = FarmSettings.WantedTraits,
				Multi = true,
				Callback = function(WantedTraitIds: { string }): ()
					FarmSettings.WantedTraits = WantedTraitIds
				end,
			})
		else
			RecordFarmError(TraitError or "Trait definitions unavailable")
		end

		local CraftChoices = TeamTab:Section("Crafting")
		AddFeatureToggle(CraftChoices, "Craft", "Craft selected recipe", "Consumes one recipe batch at a time")
		local RecipeNames, RecipeIds = {}, {}

		for _, Recipe in pairs(Modules.Recipes) do
			local RecipeLabel = tostring(Recipe.Id) .. " | " .. tostring(Recipe.Output.Id)

			table.insert(RecipeNames, RecipeLabel)
			RecipeIds[RecipeLabel] = Recipe.Id
		end

		table.sort(RecipeNames)
		if FarmSettings.Recipe == 0 and RecipeNames[1] then
			FarmSettings.Recipe = RecipeIds[RecipeNames[1]]
		end

		local SelectedRecipe = nil

		for RecipeLabel, RecipeId in pairs(RecipeIds) do
			if RecipeId == FarmSettings.Recipe then
				SelectedRecipe = RecipeLabel
				break
			end
		end

		CraftChoices:Dropdown({
			Title = "Recipe",
			Values = RecipeNames,
			Value = SelectedRecipe,
			Callback = function(RecipeLabel: string): ()
				FarmSettings.Recipe = RecipeIds[RecipeLabel]
			end,
		})
		local CopyChoices = TeamTab:Section("Copies & transfers")
		CopyChoices:Paragraph({
			Title = "Champion consumption",
			Desc = "Ascension and dismantling consume selected champions. Shiny transfer uses its selected source.",
		})
		local SelectedCopies = {}
		local SelectedShiny = nil

		for ChampionLabel, Uid in pairs(ChampionIds) do
			if table.find(FarmSettings.ConsumeUids, Uid) then
				table.insert(SelectedCopies, ChampionLabel)
			end

			if Uid == FarmSettings.ShinySource then
				SelectedShiny = ChampionLabel
			end
		end

		CopyChoices:Dropdown({
			Title = "Champions allowed to be consumed",
			Values = ChampionNames,
			Multi = true,
			Value = SelectedCopies,
			Callback = function(Values: { string }): ()
				local Uids = {}

				for _, ChampionLabel in ipairs(Values) do
					if ChampionIds[ChampionLabel] then
						table.insert(Uids, ChampionIds[ChampionLabel])
					end
				end

				FarmSettings.ConsumeUids = Uids
			end,
		})
		AddFeatureToggle(
			CopyChoices,
			"Ascend",
			"Ascend selected champion",
			"Uses compatible, unlocked copies from your consumption selection"
		)
		AddFeatureToggle(
			CopyChoices,
			"Dismantle",
			"Dismantle selected copies",
			"Deletes selected unlocked, unequipped champions; excludes the upgrade target"
		)
		CopyChoices:Dropdown({
			Title = "Shiny source to consume",
			Values = ChampionNames,
			Value = SelectedShiny,
			Callback = function(ChampionLabel: string): ()
				FarmSettings.ShinySource = ChampionIds[ChampionLabel]
			end,
		})
		AddFeatureToggle(
			CopyChoices,
			"Shiny",
			"Transfer shiny to selected champion",
			"Deletes the chosen shiny source and spends the game's token and gold costs"
		)

		local ResourceTab = Window:Tab({ Title = "Resources & shops", Icon = "package" })
		local BoosterChoices = ResourceTab:Section("Boosters")
		local Boosters = {}

		for _, BoosterId in ipairs(Modules.ItemDefs.ids()) do
			if Modules.ItemDefs.isTimedBoost(BoosterId) and Modules.ItemDefs.isReleased(BoosterId) then
				table.insert(Boosters, BoosterId)
			end
		end

		if #Boosters > 0 then
			AddFeatureToggle(
				BoosterChoices,
				"Boosters",
				"Maintain selected booster",
				"Uses another owned booster when its effect expires; shares the material limit"
			)
			BoosterChoices:Dropdown({
				Title = "Booster",
				Values = Boosters,
				Value = FarmSettings.Booster,
				Callback = function(BoosterId: string): ()
					FarmSettings.Booster = BoosterId
				end,
			})
		else
			BoosterChoices:Paragraph({
				Title = "Timed boosters unavailable",
				Desc = "The game's current item definitions mark XP, damage and gold boosters as unreleased.",
			})
		end

		local ShopChoices = ResourceTab:Section("Shops & upgrades")
		AddFeatureToggle(
			ShopChoices,
			"Merchant",
			"Buy selected merchant offer",
			"One catalog pack per request, within the selected currency budget"
		)
		local OfferNames, OfferIds = {}, {}

		for MerchantId, Merchant in pairs(Modules.Merchants.getAll()) do
			for OfferIndex, Offer in ipairs(Merchant.offers) do
				local OfferLabel = MerchantId
					.. " | "
					.. Offer.itemId
					.. " | "
					.. tostring(Offer.price)
					.. " "
					.. Merchant.currencyId

				table.insert(OfferNames, OfferLabel)
				OfferIds[OfferLabel] = MerchantId .. ":" .. tostring(OfferIndex)
			end
		end

		table.sort(OfferNames)
		local SelectedOffer = nil

		for OfferLabel, OfferId in pairs(OfferIds) do
			if OfferId == FarmSettings.MerchantOffer then
				SelectedOffer = OfferLabel
				break
			end
		end

		ShopChoices:Dropdown({
			Title = "Merchant offer",
			Values = OfferNames,
			Value = SelectedOffer,
			Callback = function(OfferLabel: string): ()
				if State.Enabled then
					RecordFarmError("Stop automation before changing merchant currency")
					return
				end

				FarmSettings.MerchantOffer = OfferIds[OfferLabel]
			end,
		})
		AddSettingsSlider(ShopChoices, "MerchantReserve", "Keep merchant currency", 0, 100000, 1)
		AddSettingsSlider(ShopChoices, "MerchantBudget", "Merchant currency spending limit", 0, 1000000, 10)
		local UpgradeNames, UpgradeIds = {}, {}

		for _, RepairId in ipairs(Modules.Repairs.ids()) do
			local RepairDefinition = Modules.Repairs.get(RepairId)

			if RepairDefinition.released ~= false and Modules.Repairs.currencyOf(RepairDefinition) == "gold" then
				local UpgradeLabel = RepairId .. " | " .. tostring(RepairDefinition.price) .. " gold"

				table.insert(UpgradeNames, UpgradeLabel)
				UpgradeIds[UpgradeLabel] = RepairId
			end
		end

		table.sort(UpgradeNames)
		local SelectedUpgrade = nil

		for UpgradeLabel, UpgradeId in pairs(UpgradeIds) do
			if UpgradeId == FarmSettings.UpgradeId then
				SelectedUpgrade = UpgradeLabel
				break
			end
		end

		ShopChoices:Dropdown({
			Title = "Permanent upgrade",
			Values = UpgradeNames,
			Value = SelectedUpgrade,
			Callback = function(UpgradeLabel: string): ()
				FarmSettings.UpgradeId = UpgradeIds[UpgradeLabel]
			end,
		})
		AddFeatureToggle(
			ShopChoices,
			"Upgrades",
			"Buy selected permanent upgrade",
			"Requires repairs enabled and obeys the shared gold budget"
		)
		local CodeChoices = ResourceTab:Section("Codes")
		CodeChoices:Input({
			Title = "Redeem code",
			Value = "",
			Callback = function(RedemptionCode: string): ()
				FarmSettings.Code = RedemptionCode
			end,
		})
		CodeChoices:Button({
			Title = "Redeem entered code",
			Callback = function(): ()
				if FarmSettings.Code == "" then
					RecordFarmError("Enter a code first")
					return
				end

				if State.Enabled or State.Busy then
					RecordFarmError("Stop automation before redeeming a code")
					return
				end

				task.spawn(function(): ()
					local CodeReply, Error = InvokeGameRequest("RedeemCode", FarmSettings.Code)

					if not CodeReply then
						RecordFarmError(Error or "Code redemption failed")
					end
				end)
			end,
		})

		local ToolsTab = Window:Tab({ Title = "Controls & diagnostics", Icon = "settings" })

		ErrorParagraph = ToolsTab:Paragraph({ Title = "Last error", Desc = "None" })
		ToolsTab:Button({
			Title = "Copy diagnostics",
			Callback = function(): ()
				local InterfaceUpdated, Message = pcall(function(): ()
					if typeof(setclipboard) ~= "function" then
						error("setclipboard unavailable")
					end

					setclipboard(HttpService:JSONEncode(ScriptSession.GetDiagnostics()))
				end)

				if not InterfaceUpdated then
					RecordFarmError(tostring(Message))
				end
			end,
		})
		ToolsTab:Button({
			Title = "Reset session counters",
			Callback = function(): ()
				if State.Enabled then
					RecordFarmError("Stop automation before resetting budgets")
					return
				end

				State.Runs = 0
				State.Orders = 0
				State.GoldSpent = 0
				State.Pulls = 0
				State.MaterialsUsed = 0
				State.MerchantSpent = 0
				State.ElapsedBefore = 0
				State.KeyChests = 0
			end,
		})
		ToolsTab:Button({
			Title = "Clear last error",
			Callback = function(): ()
				State.LastError = ""
			end,
		})
		ToolsTab:Toggle({
			Title = "Resume after game teleports",
			Value = FarmSettings.ResumeAfterTeleport,
			Callback = function(Enabled: boolean): ()
				FarmSettings.ResumeAfterTeleport = Enabled
				if Enabled and State.Enabled then
					local Armed, Error = QueueTeleportResume()

					if not Armed then
						FarmSettings.ResumeAfterTeleport = false
						RecordFarmError(Error or "Teleport resume unavailable")
					end
				end

				local Saved, Error = SaveTeleportResume()

				if not Saved then
					RecordFarmError(Error or "Resume save failed")
				end
			end,
		})
		ToolsTab:Button({
			Title = "Unload script",
			Callback = function(): ()
				ScriptSession.UnloadScript()
			end,
		})
		ToolsTab:Paragraph({
			Title = "Keys",
			Desc = "RightControl: show/hide window\nEnd: stop everything\nAll features start disabled.",
		})
		Home:Select()
	end)

	if not Built then
		if Window then
			pcall(Window.Destroy, Window)
		else
			pcall(Fluent.Destroy, Fluent)
		end

		return nil, "UI setup at " .. tostring(Fluent.LastControl) .. ": " .. tostring(BuildError)
	end

	Environment["Unnamed Script"] = ScriptSession
	if FarmSettings.WebhookEnabled then
		local Enabled, Error = ScriptSession.SetWebhookEnabled(true)

		if not Enabled then
			RecordFarmError("Webhook: " .. tostring(Error))
		end
	end
	if Network.Tower_Result then
		table.insert(
			State.Connections,
			Network.Tower_Result.OnClientEvent:Connect(function(TowerResult: any): ()
				if State.Destroyed or FarmSettings.Mode ~= "Tower" or not FarmSettings.TowerAutoClaim then
					return
				end

				local Claim = typeof(TowerResult) == "table" and TowerResult.claim
				local RunId = typeof(TowerResult) == "table" and TowerResult.runId
				if not Claim or Claim.block or Claim.claimed or typeof(RunId) ~= "string" then
					return
				end
				if State.TowerClaimedRunId == RunId then
					return
				end

				State.TowerClaimedRunId = RunId
				task.spawn(function(): ()
					local Claimed, Error = InvokeGameRequest("Tower_Claim", RunId)
					if not Claimed then
						RecordFarmError(Error or "Tower rewards could not be claimed")
						return
					end

					RecordSessionMessage("Tower rewards claimed")
				end)
			end)
		)
	end

	table.insert(
		State.Connections,
		Network.MatchResults_Snapshot.OnClientEvent:Connect(function(Snapshot: any): ()
			State.ResultSnapshot = Snapshot
			if RecordRunResult(State, Snapshot) then
				State.ResultReceivedAt = os.clock()
				if Snapshot.gamemodeId == "stage" and typeof(Snapshot.activityId) == "string" then
					local MissionObjective = { Kind = "mission", MissionId = Snapshot.activityId }

					if Snapshot.status == "defeat" then
						RecordObjectiveFailure(MissionObjective, "mission defeat")
						State.CurrencyMissionUntil[Snapshot.activityId] = os.time()
					elseif Snapshot.status == "victory" then
						ClearObjectiveFailure(MissionObjective)
					end
				end

				if Snapshot.gamemodeId == "raid" then
					State.RaidRetreats = 0
					State.RetreatUntil = 0
					State.LastRaidSeconds = State.RaidStartedAt > 0 and math.floor(os.clock() - State.RaidStartedAt)
						or 0
					RecordRaidTierOutcome(Snapshot)
					if Snapshot.status == "victory" then
						State.RaidWins += 1
						State.RaidLosses = 0
					elseif Snapshot.status == "defeat" then
						State.RaidLosses += 1
						State.RaidWins = 0
						State.RaidStartedAt = 0
					end

					if FarmSettings.AdaptiveRaidTier then
						local Standing = Peek(Modules.Offers.Standing)
						local OpenedTier = Standing and Standing.opened_tier or State.AdaptiveTier
						local PreviousTier = State.AdaptiveTier

						State.AdaptiveTier = SelectRewardTier(State.LastRaidBaseId, OpenedTier)
						if
							FarmSettings.SlowRaidSeconds > 0
							and State.LastRaidSeconds > FarmSettings.SlowRaidSeconds
						then
							State.AdaptiveTier = math.max(1, math.min(State.AdaptiveTier, PreviousTier - 1))
						end
						if State.AdaptiveTier ~= PreviousTier then
							RecordSessionMessage("Raid tier selected: " .. State.AdaptiveTier)
						end
					end
				end

				RecordSessionMessage(string.format("%s %s", tostring(Snapshot.gamemodeId), tostring(Snapshot.status)))
				if Snapshot.status == "victory" or Snapshot.status == "defeat" then
					local Activity = tostring(Snapshot.activityId or Snapshot.gamemodeId or "Run")
					local Boss = string.find(Activity, "boss", 1, true) ~= nil
					local Raid = Snapshot.gamemodeId == "raid"
					local EventId = Raid and (Snapshot.status == "victory" and "RaidWin" or "RaidDefeat")
						or Boss and (Snapshot.status == "victory" and "BossWin" or "BossDefeat")
						or "OtherRun"
					local Title = string.format("%s %s", Raid and "Raid" or Boss and "Boss" or "Run", Snapshot.status)
					local Duration = Snapshot.clearTimeSeconds
					local Details = Activity
						.. (typeof(Duration) == "number" and string.format(" | %ds", math.floor(Duration)) or "")

					if Raid then
						Details ..= "\n" .. FormatRaidRerollBalance()
					end

					Details ..= "\n" .. SummarizeRunRewards(Snapshot)
					QueueWebhookReport(EventId, Title, Details)
				end
				local Saved, Error = SaveTeleportResume()

				if not Saved then
					RecordFarmError(Error or "Run result save failed")
				end
			end
		end)
	)
	Window:OnDestroy(function(): ()
		if not State.Destroyed then
			ScriptSession.UnloadScript()
		end
	end)
	table.insert(
		State.Connections,
		LocalPlayer.OnTeleport:Connect(function(TeleportState: Enum.TeleportState): ()
			if TeleportState ~= Enum.TeleportState.Started then
				return
			end

			local Saved, Error = SaveTeleportResume()

			if not Saved then
				RecordFarmError(Error or "Teleport save failed")
			end
		end)
	)
	table.insert(
		State.Connections,
		LocalPlayer.CharacterRemoving:Connect(function(): ()
			State.Target = nil
			State.Snapshot = {}
			SetActivityText("Character removed; revalidating after respawn")
		end)
	)
	table.insert(
		State.Connections,
		LocalPlayer.CharacterAdded:Connect(function(): ()
			State.Target = nil
			State.Job = nil
		end)
	)
	table.insert(
		State.Connections,
		UserInputService.InputBegan:Connect(function(KeyPress: InputObject, Processed: boolean): ()
			if KeyPress.KeyCode == FarmSettings.StopKey then
				ScriptSession.SetAutomationEnabled(false)
			end
		end)
	)
	local TickElapsedSeconds, InterfaceElapsedSeconds = 0, 0
	local ShownFeatures = {}

	table.insert(
		State.Connections,
		RunService.Heartbeat:Connect(function(Delta: number): ()
			TickElapsedSeconds += Delta
			InterfaceElapsedSeconds += Delta
			if TickElapsedSeconds >= FarmSettings.TickSeconds then
				TickElapsedSeconds = 0
				if os.clock() >= (State.Cooldowns.ErrorBackoff or 0) then
					ScheduleFarmTick()
				end
			end

			if InterfaceElapsedSeconds >= 1 then
				InterfaceElapsedSeconds = 0
				local InterfaceUpdated, Message = pcall(function(): ()
					SampleCurrencyIncome()
					if
						State.Enabled
						and FarmSettings.WebhookEnabled
						and os.clock() - State.Webhook.LastProgressAt
							>= math.max(5, FarmSettings.WebhookProgressMinutes or 15) * 60
					then
						State.Webhook.LastProgressAt = os.clock()
						local Items = ReadPlayerField("Items") or {}

						QueueWebhookReport(
							"Progress",
							"Progress update",
							string.format(
								"Gold %d | Gems %d | Trait rerolls %d | Earrings %d\n%s\n%s",
								Items.gold or 0,
								Items.gems or 0,
								Items.trait_tokens or 0,
								Items.shattered_earring or 0,
								State.Status,
								FormatRaidRerollBalance()
							)
						)
					end
					ActivityParagraph:SetTitle(State.Status)
					if TowerProgressParagraph then
						local BestFloor = (ReadPlayerField("Stats") or {}).HighestTowerFloor or 0
						local TowerState = ReplicatedStorage:FindFirstChild("GamemodeState")
						local CurrentFloor = TowerState and TowerState:GetAttribute("CurrentArena")
						local FloorText = typeof(CurrentFloor) == "number" and " | Current floor " .. CurrentFloor or ""
						TowerProgressParagraph:SetDesc("Best floor " .. BestFloor .. FloorText)
					end
					SessionParagraph:SetDesc(
						string.format(
							"%d orders | %d runs | %d pulls\nGold spent: %d | Material actions: %d",
							State.Orders,
							State.Runs,
							State.Pulls,
							State.GoldSpent,
							State.MaterialsUsed
						)
					)
					ErrorParagraph:SetDesc(State.LastError ~= "" and State.LastError or "None")
					if IncomeParagraph then
						local ElapsedSeconds = math.max(0, os.time() - State.CurrencyStartedAt)
						local EarnedGems = math.max(0, (ReadCurrencyEarned("gems") or 0) - State.CurrencyEarnedAtStart)
						local IncomeText = State.CurrencyStartedAt > 0
								and ElapsedSeconds >= 30
								and string.format(
									"%d gems/hour | %d earned in %ds",
									math.floor(EarnedGems * 3600 / ElapsedSeconds),
									EarnedGems,
									ElapsedSeconds
								)
							or "Measuring after 30 seconds"

						IncomeParagraph:SetDesc(IncomeText)
					end
					if CurrencyParagraph then
						local Route = State.CurrencyRoute
						local RouteText = Route
								and string.format(
									"%s in %s",
									Route.CampId and "Boss chest" or Route.Kind,
									Route.World or Route.MissionId or "raid"
								)
							or "No currency farm selected"

						CurrencyParagraph:SetDesc(RouteText)
					end
					if DecisionParagraph then
						local Recent = {}

						for index = math.max(1, #State.History - 3), #State.History do
							table.insert(Recent, State.History[index])
						end

						DecisionParagraph:SetDesc(table.concat(Recent, "\n"))
					end
					if UpgradeParagraph then
						UpgradeParagraph:SetDesc(
							State.ProgressionGoal and State.ProgressionGoal.Reason or "Checking your team"
						)
					end
					if GoalPurchaseParagraph then
						GoalPurchaseParagraph:SetDesc(
							State.ProgressionPurchase and State.ProgressionPurchase.Reason or "No purchase planned"
						)
					end
					if RaidRecordParagraph then
						local Tier = State.AdaptiveTier
						local Record = State.RaidTierRecords[tostring(Tier)]
						RaidRecordParagraph:SetDesc(
							Record
									and string.format(
										"Tier %d | %d wins, %d losses | %ds average",
										Tier,
										Record.Wins,
										Record.Losses,
										math.floor(Record.Seconds / math.max(1, Record.Attempts))
									)
								or string.format("Tier %d | no runs measured", Tier)
						)
					end
					if MaterialProgressParagraph then
						local MaterialObjective, MaterialReason = SelectMaterialObjective()
						local Route = "Waiting"

						if MaterialObjective then
							Route = string.format(
								"%s in %s",
								MaterialObjective.DropKind or MaterialObjective.Kind,
								MaterialObjective.World or "this world"
							)
							if MaterialObjective.EnemyId then
								Route ..= " | " .. MaterialObjective.EnemyId
							end
							if MaterialObjective.DropChance then
								Route ..= string.format(" | %.2f%% chance", MaterialObjective.DropChance * 100)
							end
						end

						MaterialProgressParagraph:SetDesc(Route .. "\n" .. MaterialReason)
					end
					if RetreatProfileParagraph then
						local Profile = ReadRetreatProfile()

						RetreatProfileParagraph:SetDesc(
							string.format(
								"Pull back at %d%%, resume at %d%%\nRaid at %d%%, up to %d times\nPoor fight: %d%% team loss after %ds",
								math.floor(Profile.Health * 100),
								math.floor(Profile.Resume * 100),
								math.floor(Profile.RaidHealth * 100),
								Profile.RaidLimit,
								math.floor(Profile.TeamLoss * 100),
								Profile.WindowSeconds
							)
						)
					end
					if RetreatStatusParagraph then
						RetreatStatusParagraph:SetDesc(
							string.format(
								"%d pullbacks | Team %s\n%s",
								State.RetreatCount,
								State.TeamHealthRatio and string.format("%d%%", State.TeamHealthRatio * 100)
									or "unknown",
								State.LastRetreatReason ~= "" and State.LastRetreatReason or "No retreat yet"
							)
						)
					end
					if EncounterProfileParagraph then
						local Profile = ReadEncounterProfile()

						EncounterProfileParagraph:SetDesc(
							string.format(
								"Finish boss below %d%% | Protect team below %d%%\n"
									.. "Clear at %d summons within %d studs\n"
									.. "Coffins %s | Healers %s | Summons %s",
								math.floor(Profile.FinishHealth * 100),
								math.floor(Profile.TeamPressure * 100),
								Profile.AddCount,
								Profile.Radius,
								Profile.Coffins and "on" or "off",
								Profile.Healers and "on" or "off",
								Profile.Summons and "on" or "off"
							)
						)
					end
					if EncounterTargetParagraph then
						local EnemyNames = State.Target and table.concat(State.Target.Names, ", ") or "No target"

						EncounterTargetParagraph:SetDesc(
							string.format(
								"%s\n%s | %d switches",
								EnemyNames,
								State.EncounterReason ~= "" and State.EncounterReason or "No boss choice yet",
								State.EncounterSwitches
							)
						)
					end
					if SpendingParagraph then
						local Plan = ScriptSession.PreviewSpendingPlan()

						SpendingParagraph:SetDesc(
							string.format(
								"Keep %d gold | Spendable %d\n%s costs %d | Still need %d",
								Plan.Reserve,
								Plan.Spendable,
								Plan.UpgradeId ~= "" and Plan.UpgradeId or "Selected upgrade",
								Plan.UpgradePrice,
								Plan.UpgradeGap
							)
						)
					end
					if WebhookStatusParagraph then
						WebhookStatusParagraph:SetDesc(
							string.format(
								"%s | %d sent | %d failed | %d waiting\n%s",
								FarmSettings.WebhookEnabled and "On" or "Off",
								State.Webhook.Sent,
								State.Webhook.Failed,
								#State.Webhook.Pending,
								State.Webhook.LastError ~= "" and State.Webhook.LastError
									or FarmSettings.WebhookUrl ~= "" and "Destination saved"
									or "Add a webhook URL"
							)
						)
					end
					for FeatureName, Toggle in pairs(Toggles) do
						if ShownFeatures[FeatureName] ~= State.Features[FeatureName] then
							Toggle:Set(State.Features[FeatureName], false)
							ShownFeatures[FeatureName] = State.Features[FeatureName]
						end
					end
				end)

				if not InterfaceUpdated then
					RecordFarmError("UI update: " .. tostring(Message))
				end
			end
		end)
	)
	RecordSessionMessage("Loaded for place version " .. tostring(game.PlaceVersion))
	if
		typeof(StartupOptions) == "table"
		and typeof(StartupOptions.Resume) == "table"
		and StartupOptions.Resume.Enabled
	then
		local Saved = StartupOptions.Resume

		if Saved.UserId == LocalPlayer.UserId and Saved.GameId == game.GameId and Saved.Expires >= os.time() then
			for FeatureName, SavedEnabled in pairs(Saved.Features or {}) do
				if State.Features[FeatureName] ~= nil and typeof(SavedEnabled) == "boolean" then
					State.Features[FeatureName] = SavedEnabled
				end
			end

			for _, CounterName in ipairs({
				"Runs",
				"Orders",
				"RetreatCount",
				"GoldSpent",
				"Pulls",
				"MaterialsUsed",
				"MerchantSpent",
				"KeyChests",
				"RaidChestRequests",
				"ElapsedBefore",
				"CurrencyRouteAt",
				"CurrencyEarnedAtStart",
				"CurrencyStartedAt",
				"CurrencyLastEarned",
				"CurrencyLastAt",
				"CurrencyMissionRunCount",
				"LastRaidTier",
				"RaidTierReviewedAt",
			}) do
				if typeof(Saved[CounterName]) == "number" then
					State[CounterName] = Saved[CounterName]
				end
			end

			State.LastRun = Saved.LastRun or ""
			State.LastRaidBaseId = Saved.LastRaidBaseId or ""
			State.LastRaidWildcardId = Saved.LastRaidWildcardId or ""
			State.LastRaidAction = Saved.LastRaidAction or ""
			State.AdaptiveTier = FarmSettings.AdaptiveRaidTier and (Saved.AdaptiveTier or State.AdaptiveTier)
				or FarmSettings.RaidTier
			State.RaidTierRecords = Saved.RaidTierRecords or {}
			State.FailureMemory = Saved.FailureMemory or {}
			State.RaidWins = Saved.RaidWins or 0
			State.RaidLosses = Saved.RaidLosses or 0
			State.CurrencyRoute = Saved.CurrencyRoute
			State.CurrencyRates = Saved.CurrencyRates or {}
			State.CurrencyMissionUntil = Saved.CurrencyMissionUntil or {}
			State.CurrencyReadFailures = Saved.CurrencyReadFailures or {}
			SuppressCallbacks = true
			for FeatureName, Toggle in pairs(Toggles) do
				Toggle:Set(State.Features[FeatureName], false)
			end

			SuppressCallbacks = false
			ScriptSession.SetAutomationEnabled(true)
		end
	end

	return ScriptSession, nil
end

local SessionCreated, ScriptSession, Message = pcall(CreateFarmSession)

if not SessionCreated then
	return nil, tostring(ScriptSession)
end

return ScriptSession, Message
]====================]

if Profile.FarmSettings.ResumeAfterTeleport ~= false then
	local FilesAvailable = typeof(writefile) == "function"
		and typeof(readfile) == "function"
		and typeof(isfile) == "function"
		and typeof(queueonteleport) == "function"

	if FilesAvailable then
		if typeof(makefolder) == "function" then
			pcall(makefolder, "Unnamed Script")
			pcall(makefolder, "Unnamed Script/Phone")
			pcall(makefolder, RuntimeFolder)
		end

		local Written, Message = pcall(writefile, Profile.FarmSettings.RuntimePath, RuntimeSource)
		FilesAvailable = Written and isfile(Profile.FarmSettings.RuntimePath)

		if not FilesAvailable then
			Profile.ResumeError = tostring(Message or "Phone runtime could not be saved")
		end
	else
		Profile.ResumeError = "This executor lacks a teleport or file function"
	end

	if not FilesAvailable then
		Profile.FarmSettings.ResumeAfterTeleport = false
	end
end

local PreviousSession = getgenv()["Unnamed Script"]
local PreviousState = typeof(PreviousSession) == "table" and PreviousSession.State or nil
local PreviousSummons = getgenv().CitySummons
if typeof(PreviousSummons) == "table" then
	PreviousSummons.Enabled = false
end
if PreviousState and not PreviousState.Enabled then
	PreviousState = nil
end

if LocalPlayer then
	getgenv().UnnamedScriptResumePending = {
		GameId = game.GameId,
		UserId = LocalPlayer.UserId,
		Expires = os.time() + 3600,
		Enabled = Profile.AutoStart ~= false,
		FarmSettings = Profile.FarmSettings,
		Features = Profile.Features,
		Runs = PreviousState and PreviousState.Runs or 0,
		Orders = PreviousState and PreviousState.Orders or 0,
		Pulls = PreviousState and PreviousState.Pulls or 0,
		AdaptiveTier = PreviousState and PreviousState.AdaptiveTier or Profile.FarmSettings.RaidTier,
		LastRaidTier = PreviousState and PreviousState.LastRaidTier or 0,
		LastRaidWildcardId = PreviousState and PreviousState.LastRaidWildcardId or "",
		RaidTierRecords = PreviousState and table.clone(PreviousState.RaidTierRecords or {}) or {},
		RaidTierReviewedAt = PreviousState and PreviousState.RaidTierReviewedAt or 0,
		RaidWins = PreviousState and PreviousState.RaidWins or 0,
		RaidLosses = PreviousState and PreviousState.RaidLosses or 0,
		CurrencyMissionUntil = PreviousState and table.clone(PreviousState.CurrencyMissionUntil or {}) or {},
		FailureMemory = PreviousState and table.clone(PreviousState.FailureMemory or {}) or {},
	}
end

local FarmSettingsDefaults = {
	UniverseId = 10778033190,
	TickSeconds = 0.25,
	RequestTimeout = 14,
	OrderSeconds = 2,
	TargetStallSeconds = 45,
	ApproachDistance = 32,
	RecoveryHealth = 0.2,
	ResumeHealth = 0.8,
	RetreatPreset = "Balanced",
	RetreatWindowSeconds = 12,
	RetreatTeamLoss = 0.2,
	RetreatEnemyProgress = 0.05,
	RetreatPauseSeconds = 3,
	RaidRetreatHealth = 0.25,
	RaidRetreatLimit = 1,
	RetreatSkipSeconds = 12,
	TargetOrder = "Nearest",
	TargetSkipSeconds = 30,
	EncounterPreset = "Balanced",
	EncounterFinishHealth = 0.2,
	EncounterTeamPressure = 0.45,
	EncounterAddCount = 2,
	EncounterRadius = 160,
	EncounterSwitchSeconds = 1.5,
	EncounterCoffins = true,
	EncounterHealers = true,
	EncounterSummons = true,
	FarmRadius = 1800,
	GoldReserve = 50000,
	GoldBudget = 10000000,
	GemReserve = 500,
	SummonBudget = 100,
	MaterialBudget = 10,
	ProgressionPlaceVersion = 56,
	ProgressionPlaceId = 78266264678775,
	ProgressionGemReserve = 1000,
	ProgressionStorageMargin = 8,
	ProgressionFeedBatch = 25,
	ProgressionGoal = "Auto",
	ProgressionGoalStars = 2,
	ProgressionBannerOrder = { "city", "ninja", "alien", "pirate" },
	ProgressionBannerTargets = {
		city = "solo_hunter",
		ninja = "wood_sage",
		alien = "first_king",
		pirate = "fire_devil",
	},
	ProgressionPreserveCopies = { ki_warrior = 6, young_assassin = 3 },
	ProgressionAscendOrder = {
		"water_goddess",
		"solo_hunter",
		"first_king",
		"fire_devil",
		"wood_sage",
		"awakened_sorcerer",
		"lightning_assassin",
		"traitor_ninja",
		"ultimate_ki_warrior",
		"untouchable_sorcerer",
	},
	RaidTier = 1,
	MaxRuns = 0,
	KeyChestLimit = 1,
	KeyReserve = 0,
	SessionMinutes = 0,
	Mode = "Smart",
	PriorityPreset = "Target then raids",
	Priorities = {
		"Rewards",
		"Training",
		"Loot",
		"Target",
		"Raids",
		"Progression",
		"Materials",
		"Quests",
		"Upgrades",
		"Bosses",
		"Mobs",
	},
	MaterialId = "Selected evolution",
	MaterialTarget = 100,
	MaterialBossWaitSeconds = 120,
	CoinTarget = 0,
	GemTarget = 0,
	CurrencyRouteSeconds = 90,
	GemRoute = "Smart",
	AdaptiveRaidTier = false,
	RaidReviewSeconds = 1800,
	RaidRewardWeights = { Gems = 1, Medals = 25, TraitTokens = 250 },
	SlowRaidSeconds = 0,
	FailureWaitSeconds = 120,
	FailureMaximumSeconds = 3600,
	ProgressionMerchantReserve = 1000,
	ProgressionMerchantBudget = 1000,
	TeamPreset = "Attack Slot 2",
	AttackTeamSlot2 = {
		"wood_sage",
		"solo_hunter",
		"special_grade",
		"awakened_sorcerer",
		"water_goddess",
	},
	World = "Current",
	Enemy = "Any",
	Mission = "",
	Raid = "Rotation",
	TowerId = "infinite",
	TowerAutoClaim = false,
	Banner = "city",
	Champion = "",
	Fruit = "city_fruit",
	Recipe = 0,
	TraitSlot = "1",
	ConsumeUids = {},
	ShinySource = "",
	Booster = "gold_booster",
	MerchantOffer = "",
	MerchantReserve = 0,
	MerchantBudget = 100,
	UpgradeId = "",
	Code = "",
	WantedTraits = { "Champion", "Lightspeed", "HonouredOne", "Draconic", "CrimsonDemon" },
	CardPriority = {},
	CardMode = "Smart",
	CardWeights = {},
	AfterRaid = "Next raid",
	AfterRaidDefeat = "Retry raid",
	ResultVote = "retry",
	Movement = "Pivot",
	StopKey = Enum.KeyCode.End,
	ToggleKey = Enum.KeyCode.RightControl,
	ResumeAfterTeleport = true,
	RuntimePath = "Unnamed Script/Currency/Runtime.luau",
	ResumePath = "Unnamed Script/Currency/Resume.json",
	WebhookEnabled = false,
	WebhookUrl = "",
	WebhookSeconds = 2,
	WebhookSummonEvery = 10,
	WebhookProgressMinutes = 15,
	WebhookEvents = {
		RaidWin = true,
		RaidDefeat = true,
		BossWin = true,
		BossDefeat = true,
		OtherRun = false,
		Quests = true,
		Evolution = true,
		Summons = false,
		Traits = false,
		Rewards = false,
		Materials = true,
		Progress = true,
		Errors = true,
		Session = false,
	},
	WebhookPingMode = "None",
	WebhookUserId = "",
	WebhookRoleId = "",
	WebhookPingEvents = { "RaidDefeat", "BossDefeat", "Errors" },
}

local function AdaptFluent(Fluent)
	local CreateNativeWindow = Fluent.CreateWindow
	local UserInputService = game:GetService("UserInputService")
	local Workspace = game:GetService("Workspace")

	function Fluent:CreateWindow(Settings)
		local Camera = Workspace.CurrentCamera
		local Viewport = Camera and Camera.ViewportSize or Vector2.new(760, 560)
		local Width = math.min(760, math.max(300, Viewport.X - 24))
		local Height = math.min(560, math.max(260, Viewport.Y - 24))
		local NativeWindow = CreateNativeWindow(self, {
			Title = Settings.Title,
			SubTitle = "Anime Champions X",
			Size = UDim2.fromOffset(Width, Height),
			TabWidth = Viewport.X < 600 and 96 or 162,
			Acrylic = false,
			Animated = false,
			Theme = "Darker",
			MinimizeKey = Settings.ToggleKey or Enum.KeyCode.RightControl,
			ScreenGuiName = "Unnamed Script",
		})

		if not NativeWindow then
			return nil
		end
		Fluent.NativeWindow = NativeWindow

		local Window = {}
		local Connections = {}
		local DestroyCallbacks = {}
		local Destroyed = false
		local ElementCount = 0
		local MobileRows = {}
		Fluent.MobileRows = MobileRows
		local MobileButton = Instance.new("TextButton")

		MobileButton.Name = "OpenInterface"
		MobileButton.Text = "Menu"
		MobileButton.TextSize = 16
		MobileButton.Font = Enum.Font.GothamMedium
		MobileButton.TextColor3 = Color3.fromRGB(245, 245, 245)
		MobileButton.BackgroundColor3 = Color3.fromRGB(35, 48, 62)
		MobileButton.Size = UDim2.fromOffset(60, 48)
		MobileButton.AnchorPoint = Vector2.new(1, 0)
		MobileButton.Position = UDim2.new(1, -12, 0, 12)
		MobileButton.ZIndex = 100
		MobileButton.Visible = UserInputService.TouchEnabled or Viewport.X < 600
		MobileButton.Parent = Fluent.GUI
		local Corner = Instance.new("UICorner")

		Corner.CornerRadius = UDim.new(0, 8)
		Corner.Parent = MobileButton

		local function RegisterWideControl(NativeControl, NativeTab)
			local Frame = NativeControl and NativeControl.Frame
			if not Frame and NativeTab and NativeTab.Container then
				for _, Child in ipairs(NativeTab.Container:GetChildren()) do
					if Child:IsA("GuiObject") then
						Frame = Child
					end
				end
			end

			if not Frame then
				return NativeControl
			end

			local Row = { Frame = Frame, Height = Frame.Size.Y.Offset, Controls = {} }

			for _, Child in ipairs(Frame:GetChildren()) do
				if Child:IsA("GuiObject") and Child.Size.X.Offset >= 140 and Child.Position.X.Scale >= 0.9 then
					table.insert(Row.Controls, {
						Child = Child,
						Size = Child.Size,
						Position = Child.Position,
						AnchorPoint = Child.AnchorPoint,
					})
				end
			end

			table.insert(MobileRows, Row)
			return NativeControl
		end

		local function ApplyViewport(CurrentViewport)
			if Destroyed or not NativeWindow.Root.Parent then
				return
			end

			local Mobile = CurrentViewport.X < 600 or UserInputService.TouchEnabled
			local CurrentWidth = math.min(760, math.max(300, CurrentViewport.X - 24))
			local CurrentHeight = math.min(560, math.max(260, CurrentViewport.Y - 24))
			local TabWidth = Mobile and 96 or 162

			NativeWindow.Size = UDim2.fromOffset(CurrentWidth, CurrentHeight)
			NativeWindow.Root.Size = NativeWindow.Size
			NativeWindow.Root.Position = UDim2.fromOffset(
				math.max(0, (CurrentViewport.X - CurrentWidth) / 2),
				math.max(0, (CurrentViewport.Y - CurrentHeight) / 2)
			)
			NativeWindow.TabHolder.Parent.Size = UDim2.new(0, TabWidth, 1, -66)
			local ContentCanvas = NativeWindow.ContainerCanvas
				or NativeWindow.Root:FindFirstChildWhichIsA("CanvasGroup")

			if ContentCanvas then
				ContentCanvas.Size = UDim2.new(1, -TabWidth - 32, 1, -102)
				ContentCanvas.Position = UDim2.fromOffset(TabWidth + 26, 94)
			end
			NativeWindow.TabDisplay.Position = UDim2.fromOffset(TabWidth + 26, 56)
			NativeWindow.TabDisplay.TextSize = Mobile and 20 or 28
			MobileButton.Visible = Mobile
			for _, Row in ipairs(MobileRows) do
				if Row.Frame.Parent and #Row.Controls > 0 then
					Row.Frame.Size = UDim2.new(1, 0, 0, Mobile and math.max(80, Row.Height + 30) or Row.Height)
					for _, Control in ipairs(Row.Controls) do
						if Mobile then
							Control.Child.Size = UDim2.new(1, -20, 0, Control.Size.Y.Offset)
							Control.Child.Position = UDim2.new(0, 10, 1, -8)
							Control.Child.AnchorPoint = Vector2.new(0, 1)
						else
							Control.Child.Size = Control.Size
							Control.Child.Position = Control.Position
							Control.Child.AnchorPoint = Control.AnchorPoint
						end
					end
				end
			end
		end

		local function NextElementId()
			ElementCount += 1
			return "UnnamedScript" .. tostring(ElementCount)
		end

		local function AdaptTab(NativeTab)
			local Tab = {}

			function Tab:Section(Title)
				return AdaptTab(NativeTab:AddSection(Title))
			end

			function Tab:Select()
				NativeWindow:SelectTab(NativeTab)
			end

			function Tab:Paragraph(Options)
				Fluent.LastControl = Options.Title
				local Paragraph = NativeTab:AddParagraph({ Title = Options.Title, Content = Options.Desc })

				return Paragraph
			end

			function Tab:Button(Options)
				Fluent.LastControl = Options.Title
				return NativeTab:AddButton({
					Title = Options.Title,
					Description = Options.Desc,
					Callback = Options.Callback,
				})
			end

			function Tab:Toggle(Options)
				Fluent.LastControl = Options.Title
				local NativeToggle = NativeTab:AddToggle(NextElementId(), {
					Title = Options.Title,
					Description = Options.Desc,
					Default = Options.Value,
					Callback = Options.Callback,
				})
				local Toggle = {}

				function Toggle:Set(Enabled, Notify)
					local PreviousCallback = NativeToggle.Callback

					if Notify == false then
						NativeToggle.Callback = nil
					end

					NativeToggle:SetValue(Enabled)
					NativeToggle.Callback = PreviousCallback
				end

				return Toggle
			end

			function Tab:Dropdown(Options)
				Fluent.LastControl = Options.Title
				local Selected = Options.Value

				if Options.Multi then
					Selected = {}
					for _, Choice in ipairs(Options.Value or {}) do
						Selected[Choice] = true
					end
				end

				local Dropdown = RegisterWideControl(
					NativeTab:AddDropdown(NextElementId(), {
						Title = Options.Title,
						Description = Options.Desc,
						Values = Options.Values,
						Default = Selected,
						Multi = Options.Multi or false,
						Callback = function(Selection)
							if Options.Multi then
								local Choices = {}
								for Choice, Chosen in pairs(Selection) do
									if Chosen then
										table.insert(Choices, Choice)
									end
								end
								Options.Callback(Choices)
							else
								Options.Callback(Selection)
							end
						end,
					}),
					NativeTab
				)
				ApplyViewport(Camera and Camera.ViewportSize or Viewport)
				return Dropdown
			end

			function Tab:Slider(Options)
				Fluent.LastControl = Options.Title
				local SliderRange = Options.Value
				local Slider = RegisterWideControl(
					NativeTab:AddSlider(NextElementId(), {
						Title = Options.Title,
						Description = Options.Desc,
						Min = SliderRange.Min,
						Max = SliderRange.Max,
						Default = SliderRange.Default,
						Rounding = 0,
						Callback = function(SettingNumber)
							local Increment = Options.Step or 1
							Options.Callback(math.floor(SettingNumber / Increment + 0.5) * Increment)
						end,
					}),
					NativeTab
				)
				ApplyViewport(Camera and Camera.ViewportSize or Viewport)
				return Slider
			end

			function Tab:Input(Options)
				Fluent.LastControl = Options.Title
				local Input = RegisterWideControl(
					NativeTab:AddInput(NextElementId(), {
						Title = Options.Title,
						Description = Options.Desc,
						Default = Options.Value,
						Finished = false,
						Callback = Options.Callback,
					}),
					NativeTab
				)
				ApplyViewport(Camera and Camera.ViewportSize or Viewport)
				return Input
			end

			return Tab
		end

		function Window:Tab(Options)
			Fluent.LastControl = Options.Title
			return AdaptTab(NativeWindow:AddTab({ Title = Options.Title, Icon = Options.Icon }))
		end

		function Window:OnDestroy(Callback)
			table.insert(DestroyCallbacks, Callback)
		end

		function Window:Destroy()
			if Destroyed then
				return
			end

			Destroyed = true
			for _, Connection in ipairs(Connections) do
				Connection:Disconnect()
			end

			for _, Callback in ipairs(DestroyCallbacks) do
				pcall(Callback)
			end

			Fluent:Destroy()
			if typeof(getgenv) == "function" and getgenv().Fluent == Fluent then
				getgenv().Fluent = nil
			end
		end

		function Window:ApplyViewport(CurrentViewport)
			ApplyViewport(CurrentViewport)
		end

		Fluent.ModifiedWindow = Window
		table.insert(
			Connections,
			MobileButton.Activated:Connect(function()
				NativeWindow:Minimize()
			end)
		)
		table.insert(
			Connections,
			Fluent.GUI.Destroying:Connect(function()
				Window:Destroy()
			end)
		)
		if Camera then
			table.insert(
				Connections,
				Camera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
					ApplyViewport(Camera.ViewportSize)
				end)
			)
		end

		ApplyViewport(Viewport)
		return Window
	end

	return Fluent
end

local function LoadUpstream(): any
	--[[
    Fluent Interface Suite
    This script is not intended to be modified.
    To view the source code, see the 'src' folder on GitHub!

    Author: dawid
    License: MIT
    GitHub: https://github.com/dawid-scripts/Fluent
--]]

	local a, b = {
		{
			1,
			"ModuleScript",
			{ "MainModule" },
			{
				{ 18, "ModuleScript", { "Creator" } },
				{ 28, "ModuleScript", { "Icons" } },
				{
					47,
					"ModuleScript",
					{ "Themes" },
					{
						{ 50, "ModuleScript", { "Dark" } },
						{ 52, "ModuleScript", { "Light" } },
						{ 51, "ModuleScript", { "Darker" } },
						{ 53, "ModuleScript", { "Rose" } },
						{ 49, "ModuleScript", { "Aqua" } },
						{ 48, "ModuleScript", { "Amethyst" } },
					},
				},
				{
					19,
					"ModuleScript",
					{ "Elements" },
					{
						{ 21, "ModuleScript", { "Colorpicker" } },
						{ 27, "ModuleScript", { "Toggle" } },
						{ 23, "ModuleScript", { "Input" } },
						{ 20, "ModuleScript", { "Button" } },
						{ 25, "ModuleScript", { "Paragraph" } },
						{ 22, "ModuleScript", { "Dropdown" } },
						{ 26, "ModuleScript", { "Slider" } },
						{ 24, "ModuleScript", { "Keybind" } },
					},
				},
				{
					29,
					"Folder",
					{ "Packages" },
					{
						{
							30,
							"ModuleScript",
							{ "Flipper" },
							{
								{ 33, "ModuleScript", { "GroupMotor" } },
								{ 46, "ModuleScript", { "isMotor.spec" } },
								{ 39, "ModuleScript", { "Signal" } },
								{ 40, "ModuleScript", { "Signal.spec" } },
								{ 45, "ModuleScript", { "isMotor" } },
								{ 36, "ModuleScript", { "Instant.spec" } },
								{ 44, "ModuleScript", { "Spring.spec" } },
								{ 42, "ModuleScript", { "SingleMotor.spec" } },
								{ 38, "ModuleScript", { "Linear.spec" } },
								{ 31, "ModuleScript", { "BaseMotor" } },
								{ 43, "ModuleScript", { "Spring" } },
								{ 35, "ModuleScript", { "Instant" } },
								{ 37, "ModuleScript", { "Linear" } },
								{ 41, "ModuleScript", { "SingleMotor" } },
								{ 34, "ModuleScript", { "GroupMotor.spec" } },
								{ 32, "ModuleScript", { "BaseMotor.spec" } },
							},
						},
					},
				},
				{
					2,
					"ModuleScript",
					{ "Acrylic" },
					{
						{ 3, "ModuleScript", { "AcrylicBlur" } },
						{ 5, "ModuleScript", { "CreateAcrylic" } },
						{ 6, "ModuleScript", { "Utils" } },
						{ 4, "ModuleScript", { "AcrylicPaint" } },
					},
				},
				{
					7,
					"Folder",
					{ "Components" },
					{
						{ 9, "ModuleScript", { "Button" } },
						{ 12, "ModuleScript", { "Notification" } },
						{ 13, "ModuleScript", { "Section" } },
						{ 17, "ModuleScript", { "Window" } },
						{ 14, "ModuleScript", { "Tab" } },
						{ 10, "ModuleScript", { "Dialog" } },
						{ 8, "ModuleScript", { "Assets" } },
						{ 16, "ModuleScript", { "TitleBar" } },
						{ 15, "ModuleScript", { "Textbox" } },
						{ 11, "ModuleScript", { "Element" } },
					},
				},
			},
		},
	}
	local aa = {
		function()
			local c, d, e, f, g = b(1)
			local h, i, j, k, l, m =
				game:GetService("Lighting"),
				game:GetService("RunService"),
				game:GetService("Players").LocalPlayer,
				game:GetService("UserInputService"),
				game:GetService("TweenService"),
				game:GetService("Workspace").CurrentCamera
			local n, o = j:GetMouse(), d
			local p, q, r, s = e(o.Creator), e(o.Elements), e(o.Acrylic), o.Components
			local t, u, v = e(s.Notification), p.New, protectgui or (syn and syn.protect_gui) or function() end
			local w = u("ScreenGui", { Parent = i:IsStudio() and j.PlayerGui or game:GetService("CoreGui") })
			v(w)
			t:Init(w)
			local x = {
				Version = "1.1.0",
				OpenFrames = {},
				Options = {},
				Themes = e(o.Themes).Names,
				Window = nil,
				WindowFrame = nil,
				Unloaded = false,
				Theme = "Dark",
				DialogOpen = false,
				UseAcrylic = false,
				Acrylic = false,
				Transparency = true,
				MinimizeKeybind = nil,
				MinimizeKey = Enum.KeyCode.LeftControl,
				GUI = w,
			}
			function x.SafeCallback(y, z, ...)
				if not z then
					return
				end
				local A, B = pcall(z, ...)
				if not A then
					local C, D = B:find(":%d+: ")
					if not D then
						return x:Notify({ Title = "Interface", Content = "Callback error", SubContent = B, Duration = 5 })
					end
					return x:Notify({ Title = "Interface", Content = "Callback error", SubContent = B:sub(D + 1), Duration = 5 })
				end
			end
			function x.Round(y, z, A)
				if A == 0 then
					return math.floor(z)
				end
				z = tostring(z)
				return z:find("%.") and tonumber(z:sub(1, z:find("%.") + A)) or z
			end
			local y = e(o.Icons).assets
			function x.GetIcon(z, A)
				if A ~= nil and y["lucide-" .. A] then
					return y["lucide-" .. A]
				end
				return nil
			end
			local z = {}
			z.__index = z
			z.__namecall = function(A, B, ...)
				return z[B](...)
			end
			for A, B in ipairs(q) do
				z["Add" .. B.__type] = function(C, D, E)
					B.Container = C.Container
					B.Type = C.Type
					B.ScrollFrame = C.ScrollFrame
					B.Library = x
					return B:New(D, E)
				end
			end
			x.Elements = z
			function x.CreateWindow(C, D)
				assert(D.Title, "Window - Missing Title")
				if x.Window then
					print("You cannot create more than one window.")
					return
				end
				x.MinimizeKey = D.MinimizeKey
				x.UseAcrylic = D.Acrylic
				if D.Acrylic then
					r.init()
				end
				local E =
					e(s.Window)({ Parent = w, Size = D.Size, Title = D.Title, SubTitle = D.SubTitle, TabWidth = D.TabWidth })
				x.Window = E
				x:SetTheme(D.Theme)
				return E
			end
			function x.SetTheme(C, D)
				if x.Window and table.find(x.Themes, D) then
					x.Theme = D
					p.UpdateTheme()
				end
			end
			function x.Destroy(C)
				if x.Window then
					x.Unloaded = true
					if x.UseAcrylic then
						x.Window.AcrylicPaint.Model:Destroy()
					end
					p.Disconnect()
					x.GUI:Destroy()
				end
			end
			function x.ToggleAcrylic(C, D)
				if x.Window then
					if x.UseAcrylic then
						x.Acrylic = D
						x.Window.AcrylicPaint.Model.Transparency = D and 0.98 or 1
						if D then
							r.Enable()
						else
							r.Disable()
						end
					end
				end
			end
			function x.ToggleTransparency(C, D)
				if x.Window then
					x.Window.AcrylicPaint.Frame.Background.BackgroundTransparency = D and 0.35 or 0
				end
			end
			function x.Notify(C, D)
				return t:New(D)
			end
			if getgenv then
				getgenv().Fluent = x
			end
			return x
		end,
		function()
			local c, d, e, f, g = b(2)
			local h =
				{ AcrylicBlur = e(d.AcrylicBlur), CreateAcrylic = e(d.CreateAcrylic), AcrylicPaint = e(d.AcrylicPaint) }
			function h.init()
				local i = Instance.new("DepthOfFieldEffect")
				i.FarIntensity = 0
				i.InFocusRadius = 0.1
				i.NearIntensity = 1
				local j = {}
				function h.Enable()
					for k, l in pairs(j) do
						l.Enabled = false
					end
					i.Parent = game:GetService("Lighting")
				end
				function h.Disable()
					for k, l in pairs(j) do
						l.Enabled = l.enabled
					end
					i.Parent = nil
				end
				local k = function()
					local k = function(k)
						if k:IsA("DepthOfFieldEffect") then
							j[k] = { enabled = k.Enabled }
						end
					end
					for l, m in pairs(game:GetService("Lighting"):GetChildren()) do
						k(m)
					end
					if game:GetService("Workspace").CurrentCamera then
						for n, o in pairs(game:GetService("Workspace").CurrentCamera:GetChildren()) do
							k(o)
						end
					end
				end
				k()
				h.Enable()
			end
			return h
		end,
		function()
			local c, d, e, f, g = b(3)
			local h, i, j, k = e(d.Parent.Parent.Creator), e(d.Parent.CreateAcrylic), unpack(e(d.Parent.Utils))
			local l = function(l)
				local m = {}
				l = l or 0.001
				local n, o = { topLeft = Vector2.new(), topRight = Vector2.new(), bottomRight = Vector2.new() }, i()
				o.Parent = workspace
				local p, q =
					function(p, q)
						n.topLeft = q
						n.topRight = q + Vector2.new(p.X, 0)
						n.bottomRight = q + p
					end, function()
						local p = game:GetService("Workspace").CurrentCamera
						if p then
							p = p.CFrame
						end
						local q = p
						if not q then
							q = CFrame.new()
						end
						local r, s, t, u = q, n.topLeft, n.topRight, n.bottomRight
						local v, w, x = j(s, l), j(t, l), j(u, l)
						local y, z = (w - v).Magnitude, (w - x).Magnitude
						o.CFrame = CFrame.fromMatrix((v + x) / 2, r.XVector, r.YVector, r.ZVector)
						o.Mesh.Scale = Vector3.new(y, z, 0)
					end
				local r, s =
					function(r)
						local s = k()
						local t, u = r.AbsoluteSize - Vector2.new(s, s), r.AbsolutePosition + Vector2.new(s / 2, s / 2)
						p(t, u)
						task.spawn(q)
					end, function()
						local r = game:GetService("Workspace").CurrentCamera
						if not r then
							return
						end
						table.insert(m, r:GetPropertyChangedSignal("CFrame"):Connect(q))
						table.insert(m, r:GetPropertyChangedSignal("ViewportSize"):Connect(q))
						table.insert(m, r:GetPropertyChangedSignal("FieldOfView"):Connect(q))
						task.spawn(q)
					end
				o.Destroying:Connect(function()
					for t, u in m do
						pcall(function()
							u:Disconnect()
						end)
					end
				end)
				s()
				return r, o
			end
			return function(m)
				local n, o, p = {}, l(m)
				local q = h.New("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) })
				h.AddSignal(q:GetPropertyChangedSignal("AbsolutePosition"), function()
					o(q)
				end)
				h.AddSignal(q:GetPropertyChangedSignal("AbsoluteSize"), function()
					o(q)
				end)
				n.AddParent = function(r)
					h.AddSignal(r:GetPropertyChangedSignal("Visible"), function()
						n.SetVisibility(r.Visible)
					end)
				end
				n.SetVisibility = function(r)
					p.Transparency = r and 0.98 or 1
				end
				n.Frame = q
				n.Model = p
				return n
			end
		end,
		function()
			local c, d, e, f, g = b(4)
			local h, i = e(d.Parent.Parent.Creator), e(d.Parent.AcrylicBlur)
			local j = h.New
			return function(k)
				local l = {}
				l.Frame = j(
					"Frame",
					{
						Size = UDim2.fromScale(1, 1),
						BackgroundTransparency = 0.9,
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BorderSizePixel = 0,
					},
					{
						j(
							"ImageLabel",
							{
								Image = "rbxassetid://8992230677",
								ScaleType = "Slice",
								SliceCenter = Rect.new(Vector2.new(99, 99), Vector2.new(99, 99)),
								AnchorPoint = Vector2.new(0.5, 0.5),
								Size = UDim2.new(1, 120, 1, 116),
								Position = UDim2.new(0.5, 0, 0.5, 0),
								BackgroundTransparency = 1,
								ImageColor3 = Color3.fromRGB(0, 0, 0),
								ImageTransparency = 0.7,
							}
						),
						j("UICorner", { CornerRadius = UDim.new(0, 8) }),
						j(
							"Frame",
							{
								BackgroundTransparency = 0.45,
								Size = UDim2.fromScale(1, 1),
								Name = "Background",
								ThemeTag = { BackgroundColor3 = "AcrylicMain" },
							},
							{ j("UICorner", { CornerRadius = UDim.new(0, 8) }) }
						),
						j(
							"Frame",
							{
								BackgroundColor3 = Color3.fromRGB(255, 255, 255),
								BackgroundTransparency = 0.4,
								Size = UDim2.fromScale(1, 1),
							},
							{
								j("UICorner", { CornerRadius = UDim.new(0, 8) }),
								j("UIGradient", { Rotation = 90, ThemeTag = { Color = "AcrylicGradient" } }),
							}
						),
						j(
							"ImageLabel",
							{
								Image = "rbxassetid://9968344105",
								ImageTransparency = 0.98,
								ScaleType = Enum.ScaleType.Tile,
								TileSize = UDim2.new(0, 128, 0, 128),
								Size = UDim2.fromScale(1, 1),
								BackgroundTransparency = 1,
							},
							{ j("UICorner", { CornerRadius = UDim.new(0, 8) }) }
						),
						j(
							"ImageLabel",
							{
								Image = "rbxassetid://9968344227",
								ImageTransparency = 0.9,
								ScaleType = Enum.ScaleType.Tile,
								TileSize = UDim2.new(0, 128, 0, 128),
								Size = UDim2.fromScale(1, 1),
								BackgroundTransparency = 1,
								ThemeTag = { ImageTransparency = "AcrylicNoise" },
							},
							{ j("UICorner", { CornerRadius = UDim.new(0, 8) }) }
						),
						j(
							"Frame",
							{ BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 2 },
							{
								j("UICorner", { CornerRadius = UDim.new(0, 8) }),
								j(
									"UIStroke",
									{ Transparency = 0.5, Thickness = 1, ThemeTag = { Color = "AcrylicBorder" } }
								),
							}
						),
					}
				)
				local m
				if e(d.Parent.Parent).UseAcrylic then
					m = i()
					m.Frame.Parent = l.Frame
					l.Model = m.Model
					l.AddParent = m.AddParent
					l.SetVisibility = m.SetVisibility
				end
				return l
			end
		end,
		function()
			local c, d, e, f, g = b(5)
			local h = d.Parent.Parent
			local i = e(h.Creator)
			local j = function()
				local j = i.New(
					"Part",
					{
						Name = "Body",
						Color = Color3.new(0, 0, 0),
						Material = Enum.Material.Glass,
						Size = Vector3.new(1, 1, 0),
						Anchored = true,
						CanCollide = false,
						Locked = true,
						CastShadow = false,
						Transparency = 0.98,
					},
					{ i.New("SpecialMesh", { MeshType = Enum.MeshType.Brick, Offset = Vector3.new(0, 0, -1E-6) }) }
				)
				return j
			end
			return j
		end,
		function()
			local c, d, e, f, g = b(6)
			local h, i =
				function(h, i, j, k, l)
					return (h - i) * (l - k) / (j - i) + k
				end, function(h, i)
					local j = game:GetService("Workspace").CurrentCamera:ScreenPointToRay(h.X, h.Y)
					return j.Origin + j.Direction * i
				end
			local j = function()
				local j = game:GetService("Workspace").CurrentCamera.ViewportSize.Y
				return h(j, 0, 2560, 8, 56)
			end
			return { i, j }
		end,
		[8] = function()
			local c, d, e, f, g = b(8)
			return {
				Close = "rbxassetid://9886659671",
				Min = "rbxassetid://9886659276",
				Max = "rbxassetid://9886659406",
				Restore = "rbxassetid://9886659001",
			}
		end,
		[9] = function()
			local c, d, e, f, g = b(9)
			local h = d.Parent.Parent
			local i, j = e(h.Packages.Flipper), e(h.Creator)
			local k, l = j.New, i.Spring.new
			return function(m, n, o)
				o = o or false
				local p = {}
				p.Title = k(
					"TextLabel",
					{
						FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
						TextColor3 = Color3.fromRGB(200, 200, 200),
						TextSize = 14,
						TextWrapped = true,
						TextXAlignment = Enum.TextXAlignment.Center,
						TextYAlignment = Enum.TextYAlignment.Center,
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						Size = UDim2.fromScale(1, 1),
						ThemeTag = { TextColor3 = "Text" },
					}
				)
				p.HoverFrame = k(
					"Frame",
					{ Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ThemeTag = { BackgroundColor3 = "Hover" } },
					{ k("UICorner", { CornerRadius = UDim.new(0, 4) }) }
				)
				p.Frame = k(
					"TextButton",
					{ Size = UDim2.new(0, 0, 0, 32), Parent = n, ThemeTag = { BackgroundColor3 = "DialogButton" } },
					{
						k("UICorner", { CornerRadius = UDim.new(0, 4) }),
						k(
							"UIStroke",
							{
								ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
								Transparency = 0.65,
								ThemeTag = { Color = "DialogButtonBorder" },
							}
						),
						p.HoverFrame,
						p.Title,
					}
				)
				local q, r = j.SpringMotor(1, p.HoverFrame, "BackgroundTransparency", o)
				j.AddSignal(p.Frame.MouseEnter, function()
					r(0.97)
				end)
				j.AddSignal(p.Frame.MouseLeave, function()
					r(1)
				end)
				j.AddSignal(p.Frame.MouseButton1Down, function()
					r(1)
				end)
				j.AddSignal(p.Frame.MouseButton1Up, function()
					r(0.97)
				end)
				return p
			end
		end,
		[10] = function()
			local c, d, e, f, g = b(10)
			local h, i, j, k =
				game:GetService("UserInputService"),
				game:GetService("Players").LocalPlayer:GetMouse(),
				game:GetService("Workspace").CurrentCamera,
				d.Parent.Parent
			local l, m = e(k.Packages.Flipper), e(k.Creator)
			local n, o, p, q = l.Spring.new, l.Instant.new, m.New, { Window = nil }
			function q.Init(r, s)
				q.Window = s
				return q
			end
			function q.Create(r)
				local s = { Buttons = 0 }
				s.TintFrame = p(
					"TextButton",
					{
						Text = "",
						Size = UDim2.fromScale(1, 1),
						BackgroundColor3 = Color3.fromRGB(0, 0, 0),
						BackgroundTransparency = 1,
						Parent = q.Window.Root,
					},
					{ p("UICorner", { CornerRadius = UDim.new(0, 8) }) }
				)
				local t, u = m.SpringMotor(1, s.TintFrame, "BackgroundTransparency", true)
				s.ButtonHolder = p(
					"Frame",
					{
						Size = UDim2.new(1, -40, 1, -40),
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(0.5, 0.5),
						BackgroundTransparency = 1,
					},
					{
						p(
							"UIListLayout",
							{
								Padding = UDim.new(0, 10),
								FillDirection = Enum.FillDirection.Horizontal,
								HorizontalAlignment = Enum.HorizontalAlignment.Center,
								SortOrder = Enum.SortOrder.LayoutOrder,
							}
						),
					}
				)
				s.ButtonHolderFrame = p(
					"Frame",
					{ Size = UDim2.new(1, 0, 0, 70), Position = UDim2.new(0, 0, 1, -70), ThemeTag = {
						BackgroundColor3 = "DialogHolder",
					} },
					{
						p(
							"Frame",
							{ Size = UDim2.new(1, 0, 0, 1), ThemeTag = { BackgroundColor3 = "DialogHolderLine" } }
						),
						s.ButtonHolder,
					}
				)
				s.Title = p(
					"TextLabel",
					{
						FontFace = Font.new(
							"rbxasset://fonts/families/GothamSSm.json",
							Enum.FontWeight.SemiBold,
							Enum.FontStyle.Normal
						),
						Text = "Dialog",
						TextColor3 = Color3.fromRGB(240, 240, 240),
						TextSize = 22,
						TextXAlignment = Enum.TextXAlignment.Left,
						Size = UDim2.new(1, 0, 0, 22),
						Position = UDim2.fromOffset(20, 25),
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BackgroundTransparency = 1,
						ThemeTag = { TextColor3 = "Text" },
					}
				)
				s.Scale = p("UIScale", { Scale = 1 })
				local v, w = m.SpringMotor(1.1, s.Scale, "Scale")
				s.Root = p(
					"CanvasGroup",
					{
						Size = UDim2.fromOffset(300, 165),
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(0.5, 0.5),
						GroupTransparency = 1,
						Parent = s.TintFrame,
						ThemeTag = { BackgroundColor3 = "Dialog" },
					},
					{
						p("UICorner", { CornerRadius = UDim.new(0, 8) }),
						p("UIStroke", { Transparency = 0.5, ThemeTag = { Color = "DialogBorder" } }),
						s.Scale,
						s.Title,
						s.ButtonHolderFrame,
					}
				)
				local x, y = m.SpringMotor(1, s.Root, "GroupTransparency")
				function s.Open(z)
					e(k).DialogOpen = true
					s.Scale.Scale = 1.1
					u(0.75)
					y(0)
					w(1)
				end
				function s.Close(z)
					e(k).DialogOpen = false
					u(1)
					y(1)
					w(1.1)
					s.Root.UIStroke:Destroy()
					task.wait(0.15)
					s.TintFrame:Destroy()
				end
				function s.Button(z, A, B)
					s.Buttons = s.Buttons + 1
					A = A or "Button"
					B = B or function() end
					local C = e(k.Components.Button)("", s.ButtonHolder, true)
					C.Title.Text = A
					for D, E in next, s.ButtonHolder:GetChildren() do
						if E:IsA("TextButton") then
							E.Size = UDim2.new(1 / s.Buttons, -(((s.Buttons - 1) * 10) / s.Buttons), 0, 32)
						end
					end
					m.AddSignal(C.Frame.MouseButton1Click, function()
						e(k):SafeCallback(B)
						pcall(function()
							s:Close()
						end)
					end)
					return C
				end
				return s
			end
			return q
		end,
		[11] = function()
			local c, d, e, f, g = b(11)
			local h = d.Parent.Parent
			local i, j = e(h.Packages.Flipper), e(h.Creator)
			local k, l = j.New, i.Spring.new
			return function(m, n, o, p)
				local q = {}
				q.TitleLabel = k(
					"TextLabel",
					{
						FontFace = Font.new(
							"rbxasset://fonts/families/GothamSSm.json",
							Enum.FontWeight.Medium,
							Enum.FontStyle.Normal
						),
						Text = m,
						TextColor3 = Color3.fromRGB(240, 240, 240),
						TextSize = 13,
						TextXAlignment = Enum.TextXAlignment.Left,
						Size = UDim2.new(1, 0, 0, 14),
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BackgroundTransparency = 1,
						ThemeTag = { TextColor3 = "Text" },
					}
				)
				q.DescLabel = k(
					"TextLabel",
					{
						FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
						Text = n,
						TextColor3 = Color3.fromRGB(200, 200, 200),
						TextSize = 12,
						TextWrapped = true,
						TextXAlignment = Enum.TextXAlignment.Left,
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						Size = UDim2.new(1, 0, 0, 14),
						ThemeTag = { TextColor3 = "SubText" },
					}
				)
				q.LabelHolder = k(
					"Frame",
					{
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(10, 0),
						Size = UDim2.new(1, -28, 0, 0),
					},
					{
						k(
							"UIListLayout",
							{ SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }
						),
						k("UIPadding", { PaddingBottom = UDim.new(0, 13), PaddingTop = UDim.new(0, 13) }),
						q.TitleLabel,
						q.DescLabel,
					}
				)
				q.Border = k(
					"UIStroke",
					{
						Transparency = 0.5,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						Color = Color3.fromRGB(0, 0, 0),
						ThemeTag = { Color = "ElementBorder" },
					}
				)
				q.Frame = k(
					"TextButton",
					{
						Size = UDim2.new(1, 0, 0, 0),
						BackgroundTransparency = 0.89,
						BackgroundColor3 = Color3.fromRGB(130, 130, 130),
						Parent = o,
						AutomaticSize = Enum.AutomaticSize.Y,
						Text = "",
						LayoutOrder = 7,
						ThemeTag = { BackgroundColor3 = "Element", BackgroundTransparency = "ElementTransparency" },
					},
					{ k("UICorner", { CornerRadius = UDim.new(0, 4) }), q.Border, q.LabelHolder }
				)
				function q.SetTitle(r, s)
					q.TitleLabel.Text = s
				end
				function q.SetDesc(r, s)
					if s == nil then
						s = ""
					end
					if s == "" then
						q.DescLabel.Visible = false
					else
						q.DescLabel.Visible = true
					end
					q.DescLabel.Text = s
				end
				function q.Destroy(r)
					q.Frame:Destroy()
				end
				q:SetTitle(m)
				q:SetDesc(n)
				if p then
					local r, s, t =
						h.Themes,
						j.SpringMotor(
							j.GetThemeProperty("ElementTransparency"),
							q.Frame,
							"BackgroundTransparency",
							false,
							true
						)
					j.AddSignal(q.Frame.MouseEnter, function()
						t(j.GetThemeProperty("ElementTransparency") - j.GetThemeProperty("HoverChange"))
					end)
					j.AddSignal(q.Frame.MouseLeave, function()
						t(j.GetThemeProperty("ElementTransparency"))
					end)
					j.AddSignal(q.Frame.MouseButton1Down, function()
						t(j.GetThemeProperty("ElementTransparency") + j.GetThemeProperty("HoverChange"))
					end)
					j.AddSignal(q.Frame.MouseButton1Up, function()
						t(j.GetThemeProperty("ElementTransparency") - j.GetThemeProperty("HoverChange"))
					end)
				end
				return q
			end
		end,
		[12] = function()
			local c, d, e, f, g = b(12)
			local h = d.Parent.Parent
			local i, j, k = e(h.Packages.Flipper), e(h.Creator), e(h.Acrylic)
			local l, m, n, o = i.Spring.new, i.Instant.new, j.New, {}
			function o.Init(p, q)
				o.Holder = n(
					"Frame",
					{
						Position = UDim2.new(1, -30, 1, -30),
						Size = UDim2.new(0, 310, 1, -30),
						AnchorPoint = Vector2.new(1, 1),
						BackgroundTransparency = 1,
						Parent = q,
					},
					{
						n(
							"UIListLayout",
							{
								HorizontalAlignment = Enum.HorizontalAlignment.Center,
								SortOrder = Enum.SortOrder.LayoutOrder,
								VerticalAlignment = Enum.VerticalAlignment.Bottom,
								Padding = UDim.new(0, 20),
							}
						),
					}
				)
			end
			function o.New(p, q)
				q.Title = q.Title or "Title"
				q.Content = q.Content or "Content"
				q.SubContent = q.SubContent or ""
				q.Duration = q.Duration or nil
				q.Buttons = q.Buttons or {}
				local r = { Closed = false }
				r.AcrylicPaint = k.AcrylicPaint()
				r.Title = n(
					"TextLabel",
					{
						Position = UDim2.new(0, 14, 0, 17),
						Text = q.Title,
						RichText = true,
						TextColor3 = Color3.fromRGB(255, 255, 255),
						TextTransparency = 0,
						FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
						TextSize = 13,
						TextXAlignment = "Left",
						TextYAlignment = "Center",
						Size = UDim2.new(1, -12, 0, 12),
						TextWrapped = true,
						BackgroundTransparency = 1,
						ThemeTag = { TextColor3 = "Text" },
					}
				)
				r.ContentLabel = n(
					"TextLabel",
					{
						FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
						Text = q.Content,
						TextColor3 = Color3.fromRGB(240, 240, 240),
						TextSize = 14,
						TextXAlignment = Enum.TextXAlignment.Left,
						AutomaticSize = Enum.AutomaticSize.Y,
						Size = UDim2.new(1, 0, 0, 14),
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BackgroundTransparency = 1,
						TextWrapped = true,
						ThemeTag = { TextColor3 = "Text" },
					}
				)
				r.SubContentLabel = n(
					"TextLabel",
					{
						FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
						Text = q.SubContent,
						TextColor3 = Color3.fromRGB(240, 240, 240),
						TextSize = 14,
						TextXAlignment = Enum.TextXAlignment.Left,
						AutomaticSize = Enum.AutomaticSize.Y,
						Size = UDim2.new(1, 0, 0, 14),
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BackgroundTransparency = 1,
						TextWrapped = true,
						ThemeTag = { TextColor3 = "SubText" },
					}
				)
				r.LabelHolder = n(
					"Frame",
					{
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						BackgroundTransparency = 1,
						Position = UDim2.fromOffset(14, 40),
						Size = UDim2.new(1, -28, 0, 0),
					},
					{
						n(
							"UIListLayout",
							{
								SortOrder = Enum.SortOrder.LayoutOrder,
								VerticalAlignment = Enum.VerticalAlignment.Center,
								Padding = UDim.new(0, 3),
							}
						),
						r.ContentLabel,
						r.SubContentLabel,
					}
				)
				r.CloseButton = n(
					"TextButton",
					{
						Text = "",
						Position = UDim2.new(1, -14, 0, 13),
						Size = UDim2.fromOffset(20, 20),
						AnchorPoint = Vector2.new(1, 0),
						BackgroundTransparency = 1,
					},
					{
						n(
							"ImageLabel",
							{
								Image = e(d.Parent.Assets).Close,
								Size = UDim2.fromOffset(16, 16),
								Position = UDim2.fromScale(0.5, 0.5),
								AnchorPoint = Vector2.new(0.5, 0.5),
								BackgroundTransparency = 1,
								ThemeTag = { ImageColor3 = "Text" },
							}
						),
					}
				)
				r.Root = n(
					"Frame",
					{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Position = UDim2.fromScale(1, 0) },
					{ r.AcrylicPaint.Frame, r.Title, r.CloseButton, r.LabelHolder }
				)
				if q.Content == "" then
					r.ContentLabel.Visible = false
				end
				if q.SubContent == "" then
					r.SubContentLabel.Visible = false
				end
				r.Holder = n(
					"Frame",
					{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 200), Parent = o.Holder },
					{ r.Root }
				)
				local s = i.GroupMotor.new({ Scale = 1, Offset = 60 })
				s:onStep(function(t)
					r.Root.Position = UDim2.new(t.Scale, t.Offset, 0, 0)
				end)
				j.AddSignal(r.CloseButton.MouseButton1Click, function()
					r:Close()
				end)
				function r.Open(t)
					local u = r.LabelHolder.AbsoluteSize.Y
					r.Holder.Size = UDim2.new(1, 0, 0, 58 + u)
					s:setGoal({ Scale = l(0, { frequency = 5 }), Offset = l(0, { frequency = 5 }) })
				end
				function r.Close(t)
					if not r.Closed then
						r.Closed = true
						task.spawn(function()
							s:setGoal({ Scale = l(1, { frequency = 5 }), Offset = l(60, { frequency = 5 }) })
							task.wait(0.4)
							if e(h).UseAcrylic then
								r.AcrylicPaint.Model:Destroy()
							end
							r.Holder:Destroy()
						end)
					end
				end
				r:Open()
				if q.Duration then
					task.delay(q.Duration, function()
						r:Close()
					end)
				end
				return r
			end
			return o
		end,
		[13] = function()
			local c, d, e, f, g = b(13)
			local h = d.Parent.Parent
			local i = e(h.Creator)
			local j = i.New
			return function(k, l)
				local m = {}
				m.Layout = j("UIListLayout", { Padding = UDim.new(0, 5) })
				m.Container = j(
					"Frame",
					{ Size = UDim2.new(1, 0, 0, 26), Position = UDim2.fromOffset(0, 24), BackgroundTransparency = 1 },
					{ m.Layout }
				)
				m.Root = j(
					"Frame",
					{ BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 26), LayoutOrder = 7, Parent = l },
					{
						j(
							"TextLabel",
							{
								RichText = true,
								Text = k,
								TextTransparency = 0,
								FontFace = Font.new(
									"rbxassetid://12187365364",
									Enum.FontWeight.SemiBold,
									Enum.FontStyle.Normal
								),
								TextSize = 18,
								TextXAlignment = "Left",
								TextYAlignment = "Center",
								Size = UDim2.new(1, -16, 0, 18),
								Position = UDim2.fromOffset(0, 2),
								ThemeTag = { TextColor3 = "Text" },
							}
						),
						m.Container,
					}
				)
				i.AddSignal(m.Layout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
					m.Container.Size = UDim2.new(1, 0, 0, m.Layout.AbsoluteContentSize.Y)
					m.Root.Size = UDim2.new(1, 0, 0, m.Layout.AbsoluteContentSize.Y + 25)
				end)
				return m
			end
		end,
		[14] = function()
			local c, d, e, f, g = b(14)
			local h = d.Parent.Parent
			local i, j = e(h.Packages.Flipper), e(h.Creator)
			local k, l, m, n, o =
				j.New,
				i.Spring.new,
				i.Instant.new,
				h.Components,
				{ Window = nil, Tabs = {}, Containers = {}, SelectedTab = 0, TabCount = 0 }
			function o.Init(p, q)
				o.Window = q
				return o
			end
			function o.GetCurrentTabPos(p)
				local q, r = o.Window.TabHolder.AbsolutePosition.Y, o.Tabs[o.SelectedTab].Frame.AbsolutePosition.Y
				return r - q
			end
			function o.New(p, q, r, s)
				local t, u = e(h), o.Window
				local v = t.Elements
				o.TabCount = o.TabCount + 1
				local w, x = o.TabCount, { Selected = false, Name = q, Type = "Tab" }
				if t:GetIcon(r) then
					r = t:GetIcon(r)
				end
				if r == "" or nil then
					r = nil
				end
				x.Frame = k(
					"TextButton",
					{ Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, Parent = s, ThemeTag = {
						BackgroundColor3 = "Tab",
					} },
					{
						k("UICorner", { CornerRadius = UDim.new(0, 6) }),
						k(
							"TextLabel",
							{
								AnchorPoint = Vector2.new(0, 0.5),
								Position = r and UDim2.new(0, 30, 0.5, 0) or UDim2.new(0, 12, 0.5, 0),
								Text = q,
								RichText = true,
								TextColor3 = Color3.fromRGB(255, 255, 255),
								TextTransparency = 0,
								FontFace = Font.new(
									"rbxasset://fonts/families/GothamSSm.json",
									Enum.FontWeight.Regular,
									Enum.FontStyle.Normal
								),
								TextSize = 12,
								TextXAlignment = "Left",
								TextYAlignment = "Center",
								Size = UDim2.new(1, -12, 1, 0),
								BackgroundTransparency = 1,
								ThemeTag = { TextColor3 = "Text" },
							}
						),
						k(
							"ImageLabel",
							{
								AnchorPoint = Vector2.new(0, 0.5),
								Size = UDim2.fromOffset(16, 16),
								Position = UDim2.new(0, 8, 0.5, 0),
								BackgroundTransparency = 1,
								Image = r and r or nil,
								ThemeTag = { ImageColor3 = "Text" },
							}
						),
					}
				)
				local y = k("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder })
				x.ContainerFrame = k(
					"ScrollingFrame",
					{
						Size = UDim2.fromScale(1, 1),
						BackgroundTransparency = 1,
						Parent = u.ContainerHolder,
						Visible = false,
						BottomImage = "rbxassetid://6889812791",
						MidImage = "rbxassetid://6889812721",
						TopImage = "rbxassetid://6276641225",
						ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255),
						ScrollBarImageTransparency = 0.95,
						ScrollBarThickness = 3,
						BorderSizePixel = 0,
						CanvasSize = UDim2.fromScale(0, 0),
						ScrollingDirection = Enum.ScrollingDirection.Y,
					},
					{
						y,
						k(
							"UIPadding",
							{
								PaddingRight = UDim.new(0, 10),
								PaddingLeft = UDim.new(0, 1),
								PaddingTop = UDim.new(0, 1),
								PaddingBottom = UDim.new(0, 1),
							}
						),
					}
				)
				j.AddSignal(y:GetPropertyChangedSignal("AbsoluteContentSize"), function()
					x.ContainerFrame.CanvasSize = UDim2.new(0, 0, 0, y.AbsoluteContentSize.Y + 2)
				end)
				x.Motor, x.SetTransparency = j.SpringMotor(1, x.Frame, "BackgroundTransparency")
				j.AddSignal(x.Frame.MouseEnter, function()
					x.SetTransparency(x.Selected and 0.85 or 0.89)
				end)
				j.AddSignal(x.Frame.MouseLeave, function()
					x.SetTransparency(x.Selected and 0.89 or 1)
				end)
				j.AddSignal(x.Frame.MouseButton1Down, function()
					x.SetTransparency(0.92)
				end)
				j.AddSignal(x.Frame.MouseButton1Up, function()
					x.SetTransparency(x.Selected and 0.85 or 0.89)
				end)
				j.AddSignal(x.Frame.MouseButton1Click, function()
					o:SelectTab(w)
				end)
				o.Containers[w] = x.ContainerFrame
				o.Tabs[w] = x
				x.Container = x.ContainerFrame
				x.ScrollFrame = x.Container
				function x.AddSection(z, A)
					local B, C = { Type = "Section" }, e(n.Section)(A, x.Container)
					B.Container = C.Container
					B.ScrollFrame = x.Container
					setmetatable(B, v)
					return B
				end
				setmetatable(x, v)
				return x
			end
			function o.SelectTab(p, q)
				local r = o.Window
				o.SelectedTab = q
				for s, t in next, o.Tabs do
					t.SetTransparency(1)
					t.Selected = false
				end
				o.Tabs[q].SetTransparency(0.89)
				o.Tabs[q].Selected = true
				r.TabDisplay.Text = o.Tabs[q].Name
				r.SelectorPosMotor:setGoal(l(o:GetCurrentTabPos(), { frequency = 6 }))
				task.spawn(function()
					r.ContainerPosMotor:setGoal(l(110, { frequency = 10 }))
					r.ContainerBackMotor:setGoal(l(1, { frequency = 10 }))
					task.wait(0.15)
					for u, v in next, o.Containers do
						v.Visible = false
					end
					o.Containers[q].Visible = true
					r.ContainerPosMotor:setGoal(l(94, { frequency = 5 }))
					r.ContainerBackMotor:setGoal(l(0, { frequency = 8 }))
				end)
			end
			return o
		end,
		[15] = function()
			local c, d, e, f, g = b(15)
			local h, i = game:GetService("TextService"), d.Parent.Parent
			local j, k = e(i.Packages.Flipper), e(i.Creator)
			local l = k.New
			return function(m, n)
				n = n or false
				local o = {}
				o.Input = l(
					"TextBox",
					{
						FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
						TextColor3 = Color3.fromRGB(200, 200, 200),
						TextSize = 14,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextYAlignment = Enum.TextYAlignment.Center,
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						AutomaticSize = Enum.AutomaticSize.Y,
						BackgroundTransparency = 1,
						Size = UDim2.fromScale(1, 1),
						Position = UDim2.fromOffset(10, 0),
						ThemeTag = { TextColor3 = "Text", PlaceholderColor3 = "SubText" },
					}
				)
				o.Container = l(
					"Frame",
					{
						BackgroundTransparency = 1,
						ClipsDescendants = true,
						Position = UDim2.new(0, 6, 0, 0),
						Size = UDim2.new(1, -12, 1, 0),
					},
					{ o.Input }
				)
				o.Indicator = l(
					"Frame",
					{
						Size = UDim2.new(1, -4, 0, 1),
						Position = UDim2.new(0, 2, 1, 0),
						AnchorPoint = Vector2.new(0, 1),
						BackgroundTransparency = n and 0.5 or 0,
						ThemeTag = { BackgroundColor3 = n and "InputIndicator" or "DialogInputLine" },
					}
				)
				o.Frame = l(
					"Frame",
					{
						Size = UDim2.new(0, 0, 0, 30),
						BackgroundTransparency = n and 0.9 or 0,
						Parent = m,
						ThemeTag = { BackgroundColor3 = n and "Input" or "DialogInput" },
					},
					{
						l("UICorner", { CornerRadius = UDim.new(0, 4) }),
						l(
							"UIStroke",
							{
								ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
								Transparency = n and 0.5 or 0.65,
								ThemeTag = { Color = n and "InElementBorder" or "DialogButtonBorder" },
							}
						),
						o.Indicator,
						o.Container,
					}
				)
				local p = function()
					local p, q = 2, o.Container.AbsoluteSize.X
					if not o.Input:IsFocused() or o.Input.TextBounds.X <= q - 2 * p then
						o.Input.Position = UDim2.new(0, p, 0, 0)
					else
						local r = o.Input.CursorPosition
						if r ~= -1 then
							local s = string.sub(o.Input.Text, 1, r - 1)
							local t =
								h:GetTextSize(s, o.Input.TextSize, o.Input.Font, Vector2.new(math.huge, math.huge)).X
							local u = o.Input.Position.X.Offset + t
							if u < p then
								o.Input.Position = UDim2.fromOffset(p - t, 0)
							elseif u > q - p - 1 then
								o.Input.Position = UDim2.fromOffset(q - t - p - 1, 0)
							end
						end
					end
				end
				task.spawn(p)
				k.AddSignal(o.Input:GetPropertyChangedSignal("Text"), p)
				k.AddSignal(o.Input:GetPropertyChangedSignal("CursorPosition"), p)
				k.AddSignal(o.Input.Focused, function()
					p()
					o.Indicator.Size = UDim2.new(1, -2, 0, 2)
					o.Indicator.Position = UDim2.new(0, 1, 1, 0)
					o.Indicator.BackgroundTransparency = 0
					k.OverrideTag(o.Frame, { BackgroundColor3 = n and "InputFocused" or "DialogHolder" })
					k.OverrideTag(o.Indicator, { BackgroundColor3 = "Accent" })
				end)
				k.AddSignal(o.Input.FocusLost, function()
					p()
					o.Indicator.Size = UDim2.new(1, -4, 0, 1)
					o.Indicator.Position = UDim2.new(0, 2, 1, 0)
					o.Indicator.BackgroundTransparency = 0.5
					k.OverrideTag(o.Frame, { BackgroundColor3 = n and "Input" or "DialogInput" })
					k.OverrideTag(o.Indicator, { BackgroundColor3 = n and "InputIndicator" or "DialogInputLine" })
				end)
				return o
			end
		end,
		[16] = function()
			local c, d, e, f, g = b(16)
			local h, i = d.Parent.Parent, e(d.Parent.Assets)
			local j, k = e(h.Creator), e(h.Packages.Flipper)
			local l, m = j.New, j.AddSignal
			return function(n)
				local o, p, q =
					{}, e(h), function(o, p, q, r)
						local s = { Callback = r or function() end }
						s.Frame = l("TextButton", { Size = UDim2.new(0, 34, 1, -8), AnchorPoint = Vector2.new(1, 0), BackgroundTransparency = 1, Parent = q, Position = p, Text = "", ThemeTag = { BackgroundColor3 = "Text" } }, { l("UICorner", { CornerRadius = UDim.new(0, 7) }), l("ImageLabel", { Image = o, Size = UDim2.fromOffset(16, 16), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, Name = "Icon", ThemeTag = { ImageColor3 = "Text" } }) })
						local t, u = j.SpringMotor(1, s.Frame, "BackgroundTransparency")
						m(s.Frame.MouseEnter, function()
							u(0.94)
						end)
						m(s.Frame.MouseLeave, function()
							u(1, true)
						end)
						m(s.Frame.MouseButton1Down, function()
							u(0.96)
						end)
						m(s.Frame.MouseButton1Up, function()
							u(0.94)
						end)
						m(s.Frame.MouseButton1Click, s.Callback)
						s.SetCallback = function(v)
							s.Callback = v
						end
						return s
					end
				o.Frame = l(
					"Frame",
					{ Size = UDim2.new(1, 0, 0, 42), BackgroundTransparency = 1, Parent = n.Parent },
					{
						l(
							"Frame",
							{ Size = UDim2.new(1, -16, 1, 0), Position = UDim2.new(0, 16, 0, 0), BackgroundTransparency = 1 },
							{
								l(
									"UIListLayout",
									{
										Padding = UDim.new(0, 5),
										FillDirection = Enum.FillDirection.Horizontal,
										SortOrder = Enum.SortOrder.LayoutOrder,
									}
								),
								l(
									"TextLabel",
									{
										RichText = true,
										Text = n.Title,
										FontFace = Font.new(
											"rbxasset://fonts/families/GothamSSm.json",
											Enum.FontWeight.Regular,
											Enum.FontStyle.Normal
										),
										TextSize = 12,
										TextXAlignment = "Left",
										TextYAlignment = "Center",
										Size = UDim2.fromScale(0, 1),
										AutomaticSize = Enum.AutomaticSize.X,
										BackgroundTransparency = 1,
										ThemeTag = { TextColor3 = "Text" },
									}
								),
								l(
									"TextLabel",
									{
										RichText = true,
										Text = n.SubTitle,
										TextTransparency = 0.4,
										FontFace = Font.new(
											"rbxasset://fonts/families/GothamSSm.json",
											Enum.FontWeight.Regular,
											Enum.FontStyle.Normal
										),
										TextSize = 12,
										TextXAlignment = "Left",
										TextYAlignment = "Center",
										Size = UDim2.fromScale(0, 1),
										AutomaticSize = Enum.AutomaticSize.X,
										BackgroundTransparency = 1,
										ThemeTag = { TextColor3 = "Text" },
									}
								),
							}
						),
						l(
							"Frame",
							{
								BackgroundTransparency = 0.5,
								Size = UDim2.new(1, 0, 0, 1),
								Position = UDim2.new(0, 0, 1, 0),
								ThemeTag = { BackgroundColor3 = "TitleBarLine" },
							}
						),
					}
				)
				o.CloseButton = q(i.Close, UDim2.new(1, -4, 0, 4), o.Frame, function()
					p.Window:Dialog({
						Title = "Close",
						Content = "Are you sure you want to unload the interface?",
						Buttons = { {
							Title = "Yes",
							Callback = function()
								p:Destroy()
							end,
						}, {
							Title = "No",
						} },
					})
				end)
				o.MaxButton = q(i.Max, UDim2.new(1, -40, 0, 4), o.Frame, function()
					n.Window.Maximize(not n.Window.Maximized)
				end)
				o.MinButton = q(i.Min, UDim2.new(1, -80, 0, 4), o.Frame, function()
					p.Window:Minimize()
				end)
				return o
			end
		end,
		[17] = function()
			local c, d, e, f, g = b(17)
			local h, i, j, k =
				game:GetService("UserInputService"),
				game:GetService("Players").LocalPlayer:GetMouse(),
				game:GetService("Workspace").CurrentCamera,
				d.Parent.Parent
			local l, m, n, o, p = e(k.Packages.Flipper), e(k.Creator), e(k.Acrylic), e(d.Parent.Assets), d.Parent
			local q, r, s = l.Spring.new, l.Instant.new, m.New
			return function(t)
				local u, v, w, x, y, z =
					e(k),
					{
						Minimized = false,
						Maximized = false,
						Size = t.Size,
						CurrentPos = 0,
						Position = UDim2.fromOffset(
							j.ViewportSize.X / 2 - t.Size.X.Offset / 2,
							j.ViewportSize.Y / 2 - t.Size.Y.Offset / 2
						),
					},
					false
				local A, B = false
				local C = false
				v.AcrylicPaint = n.AcrylicPaint()
				local D, E =
					s(
						"Frame",
						{
							Size = UDim2.fromOffset(4, 0),
							BackgroundColor3 = Color3.fromRGB(76, 194, 255),
							Position = UDim2.fromOffset(0, 17),
							AnchorPoint = Vector2.new(0, 0.5),
							ThemeTag = { BackgroundColor3 = "Accent" },
						},
						{ s("UICorner", { CornerRadius = UDim.new(0, 2) }) }
					),
					s(
						"Frame",
						{ Size = UDim2.fromOffset(20, 20), BackgroundTransparency = 1, Position = UDim2.new(
							1,
							-20,
							1,
							-20
						) }
					)
				v.TabHolder = s(
					"ScrollingFrame",
					{
						Size = UDim2.fromScale(1, 1),
						BackgroundTransparency = 1,
						ScrollBarImageTransparency = 1,
						ScrollBarThickness = 0,
						BorderSizePixel = 0,
						CanvasSize = UDim2.fromScale(0, 0),
						ScrollingDirection = Enum.ScrollingDirection.Y,
					},
					{ s("UIListLayout", { Padding = UDim.new(0, 4) }) }
				)
				local F = s(
					"Frame",
					{
						Size = UDim2.new(0, t.TabWidth, 1, -66),
						Position = UDim2.new(0, 12, 0, 54),
						BackgroundTransparency = 1,
						ClipsDescendants = true,
					},
					{ v.TabHolder, D }
				)
				v.TabDisplay = s(
					"TextLabel",
					{
						RichText = true,
						Text = "Tab",
						TextTransparency = 0,
						FontFace = Font.new(
							"rbxassetid://12187365364",
							Enum.FontWeight.SemiBold,
							Enum.FontStyle.Normal
						),
						TextSize = 28,
						TextXAlignment = "Left",
						TextYAlignment = "Center",
						Size = UDim2.new(1, -16, 0, 28),
						Position = UDim2.fromOffset(t.TabWidth + 26, 56),
						BackgroundTransparency = 1,
						ThemeTag = { TextColor3 = "Text" },
					}
				)
				v.ContainerHolder = s(
					"CanvasGroup",
					{
						Size = UDim2.new(1, -t.TabWidth - 32, 1, -102),
						Position = UDim2.fromOffset(t.TabWidth + 26, 90),
						BackgroundTransparency = 1,
					}
				)
				v.Root = s(
					"Frame",
					{ BackgroundTransparency = 1, Size = v.Size, Position = v.Position, Parent = t.Parent },
					{ v.AcrylicPaint.Frame, v.TabDisplay, v.ContainerHolder, F, E }
				)
				v.TitleBar =
					e(d.Parent.TitleBar)({ Title = t.Title, SubTitle = t.SubTitle, Parent = v.Root, Window = v })
				if e(k).UseAcrylic then
					v.AcrylicPaint.AddParent(v.Root)
				end
				local G, H =
					l.GroupMotor.new({ X = v.Size.X.Offset, Y = v.Size.Y.Offset }),
					l.GroupMotor.new({ X = v.Position.X.Offset, Y = v.Position.Y.Offset })
				v.SelectorPosMotor = l.SingleMotor.new(17)
				v.SelectorSizeMotor = l.SingleMotor.new(0)
				v.ContainerBackMotor = l.SingleMotor.new(0)
				v.ContainerPosMotor = l.SingleMotor.new(94)
				G:onStep(function(I)
					v.Root.Size = UDim2.new(0, I.X, 0, I.Y)
				end)
				H:onStep(function(I)
					v.Root.Position = UDim2.new(0, I.X, 0, I.Y)
				end)
				local I, J = 0, 0
				v.SelectorPosMotor:onStep(function(K)
					D.Position = UDim2.new(0, 0, 0, K + 17)
					local L = tick()
					local M = L - J
					if I ~= nil then
						v.SelectorSizeMotor:setGoal(q((math.abs(K - I) / (M * 60)) + 16))
						I = K
					end
					J = L
				end)
				v.SelectorSizeMotor:onStep(function(K)
					D.Size = UDim2.new(0, 4, 0, K)
				end)
				v.ContainerBackMotor:onStep(function(K)
					v.ContainerHolder.GroupTransparency = K
				end)
				v.ContainerPosMotor:onStep(function(K)
					v.ContainerHolder.Position = UDim2.fromOffset(t.TabWidth + 26, K)
				end)
				local K, L
				v.Maximize = function(M, N, O)
					v.Maximized = M
					v.TitleBar.MaxButton.Frame.Icon.Image = M and o.Restore or o.Max
					if M then
						K = v.Size.X.Offset
						L = v.Size.Y.Offset
					end
					local P, Q = M and j.ViewportSize.X or K, M and j.ViewportSize.Y or L
					G:setGoal({
						X = l[O and "Instant" or "Spring"].new(P, { frequency = 6 }),
						Y = l[O and "Instant" or "Spring"].new(Q, { frequency = 6 }),
					})
					v.Size = UDim2.fromOffset(P, Q)
					if not N then
						H:setGoal({
							X = q(M and 0 or v.Position.X.Offset, { frequency = 6 }),
							Y = q(M and 0 or v.Position.Y.Offset, { frequency = 6 }),
						})
					end
				end
				m.AddSignal(v.TitleBar.Frame.InputBegan, function(M)
					if
						M.UserInputType == Enum.UserInputType.MouseButton1
						or M.UserInputType == Enum.UserInputType.Touch
					then
						w = true
						y = M.Position
						z = v.Root.Position
						if v.Maximized then
							z = UDim2.fromOffset(
								i.X - (i.X * ((K - 100) / v.Root.AbsoluteSize.X)),
								i.Y - (i.Y * (L / v.Root.AbsoluteSize.Y))
							)
						end
						M.Changed:Connect(function()
							if M.UserInputState == Enum.UserInputState.End then
								w = false
							end
						end)
					end
				end)
				m.AddSignal(v.TitleBar.Frame.InputChanged, function(M)
					if
						M.UserInputType == Enum.UserInputType.MouseMovement
						or M.UserInputType == Enum.UserInputType.Touch
					then
						x = M
					end
				end)
				m.AddSignal(E.InputBegan, function(M)
					if
						M.UserInputType == Enum.UserInputType.MouseButton1
						or M.UserInputType == Enum.UserInputType.Touch
					then
						A = true
						B = M.Position
					end
				end)
				m.AddSignal(h.InputChanged, function(M)
					if M == x and w then
						local N = M.Position - y
						v.Position = UDim2.fromOffset(z.X.Offset + N.X, z.Y.Offset + N.Y)
						H:setGoal({ X = r(v.Position.X.Offset), Y = r(v.Position.Y.Offset) })
						if v.Maximized then
							v.Maximize(false, true, true)
						end
					end
					if
						(
							M.UserInputType == Enum.UserInputType.MouseMovement
							or M.UserInputType == Enum.UserInputType.Touch
						) and A
					then
						local N, O = M.Position - B, v.Size
						local P = Vector3.new(O.X.Offset, O.Y.Offset, 0) + Vector3.new(1, 1, 0) * N
						local Q = Vector2.new(math.clamp(P.X, 470, 2048), math.clamp(P.Y, 380, 2048))
						G:setGoal({ X = l.Instant.new(Q.X), Y = l.Instant.new(Q.Y) })
					end
				end)
				m.AddSignal(h.InputEnded, function(M)
					if A == true or M.UserInputType == Enum.UserInputType.Touch then
						A = false
						v.Size = UDim2.fromOffset(G:getValue().X, G:getValue().Y)
					end
				end)
				m.AddSignal(v.TabHolder.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
					v.TabHolder.CanvasSize = UDim2.new(0, 0, 0, v.TabHolder.UIListLayout.AbsoluteContentSize.Y)
				end)
				m.AddSignal(h.InputBegan, function(M)
					if
						type(u.MinimizeKeybind) == "table"
						and u.MinimizeKeybind.Type == "Keybind"
						and not h:GetFocusedTextBox()
					then
						if M.KeyCode.Name == u.MinimizeKeybind.Value then
							v:Minimize()
						end
					elseif M.KeyCode == u.MinimizeKey and not h:GetFocusedTextBox() then
						v:Minimize()
					end
				end)
				function v.Minimize(M)
					v.Minimized = not v.Minimized
					v.Root.Visible = not v.Minimized
					if not C then
						C = true
						local N = u.MinimizeKeybind and u.MinimizeKeybind.Value or u.MinimizeKey.Name
						u:Notify({ Title = "Interface", Content = "Press " .. N .. " to toggle the inteface.", Duration = 6 })
					end
				end
				function v.Destroy(M)
					if e(k).UseAcrylic then
						v.AcrylicPaint.Model:Destroy()
					end
					v.Root:Destroy()
				end
				local M = e(p.Dialog):Init(v)
				function v.Dialog(N, O)
					local P = M:Create()
					P.Title.Text = O.Title
					local Q = s(
						"TextLabel",
						{
							FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
							Text = O.Content,
							TextColor3 = Color3.fromRGB(240, 240, 240),
							TextSize = 14,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextYAlignment = Enum.TextYAlignment.Top,
							Size = UDim2.new(1, -40, 1, 0),
							Position = UDim2.fromOffset(20, 60),
							BackgroundTransparency = 1,
							Parent = P.Root,
							ClipsDescendants = false,
							ThemeTag = { TextColor3 = "Text" },
						}
					)
					s(
						"UISizeConstraint",
						{ MinSize = Vector2.new(300, 165), MaxSize = Vector2.new(620, math.huge), Parent = P.Root }
					)
					P.Root.Size = UDim2.fromOffset(Q.TextBounds.X + 40, 165)
					if Q.TextBounds.X + 40 > v.Size.X.Offset - 120 then
						P.Root.Size = UDim2.fromOffset(v.Size.X.Offset - 120, 165)
						Q.TextWrapped = true
						P.Root.Size = UDim2.fromOffset(v.Size.X.Offset - 120, Q.TextBounds.Y + 150)
					end
					for R, S in next, O.Buttons do
						P:Button(S.Title, S.Callback)
					end
					P:Open()
				end
				local N = e(p.Tab):Init(v)
				function v.AddTab(O, P)
					return N:New(P.Title, P.Icon, v.TabHolder)
				end
				function v.SelectTab(O, P)
					N:SelectTab(1)
				end
				m.AddSignal(v.TabHolder:GetPropertyChangedSignal("CanvasPosition"), function()
					I = N:GetCurrentTabPos() + 16
					J = 0
					v.SelectorPosMotor:setGoal(r(N:GetCurrentTabPos()))
				end)
				return v
			end
		end,
		[18] = function()
			local c, d, e, f, g = b(18)
			local h = d.Parent
			local i, j, k =
				e(h.Themes),
				e(h.Packages.Flipper),
				{
					Registry = {},
					Signals = {},
					TransparencyMotors = {},
					DefaultProperties = {
						ScreenGui = { ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling },
						Frame = { BackgroundColor3 = Color3.new(1, 1, 1), BorderColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0 },
						ScrollingFrame = {
							BackgroundColor3 = Color3.new(1, 1, 1),
							BorderColor3 = Color3.new(0, 0, 0),
							ScrollBarImageColor3 = Color3.new(0, 0, 0),
						},
						TextLabel = {
							BackgroundColor3 = Color3.new(1, 1, 1),
							BorderColor3 = Color3.new(0, 0, 0),
							Font = Enum.Font.SourceSans,
							Text = "",
							TextColor3 = Color3.new(0, 0, 0),
							BackgroundTransparency = 1,
							TextSize = 14,
						},
						TextButton = {
							BackgroundColor3 = Color3.new(1, 1, 1),
							BorderColor3 = Color3.new(0, 0, 0),
							AutoButtonColor = false,
							Font = Enum.Font.SourceSans,
							Text = "",
							TextColor3 = Color3.new(0, 0, 0),
							TextSize = 14,
						},
						TextBox = {
							BackgroundColor3 = Color3.new(1, 1, 1),
							BorderColor3 = Color3.new(0, 0, 0),
							ClearTextOnFocus = false,
							Font = Enum.Font.SourceSans,
							Text = "",
							TextColor3 = Color3.new(0, 0, 0),
							TextSize = 14,
						},
						ImageLabel = {
							BackgroundTransparency = 1,
							BackgroundColor3 = Color3.new(1, 1, 1),
							BorderColor3 = Color3.new(0, 0, 0),
							BorderSizePixel = 0,
						},
						ImageButton = {
							BackgroundColor3 = Color3.new(1, 1, 1),
							BorderColor3 = Color3.new(0, 0, 0),
							AutoButtonColor = false,
						},
						CanvasGroup = {
							BackgroundColor3 = Color3.new(1, 1, 1),
							BorderColor3 = Color3.new(0, 0, 0),
							BorderSizePixel = 0,
						},
					},
				}
			local l = function(l, m)
				if m.ThemeTag then
					k.AddThemeObject(l, m.ThemeTag)
				end
			end
			function k.AddSignal(m, n)
				table.insert(k.Signals, m:Connect(n))
			end
			function k.Disconnect()
				for m = #k.Signals, 1, -1 do
					local n = table.remove(k.Signals, m)
					n:Disconnect()
				end
			end
			function k.GetThemeProperty(m)
				if i[e(h).Theme][m] then
					return i[e(h).Theme][m]
				end
				return i.Dark[m]
			end
			function k.UpdateTheme()
				for m, n in next, k.Registry do
					for o, p in next, n.Properties do
						m[o] = k.GetThemeProperty(p)
					end
				end
				for o, p in next, k.TransparencyMotors do
					p:setGoal(j.Instant.new(k.GetThemeProperty("ElementTransparency")))
				end
			end
			function k.AddThemeObject(m, n)
				local o = #k.Registry + 1
				local p = { Object = m, Properties = n, Idx = o }
				k.Registry[m] = p
				k.UpdateTheme()
				return m
			end
			function k.OverrideTag(m, n)
				k.Registry[m].Properties = n
				k.UpdateTheme()
			end
			function k.New(m, n, o)
				local p = Instance.new(m)
				for q, r in next, k.DefaultProperties[m] or {} do
					p[q] = r
				end
				for s, t in next, n or {} do
					if s ~= "ThemeTag" then
						p[s] = t
					end
				end
				for u, v in next, o or {} do
					v.Parent = p
				end
				l(p, n)
				return p
			end
			function k.SpringMotor(m, n, o, p, s)
				p = p or false
				s = s or false
				local t = j.SingleMotor.new(m)
				t:onStep(function(u)
					n[o] = u
				end)
				if s then
					table.insert(k.TransparencyMotors, t)
				end
				local u = function(u, v)
					v = v or false
					if not p then
						if not v then
							if o == "BackgroundTransparency" and e(h).DialogOpen then
								return
							end
						end
					end
					t:setGoal(j.Spring.new(u, { frequency = 8 }))
				end
				return t, u
			end
			return k
		end,
		[19] = function()
			local c, d, e, f, g = b(19)
			local h = {}
			for i, j in next, d:GetChildren() do
				table.insert(h, e(j))
			end
			return h
		end,
		[20] = function()
			local c, d, e, f, g = b(20)
			local h = d.Parent.Parent
			local i = e(h.Creator)
			local j, k, l = i.New, h.Components, {}
			l.__index = l
			l.__type = "Button"
			function l.New(m, n)
				assert(n.Title, "Button - Missing Title")
				n.Callback = n.Callback or function() end
				local o = e(k.Element)(n.Title, n.Description, m.Container, true)
				local p = j(
					"ImageLabel",
					{
						Image = "rbxassetid://10709791437",
						Size = UDim2.fromOffset(16, 16),
						AnchorPoint = Vector2.new(1, 0.5),
						Position = UDim2.new(1, -10, 0.5, 0),
						BackgroundTransparency = 1,
						Parent = o.Frame,
						ThemeTag = { ImageColor3 = "Text" },
					}
				)
				i.AddSignal(o.Frame.MouseButton1Click, function()
					m.Library:SafeCallback(n.Callback)
				end)
				return o
			end
			return l
		end,
		[21] = function()
			local c, d, e, f, g = b(21)
			local h, i, j, k =
				game:GetService("UserInputService"),
				game:GetService("TouchInputService"),
				game:GetService("RunService"),
				game:GetService("Players")
			local l, m = j.RenderStepped, k.LocalPlayer
			local n, o = m:GetMouse(), d.Parent.Parent
			local p = e(o.Creator)
			local s, t, u = p.New, o.Components, {}
			u.__index = u
			u.__type = "Colorpicker"
			function u.New(v, w, x)
				local y = v.Library
				assert(x.Title, "Colorpicker - Missing Title")
				assert(x.Default, "AddColorPicker: Missing default value.")
				local z = {
					Value = x.Default,
					Transparency = x.Transparency or 0,
					Type = "Colorpicker",
					Title = type(x.Title) == "string" and x.Title or "Colorpicker",
					Callback = x.Callback or function(z) end,
				}
				function z.SetHSVFromRGB(A, B)
					local C, D, E = Color3.toHSV(B)
					z.Hue = C
					z.Sat = D
					z.Vib = E
				end
				z:SetHSVFromRGB(z.Value)
				local A = e(t.Element)(x.Title, x.Description, v.Container, true)
				z.SetTitle = A.SetTitle
				z.SetDesc = A.SetDesc
				local B = s(
					"Frame",
					{ Size = UDim2.fromScale(1, 1), BackgroundColor3 = z.Value, Parent = A.Frame },
					{ s("UICorner", { CornerRadius = UDim.new(0, 4) }) }
				)
				local aa, ab =
					s(
						"ImageLabel",
						{
							Size = UDim2.fromOffset(26, 26),
							Position = UDim2.new(1, -10, 0.5, 0),
							AnchorPoint = Vector2.new(1, 0.5),
							Parent = A.Frame,
							Image = "http://www.roblox.com/asset/?id=14204231522",
							ImageTransparency = 0.45,
							ScaleType = Enum.ScaleType.Tile,
							TileSize = UDim2.fromOffset(40, 40),
						},
						{ s("UICorner", { CornerRadius = UDim.new(0, 4) }), B }
					),
					function()
						local C = e(t.Dialog):Create()
						C.Title.Text = z.Title
						C.Root.Size = UDim2.fromOffset(430, 330)
						local D, E, F, G, H, I =
							z.Hue, z.Sat, z.Vib, z.Transparency, function()
								local D = e(t.Textbox)()
								D.Frame.Parent = C.Root
								D.Frame.Size = UDim2.new(0, 90, 0, 32)
								return D
							end, function(D, E)
								return s("TextLabel", { FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal), Text = D, TextColor3 = Color3.fromRGB(240, 240, 240), TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.new(1, 0, 0, 32), Position = E, BackgroundTransparency = 1, Parent = C.Root, ThemeTag = { TextColor3 = "Text" } })
							end
						local J, K =
							function()
								local J = Color3.fromHSV(D, E, F)
								return { R = math.floor(J.r * 255), G = math.floor(J.g * 255), B = math.floor(J.b * 255) }
							end, s("ImageLabel", { Size = UDim2.new(0, 18, 0, 18), ScaleType = Enum.ScaleType.Fit, AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, Image = "http://www.roblox.com/asset/?id=4805639000" })
						local L, M =
							s(
								"ImageLabel",
								{
									Size = UDim2.fromOffset(180, 160),
									Position = UDim2.fromOffset(20, 55),
									Image = "rbxassetid://4155801252",
									BackgroundColor3 = z.Value,
									BackgroundTransparency = 0,
									Parent = C.Root,
								},
								{ s("UICorner", { CornerRadius = UDim.new(0, 4) }), K }
							),
							s(
								"Frame",
								{
									BackgroundColor3 = z.Value,
									Size = UDim2.fromScale(1, 1),
									BackgroundTransparency = z.Transparency,
								},
								{ s("UICorner", { CornerRadius = UDim.new(0, 4) }) }
							)
						local N, O =
							s(
								"ImageLabel",
								{
									Image = "http://www.roblox.com/asset/?id=14204231522",
									ImageTransparency = 0.45,
									ScaleType = Enum.ScaleType.Tile,
									TileSize = UDim2.fromOffset(40, 40),
									BackgroundTransparency = 1,
									Position = UDim2.fromOffset(112, 220),
									Size = UDim2.fromOffset(88, 24),
									Parent = C.Root,
								},
								{
									s("UICorner", { CornerRadius = UDim.new(0, 4) }),
									s("UIStroke", { Thickness = 2, Transparency = 0.75 }),
									M,
								}
							),
							s(
								"Frame",
								{ BackgroundColor3 = z.Value, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0 },
								{ s("UICorner", { CornerRadius = UDim.new(0, 4) }) }
							)
						local P, Q =
							s(
								"ImageLabel",
								{
									Image = "http://www.roblox.com/asset/?id=14204231522",
									ImageTransparency = 0.45,
									ScaleType = Enum.ScaleType.Tile,
									TileSize = UDim2.fromOffset(40, 40),
									BackgroundTransparency = 1,
									Position = UDim2.fromOffset(20, 220),
									Size = UDim2.fromOffset(88, 24),
									Parent = C.Root,
								},
								{
									s("UICorner", { CornerRadius = UDim.new(0, 4) }),
									s("UIStroke", { Thickness = 2, Transparency = 0.75 }),
									O,
								}
							),
							{}
						for R = 0, 1, 0.1 do
							table.insert(Q, ColorSequenceKeypoint.new(R, Color3.fromHSV(R, 1, 1)))
						end
						local R, S =
							s("UIGradient", { Color = ColorSequence.new(Q), Rotation = 90 }),
							s(
								"Frame",
								{ Size = UDim2.new(1, 0, 1, -10), Position = UDim2.fromOffset(0, 5), BackgroundTransparency = 1 }
							)
						local T, U, V =
							s(
								"ImageLabel",
								{
									Size = UDim2.fromOffset(14, 14),
									Image = "http://www.roblox.com/asset/?id=12266946128",
									Parent = S,
									ThemeTag = { ImageColor3 = "DialogInput" },
								}
							),
							s(
								"Frame",
								{ Size = UDim2.fromOffset(12, 190), Position = UDim2.fromOffset(210, 55), Parent = C.Root },
								{ s("UICorner", { CornerRadius = UDim.new(1, 0) }), R, S }
							),
							H()
						V.Frame.Position = UDim2.fromOffset(x.Transparency and 260 or 240, 55)
						I("Hex", UDim2.fromOffset(x.Transparency and 360 or 340, 55))
						local W = H()
						W.Frame.Position = UDim2.fromOffset(x.Transparency and 260 or 240, 95)
						I("Red", UDim2.fromOffset(x.Transparency and 360 or 340, 95))
						local X = H()
						X.Frame.Position = UDim2.fromOffset(x.Transparency and 260 or 240, 135)
						I("Green", UDim2.fromOffset(x.Transparency and 360 or 340, 135))
						local Y = H()
						Y.Frame.Position = UDim2.fromOffset(x.Transparency and 260 or 240, 175)
						I("Blue", UDim2.fromOffset(x.Transparency and 360 or 340, 175))
						local Z
						if x.Transparency then
							Z = H()
							Z.Frame.Position = UDim2.fromOffset(260, 215)
							I("Alpha", UDim2.fromOffset(360, 215))
						end
						local _, aa, ab
						if x.Transparency then
							local ac = s(
								"Frame",
								{ Size = UDim2.new(1, 0, 1, -10), Position = UDim2.fromOffset(0, 5), BackgroundTransparency = 1 }
							)
							aa = s(
								"ImageLabel",
								{
									Size = UDim2.fromOffset(14, 14),
									Image = "http://www.roblox.com/asset/?id=12266946128",
									Parent = ac,
									ThemeTag = { ImageColor3 = "DialogInput" },
								}
							)
							ab = s(
								"Frame",
								{ Size = UDim2.fromScale(1, 1) },
								{
									s(
										"UIGradient",
										{
											Transparency = NumberSequence.new({
												NumberSequenceKeypoint.new(0, 0),
												NumberSequenceKeypoint.new(1, 1),
											}),
											Rotation = 270,
										}
									),
									s("UICorner", { CornerRadius = UDim.new(1, 0) }),
								}
							)
							_ = s(
								"Frame",
								{
									Size = UDim2.fromOffset(12, 190),
									Position = UDim2.fromOffset(230, 55),
									Parent = C.Root,
									BackgroundTransparency = 1,
								},
								{
									s("UICorner", { CornerRadius = UDim.new(1, 0) }),
									s(
										"ImageLabel",
										{
											Image = "http://www.roblox.com/asset/?id=14204231522",
											ImageTransparency = 0.45,
											ScaleType = Enum.ScaleType.Tile,
											TileSize = UDim2.fromOffset(40, 40),
											BackgroundTransparency = 1,
											Size = UDim2.fromScale(1, 1),
											Parent = C.Root,
										},
										{ s("UICorner", { CornerRadius = UDim.new(1, 0) }) }
									),
									ab,
									ac,
								}
							)
						end
						local ac = function()
							L.BackgroundColor3 = Color3.fromHSV(D, 1, 1)
							T.Position = UDim2.new(0, -1, D, -6)
							K.Position = UDim2.new(E, 0, 1 - F, 0)
							O.BackgroundColor3 = Color3.fromHSV(D, E, F)
							V.Input.Text = "#" .. Color3.fromHSV(D, E, F):ToHex()
							W.Input.Text = J().R
							X.Input.Text = J().G
							Y.Input.Text = J().B
							if x.Transparency then
								ab.BackgroundColor3 = Color3.fromHSV(D, E, F)
								O.BackgroundTransparency = G
								aa.Position = UDim2.new(0, -1, 1 - G, -6)
								Z.Input.Text = e(o):Round((1 - G) * 100, 0) .. "%"
							end
						end
						p.AddSignal(V.Input.FocusLost, function(ad)
							if ad then
								local ae, af = pcall(Color3.fromHex, V.Input.Text)
								if ae and typeof(af) == "Color3" then
									D, E, F = Color3.toHSV(af)
								end
							end
							ac()
						end)
						p.AddSignal(W.Input.FocusLost, function(ad)
							if ad then
								local ae = J()
								local af, ag = pcall(Color3.fromRGB, W.Input.Text, ae.G, ae.B)
								if af and typeof(ag) == "Color3" then
									if tonumber(W.Input.Text) <= 255 then
										D, E, F = Color3.toHSV(ag)
									end
								end
							end
							ac()
						end)
						p.AddSignal(X.Input.FocusLost, function(ad)
							if ad then
								local ae = J()
								local af, ag = pcall(Color3.fromRGB, ae.R, X.Input.Text, ae.B)
								if af and typeof(ag) == "Color3" then
									if tonumber(X.Input.Text) <= 255 then
										D, E, F = Color3.toHSV(ag)
									end
								end
							end
							ac()
						end)
						p.AddSignal(Y.Input.FocusLost, function(ad)
							if ad then
								local ae = J()
								local af, ag = pcall(Color3.fromRGB, ae.R, ae.G, Y.Input.Text)
								if af and typeof(ag) == "Color3" then
									if tonumber(Y.Input.Text) <= 255 then
										D, E, F = Color3.toHSV(ag)
									end
								end
							end
							ac()
						end)
						if x.Transparency then
							p.AddSignal(Z.Input.FocusLost, function(ad)
								if ad then
									pcall(function()
										local ae = tonumber(Z.Input.Text)
										if ae >= 0 and ae <= 100 then
											G = 1 - ae * 0.01
										end
									end)
								end
								ac()
							end)
						end
						p.AddSignal(L.InputBegan, function(ad)
							if
								ad.UserInputType == Enum.UserInputType.MouseButton1
								or ad.UserInputType == Enum.UserInputType.Touch
							then
								while h:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
									local ae = L.AbsolutePosition.X
									local af = ae + L.AbsoluteSize.X
									local ag, ah = math.clamp(n.X, ae, af), L.AbsolutePosition.Y
									local ai = ah + L.AbsoluteSize.Y
									local aj = math.clamp(n.Y, ah, ai)
									E = (ag - ae) / (af - ae)
									F = 1 - ((aj - ah) / (ai - ah))
									ac()
									l:Wait()
								end
							end
						end)
						p.AddSignal(U.InputBegan, function(ad)
							if
								ad.UserInputType == Enum.UserInputType.MouseButton1
								or ad.UserInputType == Enum.UserInputType.Touch
							then
								while h:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
									local ae = U.AbsolutePosition.Y
									local af = ae + U.AbsoluteSize.Y
									local ag = math.clamp(n.Y, ae, af)
									D = ((ag - ae) / (af - ae))
									ac()
									l:Wait()
								end
							end
						end)
						if x.Transparency then
							p.AddSignal(_.InputBegan, function(ad)
								if ad.UserInputType == Enum.UserInputType.MouseButton1 then
									while h:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
										local ae = _.AbsolutePosition.Y
										local af = ae + _.AbsoluteSize.Y
										local ag = math.clamp(n.Y, ae, af)
										G = 1 - ((ag - ae) / (af - ae))
										ac()
										l:Wait()
									end
								end
							end)
						end
						ac()
						C:Button("Done", function()
							z:SetValue({ D, E, F }, G)
						end)
						C:Button("Cancel")
						C:Open()
					end
				function z.Display(ac)
					z.Value = Color3.fromHSV(z.Hue, z.Sat, z.Vib)
					B.BackgroundColor3 = z.Value
					B.BackgroundTransparency = z.Transparency
					u.Library:SafeCallback(z.Callback, z.Value)
					u.Library:SafeCallback(z.Changed, z.Value)
				end
				function z.SetValue(ac, ad, ae)
					local af = Color3.fromHSV(ad[1], ad[2], ad[3])
					z.Transparency = ae or 0
					z:SetHSVFromRGB(af)
					z:Display()
				end
				function z.SetValueRGB(ac, ad, ae)
					z.Transparency = ae or 0
					z:SetHSVFromRGB(ad)
					z:Display()
				end
				function z.OnChanged(ac, ad)
					z.Changed = ad
					ad(z.Value)
				end
				function z.Destroy(ac)
					A:Destroy()
					y.Options[w] = nil
				end
				p.AddSignal(A.Frame.MouseButton1Click, function()
					ab()
				end)
				z:Display()
				y.Options[w] = z
				return z
			end
			return u
		end,
		[22] = function()
			local aa, ab, ac, ad, ae = b(22)
			local af, ag, ah, ai, aj =
				game:GetService("TweenService"),
				game:GetService("UserInputService"),
				game:GetService("Players").LocalPlayer:GetMouse(),
				game:GetService("Workspace").CurrentCamera,
				ab.Parent.Parent
			local c, d = ac(aj.Creator), ac(aj.Packages.Flipper)
			local e, f, g = c.New, aj.Components, {}
			g.__index = g
			g.__type = "Dropdown"
			function g.New(h, i, j)
				local k, l, m =
					h.Library,
					{
						Values = j.Values,
						Value = j.Default,
						Multi = j.Multi,
						Buttons = {},
						Opened = false,
						Type = "Dropdown",
						Callback = j.Callback or function() end,
					},
					ac(f.Element)(j.Title, j.Description, h.Container, false)
				m.DescLabel.Size = UDim2.new(1, -170, 0, 14)
				l.SetTitle = m.SetTitle
				l.SetDesc = m.SetDesc
				local n, o =
					e(
						"TextLabel",
						{
							FontFace = Font.new(
								"rbxasset://fonts/families/GothamSSm.json",
								Enum.FontWeight.Regular,
								Enum.FontStyle.Normal
							),
							Text = "Value",
							TextColor3 = Color3.fromRGB(240, 240, 240),
							TextSize = 13,
							TextXAlignment = Enum.TextXAlignment.Left,
							Size = UDim2.new(1, -30, 0, 14),
							Position = UDim2.new(0, 8, 0.5, 0),
							AnchorPoint = Vector2.new(0, 0.5),
							BackgroundColor3 = Color3.fromRGB(255, 255, 255),
							BackgroundTransparency = 1,
							TextTruncate = Enum.TextTruncate.AtEnd,
							ThemeTag = { TextColor3 = "Text" },
						}
					),
					e(
						"ImageLabel",
						{
							Image = "rbxassetid://10709790948",
							Size = UDim2.fromOffset(16, 16),
							AnchorPoint = Vector2.new(1, 0.5),
							Position = UDim2.new(1, -8, 0.5, 0),
							BackgroundTransparency = 1,
							ThemeTag = { ImageColor3 = "SubText" },
						}
					)
				local p, s =
					e(
						"TextButton",
						{
							Size = UDim2.fromOffset(160, 30),
							Position = UDim2.new(1, -10, 0.5, 0),
							AnchorPoint = Vector2.new(1, 0.5),
							BackgroundTransparency = 0.9,
							Parent = m.Frame,
							ThemeTag = { BackgroundColor3 = "DropdownFrame" },
						},
						{
							e("UICorner", { CornerRadius = UDim.new(0, 5) }),
							e(
								"UIStroke",
								{
									Transparency = 0.5,
									ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
									ThemeTag = { Color = "InElementBorder" },
								}
							),
							o,
							n,
						}
					),
					e("UIListLayout", { Padding = UDim.new(0, 3) })
				local t = e(
					"ScrollingFrame",
					{
						Size = UDim2.new(1, -5, 1, -10),
						Position = UDim2.fromOffset(5, 5),
						BackgroundTransparency = 1,
						BottomImage = "rbxassetid://6889812791",
						MidImage = "rbxassetid://6889812721",
						TopImage = "rbxassetid://6276641225",
						ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255),
						ScrollBarImageTransparency = 0.95,
						ScrollBarThickness = 4,
						BorderSizePixel = 0,
						CanvasSize = UDim2.fromScale(0, 0),
					},
					{ s }
				)
				local u = e(
					"Frame",
					{ Size = UDim2.fromScale(1, 0.6), ThemeTag = { BackgroundColor3 = "DropdownHolder" } },
					{
						t,
						e("UICorner", { CornerRadius = UDim.new(0, 7) }),
						e(
							"UIStroke",
							{ ApplyStrokeMode = Enum.ApplyStrokeMode.Border, ThemeTag = { Color = "DropdownBorder" } }
						),
						e(
							"ImageLabel",
							{
								BackgroundTransparency = 1,
								Image = "http://www.roblox.com/asset/?id=5554236805",
								ScaleType = Enum.ScaleType.Slice,
								SliceCenter = Rect.new(23, 23, 277, 277),
								Size = UDim2.fromScale(1, 1) + UDim2.fromOffset(30, 30),
								Position = UDim2.fromOffset(-15, -15),
								ImageColor3 = Color3.fromRGB(0, 0, 0),
								ImageTransparency = 0.1,
							}
						),
					}
				)
				local v = e(
					"Frame",
					{ BackgroundTransparency = 1, Size = UDim2.fromOffset(170, 300), Parent = h.Library.GUI, Visible = false },
					{ u, e("UISizeConstraint", { MinSize = Vector2.new(170, 0) }) }
				)
				table.insert(k.OpenFrames, v)
				local w, x =
					function()
						local w = 0
						if ai.ViewportSize.Y - p.AbsolutePosition.Y < v.AbsoluteSize.Y - 5 then
							w = v.AbsoluteSize.Y - 5 - (ai.ViewportSize.Y - p.AbsolutePosition.Y) + 40
						end
						v.Position = UDim2.fromOffset(p.AbsolutePosition.X - 1, p.AbsolutePosition.Y - 5 - w)
					end, 0
				local y, z =
					function()
						if #l.Values > 10 then
							v.Size = UDim2.fromOffset(x, 392)
						else
							v.Size = UDim2.fromOffset(x, s.AbsoluteContentSize.Y + 10)
						end
					end, function()
						t.CanvasSize = UDim2.fromOffset(0, s.AbsoluteContentSize.Y)
					end
				w()
				y()
				c.AddSignal(p:GetPropertyChangedSignal("AbsolutePosition"), w)
				c.AddSignal(p.MouseButton1Click, function()
					l:Open()
				end)
				c.AddSignal(ag.InputBegan, function(A)
					if
						A.UserInputType == Enum.UserInputType.MouseButton1
						or A.UserInputType == Enum.UserInputType.Touch
					then
						local B, C = u.AbsolutePosition, u.AbsoluteSize
						if ah.X < B.X or ah.X > B.X + C.X or ah.Y < (B.Y - 20 - 1) or ah.Y > B.Y + C.Y then
							l:Close()
						end
					end
				end)
				local A = h.ScrollFrame
				function l.Open(B)
					l.Opened = true
					A.ScrollingEnabled = false
					v.Visible = true
					af:Create(
						u,
						TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
						{ Size = UDim2.fromScale(1, 1) }
					):Play()
				end
				function l.Close(B)
					l.Opened = false
					A.ScrollingEnabled = true
					u.Size = UDim2.fromScale(1, 0.6)
					v.Visible = false
				end
				function l.Display(B)
					local C, D = l.Values, ""
					if j.Multi then
						for E, F in next, C do
							if l.Value[F] then
								D = D .. F .. ", "
							end
						end
						D = D:sub(1, #D - 2)
					else
						D = l.Value or ""
					end
					n.Text = (D == "" and "--" or D)
				end
				function l.GetActiveValues(B)
					if j.Multi then
						local C = {}
						for D, E in next, l.Value do
							table.insert(C, D)
						end
						return C
					else
						return l.Value and 1 or 0
					end
				end
				function l.BuildDropdownList(B)
					local C, D = l.Values, {}
					for E, F in next, t:GetChildren() do
						if not F:IsA("UIListLayout") then
							F:Destroy()
						end
					end
					local G = 0
					for H, I in next, C do
						local J = {}
						G = G + 1
						local K, L =
							e(
								"Frame",
								{
									Size = UDim2.fromOffset(4, 14),
									BackgroundColor3 = Color3.fromRGB(76, 194, 255),
									Position = UDim2.fromOffset(-1, 16),
									AnchorPoint = Vector2.new(0, 0.5),
									ThemeTag = { BackgroundColor3 = "Accent" },
								},
								{ e("UICorner", { CornerRadius = UDim.new(0, 2) }) }
							),
							e(
								"TextLabel",
								{
									FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
									Text = I,
									TextColor3 = Color3.fromRGB(200, 200, 200),
									TextSize = 13,
									TextXAlignment = Enum.TextXAlignment.Left,
									BackgroundColor3 = Color3.fromRGB(255, 255, 255),
									AutomaticSize = Enum.AutomaticSize.Y,
									BackgroundTransparency = 1,
									Size = UDim2.fromScale(1, 1),
									Position = UDim2.fromOffset(10, 0),
									Name = "ButtonLabel",
									ThemeTag = { TextColor3 = "Text" },
								}
							)
						local M, N = (
							e(
								"TextButton",
								{
									Size = UDim2.new(1, -5, 0, 32),
									BackgroundTransparency = 1,
									ZIndex = 23,
									Text = "",
									Parent = t,
									ThemeTag = { BackgroundColor3 = "DropdownOption" },
								},
								{ K, L, e("UICorner", { CornerRadius = UDim.new(0, 6) }) }
							)
						)
						if j.Multi then
							N = l.Value[I]
						else
							N = l.Value == I
						end
						local O, P = c.SpringMotor(1, M, "BackgroundTransparency")
						local Q, R = c.SpringMotor(1, K, "BackgroundTransparency")
						local S = d.SingleMotor.new(6)
						S:onStep(function(T)
							K.Size = UDim2.new(0, 4, 0, T)
						end)
						c.AddSignal(M.MouseEnter, function()
							P(N and 0.85 or 0.89)
						end)
						c.AddSignal(M.MouseLeave, function()
							P(N and 0.89 or 1)
						end)
						c.AddSignal(M.MouseButton1Down, function()
							P(0.92)
						end)
						c.AddSignal(M.MouseButton1Up, function()
							P(N and 0.85 or 0.89)
						end)
						function J.UpdateButton(T)
							if j.Multi then
								N = l.Value[I]
								if N then
									P(0.89)
								end
							else
								N = l.Value == I
								P(N and 0.89 or 1)
							end
							S:setGoal(d.Spring.new(N and 14 or 6, { frequency = 6 }))
							R(N and 0 or 1)
						end
						L.InputBegan:Connect(function(T)
							if
								T.UserInputType == Enum.UserInputType.MouseButton1
								or T.UserInputType == Enum.UserInputType.Touch
							then
								local U = not N
								if l:GetActiveValues() == 1 and not U and not j.AllowNull then
								else
									if j.Multi then
										N = U
										l.Value[I] = N and true or nil
									else
										N = U
										l.Value = N and I or nil
										for V, W in next, D do
											W:UpdateButton()
										end
									end
									J:UpdateButton()
									l:Display()
									k:SafeCallback(l.Callback, l.Value)
									k:SafeCallback(l.Changed, l.Value)
								end
							end
						end)
						J:UpdateButton()
						l:Display()
						D[M] = J
					end
					x = 0
					for J, K in next, D do
						if J.ButtonLabel then
							if J.ButtonLabel.TextBounds.X > x then
								x = J.ButtonLabel.TextBounds.X
							end
						end
					end
					x = x + 30
					z()
					y()
				end
				function l.SetValues(B, C)
					if C then
						l.Values = C
					end
					l:BuildDropdownList()
				end
				function l.OnChanged(B, C)
					l.Changed = C
					C(l.Value)
				end
				function l.SetValue(B, C)
					if l.Multi then
						local D = {}
						for E, F in next, C do
							if table.find(l.Values, E) then
								D[E] = true
							end
						end
						l.Value = D
					else
						if not C then
							l.Value = nil
						elseif table.find(l.Values, C) then
							l.Value = C
						end
					end
					l:BuildDropdownList()
					k:SafeCallback(l.Callback, l.Value)
					k:SafeCallback(l.Changed, l.Value)
				end
				function l.Destroy(B)
					m:Destroy()
					k.Options[i] = nil
				end
				l:BuildDropdownList()
				l:Display()
				local B = {}
				if type(j.Default) == "string" then
					local C = table.find(l.Values, j.Default)
					if C then
						table.insert(B, C)
					end
				elseif type(j.Default) == "table" then
					for C, D in next, j.Default do
						local E = table.find(l.Values, D)
						if E then
							table.insert(B, E)
						end
					end
				elseif type(j.Default) == "number" and l.Values[j.Default] ~= nil then
					table.insert(B, j.Default)
				end
				if next(B) then
					for C = 1, #B do
						local D = B[C]
						if j.Multi then
							l.Value[l.Values[D]] = true
						else
							l.Value = l.Values[D]
						end
						if not j.Multi then
							break
						end
					end
					l:BuildDropdownList()
					l:Display()
				end
				k.Options[i] = l
				return l
			end
			return g
		end,
		[23] = function()
			local aa, ab, ac, ad, ae = b(23)
			local af = ab.Parent.Parent
			local ag = ac(af.Creator)
			local ah, ai, aj, c = ag.New, ag.AddSignal, af.Components, {}
			c.__index = c
			c.__type = "Input"
			function c.New(d, e, f)
				local g = d.Library
				assert(f.Title, "Input - Missing Title")
				f.Callback = f.Callback or function() end
				local h, i =
					{
						Value = f.Default or "",
						Numeric = f.Numeric or false,
						Finished = f.Finished or false,
						Callback = f.Callback or function(h) end,
						Type = "Input",
					},
					ac(aj.Element)(f.Title, f.Description, d.Container, false)
				h.SetTitle = i.SetTitle
				h.SetDesc = i.SetDesc
				local j = ac(aj.Textbox)(i.Frame, true)
				j.Frame.Position = UDim2.new(1, -10, 0.5, 0)
				j.Frame.AnchorPoint = Vector2.new(1, 0.5)
				j.Frame.Size = UDim2.fromOffset(160, 30)
				j.Input.Text = f.Default or ""
				j.Input.PlaceholderText = f.Placeholder or ""
				local k = j.Input
				function h.SetValue(l, m)
					if f.MaxLength and #m > f.MaxLength then
						m = m:sub(1, f.MaxLength)
					end
					if h.Numeric then
						if (not tonumber(m)) and m:len() > 0 then
							m = h.Value
						end
					end
					h.Value = m
					k.Text = m
					g:SafeCallback(h.Callback, h.Value)
					g:SafeCallback(h.Changed, h.Value)
				end
				if h.Finished then
					ai(k.FocusLost, function(l)
						if not l then
							return
						end
						h:SetValue(k.Text)
					end)
				else
					ai(k:GetPropertyChangedSignal("Text"), function()
						h:SetValue(k.Text)
					end)
				end
				function h.OnChanged(l, m)
					h.Changed = m
					m(h.Value)
				end
				function h.Destroy(l)
					i:Destroy()
					g.Options[e] = nil
				end
				g.Options[e] = h
				return h
			end
			return c
		end,
		[24] = function()
			local aa, ab, ac, ad, ae = b(24)
			local af, ag = game:GetService("UserInputService"), ab.Parent.Parent
			local ah = ac(ag.Creator)
			local ai, aj, c = ah.New, ag.Components, {}
			c.__index = c
			c.__type = "Keybind"
			function c.New(d, e, f)
				local g = d.Library
				assert(f.Title, "KeyBind - Missing Title")
				assert(f.Default, "KeyBind - Missing default value.")
				local h, i, j =
					{
						Value = f.Default,
						Toggled = false,
						Mode = f.Mode or "Toggle",
						Type = "Keybind",
						Callback = f.Callback or function(h) end,
						ChangedCallback = f.ChangedCallback or function(h) end,
					},
					false,
					ac(aj.Element)(f.Title, f.Description, d.Container, true)
				h.SetTitle = j.SetTitle
				h.SetDesc = j.SetDesc
				local k = ai(
					"TextLabel",
					{
						FontFace = Font.new(
							"rbxasset://fonts/families/GothamSSm.json",
							Enum.FontWeight.Regular,
							Enum.FontStyle.Normal
						),
						Text = f.Default,
						TextColor3 = Color3.fromRGB(240, 240, 240),
						TextSize = 13,
						TextXAlignment = Enum.TextXAlignment.Center,
						Size = UDim2.new(0, 0, 0, 14),
						Position = UDim2.new(0, 0, 0.5, 0),
						AnchorPoint = Vector2.new(0, 0.5),
						BackgroundColor3 = Color3.fromRGB(255, 255, 255),
						AutomaticSize = Enum.AutomaticSize.X,
						BackgroundTransparency = 1,
						ThemeTag = { TextColor3 = "Text" },
					}
				)
				local l = ai(
					"TextButton",
					{
						Size = UDim2.fromOffset(0, 30),
						Position = UDim2.new(1, -10, 0.5, 0),
						AnchorPoint = Vector2.new(1, 0.5),
						BackgroundTransparency = 0.9,
						Parent = j.Frame,
						AutomaticSize = Enum.AutomaticSize.X,
						ThemeTag = { BackgroundColor3 = "Keybind" },
					},
					{
						ai("UICorner", { CornerRadius = UDim.new(0, 5) }),
						ai("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
						ai(
							"UIStroke",
							{
								Transparency = 0.5,
								ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
								ThemeTag = { Color = "InElementBorder" },
							}
						),
						k,
					}
				)
				function h.GetState(m)
					if af:GetFocusedTextBox() and h.Mode ~= "Always" then
						return false
					end
					if h.Mode == "Always" then
						return true
					elseif h.Mode == "Hold" then
						if h.Value == "None" then
							return false
						end
						local n = h.Value
						if n == "MouseLeft" or n == "MouseRight" then
							return n == "MouseLeft" and af:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
								or n == "MouseRight" and af:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
						else
							return af:IsKeyDown(Enum.KeyCode[h.Value])
						end
					else
						return h.Toggled
					end
				end
				function h.SetValue(m, n, o)
					n = n or h.Key
					o = o or h.Mode
					k.Text = n
					h.Value = n
					h.Mode = o
				end
				function h.OnClick(m, n)
					h.Clicked = n
				end
				function h.OnChanged(m, n)
					h.Changed = n
					n(h.Value)
				end
				function h.DoClick(m)
					g:SafeCallback(h.Callback, h.Toggled)
					g:SafeCallback(h.Clicked, h.Toggled)
				end
				function h.Destroy(m)
					j:Destroy()
					g.Options[e] = nil
				end
				ah.AddSignal(l.InputBegan, function(m)
					if
						m.UserInputType == Enum.UserInputType.MouseButton1
						or m.UserInputType == Enum.UserInputType.Touch
					then
						i = true
						k.Text = "..."
						wait(0.2)
						local n
						n = af.InputBegan:Connect(function(o)
							local p
							if o.UserInputType == Enum.UserInputType.Keyboard then
								p = o.KeyCode.Name
							elseif o.UserInputType == Enum.UserInputType.MouseButton1 then
								p = "MouseLeft"
							elseif o.UserInputType == Enum.UserInputType.MouseButton2 then
								p = "MouseRight"
							end
							local s
							s = af.InputEnded:Connect(function(t)
								if
									t.KeyCode.Name == p
									or p == "MouseLeft" and t.UserInputType == Enum.UserInputType.MouseButton1
									or p == "MouseRight" and t.UserInputType == Enum.UserInputType.MouseButton2
								then
									i = false
									k.Text = p
									h.Value = p
									g:SafeCallback(h.ChangedCallback, t.KeyCode or t.UserInputType)
									g:SafeCallback(h.Changed, t.KeyCode or t.UserInputType)
									n:Disconnect()
									s:Disconnect()
								end
							end)
						end)
					end
				end)
				ah.AddSignal(af.InputBegan, function(m)
					if not i and not af:GetFocusedTextBox() then
						if h.Mode == "Toggle" then
							local n = h.Value
							if n == "MouseLeft" or n == "MouseRight" then
								if
									n == "MouseLeft" and m.UserInputType == Enum.UserInputType.MouseButton1
									or n == "MouseRight" and m.UserInputType == Enum.UserInputType.MouseButton2
								then
									h.Toggled = not h.Toggled
									h:DoClick()
								end
							elseif m.UserInputType == Enum.UserInputType.Keyboard then
								if m.KeyCode.Name == n then
									h.Toggled = not h.Toggled
									h:DoClick()
								end
							end
						end
					end
				end)
				g.Options[e] = h
				return h
			end
			return c
		end,
		[25] = function()
			local aa, ab, ac, ad, ae = b(25)
			local af = ab.Parent.Parent
			local ag, ah, ai, aj = af.Components, ac(af.Packages.Flipper), ac(af.Creator), {}
			aj.__index = aj
			aj.__type = "Paragraph"
			function aj.New(c, d)
				assert(d.Title, "Paragraph - Missing Title")
				d.Content = d.Content or ""
				local e = ac(ag.Element)(d.Title, d.Content, aj.Container, false)
				e.Frame.BackgroundTransparency = 0.92
				e.Border.Transparency = 0.6
				return e
			end
			return aj
		end,
		[26] = function()
			local aa, ab, ac, ad, ae = b(26)
			local af, ag = game:GetService("UserInputService"), ab.Parent.Parent
			local ah = ac(ag.Creator)
			local ai, aj, c = ah.New, ag.Components, {}
			c.__index = c
			c.__type = "Slider"
			function c.New(d, e, f)
				local g = d.Library
				assert(f.Title, "Slider - Missing Title.")
				assert(f.Default, "Slider - Missing default value.")
				assert(f.Min, "Slider - Missing minimum value.")
				assert(f.Max, "Slider - Missing maximum value.")
				assert(f.Rounding, "Slider - Missing rounding value.")
				local h, i, j =
					{
						Value = nil,
						Min = f.Min,
						Max = f.Max,
						Rounding = f.Rounding,
						Callback = f.Callback or function(h) end,
						Type = "Slider",
					},
					false,
					ac(aj.Element)(f.Title, f.Description, d.Container, false)
				j.DescLabel.Size = UDim2.new(1, -170, 0, 14)
				h.SetTitle = j.SetTitle
				h.SetDesc = j.SetDesc
				local k = ai(
					"ImageLabel",
					{
						AnchorPoint = Vector2.new(0, 0.5),
						Position = UDim2.new(0, -7, 0.5, 0),
						Size = UDim2.fromOffset(14, 14),
						Image = "http://www.roblox.com/asset/?id=12266946128",
						ThemeTag = { ImageColor3 = "Accent" },
					}
				)
				local l, m, n =
					ai(
						"Frame",
						{ BackgroundTransparency = 1, Position = UDim2.fromOffset(7, 0), Size = UDim2.new(1, -14, 1, 0) },
						{ k }
					),
					ai(
						"Frame",
						{ Size = UDim2.new(0, 0, 1, 0), ThemeTag = { BackgroundColor3 = "Accent" } },
						{ ai("UICorner", { CornerRadius = UDim.new(1, 0) }) }
					),
					ai(
						"TextLabel",
						{
							FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
							Text = "Value",
							TextSize = 12,
							TextWrapped = true,
							TextXAlignment = Enum.TextXAlignment.Right,
							BackgroundColor3 = Color3.fromRGB(255, 255, 255),
							BackgroundTransparency = 1,
							Size = UDim2.new(0, 100, 0, 14),
							Position = UDim2.new(0, -4, 0.5, 0),
							AnchorPoint = Vector2.new(1, 0.5),
							ThemeTag = { TextColor3 = "SubText" },
						}
					)
				local o = ai(
					"Frame",
					{
						Size = UDim2.new(1, 0, 0, 4),
						AnchorPoint = Vector2.new(1, 0.5),
						Position = UDim2.new(1, -10, 0.5, 0),
						BackgroundTransparency = 0.4,
						Parent = j.Frame,
						ThemeTag = { BackgroundColor3 = "SliderRail" },
					},
					{
						ai("UICorner", { CornerRadius = UDim.new(1, 0) }),
						ai("UISizeConstraint", { MaxSize = Vector2.new(150, math.huge) }),
						n,
						m,
						l,
					}
				)
				ah.AddSignal(k.InputBegan, function(p)
					if
						p.UserInputType == Enum.UserInputType.MouseButton1
						or p.UserInputType == Enum.UserInputType.Touch
					then
						i = true
					end
				end)
				ah.AddSignal(k.InputEnded, function(p)
					if
						p.UserInputType == Enum.UserInputType.MouseButton1
						or p.UserInputType == Enum.UserInputType.Touch
					then
						i = false
					end
				end)
				ah.AddSignal(af.InputChanged, function(p)
					if
						i
						and (
							p.UserInputType == Enum.UserInputType.MouseMovement
							or p.UserInputType == Enum.UserInputType.Touch
						)
					then
						local s = math.clamp((p.Position.X - l.AbsolutePosition.X) / l.AbsoluteSize.X, 0, 1)
						h:SetValue(h.Min + ((h.Max - h.Min) * s))
					end
				end)
				function h.OnChanged(p, s)
					h.Changed = s
					s(h.Value)
				end
				function h.SetValue(p, s)
					p.Value = g:Round(math.clamp(s, h.Min, h.Max), h.Rounding)
					k.Position = UDim2.new((p.Value - h.Min) / (h.Max - h.Min), -7, 0.5, 0)
					m.Size = UDim2.fromScale((p.Value - h.Min) / (h.Max - h.Min), 1)
					n.Text = tostring(p.Value)
					g:SafeCallback(h.Callback, p.Value)
					g:SafeCallback(h.Changed, p.Value)
				end
				function h.Destroy(p)
					j:Destroy()
					g.Options[e] = nil
				end
				h:SetValue(f.Default)
				g.Options[e] = h
				return h
			end
			return c
		end,
		[27] = function()
			local aa, ab, ac, ad, ae = b(27)
			local af, ag = game:GetService("TweenService"), ab.Parent.Parent
			local ah = ac(ag.Creator)
			local ai, aj, c = ah.New, ag.Components, {}
			c.__index = c
			c.__type = "Toggle"
			function c.New(d, e, f)
				local g = d.Library
				assert(f.Title, "Toggle - Missing Title")
				local h, i =
					{ Value = f.Default or false, Callback = f.Callback or function(h) end, Type = "Toggle" },
					ac(aj.Element)(f.Title, f.Description, d.Container, true)
				i.DescLabel.Size = UDim2.new(1, -54, 0, 14)
				h.SetTitle = i.SetTitle
				h.SetDesc = i.SetDesc
				local j, k =
					ai(
						"ImageLabel",
						{
							AnchorPoint = Vector2.new(0, 0.5),
							Size = UDim2.fromOffset(14, 14),
							Position = UDim2.new(0, 2, 0.5, 0),
							Image = "http://www.roblox.com/asset/?id=12266946128",
							ImageTransparency = 0.5,
							ThemeTag = { ImageColor3 = "ToggleSlider" },
						}
					),
					ai("UIStroke", { Transparency = 0.5, ThemeTag = { Color = "ToggleSlider" } })
				local l = ai(
					"Frame",
					{
						Size = UDim2.fromOffset(36, 18),
						AnchorPoint = Vector2.new(1, 0.5),
						Position = UDim2.new(1, -10, 0.5, 0),
						Parent = i.Frame,
						BackgroundTransparency = 1,
						ThemeTag = { BackgroundColor3 = "Accent" },
					},
					{ ai("UICorner", { CornerRadius = UDim.new(0, 9) }), k, j }
				)
				function h.OnChanged(m, n)
					h.Changed = n
					n(h.Value)
				end
				function h.SetValue(m, n)
					n = not not n
					h.Value = n
					ah.OverrideTag(k, { Color = h.Value and "Accent" or "ToggleSlider" })
					ah.OverrideTag(j, { ImageColor3 = h.Value and "ToggleToggled" or "ToggleSlider" })
					af:Create(
						j,
						TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
						{ Position = UDim2.new(0, h.Value and 19 or 2, 0.5, 0) }
					):Play()
					af:Create(
						l,
						TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
						{ BackgroundTransparency = h.Value and 0 or 1 }
					):Play()
					j.ImageTransparency = h.Value and 0 or 0.5
					g:SafeCallback(h.Callback, h.Value)
					g:SafeCallback(h.Changed, h.Value)
				end
				function h.Destroy(m)
					i:Destroy()
					g.Options[e] = nil
				end
				ah.AddSignal(i.Frame.MouseButton1Click, function()
					h:SetValue(not h.Value)
				end)
				h:SetValue(h.Value)
				g.Options[e] = h
				return h
			end
			return c
		end,
		[28] = function()
			local aa, ab, ac, ad, ae = b(28)
			return {
				assets = {
					["lucide-accessibility"] = "rbxassetid://10709751939",
					["lucide-activity"] = "rbxassetid://10709752035",
					["lucide-air-vent"] = "rbxassetid://10709752131",
					["lucide-airplay"] = "rbxassetid://10709752254",
					["lucide-alarm-check"] = "rbxassetid://10709752405",
					["lucide-alarm-clock"] = "rbxassetid://10709752630",
					["lucide-alarm-clock-off"] = "rbxassetid://10709752508",
					["lucide-alarm-minus"] = "rbxassetid://10709752732",
					["lucide-alarm-plus"] = "rbxassetid://10709752825",
					["lucide-album"] = "rbxassetid://10709752906",
					["lucide-alert-circle"] = "rbxassetid://10709752996",
					["lucide-alert-octagon"] = "rbxassetid://10709753064",
					["lucide-alert-triangle"] = "rbxassetid://10709753149",
					["lucide-align-center"] = "rbxassetid://10709753570",
					["lucide-align-center-horizontal"] = "rbxassetid://10709753272",
					["lucide-align-center-vertical"] = "rbxassetid://10709753421",
					["lucide-align-end-horizontal"] = "rbxassetid://10709753692",
					["lucide-align-end-vertical"] = "rbxassetid://10709753808",
					["lucide-align-horizontal-distribute-center"] = "rbxassetid://10747779791",
					["lucide-align-horizontal-distribute-end"] = "rbxassetid://10747784534",
					["lucide-align-horizontal-distribute-start"] = "rbxassetid://10709754118",
					["lucide-align-horizontal-justify-center"] = "rbxassetid://10709754204",
					["lucide-align-horizontal-justify-end"] = "rbxassetid://10709754317",
					["lucide-align-horizontal-justify-start"] = "rbxassetid://10709754436",
					["lucide-align-horizontal-space-around"] = "rbxassetid://10709754590",
					["lucide-align-horizontal-space-between"] = "rbxassetid://10709754749",
					["lucide-align-justify"] = "rbxassetid://10709759610",
					["lucide-align-left"] = "rbxassetid://10709759764",
					["lucide-align-right"] = "rbxassetid://10709759895",
					["lucide-align-start-horizontal"] = "rbxassetid://10709760051",
					["lucide-align-start-vertical"] = "rbxassetid://10709760244",
					["lucide-align-vertical-distribute-center"] = "rbxassetid://10709760351",
					["lucide-align-vertical-distribute-end"] = "rbxassetid://10709760434",
					["lucide-align-vertical-distribute-start"] = "rbxassetid://10709760612",
					["lucide-align-vertical-justify-center"] = "rbxassetid://10709760814",
					["lucide-align-vertical-justify-end"] = "rbxassetid://10709761003",
					["lucide-align-vertical-justify-start"] = "rbxassetid://10709761176",
					["lucide-align-vertical-space-around"] = "rbxassetid://10709761324",
					["lucide-align-vertical-space-between"] = "rbxassetid://10709761434",
					["lucide-anchor"] = "rbxassetid://10709761530",
					["lucide-angry"] = "rbxassetid://10709761629",
					["lucide-annoyed"] = "rbxassetid://10709761722",
					["lucide-aperture"] = "rbxassetid://10709761813",
					["lucide-apple"] = "rbxassetid://10709761889",
					["lucide-archive"] = "rbxassetid://10709762233",
					["lucide-archive-restore"] = "rbxassetid://10709762058",
					["lucide-armchair"] = "rbxassetid://10709762327",
					["lucide-arrow-big-down"] = "rbxassetid://10747796644",
					["lucide-arrow-big-left"] = "rbxassetid://10709762574",
					["lucide-arrow-big-right"] = "rbxassetid://10709762727",
					["lucide-arrow-big-up"] = "rbxassetid://10709762879",
					["lucide-arrow-down"] = "rbxassetid://10709767827",
					["lucide-arrow-down-circle"] = "rbxassetid://10709763034",
					["lucide-arrow-down-left"] = "rbxassetid://10709767656",
					["lucide-arrow-down-right"] = "rbxassetid://10709767750",
					["lucide-arrow-left"] = "rbxassetid://10709768114",
					["lucide-arrow-left-circle"] = "rbxassetid://10709767936",
					["lucide-arrow-left-right"] = "rbxassetid://10709768019",
					["lucide-arrow-right"] = "rbxassetid://10709768347",
					["lucide-arrow-right-circle"] = "rbxassetid://10709768226",
					["lucide-arrow-up"] = "rbxassetid://10709768939",
					["lucide-arrow-up-circle"] = "rbxassetid://10709768432",
					["lucide-arrow-up-down"] = "rbxassetid://10709768538",
					["lucide-arrow-up-left"] = "rbxassetid://10709768661",
					["lucide-arrow-up-right"] = "rbxassetid://10709768787",
					["lucide-asterisk"] = "rbxassetid://10709769095",
					["lucide-at-sign"] = "rbxassetid://10709769286",
					["lucide-award"] = "rbxassetid://10709769406",
					["lucide-axe"] = "rbxassetid://10709769508",
					["lucide-axis-3d"] = "rbxassetid://10709769598",
					["lucide-baby"] = "rbxassetid://10709769732",
					["lucide-backpack"] = "rbxassetid://10709769841",
					["lucide-baggage-claim"] = "rbxassetid://10709769935",
					["lucide-banana"] = "rbxassetid://10709770005",
					["lucide-banknote"] = "rbxassetid://10709770178",
					["lucide-bar-chart"] = "rbxassetid://10709773755",
					["lucide-bar-chart-2"] = "rbxassetid://10709770317",
					["lucide-bar-chart-3"] = "rbxassetid://10709770431",
					["lucide-bar-chart-4"] = "rbxassetid://10709770560",
					["lucide-bar-chart-horizontal"] = "rbxassetid://10709773669",
					["lucide-barcode"] = "rbxassetid://10747360675",
					["lucide-baseline"] = "rbxassetid://10709773863",
					["lucide-bath"] = "rbxassetid://10709773963",
					["lucide-battery"] = "rbxassetid://10709774640",
					["lucide-battery-charging"] = "rbxassetid://10709774068",
					["lucide-battery-full"] = "rbxassetid://10709774206",
					["lucide-battery-low"] = "rbxassetid://10709774370",
					["lucide-battery-medium"] = "rbxassetid://10709774513",
					["lucide-beaker"] = "rbxassetid://10709774756",
					["lucide-bed"] = "rbxassetid://10709775036",
					["lucide-bed-double"] = "rbxassetid://10709774864",
					["lucide-bed-single"] = "rbxassetid://10709774968",
					["lucide-beer"] = "rbxassetid://10709775167",
					["lucide-bell"] = "rbxassetid://10709775704",
					["lucide-bell-minus"] = "rbxassetid://10709775241",
					["lucide-bell-off"] = "rbxassetid://10709775320",
					["lucide-bell-plus"] = "rbxassetid://10709775448",
					["lucide-bell-ring"] = "rbxassetid://10709775560",
					["lucide-bike"] = "rbxassetid://10709775894",
					["lucide-binary"] = "rbxassetid://10709776050",
					["lucide-bitcoin"] = "rbxassetid://10709776126",
					["lucide-bluetooth"] = "rbxassetid://10709776655",
					["lucide-bluetooth-connected"] = "rbxassetid://10709776240",
					["lucide-bluetooth-off"] = "rbxassetid://10709776344",
					["lucide-bluetooth-searching"] = "rbxassetid://10709776501",
					["lucide-bold"] = "rbxassetid://10747813908",
					["lucide-bomb"] = "rbxassetid://10709781460",
					["lucide-bone"] = "rbxassetid://10709781605",
					["lucide-book"] = "rbxassetid://10709781824",
					["lucide-book-open"] = "rbxassetid://10709781717",
					["lucide-bookmark"] = "rbxassetid://10709782154",
					["lucide-bookmark-minus"] = "rbxassetid://10709781919",
					["lucide-bookmark-plus"] = "rbxassetid://10709782044",
					["lucide-bot"] = "rbxassetid://10709782230",
					["lucide-box"] = "rbxassetid://10709782497",
					["lucide-box-select"] = "rbxassetid://10709782342",
					["lucide-boxes"] = "rbxassetid://10709782582",
					["lucide-briefcase"] = "rbxassetid://10709782662",
					["lucide-brush"] = "rbxassetid://10709782758",
					["lucide-bug"] = "rbxassetid://10709782845",
					["lucide-building"] = "rbxassetid://10709783051",
					["lucide-building-2"] = "rbxassetid://10709782939",
					["lucide-bus"] = "rbxassetid://10709783137",
					["lucide-cake"] = "rbxassetid://10709783217",
					["lucide-calculator"] = "rbxassetid://10709783311",
					["lucide-calendar"] = "rbxassetid://10709789505",
					["lucide-calendar-check"] = "rbxassetid://10709783474",
					["lucide-calendar-check-2"] = "rbxassetid://10709783392",
					["lucide-calendar-clock"] = "rbxassetid://10709783577",
					["lucide-calendar-days"] = "rbxassetid://10709783673",
					["lucide-calendar-heart"] = "rbxassetid://10709783835",
					["lucide-calendar-minus"] = "rbxassetid://10709783959",
					["lucide-calendar-off"] = "rbxassetid://10709788784",
					["lucide-calendar-plus"] = "rbxassetid://10709788937",
					["lucide-calendar-range"] = "rbxassetid://10709789053",
					["lucide-calendar-search"] = "rbxassetid://10709789200",
					["lucide-calendar-x"] = "rbxassetid://10709789407",
					["lucide-calendar-x-2"] = "rbxassetid://10709789329",
					["lucide-camera"] = "rbxassetid://10709789686",
					["lucide-camera-off"] = "rbxassetid://10747822677",
					["lucide-car"] = "rbxassetid://10709789810",
					["lucide-carrot"] = "rbxassetid://10709789960",
					["lucide-cast"] = "rbxassetid://10709790097",
					["lucide-charge"] = "rbxassetid://10709790202",
					["lucide-check"] = "rbxassetid://10709790644",
					["lucide-check-circle"] = "rbxassetid://10709790387",
					["lucide-check-circle-2"] = "rbxassetid://10709790298",
					["lucide-check-square"] = "rbxassetid://10709790537",
					["lucide-chef-hat"] = "rbxassetid://10709790757",
					["lucide-cherry"] = "rbxassetid://10709790875",
					["lucide-chevron-down"] = "rbxassetid://10709790948",
					["lucide-chevron-first"] = "rbxassetid://10709791015",
					["lucide-chevron-last"] = "rbxassetid://10709791130",
					["lucide-chevron-left"] = "rbxassetid://10709791281",
					["lucide-chevron-right"] = "rbxassetid://10709791437",
					["lucide-chevron-up"] = "rbxassetid://10709791523",
					["lucide-chevrons-down"] = "rbxassetid://10709796864",
					["lucide-chevrons-down-up"] = "rbxassetid://10709791632",
					["lucide-chevrons-left"] = "rbxassetid://10709797151",
					["lucide-chevrons-left-right"] = "rbxassetid://10709797006",
					["lucide-chevrons-right"] = "rbxassetid://10709797382",
					["lucide-chevrons-right-left"] = "rbxassetid://10709797274",
					["lucide-chevrons-up"] = "rbxassetid://10709797622",
					["lucide-chevrons-up-down"] = "rbxassetid://10709797508",
					["lucide-chrome"] = "rbxassetid://10709797725",
					["lucide-circle"] = "rbxassetid://10709798174",
					["lucide-circle-dot"] = "rbxassetid://10709797837",
					["lucide-circle-ellipsis"] = "rbxassetid://10709797985",
					["lucide-circle-slashed"] = "rbxassetid://10709798100",
					["lucide-citrus"] = "rbxassetid://10709798276",
					["lucide-clapperboard"] = "rbxassetid://10709798350",
					["lucide-clipboard"] = "rbxassetid://10709799288",
					["lucide-clipboard-check"] = "rbxassetid://10709798443",
					["lucide-clipboard-copy"] = "rbxassetid://10709798574",
					["lucide-clipboard-edit"] = "rbxassetid://10709798682",
					["lucide-clipboard-list"] = "rbxassetid://10709798792",
					["lucide-clipboard-signature"] = "rbxassetid://10709798890",
					["lucide-clipboard-type"] = "rbxassetid://10709798999",
					["lucide-clipboard-x"] = "rbxassetid://10709799124",
					["lucide-clock"] = "rbxassetid://10709805144",
					["lucide-clock-1"] = "rbxassetid://10709799535",
					["lucide-clock-10"] = "rbxassetid://10709799718",
					["lucide-clock-11"] = "rbxassetid://10709799818",
					["lucide-clock-12"] = "rbxassetid://10709799962",
					["lucide-clock-2"] = "rbxassetid://10709803876",
					["lucide-clock-3"] = "rbxassetid://10709803989",
					["lucide-clock-4"] = "rbxassetid://10709804164",
					["lucide-clock-5"] = "rbxassetid://10709804291",
					["lucide-clock-6"] = "rbxassetid://10709804435",
					["lucide-clock-7"] = "rbxassetid://10709804599",
					["lucide-clock-8"] = "rbxassetid://10709804784",
					["lucide-clock-9"] = "rbxassetid://10709804996",
					["lucide-cloud"] = "rbxassetid://10709806740",
					["lucide-cloud-cog"] = "rbxassetid://10709805262",
					["lucide-cloud-drizzle"] = "rbxassetid://10709805371",
					["lucide-cloud-fog"] = "rbxassetid://10709805477",
					["lucide-cloud-hail"] = "rbxassetid://10709805596",
					["lucide-cloud-lightning"] = "rbxassetid://10709805727",
					["lucide-cloud-moon"] = "rbxassetid://10709805942",
					["lucide-cloud-moon-rain"] = "rbxassetid://10709805838",
					["lucide-cloud-off"] = "rbxassetid://10709806060",
					["lucide-cloud-rain"] = "rbxassetid://10709806277",
					["lucide-cloud-rain-wind"] = "rbxassetid://10709806166",
					["lucide-cloud-snow"] = "rbxassetid://10709806374",
					["lucide-cloud-sun"] = "rbxassetid://10709806631",
					["lucide-cloud-sun-rain"] = "rbxassetid://10709806475",
					["lucide-cloudy"] = "rbxassetid://10709806859",
					["lucide-clover"] = "rbxassetid://10709806995",
					["lucide-code"] = "rbxassetid://10709810463",
					["lucide-code-2"] = "rbxassetid://10709807111",
					["lucide-codepen"] = "rbxassetid://10709810534",
					["lucide-codesandbox"] = "rbxassetid://10709810676",
					["lucide-coffee"] = "rbxassetid://10709810814",
					["lucide-cog"] = "rbxassetid://10709810948",
					["lucide-coins"] = "rbxassetid://10709811110",
					["lucide-columns"] = "rbxassetid://10709811261",
					["lucide-command"] = "rbxassetid://10709811365",
					["lucide-compass"] = "rbxassetid://10709811445",
					["lucide-component"] = "rbxassetid://10709811595",
					["lucide-concierge-bell"] = "rbxassetid://10709811706",
					["lucide-connection"] = "rbxassetid://10747361219",
					["lucide-contact"] = "rbxassetid://10709811834",
					["lucide-contrast"] = "rbxassetid://10709811939",
					["lucide-cookie"] = "rbxassetid://10709812067",
					["lucide-copy"] = "rbxassetid://10709812159",
					["lucide-copyleft"] = "rbxassetid://10709812251",
					["lucide-copyright"] = "rbxassetid://10709812311",
					["lucide-corner-down-left"] = "rbxassetid://10709812396",
					["lucide-corner-down-right"] = "rbxassetid://10709812485",
					["lucide-corner-left-down"] = "rbxassetid://10709812632",
					["lucide-corner-left-up"] = "rbxassetid://10709812784",
					["lucide-corner-right-down"] = "rbxassetid://10709812939",
					["lucide-corner-right-up"] = "rbxassetid://10709813094",
					["lucide-corner-up-left"] = "rbxassetid://10709813185",
					["lucide-corner-up-right"] = "rbxassetid://10709813281",
					["lucide-cpu"] = "rbxassetid://10709813383",
					["lucide-croissant"] = "rbxassetid://10709818125",
					["lucide-crop"] = "rbxassetid://10709818245",
					["lucide-cross"] = "rbxassetid://10709818399",
					["lucide-crosshair"] = "rbxassetid://10709818534",
					["lucide-crown"] = "rbxassetid://10709818626",
					["lucide-cup-soda"] = "rbxassetid://10709818763",
					["lucide-curly-braces"] = "rbxassetid://10709818847",
					["lucide-currency"] = "rbxassetid://10709818931",
					["lucide-database"] = "rbxassetid://10709818996",
					["lucide-delete"] = "rbxassetid://10709819059",
					["lucide-diamond"] = "rbxassetid://10709819149",
					["lucide-dice-1"] = "rbxassetid://10709819266",
					["lucide-dice-2"] = "rbxassetid://10709819361",
					["lucide-dice-3"] = "rbxassetid://10709819508",
					["lucide-dice-4"] = "rbxassetid://10709819670",
					["lucide-dice-5"] = "rbxassetid://10709819801",
					["lucide-dice-6"] = "rbxassetid://10709819896",
					["lucide-dices"] = "rbxassetid://10723343321",
					["lucide-diff"] = "rbxassetid://10723343416",
					["lucide-disc"] = "rbxassetid://10723343537",
					["lucide-divide"] = "rbxassetid://10723343805",
					["lucide-divide-circle"] = "rbxassetid://10723343636",
					["lucide-divide-square"] = "rbxassetid://10723343737",
					["lucide-dollar-sign"] = "rbxassetid://10723343958",
					["lucide-download"] = "rbxassetid://10723344270",
					["lucide-download-cloud"] = "rbxassetid://10723344088",
					["lucide-droplet"] = "rbxassetid://10723344432",
					["lucide-droplets"] = "rbxassetid://10734883356",
					["lucide-drumstick"] = "rbxassetid://10723344737",
					["lucide-edit"] = "rbxassetid://10734883598",
					["lucide-edit-2"] = "rbxassetid://10723344885",
					["lucide-edit-3"] = "rbxassetid://10723345088",
					["lucide-egg"] = "rbxassetid://10723345518",
					["lucide-egg-fried"] = "rbxassetid://10723345347",
					["lucide-electricity"] = "rbxassetid://10723345749",
					["lucide-electricity-off"] = "rbxassetid://10723345643",
					["lucide-equal"] = "rbxassetid://10723345990",
					["lucide-equal-not"] = "rbxassetid://10723345866",
					["lucide-eraser"] = "rbxassetid://10723346158",
					["lucide-euro"] = "rbxassetid://10723346372",
					["lucide-expand"] = "rbxassetid://10723346553",
					["lucide-external-link"] = "rbxassetid://10723346684",
					["lucide-eye"] = "rbxassetid://10723346959",
					["lucide-eye-off"] = "rbxassetid://10723346871",
					["lucide-factory"] = "rbxassetid://10723347051",
					["lucide-fan"] = "rbxassetid://10723354359",
					["lucide-fast-forward"] = "rbxassetid://10723354521",
					["lucide-feather"] = "rbxassetid://10723354671",
					["lucide-figma"] = "rbxassetid://10723354801",
					["lucide-file"] = "rbxassetid://10723374641",
					["lucide-file-archive"] = "rbxassetid://10723354921",
					["lucide-file-audio"] = "rbxassetid://10723355148",
					["lucide-file-audio-2"] = "rbxassetid://10723355026",
					["lucide-file-axis-3d"] = "rbxassetid://10723355272",
					["lucide-file-badge"] = "rbxassetid://10723355622",
					["lucide-file-badge-2"] = "rbxassetid://10723355451",
					["lucide-file-bar-chart"] = "rbxassetid://10723355887",
					["lucide-file-bar-chart-2"] = "rbxassetid://10723355746",
					["lucide-file-box"] = "rbxassetid://10723355989",
					["lucide-file-check"] = "rbxassetid://10723356210",
					["lucide-file-check-2"] = "rbxassetid://10723356100",
					["lucide-file-clock"] = "rbxassetid://10723356329",
					["lucide-file-code"] = "rbxassetid://10723356507",
					["lucide-file-cog"] = "rbxassetid://10723356830",
					["lucide-file-cog-2"] = "rbxassetid://10723356676",
					["lucide-file-diff"] = "rbxassetid://10723357039",
					["lucide-file-digit"] = "rbxassetid://10723357151",
					["lucide-file-down"] = "rbxassetid://10723357322",
					["lucide-file-edit"] = "rbxassetid://10723357495",
					["lucide-file-heart"] = "rbxassetid://10723357637",
					["lucide-file-image"] = "rbxassetid://10723357790",
					["lucide-file-input"] = "rbxassetid://10723357933",
					["lucide-file-json"] = "rbxassetid://10723364435",
					["lucide-file-json-2"] = "rbxassetid://10723364361",
					["lucide-file-key"] = "rbxassetid://10723364605",
					["lucide-file-key-2"] = "rbxassetid://10723364515",
					["lucide-file-line-chart"] = "rbxassetid://10723364725",
					["lucide-file-lock"] = "rbxassetid://10723364957",
					["lucide-file-lock-2"] = "rbxassetid://10723364861",
					["lucide-file-minus"] = "rbxassetid://10723365254",
					["lucide-file-minus-2"] = "rbxassetid://10723365086",
					["lucide-file-output"] = "rbxassetid://10723365457",
					["lucide-file-pie-chart"] = "rbxassetid://10723365598",
					["lucide-file-plus"] = "rbxassetid://10723365877",
					["lucide-file-plus-2"] = "rbxassetid://10723365766",
					["lucide-file-question"] = "rbxassetid://10723365987",
					["lucide-file-scan"] = "rbxassetid://10723366167",
					["lucide-file-search"] = "rbxassetid://10723366550",
					["lucide-file-search-2"] = "rbxassetid://10723366340",
					["lucide-file-signature"] = "rbxassetid://10723366741",
					["lucide-file-spreadsheet"] = "rbxassetid://10723366962",
					["lucide-file-symlink"] = "rbxassetid://10723367098",
					["lucide-file-terminal"] = "rbxassetid://10723367244",
					["lucide-file-text"] = "rbxassetid://10723367380",
					["lucide-file-type"] = "rbxassetid://10723367606",
					["lucide-file-type-2"] = "rbxassetid://10723367509",
					["lucide-file-up"] = "rbxassetid://10723367734",
					["lucide-file-video"] = "rbxassetid://10723373884",
					["lucide-file-video-2"] = "rbxassetid://10723367834",
					["lucide-file-volume"] = "rbxassetid://10723374172",
					["lucide-file-volume-2"] = "rbxassetid://10723374030",
					["lucide-file-warning"] = "rbxassetid://10723374276",
					["lucide-file-x"] = "rbxassetid://10723374544",
					["lucide-file-x-2"] = "rbxassetid://10723374378",
					["lucide-files"] = "rbxassetid://10723374759",
					["lucide-film"] = "rbxassetid://10723374981",
					["lucide-filter"] = "rbxassetid://10723375128",
					["lucide-fingerprint"] = "rbxassetid://10723375250",
					["lucide-flag"] = "rbxassetid://10723375890",
					["lucide-flag-off"] = "rbxassetid://10723375443",
					["lucide-flag-triangle-left"] = "rbxassetid://10723375608",
					["lucide-flag-triangle-right"] = "rbxassetid://10723375727",
					["lucide-flame"] = "rbxassetid://10723376114",
					["lucide-flashlight"] = "rbxassetid://10723376471",
					["lucide-flashlight-off"] = "rbxassetid://10723376365",
					["lucide-flask-conical"] = "rbxassetid://10734883986",
					["lucide-flask-round"] = "rbxassetid://10723376614",
					["lucide-flip-horizontal"] = "rbxassetid://10723376884",
					["lucide-flip-horizontal-2"] = "rbxassetid://10723376745",
					["lucide-flip-vertical"] = "rbxassetid://10723377138",
					["lucide-flip-vertical-2"] = "rbxassetid://10723377026",
					["lucide-flower"] = "rbxassetid://10747830374",
					["lucide-flower-2"] = "rbxassetid://10723377305",
					["lucide-focus"] = "rbxassetid://10723377537",
					["lucide-folder"] = "rbxassetid://10723387563",
					["lucide-folder-archive"] = "rbxassetid://10723384478",
					["lucide-folder-check"] = "rbxassetid://10723384605",
					["lucide-folder-clock"] = "rbxassetid://10723384731",
					["lucide-folder-closed"] = "rbxassetid://10723384893",
					["lucide-folder-cog"] = "rbxassetid://10723385213",
					["lucide-folder-cog-2"] = "rbxassetid://10723385036",
					["lucide-folder-down"] = "rbxassetid://10723385338",
					["lucide-folder-edit"] = "rbxassetid://10723385445",
					["lucide-folder-heart"] = "rbxassetid://10723385545",
					["lucide-folder-input"] = "rbxassetid://10723385721",
					["lucide-folder-key"] = "rbxassetid://10723385848",
					["lucide-folder-lock"] = "rbxassetid://10723386005",
					["lucide-folder-minus"] = "rbxassetid://10723386127",
					["lucide-folder-open"] = "rbxassetid://10723386277",
					["lucide-folder-output"] = "rbxassetid://10723386386",
					["lucide-folder-plus"] = "rbxassetid://10723386531",
					["lucide-folder-search"] = "rbxassetid://10723386787",
					["lucide-folder-search-2"] = "rbxassetid://10723386674",
					["lucide-folder-symlink"] = "rbxassetid://10723386930",
					["lucide-folder-tree"] = "rbxassetid://10723387085",
					["lucide-folder-up"] = "rbxassetid://10723387265",
					["lucide-folder-x"] = "rbxassetid://10723387448",
					["lucide-folders"] = "rbxassetid://10723387721",
					["lucide-form-input"] = "rbxassetid://10723387841",
					["lucide-forward"] = "rbxassetid://10723388016",
					["lucide-frame"] = "rbxassetid://10723394389",
					["lucide-framer"] = "rbxassetid://10723394565",
					["lucide-frown"] = "rbxassetid://10723394681",
					["lucide-fuel"] = "rbxassetid://10723394846",
					["lucide-function-square"] = "rbxassetid://10723395041",
					["lucide-gamepad"] = "rbxassetid://10723395457",
					["lucide-gamepad-2"] = "rbxassetid://10723395215",
					["lucide-gauge"] = "rbxassetid://10723395708",
					["lucide-gavel"] = "rbxassetid://10723395896",
					["lucide-gem"] = "rbxassetid://10723396000",
					["lucide-ghost"] = "rbxassetid://10723396107",
					["lucide-gift"] = "rbxassetid://10723396402",
					["lucide-gift-card"] = "rbxassetid://10723396225",
					["lucide-git-branch"] = "rbxassetid://10723396676",
					["lucide-git-branch-plus"] = "rbxassetid://10723396542",
					["lucide-git-commit"] = "rbxassetid://10723396812",
					["lucide-git-compare"] = "rbxassetid://10723396954",
					["lucide-git-fork"] = "rbxassetid://10723397049",
					["lucide-git-merge"] = "rbxassetid://10723397165",
					["lucide-git-pull-request"] = "rbxassetid://10723397431",
					["lucide-git-pull-request-closed"] = "rbxassetid://10723397268",
					["lucide-git-pull-request-draft"] = "rbxassetid://10734884302",
					["lucide-glass"] = "rbxassetid://10723397788",
					["lucide-glass-2"] = "rbxassetid://10723397529",
					["lucide-glass-water"] = "rbxassetid://10723397678",
					["lucide-glasses"] = "rbxassetid://10723397895",
					["lucide-globe"] = "rbxassetid://10723404337",
					["lucide-globe-2"] = "rbxassetid://10723398002",
					["lucide-grab"] = "rbxassetid://10723404472",
					["lucide-graduation-cap"] = "rbxassetid://10723404691",
					["lucide-grape"] = "rbxassetid://10723404822",
					["lucide-grid"] = "rbxassetid://10723404936",
					["lucide-grip-horizontal"] = "rbxassetid://10723405089",
					["lucide-grip-vertical"] = "rbxassetid://10723405236",
					["lucide-hammer"] = "rbxassetid://10723405360",
					["lucide-hand"] = "rbxassetid://10723405649",
					["lucide-hand-metal"] = "rbxassetid://10723405508",
					["lucide-hard-drive"] = "rbxassetid://10723405749",
					["lucide-hard-hat"] = "rbxassetid://10723405859",
					["lucide-hash"] = "rbxassetid://10723405975",
					["lucide-haze"] = "rbxassetid://10723406078",
					["lucide-headphones"] = "rbxassetid://10723406165",
					["lucide-heart"] = "rbxassetid://10723406885",
					["lucide-heart-crack"] = "rbxassetid://10723406299",
					["lucide-heart-handshake"] = "rbxassetid://10723406480",
					["lucide-heart-off"] = "rbxassetid://10723406662",
					["lucide-heart-pulse"] = "rbxassetid://10723406795",
					["lucide-help-circle"] = "rbxassetid://10723406988",
					["lucide-hexagon"] = "rbxassetid://10723407092",
					["lucide-highlighter"] = "rbxassetid://10723407192",
					["lucide-history"] = "rbxassetid://10723407335",
					["lucide-home"] = "rbxassetid://10723407389",
					["lucide-hourglass"] = "rbxassetid://10723407498",
					["lucide-ice-cream"] = "rbxassetid://10723414308",
					["lucide-image"] = "rbxassetid://10723415040",
					["lucide-image-minus"] = "rbxassetid://10723414487",
					["lucide-image-off"] = "rbxassetid://10723414677",
					["lucide-image-plus"] = "rbxassetid://10723414827",
					["lucide-import"] = "rbxassetid://10723415205",
					["lucide-inbox"] = "rbxassetid://10723415335",
					["lucide-indent"] = "rbxassetid://10723415494",
					["lucide-indian-rupee"] = "rbxassetid://10723415642",
					["lucide-infinity"] = "rbxassetid://10723415766",
					["lucide-info"] = "rbxassetid://10723415903",
					["lucide-inspect"] = "rbxassetid://10723416057",
					["lucide-italic"] = "rbxassetid://10723416195",
					["lucide-japanese-yen"] = "rbxassetid://10723416363",
					["lucide-joystick"] = "rbxassetid://10723416527",
					["lucide-key"] = "rbxassetid://10723416652",
					["lucide-keyboard"] = "rbxassetid://10723416765",
					["lucide-lamp"] = "rbxassetid://10723417513",
					["lucide-lamp-ceiling"] = "rbxassetid://10723416922",
					["lucide-lamp-desk"] = "rbxassetid://10723417016",
					["lucide-lamp-floor"] = "rbxassetid://10723417131",
					["lucide-lamp-wall-down"] = "rbxassetid://10723417240",
					["lucide-lamp-wall-up"] = "rbxassetid://10723417356",
					["lucide-landmark"] = "rbxassetid://10723417608",
					["lucide-languages"] = "rbxassetid://10723417703",
					["lucide-laptop"] = "rbxassetid://10723423881",
					["lucide-laptop-2"] = "rbxassetid://10723417797",
					["lucide-lasso"] = "rbxassetid://10723424235",
					["lucide-lasso-select"] = "rbxassetid://10723424058",
					["lucide-laugh"] = "rbxassetid://10723424372",
					["lucide-layers"] = "rbxassetid://10723424505",
					["lucide-layout"] = "rbxassetid://10723425376",
					["lucide-layout-dashboard"] = "rbxassetid://10723424646",
					["lucide-layout-grid"] = "rbxassetid://10723424838",
					["lucide-layout-list"] = "rbxassetid://10723424963",
					["lucide-layout-template"] = "rbxassetid://10723425187",
					["lucide-leaf"] = "rbxassetid://10723425539",
					["lucide-library"] = "rbxassetid://10723425615",
					["lucide-life-buoy"] = "rbxassetid://10723425685",
					["lucide-lightbulb"] = "rbxassetid://10723425852",
					["lucide-lightbulb-off"] = "rbxassetid://10723425762",
					["lucide-line-chart"] = "rbxassetid://10723426393",
					["lucide-link"] = "rbxassetid://10723426722",
					["lucide-link-2"] = "rbxassetid://10723426595",
					["lucide-link-2-off"] = "rbxassetid://10723426513",
					["lucide-list"] = "rbxassetid://10723433811",
					["lucide-list-checks"] = "rbxassetid://10734884548",
					["lucide-list-end"] = "rbxassetid://10723426886",
					["lucide-list-minus"] = "rbxassetid://10723426986",
					["lucide-list-music"] = "rbxassetid://10723427081",
					["lucide-list-ordered"] = "rbxassetid://10723427199",
					["lucide-list-plus"] = "rbxassetid://10723427334",
					["lucide-list-start"] = "rbxassetid://10723427494",
					["lucide-list-video"] = "rbxassetid://10723427619",
					["lucide-list-x"] = "rbxassetid://10723433655",
					["lucide-loader"] = "rbxassetid://10723434070",
					["lucide-loader-2"] = "rbxassetid://10723433935",
					["lucide-locate"] = "rbxassetid://10723434557",
					["lucide-locate-fixed"] = "rbxassetid://10723434236",
					["lucide-locate-off"] = "rbxassetid://10723434379",
					["lucide-lock"] = "rbxassetid://10723434711",
					["lucide-log-in"] = "rbxassetid://10723434830",
					["lucide-log-out"] = "rbxassetid://10723434906",
					["lucide-luggage"] = "rbxassetid://10723434993",
					["lucide-magnet"] = "rbxassetid://10723435069",
					["lucide-mail"] = "rbxassetid://10734885430",
					["lucide-mail-check"] = "rbxassetid://10723435182",
					["lucide-mail-minus"] = "rbxassetid://10723435261",
					["lucide-mail-open"] = "rbxassetid://10723435342",
					["lucide-mail-plus"] = "rbxassetid://10723435443",
					["lucide-mail-question"] = "rbxassetid://10723435515",
					["lucide-mail-search"] = "rbxassetid://10734884739",
					["lucide-mail-warning"] = "rbxassetid://10734885015",
					["lucide-mail-x"] = "rbxassetid://10734885247",
					["lucide-mails"] = "rbxassetid://10734885614",
					["lucide-map"] = "rbxassetid://10734886202",
					["lucide-map-pin"] = "rbxassetid://10734886004",
					["lucide-map-pin-off"] = "rbxassetid://10734885803",
					["lucide-maximize"] = "rbxassetid://10734886735",
					["lucide-maximize-2"] = "rbxassetid://10734886496",
					["lucide-medal"] = "rbxassetid://10734887072",
					["lucide-megaphone"] = "rbxassetid://10734887454",
					["lucide-megaphone-off"] = "rbxassetid://10734887311",
					["lucide-meh"] = "rbxassetid://10734887603",
					["lucide-menu"] = "rbxassetid://10734887784",
					["lucide-message-circle"] = "rbxassetid://10734888000",
					["lucide-message-square"] = "rbxassetid://10734888228",
					["lucide-mic"] = "rbxassetid://10734888864",
					["lucide-mic-2"] = "rbxassetid://10734888430",
					["lucide-mic-off"] = "rbxassetid://10734888646",
					["lucide-microscope"] = "rbxassetid://10734889106",
					["lucide-microwave"] = "rbxassetid://10734895076",
					["lucide-milestone"] = "rbxassetid://10734895310",
					["lucide-minimize"] = "rbxassetid://10734895698",
					["lucide-minimize-2"] = "rbxassetid://10734895530",
					["lucide-minus"] = "rbxassetid://10734896206",
					["lucide-minus-circle"] = "rbxassetid://10734895856",
					["lucide-minus-square"] = "rbxassetid://10734896029",
					["lucide-monitor"] = "rbxassetid://10734896881",
					["lucide-monitor-off"] = "rbxassetid://10734896360",
					["lucide-monitor-speaker"] = "rbxassetid://10734896512",
					["lucide-moon"] = "rbxassetid://10734897102",
					["lucide-more-horizontal"] = "rbxassetid://10734897250",
					["lucide-more-vertical"] = "rbxassetid://10734897387",
					["lucide-mountain"] = "rbxassetid://10734897956",
					["lucide-mountain-snow"] = "rbxassetid://10734897665",
					["lucide-mouse"] = "rbxassetid://10734898592",
					["lucide-mouse-pointer"] = "rbxassetid://10734898476",
					["lucide-mouse-pointer-2"] = "rbxassetid://10734898194",
					["lucide-mouse-pointer-click"] = "rbxassetid://10734898355",
					["lucide-move"] = "rbxassetid://10734900011",
					["lucide-move-3d"] = "rbxassetid://10734898756",
					["lucide-move-diagonal"] = "rbxassetid://10734899164",
					["lucide-move-diagonal-2"] = "rbxassetid://10734898934",
					["lucide-move-horizontal"] = "rbxassetid://10734899414",
					["lucide-move-vertical"] = "rbxassetid://10734899821",
					["lucide-music"] = "rbxassetid://10734905958",
					["lucide-music-2"] = "rbxassetid://10734900215",
					["lucide-music-3"] = "rbxassetid://10734905665",
					["lucide-music-4"] = "rbxassetid://10734905823",
					["lucide-navigation"] = "rbxassetid://10734906744",
					["lucide-navigation-2"] = "rbxassetid://10734906332",
					["lucide-navigation-2-off"] = "rbxassetid://10734906144",
					["lucide-navigation-off"] = "rbxassetid://10734906580",
					["lucide-network"] = "rbxassetid://10734906975",
					["lucide-newspaper"] = "rbxassetid://10734907168",
					["lucide-octagon"] = "rbxassetid://10734907361",
					["lucide-option"] = "rbxassetid://10734907649",
					["lucide-outdent"] = "rbxassetid://10734907933",
					["lucide-package"] = "rbxassetid://10734909540",
					["lucide-package-2"] = "rbxassetid://10734908151",
					["lucide-package-check"] = "rbxassetid://10734908384",
					["lucide-package-minus"] = "rbxassetid://10734908626",
					["lucide-package-open"] = "rbxassetid://10734908793",
					["lucide-package-plus"] = "rbxassetid://10734909016",
					["lucide-package-search"] = "rbxassetid://10734909196",
					["lucide-package-x"] = "rbxassetid://10734909375",
					["lucide-paint-bucket"] = "rbxassetid://10734909847",
					["lucide-paintbrush"] = "rbxassetid://10734910187",
					["lucide-paintbrush-2"] = "rbxassetid://10734910030",
					["lucide-palette"] = "rbxassetid://10734910430",
					["lucide-palmtree"] = "rbxassetid://10734910680",
					["lucide-paperclip"] = "rbxassetid://10734910927",
					["lucide-party-popper"] = "rbxassetid://10734918735",
					["lucide-pause"] = "rbxassetid://10734919336",
					["lucide-pause-circle"] = "rbxassetid://10735024209",
					["lucide-pause-octagon"] = "rbxassetid://10734919143",
					["lucide-pen-tool"] = "rbxassetid://10734919503",
					["lucide-pencil"] = "rbxassetid://10734919691",
					["lucide-percent"] = "rbxassetid://10734919919",
					["lucide-person-standing"] = "rbxassetid://10734920149",
					["lucide-phone"] = "rbxassetid://10734921524",
					["lucide-phone-call"] = "rbxassetid://10734920305",
					["lucide-phone-forwarded"] = "rbxassetid://10734920508",
					["lucide-phone-incoming"] = "rbxassetid://10734920694",
					["lucide-phone-missed"] = "rbxassetid://10734920845",
					["lucide-phone-off"] = "rbxassetid://10734921077",
					["lucide-phone-outgoing"] = "rbxassetid://10734921288",
					["lucide-pie-chart"] = "rbxassetid://10734921727",
					["lucide-piggy-bank"] = "rbxassetid://10734921935",
					["lucide-pin"] = "rbxassetid://10734922324",
					["lucide-pin-off"] = "rbxassetid://10734922180",
					["lucide-pipette"] = "rbxassetid://10734922497",
					["lucide-pizza"] = "rbxassetid://10734922774",
					["lucide-plane"] = "rbxassetid://10734922971",
					["lucide-play"] = "rbxassetid://10734923549",
					["lucide-play-circle"] = "rbxassetid://10734923214",
					["lucide-plus"] = "rbxassetid://10734924532",
					["lucide-plus-circle"] = "rbxassetid://10734923868",
					["lucide-plus-square"] = "rbxassetid://10734924219",
					["lucide-podcast"] = "rbxassetid://10734929553",
					["lucide-pointer"] = "rbxassetid://10734929723",
					["lucide-pound-sterling"] = "rbxassetid://10734929981",
					["lucide-power"] = "rbxassetid://10734930466",
					["lucide-power-off"] = "rbxassetid://10734930257",
					["lucide-printer"] = "rbxassetid://10734930632",
					["lucide-puzzle"] = "rbxassetid://10734930886",
					["lucide-quote"] = "rbxassetid://10734931234",
					["lucide-radio"] = "rbxassetid://10734931596",
					["lucide-radio-receiver"] = "rbxassetid://10734931402",
					["lucide-rectangle-horizontal"] = "rbxassetid://10734931777",
					["lucide-rectangle-vertical"] = "rbxassetid://10734932081",
					["lucide-recycle"] = "rbxassetid://10734932295",
					["lucide-redo"] = "rbxassetid://10734932822",
					["lucide-redo-2"] = "rbxassetid://10734932586",
					["lucide-refresh-ccw"] = "rbxassetid://10734933056",
					["lucide-refresh-cw"] = "rbxassetid://10734933222",
					["lucide-refrigerator"] = "rbxassetid://10734933465",
					["lucide-regex"] = "rbxassetid://10734933655",
					["lucide-repeat"] = "rbxassetid://10734933966",
					["lucide-repeat-1"] = "rbxassetid://10734933826",
					["lucide-reply"] = "rbxassetid://10734934252",
					["lucide-reply-all"] = "rbxassetid://10734934132",
					["lucide-rewind"] = "rbxassetid://10734934347",
					["lucide-rocket"] = "rbxassetid://10734934585",
					["lucide-rocking-chair"] = "rbxassetid://10734939942",
					["lucide-rotate-3d"] = "rbxassetid://10734940107",
					["lucide-rotate-ccw"] = "rbxassetid://10734940376",
					["lucide-rotate-cw"] = "rbxassetid://10734940654",
					["lucide-rss"] = "rbxassetid://10734940825",
					["lucide-ruler"] = "rbxassetid://10734941018",
					["lucide-russian-ruble"] = "rbxassetid://10734941199",
					["lucide-sailboat"] = "rbxassetid://10734941354",
					["lucide-save"] = "rbxassetid://10734941499",
					["lucide-scale"] = "rbxassetid://10734941912",
					["lucide-scale-3d"] = "rbxassetid://10734941739",
					["lucide-scaling"] = "rbxassetid://10734942072",
					["lucide-scan"] = "rbxassetid://10734942565",
					["lucide-scan-face"] = "rbxassetid://10734942198",
					["lucide-scan-line"] = "rbxassetid://10734942351",
					["lucide-scissors"] = "rbxassetid://10734942778",
					["lucide-screen-share"] = "rbxassetid://10734943193",
					["lucide-screen-share-off"] = "rbxassetid://10734942967",
					["lucide-scroll"] = "rbxassetid://10734943448",
					["lucide-search"] = "rbxassetid://10734943674",
					["lucide-send"] = "rbxassetid://10734943902",
					["lucide-separator-horizontal"] = "rbxassetid://10734944115",
					["lucide-separator-vertical"] = "rbxassetid://10734944326",
					["lucide-server"] = "rbxassetid://10734949856",
					["lucide-server-cog"] = "rbxassetid://10734944444",
					["lucide-server-crash"] = "rbxassetid://10734944554",
					["lucide-server-off"] = "rbxassetid://10734944668",
					["lucide-settings"] = "rbxassetid://10734950309",
					["lucide-settings-2"] = "rbxassetid://10734950020",
					["lucide-share"] = "rbxassetid://10734950813",
					["lucide-share-2"] = "rbxassetid://10734950553",
					["lucide-sheet"] = "rbxassetid://10734951038",
					["lucide-shield"] = "rbxassetid://10734951847",
					["lucide-shield-alert"] = "rbxassetid://10734951173",
					["lucide-shield-check"] = "rbxassetid://10734951367",
					["lucide-shield-close"] = "rbxassetid://10734951535",
					["lucide-shield-off"] = "rbxassetid://10734951684",
					["lucide-shirt"] = "rbxassetid://10734952036",
					["lucide-shopping-bag"] = "rbxassetid://10734952273",
					["lucide-shopping-cart"] = "rbxassetid://10734952479",
					["lucide-shovel"] = "rbxassetid://10734952773",
					["lucide-shower-head"] = "rbxassetid://10734952942",
					["lucide-shrink"] = "rbxassetid://10734953073",
					["lucide-shrub"] = "rbxassetid://10734953241",
					["lucide-shuffle"] = "rbxassetid://10734953451",
					["lucide-sidebar"] = "rbxassetid://10734954301",
					["lucide-sidebar-close"] = "rbxassetid://10734953715",
					["lucide-sidebar-open"] = "rbxassetid://10734954000",
					["lucide-sigma"] = "rbxassetid://10734954538",
					["lucide-signal"] = "rbxassetid://10734961133",
					["lucide-signal-high"] = "rbxassetid://10734954807",
					["lucide-signal-low"] = "rbxassetid://10734955080",
					["lucide-signal-medium"] = "rbxassetid://10734955336",
					["lucide-signal-zero"] = "rbxassetid://10734960878",
					["lucide-siren"] = "rbxassetid://10734961284",
					["lucide-skip-back"] = "rbxassetid://10734961526",
					["lucide-skip-forward"] = "rbxassetid://10734961809",
					["lucide-skull"] = "rbxassetid://10734962068",
					["lucide-slack"] = "rbxassetid://10734962339",
					["lucide-slash"] = "rbxassetid://10734962600",
					["lucide-slice"] = "rbxassetid://10734963024",
					["lucide-sliders"] = "rbxassetid://10734963400",
					["lucide-sliders-horizontal"] = "rbxassetid://10734963191",
					["lucide-smartphone"] = "rbxassetid://10734963940",
					["lucide-smartphone-charging"] = "rbxassetid://10734963671",
					["lucide-smile"] = "rbxassetid://10734964441",
					["lucide-smile-plus"] = "rbxassetid://10734964188",
					["lucide-snowflake"] = "rbxassetid://10734964600",
					["lucide-sofa"] = "rbxassetid://10734964852",
					["lucide-sort-asc"] = "rbxassetid://10734965115",
					["lucide-sort-desc"] = "rbxassetid://10734965287",
					["lucide-speaker"] = "rbxassetid://10734965419",
					["lucide-sprout"] = "rbxassetid://10734965572",
					["lucide-square"] = "rbxassetid://10734965702",
					["lucide-star"] = "rbxassetid://10734966248",
					["lucide-star-half"] = "rbxassetid://10734965897",
					["lucide-star-off"] = "rbxassetid://10734966097",
					["lucide-stethoscope"] = "rbxassetid://10734966384",
					["lucide-sticker"] = "rbxassetid://10734972234",
					["lucide-sticky-note"] = "rbxassetid://10734972463",
					["lucide-stop-circle"] = "rbxassetid://10734972621",
					["lucide-stretch-horizontal"] = "rbxassetid://10734972862",
					["lucide-stretch-vertical"] = "rbxassetid://10734973130",
					["lucide-strikethrough"] = "rbxassetid://10734973290",
					["lucide-subscript"] = "rbxassetid://10734973457",
					["lucide-sun"] = "rbxassetid://10734974297",
					["lucide-sun-dim"] = "rbxassetid://10734973645",
					["lucide-sun-medium"] = "rbxassetid://10734973778",
					["lucide-sun-moon"] = "rbxassetid://10734973999",
					["lucide-sun-snow"] = "rbxassetid://10734974130",
					["lucide-sunrise"] = "rbxassetid://10734974522",
					["lucide-sunset"] = "rbxassetid://10734974689",
					["lucide-superscript"] = "rbxassetid://10734974850",
					["lucide-swiss-franc"] = "rbxassetid://10734975024",
					["lucide-switch-camera"] = "rbxassetid://10734975214",
					["lucide-sword"] = "rbxassetid://10734975486",
					["lucide-swords"] = "rbxassetid://10734975692",
					["lucide-syringe"] = "rbxassetid://10734975932",
					["lucide-table"] = "rbxassetid://10734976230",
					["lucide-table-2"] = "rbxassetid://10734976097",
					["lucide-tablet"] = "rbxassetid://10734976394",
					["lucide-tag"] = "rbxassetid://10734976528",
					["lucide-tags"] = "rbxassetid://10734976739",
					["lucide-target"] = "rbxassetid://10734977012",
					["lucide-tent"] = "rbxassetid://10734981750",
					["lucide-terminal"] = "rbxassetid://10734982144",
					["lucide-terminal-square"] = "rbxassetid://10734981995",
					["lucide-text-cursor"] = "rbxassetid://10734982395",
					["lucide-text-cursor-input"] = "rbxassetid://10734982297",
					["lucide-thermometer"] = "rbxassetid://10734983134",
					["lucide-thermometer-snowflake"] = "rbxassetid://10734982571",
					["lucide-thermometer-sun"] = "rbxassetid://10734982771",
					["lucide-thumbs-down"] = "rbxassetid://10734983359",
					["lucide-thumbs-up"] = "rbxassetid://10734983629",
					["lucide-ticket"] = "rbxassetid://10734983868",
					["lucide-timer"] = "rbxassetid://10734984606",
					["lucide-timer-off"] = "rbxassetid://10734984138",
					["lucide-timer-reset"] = "rbxassetid://10734984355",
					["lucide-toggle-left"] = "rbxassetid://10734984834",
					["lucide-toggle-right"] = "rbxassetid://10734985040",
					["lucide-tornado"] = "rbxassetid://10734985247",
					["lucide-toy-brick"] = "rbxassetid://10747361919",
					["lucide-train"] = "rbxassetid://10747362105",
					["lucide-trash"] = "rbxassetid://10747362393",
					["lucide-trash-2"] = "rbxassetid://10747362241",
					["lucide-tree-deciduous"] = "rbxassetid://10747362534",
					["lucide-tree-pine"] = "rbxassetid://10747362748",
					["lucide-trees"] = "rbxassetid://10747363016",
					["lucide-trending-down"] = "rbxassetid://10747363205",
					["lucide-trending-up"] = "rbxassetid://10747363465",
					["lucide-triangle"] = "rbxassetid://10747363621",
					["lucide-trophy"] = "rbxassetid://10747363809",
					["lucide-truck"] = "rbxassetid://10747364031",
					["lucide-tv"] = "rbxassetid://10747364593",
					["lucide-tv-2"] = "rbxassetid://10747364302",
					["lucide-type"] = "rbxassetid://10747364761",
					["lucide-umbrella"] = "rbxassetid://10747364971",
					["lucide-underline"] = "rbxassetid://10747365191",
					["lucide-undo"] = "rbxassetid://10747365484",
					["lucide-undo-2"] = "rbxassetid://10747365359",
					["lucide-unlink"] = "rbxassetid://10747365771",
					["lucide-unlink-2"] = "rbxassetid://10747397871",
					["lucide-unlock"] = "rbxassetid://10747366027",
					["lucide-upload"] = "rbxassetid://10747366434",
					["lucide-upload-cloud"] = "rbxassetid://10747366266",
					["lucide-usb"] = "rbxassetid://10747366606",
					["lucide-user"] = "rbxassetid://10747373176",
					["lucide-user-check"] = "rbxassetid://10747371901",
					["lucide-user-cog"] = "rbxassetid://10747372167",
					["lucide-user-minus"] = "rbxassetid://10747372346",
					["lucide-user-plus"] = "rbxassetid://10747372702",
					["lucide-user-x"] = "rbxassetid://10747372992",
					["lucide-users"] = "rbxassetid://10747373426",
					["lucide-utensils"] = "rbxassetid://10747373821",
					["lucide-utensils-crossed"] = "rbxassetid://10747373629",
					["lucide-venetian-mask"] = "rbxassetid://10747374003",
					["lucide-verified"] = "rbxassetid://10747374131",
					["lucide-vibrate"] = "rbxassetid://10747374489",
					["lucide-vibrate-off"] = "rbxassetid://10747374269",
					["lucide-video"] = "rbxassetid://10747374938",
					["lucide-video-off"] = "rbxassetid://10747374721",
					["lucide-view"] = "rbxassetid://10747375132",
					["lucide-voicemail"] = "rbxassetid://10747375281",
					["lucide-volume"] = "rbxassetid://10747376008",
					["lucide-volume-1"] = "rbxassetid://10747375450",
					["lucide-volume-2"] = "rbxassetid://10747375679",
					["lucide-volume-x"] = "rbxassetid://10747375880",
					["lucide-wallet"] = "rbxassetid://10747376205",
					["lucide-wand"] = "rbxassetid://10747376565",
					["lucide-wand-2"] = "rbxassetid://10747376349",
					["lucide-watch"] = "rbxassetid://10747376722",
					["lucide-waves"] = "rbxassetid://10747376931",
					["lucide-webcam"] = "rbxassetid://10747381992",
					["lucide-wifi"] = "rbxassetid://10747382504",
					["lucide-wifi-off"] = "rbxassetid://10747382268",
					["lucide-wind"] = "rbxassetid://10747382750",
					["lucide-wrap-text"] = "rbxassetid://10747383065",
					["lucide-wrench"] = "rbxassetid://10747383470",
					["lucide-x"] = "rbxassetid://10747384394",
					["lucide-x-circle"] = "rbxassetid://10747383819",
					["lucide-x-octagon"] = "rbxassetid://10747384037",
					["lucide-x-square"] = "rbxassetid://10747384217",
					["lucide-zoom-in"] = "rbxassetid://10747384552",
					["lucide-zoom-out"] = "rbxassetid://10747384679",
				},
			}
		end,
		[30] = function()
			local aa, ab, ac, ad, ae = b(30)
			local af = {
				SingleMotor = ac(ab.SingleMotor),
				GroupMotor = ac(ab.GroupMotor),
				Instant = ac(ab.Instant),
				Linear = ac(ab.Linear),
				Spring = ac(ab.Spring),
				isMotor = ac(ab.isMotor),
			}
			return af
		end,
		[31] = function()
			local aa, ab, ac, ad, ae = b(31)
			local af, ag, ah, ai = game:GetService("RunService"), ac(ab.Parent.Signal), function() end, {}
			ai.__index = ai
			function ai.new()
				return setmetatable({ _onStep = ag.new(), _onStart = ag.new(), _onComplete = ag.new() }, ai)
			end
			function ai.onStep(aj, c)
				return aj._onStep:connect(c)
			end
			function ai.onStart(aj, c)
				return aj._onStart:connect(c)
			end
			function ai.onComplete(aj, c)
				return aj._onComplete:connect(c)
			end
			function ai.start(aj)
				if not aj._connection then
					aj._connection = af.RenderStepped:Connect(function(c)
						aj:step(c)
					end)
				end
			end
			function ai.stop(aj)
				if aj._connection then
					aj._connection:Disconnect()
					aj._connection = nil
				end
			end
			ai.destroy = ai.stop
			ai.step = ah
			ai.getValue = ah
			ai.setGoal = ah
			function ai.__tostring(aj)
				return "Motor"
			end
			return ai
		end,
		[32] = function()
			local aa, ab, ac, ad, ae = b(32)
			return function()
				local af, ag = game:GetService("RunService"), ac(ab.Parent.BaseMotor)
				describe("connection management", function()
					local ah = ag.new()
					it("should hook up connections on :start()", function()
						ah:start()
						expect(typeof(ah._connection)).to.equal("RBXScriptConnection")
					end)
					it("should remove connections on :stop() or :destroy()", function()
						ah:stop()
						expect(ah._connection).to.equal(nil)
					end)
				end)
				it("should call :step() with deltaTime", function()
					local ah, ai = (ag.new())
					function ah.step(aj, ...)
						ai = { ... }
						ah:stop()
					end
					ah:start()
					local aj = af.RenderStepped:Wait()
					af.RenderStepped:Wait()
					expect(ai).to.be.ok()
					expect(ai[1]).to.equal(aj)
				end)
			end
		end,
		[33] = function()
			local aa, ab, ac, ad, ae = b(33)
			local af, ag, ah = ac(ab.Parent.BaseMotor), ac(ab.Parent.SingleMotor), ac(ab.Parent.isMotor)
			local ai = setmetatable({}, af)
			ai.__index = ai
			local aj = function(aj)
				if ah(aj) then
					return aj
				end
				local c = typeof(aj)
				if c == "number" then
					return ag.new(aj, false)
				elseif c == "table" then
					return ai.new(aj, false)
				end
				error(("Unable to convert %q to motor; type %s is unsupported"):format(aj, c), 2)
			end
			function ai.new(c, d)
				assert(c, "Missing argument #1: initialValues")
				assert(typeof(c) == "table", "initialValues must be a table!")
				assert(
					not c.step,
					[[initialValues contains disallowed property "step". Did you mean to put a table of values here?]]
				)
				local e = setmetatable(af.new(), ai)
				if d ~= nil then
					e._useImplicitConnections = d
				else
					e._useImplicitConnections = true
				end
				e._complete = true
				e._motors = {}
				for f, g in pairs(c) do
					e._motors[f] = aj(g)
				end
				return e
			end
			function ai.step(c, d)
				if c._complete then
					return true
				end
				local e = true
				for f, g in pairs(c._motors) do
					local h = g:step(d)
					if not h then
						e = false
					end
				end
				c._onStep:fire(c:getValue())
				if e then
					if c._useImplicitConnections then
						c:stop()
					end
					c._complete = true
					c._onComplete:fire()
				end
				return e
			end
			function ai.setGoal(c, d)
				assert(
					not d.step,
					[[goals contains disallowed property "step". Did you mean to put a table of goals here?]]
				)
				c._complete = false
				c._onStart:fire()
				for e, f in pairs(d) do
					local g = assert(c._motors[e], ("Unknown motor for key %s"):format(e))
					g:setGoal(f)
				end
				if c._useImplicitConnections then
					c:start()
				end
			end
			function ai.getValue(c)
				local d = {}
				for e, f in pairs(c._motors) do
					d[e] = f:getValue()
				end
				return d
			end
			function ai.__tostring(c)
				return "Motor(Group)"
			end
			return ai
		end,
		[34] = function()
			local aa, ab, ac, ad, ae = b(34)
			return function()
				local af, ag, ah = ac(ab.Parent.GroupMotor), ac(ab.Parent.Instant), ac(ab.Parent.Spring)
				it("should complete when all child motors are complete", function()
					local ai = af.new({ A = 1, B = 2 }, false)
					expect(ai._complete).to.equal(true)
					ai:setGoal({ A = ag.new(3), B = ah.new(4, { frequency = 7.5, dampingRatio = 1 }) })
					expect(ai._complete).to.equal(false)
					ai:step(1.6666666666666665E-2)
					expect(ai._complete).to.equal(false)
					for aj = 1, 30 do
						ai:step(1.6666666666666665E-2)
					end
					expect(ai._complete).to.equal(true)
				end)
				it("should start when the goal is set", function()
					local ai, aj = af.new({ A = 0 }, false), false
					ai:onStart(function()
						aj = not aj
					end)
					ai:setGoal({ A = ag.new(1) })
					expect(aj).to.equal(true)
					ai:setGoal({ A = ag.new(1) })
					expect(aj).to.equal(false)
				end)
				it("should properly return all values", function()
					local ai = af.new({ A = 1, B = 2 }, false)
					local aj = ai:getValue()
					expect(aj.A).to.equal(1)
					expect(aj.B).to.equal(2)
				end)
				it("should error when a goal is given to GroupMotor.new", function()
					local ai = pcall(function()
						af.new(ag.new(0))
					end)
					expect(ai).to.equal(false)
				end)
				it([[should error when a single goal is provided to GroupMotor:step]], function()
					local ai = pcall(function()
						af.new({ a = 1 }):setGoal(ag.new(0))
					end)
					expect(ai).to.equal(false)
				end)
			end
		end,
		[35] = function()
			local aa, ab, ac, ad, ae = b(35)
			local af = {}
			af.__index = af
			function af.new(ag)
				return setmetatable({ _targetValue = ag }, af)
			end
			function af.step(ag)
				return { complete = true, value = ag._targetValue }
			end
			return af
		end,
		[36] = function()
			local aa, ab, ac, ad, ae = b(36)
			return function()
				local af = ac(ab.Parent.Instant)
				it("should return a completed state with the provided value", function()
					local ag = af.new(1.23)
					local ah = ag:step(0.1, { value = 0, complete = false })
					expect(ah.complete).to.equal(true)
					expect(ah.value).to.equal(1.23)
				end)
			end
		end,
		[37] = function()
			local aa, ab, ac, ad, ae = b(37)
			local af = {}
			af.__index = af
			function af.new(ag, ah)
				assert(ag, "Missing argument #1: targetValue")
				ah = ah or {}
				return setmetatable({ _targetValue = ag, _velocity = ah.velocity or 1 }, af)
			end
			function af.step(ag, ah, ai)
				local aj, c, d = ah.value, ag._velocity, ag._targetValue
				local e = ai * c
				local f = e >= math.abs(d - aj)
				aj = aj + e * (d > aj and 1 or -1)
				if f then
					aj = ag._targetValue
					c = 0
				end
				return { complete = f, value = aj, velocity = c }
			end
			return af
		end,
		[38] = function()
			local aa, ab, ac, ad, ae = b(38)
			return function()
				local af, ag = ac(ab.Parent.SingleMotor), ac(ab.Parent.Linear)
				describe("completed state", function()
					local ah, ai = af.new(0, false), ag.new(1, { velocity = 1 })
					ah:setGoal(ai)
					for aj = 1, 60 do
						ah:step(1.6666666666666665E-2)
					end
					it("should complete", function()
						expect(ah._state.complete).to.equal(true)
					end)
					it("should be exactly the goal value when completed", function()
						expect(ah._state.value).to.equal(1)
					end)
				end)
				describe("uncompleted state", function()
					local ah, ai = af.new(0, false), ag.new(1, { velocity = 1 })
					ah:setGoal(ai)
					for aj = 1, 59 do
						ah:step(1.6666666666666665E-2)
					end
					it("should be uncomplete", function()
						expect(ah._state.complete).to.equal(false)
					end)
				end)
				describe("negative velocity", function()
					local ah, ai = af.new(1, false), ag.new(0, { velocity = 1 })
					ah:setGoal(ai)
					for aj = 1, 60 do
						ah:step(1.6666666666666665E-2)
					end
					it("should complete", function()
						expect(ah._state.complete).to.equal(true)
					end)
					it("should be exactly the goal value when completed", function()
						expect(ah._state.value).to.equal(0)
					end)
				end)
			end
		end,
		[39] = function()
			local aa, ab, ac, ad, ae = b(39)
			local af = {}
			af.__index = af
			function af.new(ag, ah)
				return setmetatable({ signal = ag, connected = true, _handler = ah }, af)
			end
			function af.disconnect(ag)
				if ag.connected then
					ag.connected = false
					for ah, ai in pairs(ag.signal._connections) do
						if ai == ag then
							table.remove(ag.signal._connections, ah)
							return
						end
					end
				end
			end
			local ag = {}
			ag.__index = ag
			function ag.new()
				return setmetatable({ _connections = {}, _threads = {} }, ag)
			end
			function ag.fire(ah, ...)
				for ai, aj in pairs(ah._connections) do
					aj._handler(...)
				end
				for c, d in pairs(ah._threads) do
					coroutine.resume(d, ...)
				end
				ah._threads = {}
			end
			function ag.connect(ah, aj)
				local c = af.new(ah, aj)
				table.insert(ah._connections, c)
				return c
			end
			function ag.wait(ah)
				table.insert(ah._threads, coroutine.running())
				return coroutine.yield()
			end
			return ag
		end,
		[40] = function()
			local aa, ab, ac, ad, ae = b(40)
			return function()
				local af = ac(ab.Parent.Signal)
				it("should invoke all connections, instantly", function()
					local ag, ah, aj = (af.new())
					ag:connect(function(c)
						ah = c
					end)
					ag:connect(function(c)
						aj = c
					end)
					ag:fire("hello")
					expect(ah).to.equal("hello")
					expect(aj).to.equal("hello")
				end)
				it("should return values when :wait() is called", function()
					local ag = af.new()
					spawn(function()
						ag:fire(123, "hello")
					end)
					local ah, aj = ag:wait()
					expect(ah).to.equal(123)
					expect(aj).to.equal("hello")
				end)
				it("should properly handle disconnections", function()
					local ag, ah = af.new(), false
					local aj = ag:connect(function()
						ah = true
					end)
					aj:disconnect()
					ag:fire()
					expect(ah).to.equal(false)
				end)
			end
		end,
		[41] = function()
			local aa, ab, ac, ad, ae = b(41)
			local af = ac(ab.Parent.BaseMotor)
			local ag = setmetatable({}, af)
			ag.__index = ag
			function ag.new(ah, aj)
				assert(ah, "Missing argument #1: initialValue")
				assert(typeof(ah) == "number", "initialValue must be a number!")
				local c = setmetatable(af.new(), ag)
				if aj ~= nil then
					c._useImplicitConnections = aj
				else
					c._useImplicitConnections = true
				end
				c._goal = nil
				c._state = { complete = true, value = ah }
				return c
			end
			function ag.step(ah, aj)
				if ah._state.complete then
					return true
				end
				local c = ah._goal:step(ah._state, aj)
				ah._state = c
				ah._onStep:fire(c.value)
				if c.complete then
					if ah._useImplicitConnections then
						ah:stop()
					end
					ah._onComplete:fire()
				end
				return c.complete
			end
			function ag.getValue(ah)
				return ah._state.value
			end
			function ag.setGoal(ah, aj)
				ah._state.complete = false
				ah._goal = aj
				ah._onStart:fire()
				if ah._useImplicitConnections then
					ah:start()
				end
			end
			function ag.__tostring(ah)
				return "Motor(Single)"
			end
			return ag
		end,
		[42] = function()
			local aa, ab, ac, ad, ae = b(42)
			return function()
				local af, ag = ac(ab.Parent.SingleMotor), ac(ab.Parent.Instant)
				it("should assign new state on step", function()
					local ah = af.new(0, false)
					ah:setGoal(ag.new(5))
					ah:step(1.6666666666666665E-2)
					expect(ah._state.complete).to.equal(true)
					expect(ah._state.value).to.equal(5)
				end)
				it([[should invoke onComplete listeners when the goal is completed]], function()
					local ah, aj = af.new(0, false), false
					ah:onComplete(function()
						aj = true
					end)
					ah:setGoal(ag.new(5))
					ah:step(1.6666666666666665E-2)
					expect(aj).to.equal(true)
				end)
				it("should start when the goal is set", function()
					local ah, aj = af.new(0, false), false
					ah:onStart(function()
						aj = not aj
					end)
					ah:setGoal(ag.new(5))
					expect(aj).to.equal(true)
					ah:setGoal(ag.new(5))
					expect(aj).to.equal(false)
				end)
			end
		end,
		[43] = function()
			local aa, ab, ac, ad, ae = b(43)
			local af, ag, ah, aj = 0.001, 0.001, 0.0001, {}
			aj.__index = aj
			function aj.new(c, d)
				assert(c, "Missing argument #1: targetValue")
				d = d or {}
				return setmetatable(
					{ _targetValue = c, _frequency = d.frequency or 4, _dampingRatio = d.dampingRatio or 1 },
					aj
				)
			end
			function aj.step(c, d, e)
				local f, g, h, i, j =
					c._dampingRatio, c._frequency * 2 * math.pi, c._targetValue, d.value, d.velocity or 0
				local k, l, m, n = i - h, (math.exp(-f * g * e))
				if f == 1 then
					m = (k * (1 + g * e) + j * e) * l + h
					n = (j * (1 - g * e) - k * (g * g * e)) * l
				elseif f < 1 then
					local o = math.sqrt(1 - f * f)
					local p, s, t = math.cos(g * o * e), (math.sin(g * o * e))
					if o > ah then
						t = s / o
					else
						local u = e * g
						t = u + ((u * u) * (o * o) * (o * o) / 20 - o * o) * (u * u * u) / 6
					end
					local u
					if g * o > ah then
						u = s / (g * o)
					else
						local v = g * o
						u = e + ((e * e) * (v * v) * (v * v) / 20 - v * v) * (e * e * e) / 6
					end
					m = (k * (p + f * t) + j * u) * l + h
					n = (j * (p - t * f) - k * (t * g)) * l
				else
					local o = math.sqrt(f * f - 1)
					local p, s = -g * (f - o), -g * (f + o)
					local t = (j - k * p) / (2 * g * o)
					local u = k - t
					local v, w = u * math.exp(p * e), t * math.exp(s * e)
					m = v + w + h
					n = v * p + w * s
				end
				local o = math.abs(n) < af and math.abs(m - h) < ag
				return { complete = o, value = o and h or m, velocity = n }
			end
			return aj
		end,
		[44] = function()
			local aa, ab, ac, ad, ae = b(44)
			return function()
				local af, ag = ac(ab.Parent.SingleMotor), ac(ab.Parent.Spring)
				describe("completed state", function()
					local ah, aj = af.new(0, false), ag.new(1, { frequency = 2, dampingRatio = 0.75 })
					ah:setGoal(aj)
					for c = 1, 100 do
						ah:step(1.6666666666666665E-2)
					end
					it("should complete", function()
						expect(ah._state.complete).to.equal(true)
					end)
					it("should be exactly the goal value when completed", function()
						expect(ah._state.value).to.equal(1)
					end)
				end)
				it("should inherit velocity", function()
					local ah = af.new(0, false)
					ah._state = { complete = false, value = 0, velocity = -5 }
					local aj = ag.new(1, { frequency = 2, dampingRatio = 1 })
					ah:setGoal(aj)
					ah:step(1.6666666666666665E-2)
					expect(ah._state.velocity < 0).to.equal(true)
				end)
			end
		end,
		[45] = function()
			local aa, ab, ac, ad, ae = b(45)
			local af = function(af)
				local ag = tostring(af):match("^Motor%((.+)%)$")
				if ag then
					return true, ag
				else
					return false
				end
			end
			return af
		end,
		[46] = function()
			local aa, ab, ac, ad, ae = b(46)
			return function()
				local af, ag, ah = ac(ab.Parent.isMotor), ac(ab.Parent.SingleMotor), ac(ab.Parent.GroupMotor)
				local aj, c = ag.new(0), ah.new({})
				it("should properly detect motors", function()
					expect(af(aj)).to.equal(true)
					expect(af(c)).to.equal(true)
				end)
				it("shouldn't detect things that aren't motors", function()
					expect(af({})).to.equal(false)
				end)
				it("should return the proper motor type", function()
					local d, e = af(aj)
					local f, g = af(c)
					expect(e).to.equal("Single")
					expect(g).to.equal("Group")
				end)
			end
		end,
		[47] = function()
			local aa, ab, ac, ad, ae = b(47)
			local af = { Names = { "Dark", "Darker", "Light", "Aqua", "Amethyst", "Rose" } }
			for ag, ah in next, ab:GetChildren() do
				local aj = ac(ah)
				af[aj.Name] = aj
			end
			return af
		end,
		[48] = function()
			local aa, ab, ac, ad, ae = b(48)
			return {
				Name = "Amethyst",
				Accent = Color3.fromRGB(97, 62, 167),
				AcrylicMain = Color3.fromRGB(20, 20, 20),
				AcrylicBorder = Color3.fromRGB(110, 90, 130),
				AcrylicGradient = ColorSequence.new(Color3.fromRGB(85, 57, 139), Color3.fromRGB(40, 25, 65)),
				AcrylicNoise = 0.92,
				TitleBarLine = Color3.fromRGB(95, 75, 110),
				Tab = Color3.fromRGB(160, 140, 180),
				Element = Color3.fromRGB(140, 120, 160),
				ElementBorder = Color3.fromRGB(60, 50, 70),
				InElementBorder = Color3.fromRGB(100, 90, 110),
				ElementTransparency = 0.87,
				ToggleSlider = Color3.fromRGB(140, 120, 160),
				ToggleToggled = Color3.fromRGB(0, 0, 0),
				SliderRail = Color3.fromRGB(140, 120, 160),
				DropdownFrame = Color3.fromRGB(170, 160, 200),
				DropdownHolder = Color3.fromRGB(60, 45, 80),
				DropdownBorder = Color3.fromRGB(50, 40, 65),
				DropdownOption = Color3.fromRGB(140, 120, 160),
				Keybind = Color3.fromRGB(140, 120, 160),
				Input = Color3.fromRGB(140, 120, 160),
				InputFocused = Color3.fromRGB(20, 10, 30),
				InputIndicator = Color3.fromRGB(170, 150, 190),
				Dialog = Color3.fromRGB(60, 45, 80),
				DialogHolder = Color3.fromRGB(45, 30, 65),
				DialogHolderLine = Color3.fromRGB(40, 25, 60),
				DialogButton = Color3.fromRGB(60, 45, 80),
				DialogButtonBorder = Color3.fromRGB(95, 80, 110),
				DialogBorder = Color3.fromRGB(85, 70, 100),
				DialogInput = Color3.fromRGB(70, 55, 85),
				DialogInputLine = Color3.fromRGB(175, 160, 190),
				Text = Color3.fromRGB(240, 240, 240),
				SubText = Color3.fromRGB(170, 170, 170),
				Hover = Color3.fromRGB(140, 120, 160),
				HoverChange = 0.04,
			}
		end,
		[49] = function()
			local aa, ab, ac, ad, ae = b(49)
			return {
				Name = "Aqua",
				Accent = Color3.fromRGB(60, 165, 165),
				AcrylicMain = Color3.fromRGB(20, 20, 20),
				AcrylicBorder = Color3.fromRGB(50, 100, 100),
				AcrylicGradient = ColorSequence.new(Color3.fromRGB(60, 140, 140), Color3.fromRGB(40, 80, 80)),
				AcrylicNoise = 0.92,
				TitleBarLine = Color3.fromRGB(60, 120, 120),
				Tab = Color3.fromRGB(140, 180, 180),
				Element = Color3.fromRGB(110, 160, 160),
				ElementBorder = Color3.fromRGB(40, 70, 70),
				InElementBorder = Color3.fromRGB(80, 110, 110),
				ElementTransparency = 0.84,
				ToggleSlider = Color3.fromRGB(110, 160, 160),
				ToggleToggled = Color3.fromRGB(0, 0, 0),
				SliderRail = Color3.fromRGB(110, 160, 160),
				DropdownFrame = Color3.fromRGB(160, 200, 200),
				DropdownHolder = Color3.fromRGB(40, 80, 80),
				DropdownBorder = Color3.fromRGB(40, 65, 65),
				DropdownOption = Color3.fromRGB(110, 160, 160),
				Keybind = Color3.fromRGB(110, 160, 160),
				Input = Color3.fromRGB(110, 160, 160),
				InputFocused = Color3.fromRGB(20, 10, 30),
				InputIndicator = Color3.fromRGB(130, 170, 170),
				Dialog = Color3.fromRGB(40, 80, 80),
				DialogHolder = Color3.fromRGB(30, 60, 60),
				DialogHolderLine = Color3.fromRGB(25, 50, 50),
				DialogButton = Color3.fromRGB(40, 80, 80),
				DialogButtonBorder = Color3.fromRGB(80, 110, 110),
				DialogBorder = Color3.fromRGB(50, 100, 100),
				DialogInput = Color3.fromRGB(45, 90, 90),
				DialogInputLine = Color3.fromRGB(130, 170, 170),
				Text = Color3.fromRGB(240, 240, 240),
				SubText = Color3.fromRGB(170, 170, 170),
				Hover = Color3.fromRGB(110, 160, 160),
				HoverChange = 0.04,
			}
		end,
		[50] = function()
			local aa, ab, ac, ad, ae = b(50)
			return {
				Name = "Dark",
				Accent = Color3.fromRGB(96, 205, 255),
				AcrylicMain = Color3.fromRGB(60, 60, 60),
				AcrylicBorder = Color3.fromRGB(90, 90, 90),
				AcrylicGradient = ColorSequence.new(Color3.fromRGB(40, 40, 40), Color3.fromRGB(40, 40, 40)),
				AcrylicNoise = 0.9,
				TitleBarLine = Color3.fromRGB(75, 75, 75),
				Tab = Color3.fromRGB(120, 120, 120),
				Element = Color3.fromRGB(120, 120, 120),
				ElementBorder = Color3.fromRGB(35, 35, 35),
				InElementBorder = Color3.fromRGB(90, 90, 90),
				ElementTransparency = 0.87,
				ToggleSlider = Color3.fromRGB(120, 120, 120),
				ToggleToggled = Color3.fromRGB(0, 0, 0),
				SliderRail = Color3.fromRGB(120, 120, 120),
				DropdownFrame = Color3.fromRGB(160, 160, 160),
				DropdownHolder = Color3.fromRGB(45, 45, 45),
				DropdownBorder = Color3.fromRGB(35, 35, 35),
				DropdownOption = Color3.fromRGB(120, 120, 120),
				Keybind = Color3.fromRGB(120, 120, 120),
				Input = Color3.fromRGB(160, 160, 160),
				InputFocused = Color3.fromRGB(10, 10, 10),
				InputIndicator = Color3.fromRGB(150, 150, 150),
				Dialog = Color3.fromRGB(45, 45, 45),
				DialogHolder = Color3.fromRGB(35, 35, 35),
				DialogHolderLine = Color3.fromRGB(30, 30, 30),
				DialogButton = Color3.fromRGB(45, 45, 45),
				DialogButtonBorder = Color3.fromRGB(80, 80, 80),
				DialogBorder = Color3.fromRGB(70, 70, 70),
				DialogInput = Color3.fromRGB(55, 55, 55),
				DialogInputLine = Color3.fromRGB(160, 160, 160),
				Text = Color3.fromRGB(240, 240, 240),
				SubText = Color3.fromRGB(170, 170, 170),
				Hover = Color3.fromRGB(120, 120, 120),
				HoverChange = 0.07,
			}
		end,
		[51] = function()
			local aa, ab, ac, ad, ae = b(51)
			return {
				Name = "Darker",
				Accent = Color3.fromRGB(72, 138, 182),
				AcrylicMain = Color3.fromRGB(30, 30, 30),
				AcrylicBorder = Color3.fromRGB(60, 60, 60),
				AcrylicGradient = ColorSequence.new(Color3.fromRGB(25, 25, 25), Color3.fromRGB(15, 15, 15)),
				AcrylicNoise = 0.94,
				TitleBarLine = Color3.fromRGB(65, 65, 65),
				Tab = Color3.fromRGB(100, 100, 100),
				Element = Color3.fromRGB(70, 70, 70),
				ElementBorder = Color3.fromRGB(25, 25, 25),
				InElementBorder = Color3.fromRGB(55, 55, 55),
				ElementTransparency = 0.82,
				DropdownFrame = Color3.fromRGB(120, 120, 120),
				DropdownHolder = Color3.fromRGB(35, 35, 35),
				DropdownBorder = Color3.fromRGB(25, 25, 25),
				Dialog = Color3.fromRGB(35, 35, 35),
				DialogHolder = Color3.fromRGB(25, 25, 25),
				DialogHolderLine = Color3.fromRGB(20, 20, 20),
				DialogButton = Color3.fromRGB(35, 35, 35),
				DialogButtonBorder = Color3.fromRGB(55, 55, 55),
				DialogBorder = Color3.fromRGB(50, 50, 50),
				DialogInput = Color3.fromRGB(45, 45, 45),
				DialogInputLine = Color3.fromRGB(120, 120, 120),
			}
		end,
		[52] = function()
			local aa, ab, ac, ad, ae = b(52)
			return {
				Name = "Light",
				Accent = Color3.fromRGB(0, 103, 192),
				AcrylicMain = Color3.fromRGB(200, 200, 200),
				AcrylicBorder = Color3.fromRGB(120, 120, 120),
				AcrylicGradient = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255)),
				AcrylicNoise = 0.96,
				TitleBarLine = Color3.fromRGB(160, 160, 160),
				Tab = Color3.fromRGB(90, 90, 90),
				Element = Color3.fromRGB(255, 255, 255),
				ElementBorder = Color3.fromRGB(180, 180, 180),
				InElementBorder = Color3.fromRGB(150, 150, 150),
				ElementTransparency = 0.65,
				ToggleSlider = Color3.fromRGB(40, 40, 40),
				ToggleToggled = Color3.fromRGB(255, 255, 255),
				SliderRail = Color3.fromRGB(40, 40, 40),
				DropdownFrame = Color3.fromRGB(200, 200, 200),
				DropdownHolder = Color3.fromRGB(240, 240, 240),
				DropdownBorder = Color3.fromRGB(200, 200, 200),
				DropdownOption = Color3.fromRGB(150, 150, 150),
				Keybind = Color3.fromRGB(120, 120, 120),
				Input = Color3.fromRGB(200, 200, 200),
				InputFocused = Color3.fromRGB(100, 100, 100),
				InputIndicator = Color3.fromRGB(80, 80, 80),
				Dialog = Color3.fromRGB(255, 255, 255),
				DialogHolder = Color3.fromRGB(240, 240, 240),
				DialogHolderLine = Color3.fromRGB(228, 228, 228),
				DialogButton = Color3.fromRGB(255, 255, 255),
				DialogButtonBorder = Color3.fromRGB(190, 190, 190),
				DialogBorder = Color3.fromRGB(140, 140, 140),
				DialogInput = Color3.fromRGB(250, 250, 250),
				DialogInputLine = Color3.fromRGB(160, 160, 160),
				Text = Color3.fromRGB(0, 0, 0),
				SubText = Color3.fromRGB(40, 40, 40),
				Hover = Color3.fromRGB(50, 50, 50),
				HoverChange = 0.16,
			}
		end,
		[53] = function()
			local aa, ab, ac, ad, ae = b(53)
			return {
				Name = "Rose",
				Accent = Color3.fromRGB(180, 55, 90),
				AcrylicMain = Color3.fromRGB(40, 40, 40),
				AcrylicBorder = Color3.fromRGB(130, 90, 110),
				AcrylicGradient = ColorSequence.new(Color3.fromRGB(190, 60, 135), Color3.fromRGB(165, 50, 70)),
				AcrylicNoise = 0.92,
				TitleBarLine = Color3.fromRGB(140, 85, 105),
				Tab = Color3.fromRGB(180, 140, 160),
				Element = Color3.fromRGB(200, 120, 170),
				ElementBorder = Color3.fromRGB(110, 70, 85),
				InElementBorder = Color3.fromRGB(120, 90, 90),
				ElementTransparency = 0.86,
				ToggleSlider = Color3.fromRGB(200, 120, 170),
				ToggleToggled = Color3.fromRGB(0, 0, 0),
				SliderRail = Color3.fromRGB(200, 120, 170),
				DropdownFrame = Color3.fromRGB(200, 160, 180),
				DropdownHolder = Color3.fromRGB(120, 50, 75),
				DropdownBorder = Color3.fromRGB(90, 40, 55),
				DropdownOption = Color3.fromRGB(200, 120, 170),
				Keybind = Color3.fromRGB(200, 120, 170),
				Input = Color3.fromRGB(200, 120, 170),
				InputFocused = Color3.fromRGB(20, 10, 30),
				InputIndicator = Color3.fromRGB(170, 150, 190),
				Dialog = Color3.fromRGB(120, 50, 75),
				DialogHolder = Color3.fromRGB(95, 40, 60),
				DialogHolderLine = Color3.fromRGB(90, 35, 55),
				DialogButton = Color3.fromRGB(120, 50, 75),
				DialogButtonBorder = Color3.fromRGB(155, 90, 115),
				DialogBorder = Color3.fromRGB(100, 70, 90),
				DialogInput = Color3.fromRGB(135, 55, 80),
				DialogInputLine = Color3.fromRGB(190, 160, 180),
				Text = Color3.fromRGB(240, 240, 240),
				SubText = Color3.fromRGB(170, 170, 170),
				Hover = Color3.fromRGB(200, 120, 170),
				HoverChange = 0.04,
			}
		end,
	}
	do
		local ab, ac, ad, ae, af, ag, ah, aj, c, e, f, g, h, i, j, k =
			task,
			setmetatable,
			error,
			newproxy,
			getmetatable,
			next,
			table,
			unpack,
			coroutine,
			script,
			type,
			require,
			pcall,
			getfenv,
			setfenv,
			rawget
		local l, m, n, o, p, s, t, u, v, w, x =
			ah.insert, ah.remove, ah.freeze or function(l)
				return l
			end, ab and ab.defer or function(l, ...)
				local m = c.create(l)
				c.resume(m, ...)
				return m
			end, "0.0.0-venv", {}, {}, {}, {}, {}, {}
		local y, z =
			{
				GetChildren = function(y)
					local z, A = x[y], {}
					for B in ag, z do
						l(A, B)
					end
					return A
				end,
				FindFirstChild = function(y, z)
					if not z then
						ad("Argument 1 missing or nil", 2)
					end
					for A in ag, x[y] do
						if A.Name == z then
							return A
						end
					end
					return
				end,
				GetFullName = function(y)
					local z, A = y.Name, y.Parent
					while A do
						z = A.Name .. "." .. z
						A = A.Parent
					end
					return "VirtualEnv." .. z
				end,
			}, {}
		for A, B in ag, y do
			z[A] = function(C, ...)
				if not x[C] then
					ad("Expected ':' not '.' calling member function " .. A, 1)
				end
				return B(C, ...)
			end
		end
		local C = function(C, D, E)
			local F, G, H, I, J =
				ac({}, { __mode = "k" }), function(F)
					ad(F .. " is not a valid (virtual) member of " .. C .. ' "' .. D .. '"', 1)
				end, function(F)
					ad("Unable to assign (virtual) property " .. F .. ". Property is read only", 1)
				end, (ae(true))
			local K = af(I)
			K.__index = function(L, M)
				if M == "ClassName" then
					return C
				elseif M == "Name" then
					return D
				elseif M == "Parent" then
					return E
				elseif C == "StringValue" and M == "Value" then
					return J
				else
					local N = z[M]
					if N then
						return N
					end
				end
				for N in ag, F do
					if N.Name == M then
						return N
					end
				end
				G(M)
			end
			K.__newindex = function(L, M, N)
				if M == "ClassName" then
					H(M)
				elseif M == "Name" then
					D = N
				elseif M == "Parent" then
					if N == I then
						return
					end
					if E ~= nil then
						x[E][I] = nil
					end
					E = N
					if N ~= nil then
						x[N][I] = true
					end
				elseif C == "StringValue" and M == "Value" then
					J = N
				else
					G(M)
				end
			end
			K.__tostring = function()
				return D
			end
			x[I] = F
			if E ~= nil then
				x[E][I] = true
			end
			return I
		end
		local function D(E, F)
			local G, H, I, J = E[1], E[2], E[3], E[4]
			local K = m(I, 1)
			local L = C(H, K, F)
			s[G] = L
			if I then
				for M, N in ag, I do
					L[M] = N
				end
			end
			if J then
				for M, N in ag, J do
					D(N, L)
				end
			end
			return L
		end
		local E = {}
		for F, G in ag, a do
			l(E, D(G))
		end
		for H, I in ag, aa do
			local J = s[H]
			t[J] = I
			local K = J.ClassName
			if K == "LocalScript" or K == "Script" then
				l(v, J)
			end
		end
		local J = function(J)
			local K, L = J.ClassName, u[J]
			if L and K == "ModuleScript" then
				return aj(L)
			end
			local M = t[J]
			if not M then
				return
			end
			if K == "LocalScript" or K == "Script" then
				M()
				return
			else
				local N = { M() }
				u[J] = N
				return aj(N)
			end
		end
		function b(K)
			local L = s[K]
			local M = t[L]
			if not M then
				return
			end
			local N, O, P, Q, R, S, T =
				false, n({
					Version = p,
					Script = e,
					Shared = w,
					GetScript = function()
						return e
					end,
					GetShared = function()
						return w
					end,
				}), L, function(N, ...)
					if x[N] and N.ClassName == "ModuleScript" and t[N] then
						return J(N)
					end
					return g(N, ...)
				end
			local U, V =
				function(U, ...)
					if not N then
						T()
					end
					if f(U) == "number" and U >= 0 then
						if U == 0 then
							return S
						else
							U = U + 1
							local V, W = h(i, U)
							if V and W == R then
								return S
							end
						end
					end
					return i(U, ...)
				end, function(U, V, ...)
					if not N then
						T()
					end
					if f(U) == "number" and U >= 0 then
						if U == 0 then
							return j(S, V)
						else
							U = U + 1
							local W, X = h(i, U)
							if W and X == R then
								return j(S, V)
							end
						end
					end
					return j(U, V, ...)
				end
			function T()
				R = i(0)
				local W = { maui = O, script = P, require = Q, getfenv = U, setfenv = V }
				S = ac({}, {
					__index = function(X, Y)
						local Z = k(S, Y)
						if Z ~= nil then
							return Z
						end
						local _ = W[Y]
						if _ ~= nil then
							return _
						end
						return R[Y]
					end,
				})
				j(M, S)
				N = true
			end
			return O, P, Q, U, V
		end
		for K, L in ag, v do
			o(J, L)
		end
		do
			local M
			for N, O in ag, E do
				if O.ClassName == "ModuleScript" and O.Name == "MainModule" then
					M = O
					break
				end
			end
			if M then
				return J(M)
			end
		end
	end
end

local function CreateFluent(): (any?, string?)
	local Loaded, Library = pcall(LoadUpstream)

	if not Loaded then
		return nil, tostring(Library)
	end

	return AdaptFluent(Library), nil
end

local PendingResume = getgenv().UnnamedScriptResumePending
getgenv().UnnamedScriptResumePending = nil
local StartupOptions = { Resume = PendingResume }
local FarmSettings = table.clone(FarmSettingsDefaults)

for SettingName, SavedSetting in pairs(PendingResume and PendingResume.FarmSettings or {}) do
	FarmSettings[SettingName] = SavedSetting
end

if typeof(FarmSettings.StopKey) == "string" then
	FarmSettings.StopKey = Enum.KeyCode[FarmSettings.StopKey]
end

if typeof(FarmSettings.ToggleKey) == "string" then
	FarmSettings.ToggleKey = Enum.KeyCode[FarmSettings.ToggleKey]
end

type Candidate = {
	Pack: number,
	Position: Vector3,
	Distance: number,
	Health: number,
	Names: { string },
	Models: { Instance },
	Score: number,
	Boss: boolean,
	SpawnObject: boolean,
	Healer: boolean,
	Spawner: boolean,
	Summoned: boolean,
	Immune: boolean,
	Regenerating: boolean,
	Shielded: boolean,
	BossHealthRatio: number,
	MemberCount: number,
	SummonerPack: number?,
}
type Job = {
	QuestId: string?,
	Kind: string,
	World: string?,
	MissionId: string?,
	EnemyId: string?,
	NpcId: string?,
	SpotId: string?,
	CampId: string?,
	MaterialId: string?,
	CurrencyId: string?,
	DropKind: string?,
	DropChance: number?,
	DropAmount: number?,
	RaidId: string?,
	TowerId: string?,
	RaidTier: number?,
}

local function CreateFarmSession(): (any?, string?)
	if game.GameId ~= FarmSettings.UniverseId then
		return nil, "This file targets Anime Champions X (10778033190)"
	end

	if typeof(getgenv) ~= "function" then
		return nil, "Potassium getgenv unavailable"
	end

	local Environment = getgenv()
	local Previous = Environment["Unnamed Script"]

	if typeof(Previous) == "table" and typeof(Previous.UnloadScript) == "function" then
		local PreviousSessionUnloaded, Removed, Message = pcall(Previous.UnloadScript)

		if not PreviousSessionUnloaded or not Removed then
			return nil, "Previous session teardown failed: " .. tostring(Message or Removed)
		end
	end

	local Players = game:GetService("Players")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	local CollectionService = game:GetService("CollectionService")
	local HttpService = game:GetService("HttpService")
	local LocalPlayer = Players.LocalPlayer

	if not LocalPlayer then
		return nil, "LocalPlayer unavailable"
	end

	local ClientServices = ReplicatedStorage:FindFirstChild("Client")

	ClientServices = ClientServices and ClientServices:FindFirstChild("services")
	if not ClientServices then
		return nil, "Anime Champions X client services unavailable"
	end

	local Modules = {}

	local function RequireClientModule(ModuleName: string, Target: Instance?): (any?, string?)
		if not Target or not Target.Parent then
			return nil, "Missing module: " .. ModuleName
		end

		local ClientModuleLoaded, ClientModule = pcall(require, Target)

		if not ClientModuleLoaded then
			return nil, ModuleName .. ": " .. tostring(ClientModule)
		end

		Modules[ModuleName] = ClientModule
		return ClientModule, nil
	end

	local Required = {
		Fusion = ReplicatedStorage.Packages.Fusion,
		Network = ReplicatedStorage.Network,
		World = ReplicatedStorage.Shared.ecs.world,
		Components = ReplicatedStorage.Shared.Components,
		Packs = ReplicatedStorage.Shared.combat.Packs,
		Replicator = ReplicatedStorage.Client.replicator,
		Quests = ReplicatedStorage.Config.Quests,
		QuestLogic = ReplicatedStorage.Shared.QuestLogic,
		QuestGo = ReplicatedStorage.Shared.QuestGo,
		Overworld = ReplicatedStorage.Config.OverworldMode,
		Bosses = ReplicatedStorage.Config.Bosses,
		Missions = ReplicatedStorage.Config.Missions,
		Repairs = ReplicatedStorage.Config.Repairs,
		RepairRules = ReplicatedStorage.Shared.RepairRules,
		Ranking = ReplicatedStorage.Shared.ChampionRanking,
		CharacterClasses = ReplicatedStorage.Config.CharacterClasses,
		ElementConfig = ReplicatedStorage.Config.ElementConfig,
		CharacterDefs = ReplicatedStorage.Shared.CharacterDefs,
		ItemDefs = ReplicatedStorage.Shared.ItemDefs,
		EnemyDrops = ReplicatedStorage.Shared.EnemyDrops,
		LevelConfig = ReplicatedStorage.Config.LevelConfig,
		LevelCap = ReplicatedStorage.Shared.ChampionLevelCap,
		EvolveRules = ReplicatedStorage.Shared.EvolveRules,
		ChampionRules = ReplicatedStorage.Shared.ChampionRules,
		ChampionConfig = ReplicatedStorage.Config.ChampionConfig,
		ShinyRules = ReplicatedStorage.Shared.ShinyTransferRules,
		TraitDefs = ReplicatedStorage.Shared.TraitDefs,
		Recipes = ReplicatedStorage.Config.CraftingRecipes,
		BannerConfig = ReplicatedStorage.Config.BannerConfig,
		RaidRun = ReplicatedStorage.Config.RaidRun,
		TowerMode = ReplicatedStorage.Config.TowerMode,
		RaidRunRules = ReplicatedStorage.Shared.RaidRunRules,
		CombatConfig = ReplicatedStorage.Config.CombatConfig,
		ChestClaimants = ReplicatedStorage.Shared.ChestClaimants,
		QuestItems = ReplicatedStorage.Config.QuestItems,
		PlayerData = ClientServices.ClientDataService,
		Context = ClientServices.ClientQuestContext,
		Abilities = ClientServices.ClientChampionAbilityService,
		Roster = ClientServices.ClientRosterService,
		Lobby = ClientServices.ClientLobbyService,
		Travel = ClientServices.ClientOverworldTravelService,
		Results = ClientServices.ClientMatchResultsService,
		Offers = ClientServices.ClientRaidOfferService,
		Globals = ClientServices.ClientUIService.UIGlobals,
		UI = ClientServices.ClientUIService,
		HubWarp = ClientServices.ClientHubWarpService,
		NpcModels = ReplicatedStorage.Client.npc.NpcModels,
		MilestoneLogic = ReplicatedStorage.Shared.MilestoneLogic,
		DiscoveryRewards = ReplicatedStorage.Shared.DiscoveryRewards,
		SeasonLogic = ReplicatedStorage.Shared.SeasonPassLogic,
		Season = ClientServices.ClientSeasonLiveService,
		Npc = ClientServices.ClientNpcService,
		Dialogue = ClientServices.ClientDialogueService,
		Merchants = ReplicatedStorage.Config.MerchantCatalog,
		Boosts = ClientServices.ClientBoostService,
		Countdown = ReplicatedStorage.Shared.CountdownPack,
	}

	for ModuleName, Target in pairs(Required) do
		local ClientModule, Message = RequireClientModule(ModuleName, Target)

		if not ClientModule then
			return nil, Message
		end
	end

	local Peek = Modules.Fusion.peek

	if Peek(Modules.PlayerData.Status) ~= "ready" then
		local Waiting = coroutine.running()
		local Settled = false
		local Waiter = task.defer(function(): ()
			local PlayerDataLoaded, Error = pcall(Modules.PlayerData.WaitUntilReady)

			if Settled then
				return
			end

			Settled = true
			task.spawn(Waiting, PlayerDataLoaded, Error)
		end)

		task.delay(45, function(): ()
			if Settled then
				return
			end

			Settled = true
			pcall(task.cancel, Waiter)
			task.spawn(Waiting, false, "Data service readiness timed out")
		end)
		local PlayerDataLoaded, Error = coroutine.yield()

		if not PlayerDataLoaded then
			return nil, tostring(Error)
		end
	end

	local Network = Modules.Network
	local World = Modules.World
	local Components = Modules.Components
	local Packs = Modules.Packs
	local SummonActions = {
		[Components.ActionCoffinHatch] = true,
		[Components.ActionSummonCoffin] = true,
		[Components.ActionDeployPhone] = true,
		[Components.ActionEarlyDeployPhone] = true,
		[Components.ActionBackupDeployPhone] = true,
		[Components.ActionSummonReinforcements] = true,
		[Components.ActionQueenAntSummon] = true,
		[Components.ActionCurseKingSummon] = true,
		[Components.ActionCurseSpiritSummon] = true,
	}
	local HealActions = {
		[Components.ActionTeamHeal] = true,
		[Components.ActionHealingJutsu] = true,
		[Components.ActionMedkitThrow] = true,
		[Components.ActionSnakeHeal] = true,
		[Components.ActionKunoichiHeal] = true,
	}
	local State = {
		Enabled = false,
		Destroyed = false,
		Busy = false,
		Recovering = false,
		RetreatUntil = 0,
		RetreatCount = 0,
		RaidRetreats = 0,
		LastRetreatReason = "",
		TeamHealthRatio = nil :: number?,
		AliveChampions = 0,
		FightPack = nil :: number?,
		FightWindowAt = 0,
		FightTeamRatio = 0,
		FightEnemyHealth = 0,
		EncounterTargetAt = 0,
		EncounterReason = "",
		EncounterSwitches = 0,
		ResetCount = 0,
		Status = "Disabled",
		LastError = "",
		StartedAt = 0,
		ElapsedBefore = 0,
		Queued = false,
		Runs = 0,
		LastRun = "",
		ResultSnapshot = nil,
		TowerClaimedRunId = nil,
		LastRaidBaseId = "",
		LastRaidWildcardId = "",
		LastRaidAction = "",
		CardChoice = "",
		DirectorChoice = "",
		DirectorReason = "",
		ProgressionAction = "",
		RaidWins = 0,
		RaidLosses = 0,
		RaidStartedAt = 0,
		LastRaidSeconds = 0,
		ResultReceivedAt = 0,
		RaidChestRequestedAt = 0,
		AdaptiveTier = FarmSettings.RaidTier,
		RaidTierRecords = {},
		RaidTierReviewedAt = 0,
		LastRaidTier = 0,
		ProgressionGoal = nil,
		ProgressionPurchase = nil,
		FailureMemory = {},
		BossReadyAt = {} :: { [string]: number },
		UnavailableUntil = {} :: { [string]: number },
		Orders = 0,
		GoldSpent = 0,
		Pulls = 0,
		MaterialsUsed = 0,
		CurrencyRoute = nil :: Job?,
		CurrencyRouteAt = 0,
		CurrencyEarnedAtStart = 0,
		CurrencyStartedAt = 0,
		CurrencyLastEarned = 0,
		CurrencyLastAt = 0,
		CurrencyRates = {} :: { [string]: { Earned: number, Seconds: number, LastAt: number } },
		CurrencyMissionUntil = {} :: { [string]: number },
		CurrencyMissionRunCount = 0,
		CurrencyReadFailures = {} :: { [string]: boolean },
		MerchantSpent = 0,
		KeyChests = 0,
		RaidChestRequests = 0,
		Target = nil :: Candidate?,
		TargetHealth = 0,
		TargetChangedAt = 0,
		Job = nil :: Job?,
		Connections = {} :: { RBXScriptConnection },
		Cooldowns = {} :: { [string]: number },
		Skipped = {} :: { [number]: number },
		History = {} :: { string },
		Webhook = {
			Pending = {},
			LastMaterialCount = {},
			Sending = false,
			Sent = 0,
			Failed = 0,
			LastError = "",
			NextAt = 0,
			Epoch = 0,
			LastProgressAt = os.clock(),
		},
		Features = {
			Combat = false,
			SmartRetreat = false,
			SmartTarget = false,
			Abilities = false,
			Quests = false,
			Rewards = false,
			Loot = false,
			ContinueRuns = false,
			Repairs = false,
			EquipBest = false,
			Summon = false,
			Feed = false,
			Evolve = false,
			Craft = false,
			Traits = false,
			Ascend = false,
			Shiny = false,
			Dismantle = false,
			Boosters = false,
			Merchant = false,
			ProgressionSpend = false,
			Upgrades = false,
			AutoProgression = false,
		},
		Worker = nil :: thread?,
		Snapshot = {} :: { Candidate },
	}
	local ScriptSession = { FarmSettings = FarmSettings, State = State }
	local Window = nil
	local Fluent = nil
	local ActivityParagraph = nil
	local TowerProgressParagraph = nil
	local ErrorParagraph = nil
	local SessionParagraph = nil
	local DecisionParagraph = nil
	local UpgradeParagraph = nil
	local GoalPurchaseParagraph = nil
	local RaidRecordParagraph = nil
	local MaterialProgressParagraph = nil
	local SpendingParagraph = nil
	local WebhookStatusParagraph = nil
	local CurrencyParagraph = nil
	local IncomeParagraph = nil
	local RetreatStatusParagraph = nil
	local RetreatProfileParagraph = nil
	local EncounterProfileParagraph = nil
	local EncounterTargetParagraph = nil
	local AutomationToggle = nil
	local Toggles = {}
	local SuppressCallbacks = false
	local RetreatProfiles = {
		Conservative = {
			Health = 0.45,
			Resume = 0.85,
			WindowSeconds = 10,
			TeamLoss = 0.12,
			EnemyProgress = 0.06,
			PauseSeconds = 5,
			RaidHealth = 0.35,
			RaidLimit = 2,
			SkipSeconds = 20,
		},
		Balanced = {
			Health = 0.3,
			Resume = 0.75,
			WindowSeconds = 12,
			TeamLoss = 0.2,
			EnemyProgress = 0.05,
			PauseSeconds = 3,
			RaidHealth = 0.25,
			RaidLimit = 1,
			SkipSeconds = 12,
		},
		Aggressive = {
			Health = 0.15,
			Resume = 0.55,
			WindowSeconds = 18,
			TeamLoss = 0.3,
			EnemyProgress = 0.03,
			PauseSeconds = 2,
			RaidHealth = 0.15,
			RaidLimit = 1,
			SkipSeconds = 8,
		},
	}
	local EncounterProfiles = {
		Balanced = {
			FinishHealth = 0.2,
			TeamPressure = 0.45,
			AddCount = 2,
			Radius = 160,
			SwitchSeconds = 1.5,
			Coffins = true,
			Healers = true,
			Summons = true,
		},
		["Boss rush"] = {
			FinishHealth = 1,
			TeamPressure = 0.2,
			AddCount = 99,
			Radius = 100,
			SwitchSeconds = 1,
			Coffins = false,
			Healers = false,
			Summons = false,
		},
		Survival = {
			FinishHealth = 0.1,
			TeamPressure = 0.7,
			AddCount = 1,
			Radius = 220,
			SwitchSeconds = 1,
			Coffins = true,
			Healers = true,
			Summons = true,
		},
	}

	local function ReadRetreatProfile(): any
		if FarmSettings.RetreatPreset ~= "Custom" then
			return RetreatProfiles[FarmSettings.RetreatPreset] or RetreatProfiles.Balanced
		end

		return {
			Health = FarmSettings.RecoveryHealth,
			Resume = math.clamp(math.max(FarmSettings.ResumeHealth, FarmSettings.RecoveryHealth + 0.05), 0, 1),
			WindowSeconds = FarmSettings.RetreatWindowSeconds,
			TeamLoss = FarmSettings.RetreatTeamLoss,
			EnemyProgress = FarmSettings.RetreatEnemyProgress,
			PauseSeconds = FarmSettings.RetreatPauseSeconds,
			RaidHealth = FarmSettings.RaidRetreatHealth,
			RaidLimit = FarmSettings.RaidRetreatLimit,
			SkipSeconds = FarmSettings.RetreatSkipSeconds,
		}
	end

	local function ReadEncounterProfile(): any
		if FarmSettings.EncounterPreset ~= "Custom" then
			return EncounterProfiles[FarmSettings.EncounterPreset] or EncounterProfiles.Balanced
		end

		return {
			FinishHealth = math.clamp(FarmSettings.EncounterFinishHealth, 0, 1),
			TeamPressure = math.clamp(FarmSettings.EncounterTeamPressure, 0, 1),
			AddCount = math.max(1, FarmSettings.EncounterAddCount),
			Radius = math.max(30, FarmSettings.EncounterRadius),
			SwitchSeconds = math.max(0, FarmSettings.EncounterSwitchSeconds),
			Coffins = FarmSettings.EncounterCoffins,
			Healers = FarmSettings.EncounterHealers,
			Summons = FarmSettings.EncounterSummons,
		}
	end

	local function RecordSessionMessage(Message: string): ()
		table.insert(State.History, string.format("%s  %s", os.date("%H:%M:%S"), Message))
		if #State.History > 60 then
			table.remove(State.History, 1)
		end
	end

	local function ReadWebhookMention(EventId: string): (string, string)
		local AllowedMentions = '{"parse":[]}'

		if not table.find(FarmSettings.WebhookPingEvents or {}, EventId) then
			return "", AllowedMentions
		end

		local Mode = FarmSettings.WebhookPingMode
		if Mode == "Everyone" or Mode == "Here" then
			return Mode == "Everyone" and "@everyone " or "@here ", '{"parse":["everyone"]}'
		end

		local Id = Mode == "User" and FarmSettings.WebhookUserId or FarmSettings.WebhookRoleId
		if typeof(Id) ~= "string" or not string.match(Id, "^%d+$") then
			return "", AllowedMentions
		end

		if Mode == "User" then
			return "<@" .. Id .. "> ", '{"parse":[],"users":["' .. Id .. '"]}'
		end

		if Mode == "Role" then
			return "<@&" .. Id .. "> ", '{"parse":[],"roles":["' .. Id .. '"]}'
		end

		return "", AllowedMentions
	end

	local function IsDiscordWebhookUrl(Url: any): boolean
		return typeof(Url) == "string"
			and (
				string.match(Url, "^https://discord%.com/api/webhooks/%d+/%S+$") ~= nil
				or string.match(Url, "^https://discordapp%.com/api/webhooks/%d+/%S+$") ~= nil
			)
	end

	local function SendQueuedWebhooks(): ()
		local Epoch = State.Webhook.Epoch

		while
			#State.Webhook.Pending > 0
			and FarmSettings.WebhookEnabled
			and not State.Destroyed
			and State.Webhook.Epoch == Epoch
		do
			local Notice = table.remove(State.Webhook.Pending, 1)
			local WaitSeconds = math.max(0, State.Webhook.NextAt - os.clock())

			if WaitSeconds > 0 then
				task.wait(WaitSeconds)
			end

			if not FarmSettings.WebhookEnabled or State.Destroyed or State.Webhook.Epoch ~= Epoch then
				break
			end

			local Ping, AllowedMentions = ReadWebhookMention(Notice.EventId)
			local Encoded, MessageJson = pcall(
				HttpService.JSONEncode,
				HttpService,
				string.sub(Ping .. "**" .. Notice.Title .. "**\n" .. Notice.Text, 1, 1900)
			)

			if not Encoded then
				State.Webhook.Failed += 1
				State.Webhook.LastError = "Message could not be encoded: " .. tostring(MessageJson)
				continue
			end

			local Body = '{"content":'
				.. MessageJson
				.. ',"username":"Unnamed Script","allowed_mentions":'
				.. AllowedMentions
				.. "}"

			local Attempts = 0
			local Delivered = false
			while
				Attempts < 3
				and FarmSettings.WebhookEnabled
				and not State.Destroyed
				and State.Webhook.Epoch == Epoch
			do
				Attempts += 1
				local Sent, Reply = pcall(request, {
					Url = FarmSettings.WebhookUrl,
					Method = "POST",
					Headers = { ["Content-Type"] = "application/json" },
					Body = Body,
				})
				local Code = Sent and typeof(Reply) == "table" and Reply.StatusCode or nil

				if Sent and typeof(Reply) == "table" and (Code == 200 or Code == 204) then
					Delivered = true
					break
				end

				if Code == 429 and Attempts < 3 then
					local Decoded, Limit = pcall(HttpService.JSONDecode, HttpService, Reply.Body or "")
					local RetrySeconds = Decoded and typeof(Limit) == "table" and tonumber(Limit.retry_after) or 3

					task.wait(math.clamp(RetrySeconds or 3, 1, 60))
				elseif Attempts < 3 and (not Code or Code >= 500) then
					task.wait(3)
				else
					State.Webhook.LastError = Sent and "Send failed: HTTP " .. tostring(Code or "unknown")
						or "Network request failed"
					break
				end
			end

			State.Webhook.NextAt = os.clock() + math.max(1, FarmSettings.WebhookSeconds or 2)
			if Delivered then
				State.Webhook.Sent += 1
				State.Webhook.LastError = ""
			else
				State.Webhook.Failed += 1
				if State.Webhook.LastError == "" then
					State.Webhook.LastError = "Report could not be delivered"
				end
			end
		end

		State.Webhook.Sending = false
		if #State.Webhook.Pending > 0 and FarmSettings.WebhookEnabled and not State.Destroyed then
			State.Webhook.Sending = true
			task.spawn(SendQueuedWebhooks)
		end
	end

	local function QueueWebhookReport(EventId: string, Title: string, Message: string): (boolean?, string?)
		if not FarmSettings.WebhookEnabled then
			return false, nil
		end

		if EventId ~= "Test" and not (FarmSettings.WebhookEvents or {})[EventId] then
			return false, nil
		end

		if not IsDiscordWebhookUrl(FarmSettings.WebhookUrl) then
			State.Webhook.LastError = "Enter a Discord webhook URL"
			return nil, State.Webhook.LastError
		end

		if typeof(request) ~= "function" then
			State.Webhook.LastError = "Executor request is unavailable"
			return nil, State.Webhook.LastError
		end

		if #State.Webhook.Pending >= 30 then
			State.Webhook.Failed += 1
			State.Webhook.LastError = "Too many reports waiting to send"
			return nil, State.Webhook.LastError
		end

		table.insert(State.Webhook.Pending, {
			EventId = EventId,
			Title = Title,
			Text = string.sub(Message, 1, 1600),
		})
		if not State.Webhook.Sending then
			State.Webhook.Sending = true
			task.spawn(SendQueuedWebhooks)
		end

		return true, nil
	end

	local function SummarizeRunRewards(Snapshot: any): string
		local Rewards = {}

		for _, Reward in ipairs(Snapshot.rewards or {}) do
			if Reward.itemId and Reward.amount then
				table.insert(Rewards, tostring(Reward.amount) .. " " .. tostring(Reward.itemId))
			end
		end

		return #Rewards > 0 and table.concat(Rewards, ", ") or "No listed rewards"
	end

	local RewardTitles = {
		ClaimDailyBonus = "Daily bonus claimed",
		ClaimAllMilestones = "Milestones claimed",
		ClaimAllDiscoveries = "Discoveries claimed",
		ClaimFreeProduct = "Free reward claimed",
		ClaimAllSeasonPass = "Season rewards claimed",
		ClaimSeasonRepeatable = "Season reward claimed",
	}

	local function RecordRunResult(RunCounts: any, Snapshot: any): boolean
		if
			not Snapshot
			or Snapshot.status == "ongoing"
			or typeof(Snapshot.runId) ~= "string"
			or RunCounts.LastRun == Snapshot.runId
		then
			return false
		end

		RunCounts.LastRun = Snapshot.runId
		RunCounts.Runs += 1
		return true
	end

	local function RecordFarmError(Message: string): ()
		local Changed = State.LastError ~= Message

		State.LastError = Message
		RecordSessionMessage(Message)
		if Changed then
			QueueWebhookReport("Errors", "Automation error", Message)
		end
	end

	local function ReadPlayerField(PlayerField: string): any
		local Source = Modules.PlayerData.Fusion[PlayerField]

		return Source and Peek(Source) or nil
	end

	local function FormatRaidRerollBalance(): string
		local InventoryRead, Inventory = pcall(ReadPlayerField, "Items")

		if not InventoryRead or typeof(Inventory) ~= "table" then
			return "Raid medals unavailable | Rerolls unavailable"
		end

		local MedalCount = math.max(0, math.floor(tonumber(Inventory.raid_medal) or 0))
		local TokenCount = math.max(0, math.floor(tonumber(Inventory.trait_tokens) or 0))
		local MerchantRead, RaidMerchant = pcall(Modules.Merchants.get, "RaidMerchant")

		if MerchantRead and typeof(RaidMerchant) == "table" and typeof(RaidMerchant.offers) == "table" then
			for _, Offer in ipairs(RaidMerchant.offers) do
				local Price = tonumber(Offer.price)
				local PackSize = tonumber(Offer.packSize) or 1

				if Offer.itemId == "trait_tokens" and Price and Price > 0 and PackSize > 0 then
					local MedalRerolls = math.floor(MedalCount / Price) * PackSize

					return string.format(
						"Raid medals %d | Rerolls %d owned + %d from medals = %d potential (%d medals for %d)",
						MedalCount,
						TokenCount,
						MedalRerolls,
						TokenCount + MedalRerolls,
						Price,
						PackSize
					)
				end
			end
		end

		return string.format("Raid medals %d | Rerolls %d owned | rate unavailable", MedalCount, TokenCount)
	end

	local function ReadTeamScore(): number
		local Champions = ReadPlayerField("Champions") or {}
		local TeamScore = 0

		for _, Uid in ipairs(ReadPlayerField("EquippedChampions") or {}) do
			local Champion = Champions[Uid]

			if Champion then
				local Ranked, Score = pcall(Modules.Ranking.score, Champion)

				if Ranked and typeof(Score) == "number" then
					TeamScore += Score
				end
			end
		end

		return TeamScore
	end

	local function ObjectiveKey(FarmObjective: Job): string
		return table.concat({
			FarmObjective.Kind,
			FarmObjective.Kind == "mission" and "" or FarmObjective.World or "",
			FarmObjective.MissionId or FarmObjective.EnemyId or FarmObjective.CampId or FarmObjective.RaidId or "",
		}, ":")
	end

	local function RecordObjectiveFailure(FarmObjective: Job, Reason: string): ()
		local Key = ObjectiveKey(FarmObjective)
		local Previous = State.FailureMemory[Key]
		local TeamScore = ReadTeamScore()
		local Improved = Previous and Previous.TeamScore > 0 and TeamScore > Previous.TeamScore * 1.15
		local FailureCount = Improved and 1 or (Previous and Previous.Count or 0) + 1
		local FirstWait = FarmObjective.Kind == "mission" and math.max(900, FarmSettings.FailureWaitSeconds)
			or FarmSettings.FailureWaitSeconds
		local WaitSeconds = math.min(FarmSettings.FailureMaximumSeconds, FirstWait * 2 ^ math.min(FailureCount - 1, 8))

		State.FailureMemory[Key] = {
			Count = FailureCount,
			Until = os.time() + WaitSeconds,
			TeamScore = TeamScore,
			Reason = Reason,
			LastAt = os.time(),
		}
		RecordSessionMessage(string.format("%s paused for %ds: %s", Key, WaitSeconds, Reason))
	end

	local function ObjectivePaused(FarmObjective: Job): (boolean, string?)
		local Key = ObjectiveKey(FarmObjective)
		local Failure = State.FailureMemory[Key]

		if not Failure then
			return false, nil
		end

		if Failure.TeamScore > 0 and ReadTeamScore() > Failure.TeamScore * 1.15 then
			State.FailureMemory[Key] = nil
			return false, nil
		end

		if Failure.Until <= os.time() then
			return false, nil
		end

		return true, Failure.Reason
	end

	local function ClearObjectiveFailure(FarmObjective: Job): ()
		State.FailureMemory[ObjectiveKey(FarmObjective)] = nil
	end

	local function RaidCooldownSeconds(): number
		local EndsAt = ReadPlayerField("RaidCooldownEndsAt")

		if typeof(EndsAt) ~= "number" or EndsAt ~= EndsAt then
			return 0
		end

		return math.max(0, EndsAt - workspace:GetServerTimeNow())
	end

	local function RaidTeamAllowed(RaidOffer: any): boolean
		local Wildcard = Modules.RaidRun.getWildcard(RaidOffer.wildcardId)

		if not Wildcard then
			return false
		end

		local BannedClasses = {}

		for _, Modifier in ipairs(Wildcard.modifiers or {}) do
			if Modifier.kind == "classBan" then
				BannedClasses[Modifier.class] = true
			end
		end

		if not next(BannedClasses) then
			return true
		end

		local Champions = ReadPlayerField("Champions") or {}

		for _, Uid in ipairs(ReadPlayerField("EquippedChampions") or {}) do
			local Champion = Champions[Uid]

			if Champion and BannedClasses[Modules.CharacterDefs.get(Champion.id).class] then
				return false
			end
		end

		return true
	end

	local function ReadRaidChestRewards(BaseId: string, Tier: number): { [string]: number }
		local RewardsRead, Rewards = pcall(Modules.RaidRun.chestAmounts, BaseId, Tier)
		local Amounts = {}

		if not RewardsRead or typeof(Rewards) ~= "table" then
			RecordFarmError("Raid chest estimate: " .. tostring(Rewards))
			return Amounts
		end

		for _, Reward in ipairs(Rewards) do
			if typeof(Reward.itemId) == "string" and typeof(Reward.amount) == "number" then
				Amounts[Reward.itemId] = (Amounts[Reward.itemId] or 0) + Reward.amount
			end
		end

		return Amounts
	end

	local function RaidTierReturn(BaseId: string, Tier: number): number
		if BaseId == "" then
			return 0
		end

		local Rewards = ReadRaidChestRewards(BaseId, Tier)
		local Weights = FarmSettings.RaidRewardWeights
		local Record = State.RaidTierRecords[tostring(Tier)]

		if Record and Record.Wins > 0 and Record.Gems + Record.Medals + Record.TraitTokens > 0 then
			Rewards = {
				gems = Record.Gems > 0 and Record.Gems / Record.Wins or Rewards.gems,
				raid_medal = Record.Medals > 0 and Record.Medals / Record.Wins or Rewards.raid_medal,
				trait_tokens = Record.TraitTokens > 0 and Record.TraitTokens / Record.Wins or Rewards.trait_tokens,
			}
		end

		local RewardScore = (Rewards.gems or 0) * (Weights.Gems or 0)
			+ (Rewards.raid_medal or 0) * (Weights.Medals or 0)
			+ (Rewards.trait_tokens or 0) * (Weights.TraitTokens or 0)
		local Attempts = Record and Record.Attempts or 0
		local Wins = Record and Record.Wins or 0
		local WinChance = (Wins + 1) / (Attempts + 2)
		local AverageSeconds = Attempts > 0 and Record.Seconds / Attempts or 240
		local CycleSeconds = math.max(240, AverageSeconds)

		return RewardScore * WinChance * 3600 / CycleSeconds
	end

	local function SelectRewardTier(BaseId: string, OpenedTier: number): number
		if BaseId == "" then
			return State.AdaptiveTier
		end

		local HighestTier = math.clamp(FarmSettings.RaidTier, 1, OpenedTier)
		local CurrentTier = math.clamp(State.AdaptiveTier, 1, HighestTier)
		local CurrentRecord = State.RaidTierRecords[tostring(CurrentTier)]
		local HigherTier = CurrentTier + 1

		if HigherTier <= HighestTier and CurrentRecord and CurrentRecord.Wins >= 3 then
			local HigherRecord = State.RaidTierRecords[tostring(HigherTier)]
			local Reviewed = not HigherRecord
				or (
					os.time() - (HigherRecord.LastLossAt or 0) >= FarmSettings.RaidReviewSeconds
					and ReadTeamScore() > (HigherRecord.TeamScore or 0) * 1.15
				)

			if Reviewed and os.time() - State.RaidTierReviewedAt >= FarmSettings.RaidReviewSeconds then
				State.RaidTierReviewedAt = os.time()
				return HigherTier
			end
		end

		local BestTier = CurrentTier
		local BestReturn = RaidTierReturn(BaseId, CurrentTier)

		for Tier = math.max(1, CurrentTier - 1), math.min(HighestTier, CurrentTier + 1) do
			local Record = State.RaidTierRecords[tostring(Tier)]

			if Tier > CurrentTier and (not Record or Record.Attempts == 0) then
				continue
			end

			local ReturnPerHour = RaidTierReturn(BaseId, Tier)

			if ReturnPerHour > BestReturn * 1.05 then
				BestTier = Tier
				BestReturn = ReturnPerHour
			end
		end

		return BestTier
	end

	local function RecordRaidTierOutcome(Snapshot: any): ()
		if Snapshot.status ~= "victory" and Snapshot.status ~= "defeat" then
			return
		end

		if typeof(Snapshot.activityId) == "string" then
			local Parsed, Base, ActivityTier = pcall(Modules.RaidRun.parseActivityId, Snapshot.activityId)

			if Parsed and Base and typeof(ActivityTier) == "number" then
				State.LastRaidBaseId = Base.id
				State.LastRaidTier = ActivityTier
			end
		end

		local Tier = State.LastRaidTier > 0 and State.LastRaidTier or State.AdaptiveTier
		local Record = State.RaidTierRecords[tostring(Tier)]
			or {
				Attempts = 0,
				Wins = 0,
				Losses = 0,
				Seconds = 0,
				Gems = 0,
				Medals = 0,
				TraitTokens = 0,
			}
		local Duration = tonumber(Snapshot.clearTimeSeconds) or State.LastRaidSeconds

		Record.Attempts += 1
		Record.Seconds += math.max(1, Duration)
		Record.TeamScore = ReadTeamScore()
		Record.LastAt = os.time()
		if Snapshot.status == "victory" then
			Record.Wins += 1
		elseif Snapshot.status == "defeat" then
			Record.Losses += 1
			Record.LastLossAt = os.time()
		end

		for _, Reward in ipairs(Snapshot.rewards or {}) do
			if Reward.itemId == "gems" then
				Record.Gems += tonumber(Reward.amount) or 0
			elseif Reward.itemId == "raid_medal" then
				Record.Medals += tonumber(Reward.amount) or 0
			elseif Reward.itemId == "trait_tokens" then
				Record.TraitTokens += tonumber(Reward.amount) or 0
			end
		end

		State.RaidTierRecords[tostring(Tier)] = Record
	end

	local function ReservedMaterialCount(MaterialId: string): number
		if FarmSettings.MaterialId == MaterialId then
			return FarmSettings.MaterialTarget
		end

		if FarmSettings.MaterialId == "Selected evolution" then
			local Champion = (ReadPlayerField("Champions") or {})[FarmSettings.Champion]
			local Recipe = Champion and Modules.EvolveRules.recipeFor(Champion.id)

			for _, Requirement in ipairs(Recipe and Recipe.requirements or {}) do
				if Requirement.item_id == MaterialId then
					return Requirement.amount
				end
			end
		end

		return 0
	end

	local function GetGoldReserve(): number
		return math.max(FarmSettings.GoldReserve, ReservedMaterialCount("gold"))
	end

	local function AcquireActionCooldown(ActionName: string, Interval: number): boolean
		local Now = os.clock()

		if Now < (State.Cooldowns[ActionName] or 0) then
			return false
		end

		State.Cooldowns[ActionName] = Now + Interval
		return true
	end

	local function InvokeGameRequest(RemoteName: string, ...: any): (any?, string?)
		local Remote = Network[RemoteName]

		if not Remote or typeof(Remote.InvokeServer) ~= "function" then
			return nil, "Missing remote function: " .. RemoteName
		end

		local RequestCompleted, ServerReply, Message = pcall(Remote.InvokeServer, Remote, ...)

		if not RequestCompleted then
			return nil, RemoteName .. ": " .. tostring(ServerReply)
		end

		if ServerReply == false or ServerReply == nil then
			return nil, RemoteName .. ": " .. tostring(Message or "server declined")
		end

		if typeof(ServerReply) == "table" and ServerReply.success == false then
			return nil, RemoteName .. ": " .. tostring(ServerReply.reason or "server declined")
		end

		if RewardTitles[RemoteName] then
			QueueWebhookReport("Rewards", RewardTitles[RemoteName], "Your rewards were collected")
		end

		return ServerReply, nil
	end

	local function SendGameEvent(RemoteName: string, ...: any): (boolean?, string?)
		local Remote = Network[RemoteName]

		if not Remote or typeof(Remote.FireServer) ~= "function" then
			return nil, "Missing remote event: " .. RemoteName
		end

		local GameEventSent, Message = pcall(Remote.FireServer, Remote, ...)

		if not GameEventSent then
			return nil, RemoteName .. ": " .. tostring(Message)
		end

		return true, nil
	end

	local function FindCharacterRoot(): (BasePart?, string?)
		local Character = LocalPlayer.Character

		if not Character or not Character.Parent then
			return nil, "Waiting for character"
		end

		local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
		local Humanoid = Character:FindFirstChildOfClass("Humanoid")

		if not HumanoidRootPart or not HumanoidRootPart:IsA("BasePart") or not HumanoidRootPart.Parent then
			return nil, "Waiting for HumanoidRootPart"
		end

		if not Humanoid or Humanoid.Health <= 0 then
			return nil, "Waiting for respawn"
		end

		return HumanoidRootPart, nil
	end

	local function ApproachPosition(Position: Vector3, Distance: number): (boolean?, string?)
		local HumanoidRootPart, Message = FindCharacterRoot()

		if not HumanoidRootPart then
			return nil, Message
		end

		local FlatOffset =
			Vector3.new(HumanoidRootPart.Position.X - Position.X, 0, HumanoidRootPart.Position.Z - Position.Z)

		if FlatOffset.Magnitude <= Distance + 2 and math.abs(HumanoidRootPart.Position.Y - Position.Y) < 12 then
			return true, nil
		end

		local Character = LocalPlayer.Character

		if not Character or not Character.Parent or not HumanoidRootPart.Parent then
			return nil, "Character changed"
		end

		local Offset = HumanoidRootPart.Position - Position

		Offset = Vector3.new(Offset.X, 0, Offset.Z)
		local Direction = Offset.Magnitude > 0.1 and Offset.Unit or Vector3.new(0, 0, 1)
		local Destination = Position + Direction * Distance + Vector3.new(0, 3, 0)

		if FarmSettings.Movement == "Walk" then
			local Humanoid = Character:FindFirstChildOfClass("Humanoid")

			if not Humanoid then
				return nil, "Humanoid unavailable"
			end

			local WalkStarted, Error = pcall(Humanoid.MoveTo, Humanoid, Destination)

			if not WalkStarted then
				return nil, tostring(Error)
			end
		else
			local CharacterMoved, Error = pcall(
				Character.PivotTo,
				Character,
				CFrame.lookAt(Destination, Vector3.new(Position.X, Destination.Y, Position.Z))
			)

			if not CharacterMoved then
				return nil, tostring(Error)
			end
		end

		return false, nil
	end

	local function FindInstancePosition(WorldInstance: Instance): Vector3?
		if not WorldInstance.Parent or not WorldInstance:IsDescendantOf(workspace) then
			return nil
		end

		if WorldInstance:IsA("BasePart") then
			return WorldInstance.Position
		end

		if WorldInstance:IsA("Model") then
			return WorldInstance:GetPivot().Position
		end

		return nil
	end

	local function ReadCurrentWorld(): string?
		return LocalPlayer:GetAttribute(Modules.Overworld.CurrentWorldAttribute)
	end

	local function IsInPrivateRun(): boolean
		local Mode = Peek(Modules.Globals.GamemodeId)

		return Mode ~= nil and Mode ~= "overworld"
	end

	local function SetActivityText(Message: string): ()
		State.Status = Message
	end

	local function StopCombatOrders(): ()
		State.Target = nil
		State.Snapshot = {}
		State.FightPack = nil
		State.FightWindowAt = 0
		local GameEventSent, Message = SendGameEvent("RetreatUnits")

		if not GameEventSent then
			RecordFarmError(Message or "Retreat failed")
		end

		local HumanoidRootPart = FindCharacterRoot()
		local Character = LocalPlayer.Character
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

		if HumanoidRootPart and Humanoid and Humanoid.Parent then
			local Moved, Error = pcall(Humanoid.MoveTo, Humanoid, HumanoidRootPart.Position)

			if not Moved then
				RecordFarmError(tostring(Error))
			end
		end
	end

	local function BeginRetreat(Target: Candidate?, Reason: string): boolean
		if not State.Features.SmartRetreat or State.Recovering or os.clock() < State.RetreatUntil then
			return false
		end

		local PrivateRun = IsInPrivateRun()
		local Profile = ReadRetreatProfile()

		if PrivateRun and State.RaidRetreats >= Profile.RaidLimit then
			return false
		end

		if Target and not PrivateRun then
			State.Skipped[Target.Pack] = os.clock() + Profile.SkipSeconds
		end

		State.RetreatUntil = os.clock() + Profile.PauseSeconds
		State.Recovering = not PrivateRun
		State.FightWindowAt = 0
		State.RetreatCount += 1
		if PrivateRun then
			State.RaidRetreats += 1
		end

		StopCombatOrders()
		State.LastRetreatReason = Reason
		SetActivityText("Pulling back: " .. Reason)
		RecordSessionMessage("Retreat: " .. Reason)
		return true
	end

	local function SaveTeleportResume(): (boolean?, string?)
		if typeof(writefile) ~= "function" then
			return nil, "writefile unavailable for teleport resume"
		end

		local TeleportSettings = {}

		for SettingName, FarmSetting in pairs(FarmSettings) do
			if typeof(FarmSetting) == "EnumItem" then
				TeleportSettings[SettingName] = FarmSetting.Name
			else
				TeleportSettings[SettingName] = FarmSetting
			end
		end

		local Elapsed = State.ElapsedBefore + (State.Enabled and os.clock() - State.StartedAt or 0)
		local ResumeSaved, Error = pcall(
			writefile,
			FarmSettings.ResumePath,
			HttpService:JSONEncode({
				GameId = game.GameId,
				UserId = LocalPlayer.UserId,
				Expires = os.time() + 3600,
				Enabled = State.Enabled
					and FarmSettings.ResumeAfterTeleport
					and not State.Destroyed
					and (FarmSettings.MaxRuns == 0 or State.Runs < FarmSettings.MaxRuns),
				FarmSettings = TeleportSettings,
				Features = State.Features,
				Runs = State.Runs,
				Orders = State.Orders,
				GoldSpent = State.GoldSpent,
				Pulls = State.Pulls,
				MaterialsUsed = State.MaterialsUsed,
				RetreatCount = State.RetreatCount,
				LastRun = State.LastRun,
				LastRaidBaseId = State.LastRaidBaseId,
				LastRaidWildcardId = State.LastRaidWildcardId,
				LastRaidAction = State.LastRaidAction,
				LastRaidTier = State.LastRaidTier,
				AdaptiveTier = State.AdaptiveTier,
				RaidTierRecords = State.RaidTierRecords,
				RaidTierReviewedAt = State.RaidTierReviewedAt,
				RaidWins = State.RaidWins,
				RaidLosses = State.RaidLosses,
				ElapsedBefore = Elapsed,
				MerchantSpent = State.MerchantSpent,
				KeyChests = State.KeyChests,
				RaidChestRequests = State.RaidChestRequests,
				CurrencyRoute = State.CurrencyRoute,
				CurrencyRouteAt = State.CurrencyRouteAt,
				CurrencyEarnedAtStart = State.CurrencyEarnedAtStart,
				CurrencyStartedAt = State.CurrencyStartedAt,
				CurrencyLastEarned = State.CurrencyLastEarned,
				CurrencyLastAt = State.CurrencyLastAt,
				CurrencyRates = State.CurrencyRates,
				CurrencyMissionUntil = State.CurrencyMissionUntil,
				CurrencyMissionRunCount = State.CurrencyMissionRunCount,
				CurrencyReadFailures = State.CurrencyReadFailures,
				FailureMemory = State.FailureMemory,
			})
		)

		if not ResumeSaved then
			return nil, tostring(Error)
		end

		return true, nil
	end

	local function QueueTeleportResume(): (boolean?, string?)
		if not FarmSettings.ResumeAfterTeleport or State.Queued then
			return true, nil
		end

		if typeof(queueonteleport) ~= "function" then
			return nil, "queueonteleport unavailable; disable teleport resume for local farming"
		end

		if typeof(isfile) ~= "function" or not isfile(FarmSettings.RuntimePath) then
			return nil, "Install the direct script in the Potassium workspace for teleport resume"
		end

		local SourceRead, Source = pcall(readfile, FarmSettings.RuntimePath)

		if not SourceRead then
			return nil, "Teleport source unavailable: " .. tostring(Source)
		end

		local Code = string.format(
			[==[
local SessionCreated, ScriptSession, Message = pcall(function()
	if not game:IsLoaded() then
		game.Loaded:Wait()
	end
	if getgenv()["Unnamed Script"] then
		return
	end
	local HttpService = game:GetService("HttpService")
	local Saved = HttpService:JSONDecode(readfile(%q))
	local LocalPlayer = game:GetService("Players").LocalPlayer
	if
		not Saved.Enabled
		or Saved.Expires < os.time()
		or Saved.GameId ~= game.GameId
		or not LocalPlayer
		or Saved.UserId ~= LocalPlayer.UserId
	then
		return
	end
	getgenv().UnnamedScriptResumePending = Saved
]==],
			FarmSettings.ResumePath
		) .. "\n" .. Source .. [==[
end)
if not SessionCreated or not ScriptSession then
	warn("Unnamed Script resume: " .. tostring(Message or ScriptSession))
end
]==]
		local ResumeQueued, Error = pcall(queueonteleport, Code)

		if not ResumeQueued then
			return nil, tostring(Error)
		end

		State.Queued = true
		return true, nil
	end

	function ScriptSession.SetAutomationEnabled(Enabled: boolean): (boolean?, string?)
		if State.Destroyed then
			return nil, "Session was destroyed"
		end

		if Enabled == State.Enabled then
			return true, nil
		end

		if Enabled then
			if FarmSettings.MaxRuns > 0 and State.Runs >= FarmSettings.MaxRuns then
				return nil, "Run limit reached; reset session counters or raise the limit"
			end

			local Armed, Error = QueueTeleportResume()

			if not Armed then
				RecordFarmError(Error or "Teleport resume unavailable")
				return nil, Error
			end

			if FarmSettings.Mode == "Coins" or FarmSettings.Mode == "Gems" then
				for _, FeatureName in ipairs({
					"Combat",
					"Abilities",
					"EquipBest",
					"SmartRetreat",
					"ContinueRuns",
					"Rewards",
				}) do
					State.Features[FeatureName] = true
				end
			end
		end

		State.ResetCount += 1
		State.Enabled = Enabled
		State.Busy = false
		if State.Worker and State.Worker ~= coroutine.running() and coroutine.status(State.Worker) ~= "dead" then
			local WorkerCancelled, Message = pcall(task.cancel, State.Worker)

			if not WorkerCancelled then
				RecordFarmError("Cancel: " .. tostring(Message))
			end
		end

		State.Worker = nil
		if Enabled then
			State.StartedAt = os.clock()
			SetActivityText("Planning")
		else
			State.ElapsedBefore += os.clock() - State.StartedAt
			State.CurrencyLastAt = 0
			State.Recovering = false
			State.RetreatUntil = 0
			State.FightWindowAt = 0
			StopCombatOrders()
			SetActivityText("Disabled")
		end

		if AutomationToggle then
			SuppressCallbacks = true
			local ToggleUpdated, Message = pcall(AutomationToggle.Set, AutomationToggle, Enabled, false)

			SuppressCallbacks = false
			if not ToggleUpdated then
				RecordFarmError("Toggle update: " .. tostring(Message))
			end
		end

		RecordSessionMessage(Enabled and "Enabled" or "Disabled")
		QueueWebhookReport(
			"Session",
			Enabled and "Automation started" or "Automation stopped",
			string.format("%s | place %d", FarmSettings.Mode, game.PlaceId)
		)
		local Saved, SaveError = SaveTeleportResume()

		if not Saved and FarmSettings.ResumeAfterTeleport then
			RecordFarmError(SaveError or "Resume save failed")
		end

		return true, nil
	end

	function ScriptSession.SetFeatureEnabled(FeatureName: string, Enabled: boolean): (boolean?, string?)
		if State.Features[FeatureName] == nil then
			return nil, "Unknown feature: " .. FeatureName
		end

		if State.Features[FeatureName] == Enabled then
			return true, nil
		end

		State.Features[FeatureName] = Enabled
		if not Enabled and FeatureName == "Combat" then
			StopCombatOrders()
		end

		if not Enabled and FeatureName == "SmartRetreat" then
			State.Recovering = false
			State.RetreatUntil = 0
			State.FightWindowAt = 0
		end

		if not Enabled and FeatureName == "SmartTarget" then
			State.EncounterReason = ""
			State.EncounterTargetAt = 0
		end

		if Toggles[FeatureName] then
			SuppressCallbacks = true
			local ToggleUpdated, Error = pcall(Toggles[FeatureName].Set, Toggles[FeatureName], Enabled, false)

			SuppressCallbacks = false
			if not ToggleUpdated then
				RecordFarmError("Feature toggle: " .. tostring(Error))
			end
		end

		return true, nil
	end

	function ScriptSession.SetWebhookEnabled(Enabled: boolean): (boolean?, string?)
		if typeof(Enabled) ~= "boolean" then
			return nil, "Choose on or off for reports"
		end

		if Enabled and typeof(request) ~= "function" then
			return nil, "Executor request is unavailable"
		end

		if Enabled and not IsDiscordWebhookUrl(FarmSettings.WebhookUrl) then
			return nil, "Enter a Discord webhook URL"
		end

		local WasEnabled = FarmSettings.WebhookEnabled

		FarmSettings.WebhookEnabled = Enabled
		if Enabled and not WasEnabled then
			State.Webhook.LastProgressAt = os.clock()
		end

		if not Enabled then
			State.Webhook.Epoch += 1
			table.clear(State.Webhook.Pending)
		end

		return true, nil
	end

	function ScriptSession.SendWebhookTest(): (boolean?, string?)
		return QueueWebhookReport("Test", "Test report", "Your reports are connected")
	end

	local EnemyTraits = {}

	local function ReadEnemyTraits(EnemyId: string): any
		if EnemyTraits[EnemyId] then
			return EnemyTraits[EnemyId]
		end

		local Found, Definition = pcall(Modules.CharacterDefs.get, EnemyId)

		if not Found or not Definition then
			local Traits = { Boss = false, SpawnObject = false, Healer = false, Spawner = false }

			EnemyTraits[EnemyId] = Traits
			RecordFarmError("Enemy definition unavailable: " .. EnemyId)
			return Traits
		end

		local Traits = {
			Boss = Definition.class == "Boss",
			SpawnObject = Definition.object == true,
			Healer = Definition.class == "Support",
			Spawner = false,
		}

		for _, ActionId in ipairs(Definition.actions or {}) do
			Traits.Healer = Traits.Healer or HealActions[ActionId] == true
			Traits.Spawner = Traits.Spawner or SummonActions[ActionId] == true
		end

		EnemyTraits[EnemyId] = Traits
		return Traits
	end

	function ScriptSession.PreviewEnemyThreat(EnemyId: string): any
		return table.clone(ReadEnemyTraits(EnemyId))
	end

	local function IsBossEncounter(): boolean
		if IsInPrivateRun() or FarmSettings.Mode == "Bosses" or (State.Job and State.Job.Kind == "boss") then
			return true
		end

		local EnemyId = State.Job and State.Job.EnemyId or FarmSettings.Enemy

		return EnemyId ~= nil and EnemyId ~= "Any" and ReadEnemyTraits(EnemyId).Boss
	end

	local function CollectEnemyPacks(EnemyOverride: string?): { Candidate }
		local HumanoidRootPart = FindCharacterRoot()

		if not HumanoidRootPart then
			return {}
		end

		local EnemyPacks = {}
		local BossEncounter = State.Features.SmartTarget and IsBossEncounter()

		for Pack, Summary in pairs(Packs.activeSummaries()) do
			if Summary.team ~= "enemy" or not Summary.centroid or not Packs.isLivePack(Pack) then
				continue
			end

			if (State.Skipped[Pack] or 0) > os.clock() then
				continue
			end

			local Names, Models, Health = {}, {}, 0
			local Boss, SpawnObject, Healer, Spawner, Summoned, Immune = false, false, false, false, false, false
			local Regenerating, Shielded = false, false
			local BossHealth, BossMaxHealth = 0, 0
			local SummonerPack = nil

			for _, Entity in ipairs(Summary.members) do
				if
					not World:contains(Entity)
					or World:has(Entity, Components.Sealed)
					or not World:has(Entity, Components.Targetable)
				then
					continue
				end

				local Model = World:get(Entity, Components.CharacterModel)
				local Remaining = World:get(Entity, Components.CurrentHealth) or 0

				if Remaining <= 0 or not Model or not Model.Parent or not Model:IsDescendantOf(workspace) then
					continue
				end

				local EnemyId = World:get(Entity, Components.Character) or Model.Name
				local Traits = ReadEnemyTraits(EnemyId)
				local Summoner = World:get(Entity, Components.SummonedBy)

				table.insert(Models, Model)
				table.insert(Names, EnemyId)
				Health += Remaining
				Boss = Boss or Traits.Boss
				SpawnObject = SpawnObject or Traits.SpawnObject
				Healer = Healer or Traits.Healer
				Spawner = Spawner or Traits.Spawner
				Summoned = Summoned or Summoner ~= nil
				if Traits.Boss then
					BossHealth += Remaining
					BossMaxHealth += World:get(Entity, Components.MaxHealth) or Remaining
					Immune = Immune or World:has(Entity, Components.DamageImmune)
					Regenerating = Regenerating or World:has(Entity, Components.Regenerating)
					Shielded = Shielded or World:has(Entity, Components.Shielded)
				end

				if typeof(Summoner) == "number" and World:contains(Summoner) then
					SummonerPack = Packs.packOf(Summoner) or SummonerPack
				end
			end

			if #Models == 0 then
				continue
			end

			if
				not IsInPrivateRun()
				and ObjectivePaused({
					Kind = "kill",
					World = ReadCurrentWorld(),
					EnemyId = Names[1],
				})
			then
				continue
			end

			local Distance = (Summary.centroid - HumanoidRootPart.Position).Magnitude

			if Distance > FarmSettings.FarmRadius and not IsInPrivateRun() then
				continue
			end

			local Enemy = EnemyOverride
				or (IsInPrivateRun() and "Any")
				or (State.Job and State.Job.EnemyId or FarmSettings.Enemy)

			local Score = Distance

			if FarmSettings.TargetOrder == "Quick kills" then
				Score = Health + Distance
			elseif FarmSettings.TargetOrder == "Bosses first" or FarmSettings.TargetOrder == "Support first" then
				if FarmSettings.TargetOrder == "Bosses first" and Boss then
					Score = Distance - 1000000
				end

				if FarmSettings.TargetOrder == "Support first" and Healer then
					Score = Distance - 1000000
				end
			end

			table.insert(EnemyPacks, {
				Pack = Pack,
				Position = Summary.centroid,
				Distance = Distance,
				Health = Health,
				Names = Names,
				Models = Models,
				Score = Score,
				Boss = Boss,
				SpawnObject = SpawnObject,
				Healer = Healer,
				Spawner = Spawner,
				Summoned = Summoned,
				Immune = Immune,
				Regenerating = Regenerating,
				Shielded = Shielded,
				BossHealthRatio = BossMaxHealth > 0 and BossHealth / BossMaxHealth or 1,
				MemberCount = #Models,
				SummonerPack = SummonerPack,
			})
		end

		local Enemy = EnemyOverride
			or (IsInPrivateRun() and "Any")
			or (State.Job and State.Job.EnemyId or FarmSettings.Enemy)

		if Enemy and Enemy ~= "Any" then
			local Anchors = {}

			for _, EnemyPack in ipairs(EnemyPacks) do
				if table.find(EnemyPack.Names, Enemy) then
					table.insert(Anchors, EnemyPack)
				end
			end

			local Nearby = {}
			local Radius = ReadEncounterProfile().Radius

			for _, EnemyPack in ipairs(EnemyPacks) do
				if table.find(EnemyPack.Names, Enemy) then
					table.insert(Nearby, EnemyPack)
				elseif
					not EnemyOverride
					and BossEncounter
					and (EnemyPack.Summoned or EnemyPack.SpawnObject or EnemyPack.Healer or EnemyPack.Spawner)
				then
					for _, Anchor in ipairs(Anchors) do
						if
							EnemyPack.SummonerPack == Anchor.Pack
							or (EnemyPack.Position - Anchor.Position).Magnitude <= Radius
						then
							table.insert(Nearby, EnemyPack)
							break
						end
					end
				end
			end

			EnemyPacks = Nearby
		end

		table.sort(EnemyPacks, function(Left: Candidate, Right: Candidate): boolean
			return Left.Score < Right.Score
		end)
		return EnemyPacks
	end

	local function RankEncounterAdd(EnemyPack: Candidate): number
		local Threat = EnemyPack.SpawnObject and 100 or 0

		Threat += EnemyPack.Spawner and 70 or 0
		Threat += EnemyPack.Healer and 60 or 0
		Threat += EnemyPack.Summoned and 30 or 0
		return Threat - EnemyPack.Distance / 100 - EnemyPack.Health / 100000
	end

	local function SelectEncounterTarget(EnemyPacks: { Candidate }, TeamRatio: number?): (Candidate?, string, boolean)
		local Profile = ReadEncounterProfile()
		local BossPack = nil

		for _, EnemyPack in ipairs(EnemyPacks) do
			if EnemyPack.Boss and (not BossPack or EnemyPack.Distance < BossPack.Distance) then
				BossPack = EnemyPack
			end
		end

		if not BossPack then
			return nil, "No boss in this fight", false
		end

		local NearbyAdds = {}
		local SpawnedCount = 0

		for _, EnemyPack in ipairs(EnemyPacks) do
			if EnemyPack.Pack == BossPack.Pack or EnemyPack.Boss then
				continue
			end

			if
				EnemyPack.SummonerPack ~= BossPack.Pack
				and (EnemyPack.Position - BossPack.Position).Magnitude > Profile.Radius
			then
				continue
			end

			if EnemyPack.Summoned then
				SpawnedCount += EnemyPack.MemberCount
			end

			table.insert(NearbyAdds, EnemyPack)
		end

		table.sort(NearbyAdds, function(Left: Candidate, Right: Candidate): boolean
			return RankEncounterAdd(Left) > RankEncounterAdd(Right)
		end)

		if BossPack.Immune then
			return NearbyAdds[1], NearbyAdds[1] and "Boss protected; clearing its allies" or "Boss protected", true
		end

		if BossPack.BossHealthRatio <= Profile.FinishHealth then
			return BossPack, "Boss close to defeat", true
		end

		for _, EnemyPack in ipairs(NearbyAdds) do
			if Profile.Coffins and EnemyPack.SpawnObject then
				return EnemyPack, "Destroying a spawning object", true
			end
		end

		for _, EnemyPack in ipairs(NearbyAdds) do
			if
				Profile.Healers
				and EnemyPack.Healer
				and (BossPack.Regenerating or (TeamRatio or 1) <= Profile.TeamPressure)
			then
				return EnemyPack, "Clearing a healer", true
			end
		end

		if Profile.Summons and (SpawnedCount >= Profile.AddCount or (TeamRatio or 1) <= Profile.TeamPressure) then
			for _, EnemyPack in ipairs(NearbyAdds) do
				if EnemyPack.Summoned or EnemyPack.Spawner then
					return EnemyPack, "Clearing summoned enemies", false
				end
			end
		end

		if BossPack.Shielded and NearbyAdds[1] and Profile.Summons then
			return NearbyAdds[1], "Boss shielded; clearing its allies", false
		end

		return BossPack, "Focusing the boss", false
	end

	function ScriptSession.PreviewEncounterChoice(
		EnemyPacks: { Candidate },
		TeamRatio: number?
	): (Candidate?, string, boolean)
		return SelectEncounterTarget(EnemyPacks, TeamRatio)
	end

	local function IsPackAlive(Target: Candidate): boolean
		if not Packs.isLivePack(Target.Pack) or not Packs.hasActiveMember(Target.Pack) then
			return false
		end

		for _, Model in ipairs(Target.Models) do
			if Model.Parent and Model:IsDescendantOf(workspace) then
				return true
			end
		end

		return false
	end

	local function SendCombatOrders(): (boolean?, string?)
		if not State.Features.Combat or FarmSettings.Mode == "Upgrades" then
			return false, nil
		end

		if os.clock() < State.RetreatUntil then
			SetActivityText("Taking a short break before the next fight")
			return true, nil
		end

		State.Snapshot = CollectEnemyPacks()
		local CurrentTarget = nil

		for _, EnemyPack in ipairs(State.Snapshot) do
			if State.Target and EnemyPack.Pack == State.Target.Pack then
				CurrentTarget = EnemyPack
				break
			end
		end

		local Target = CurrentTarget or State.Snapshot[1]

		if State.Features.SmartTarget and IsBossEncounter() then
			local Preferred, Reason, Urgent = SelectEncounterTarget(State.Snapshot, State.TeamHealthRatio)

			if Reason == "Boss protected" then
				State.EncounterReason = Reason
				SetActivityText("Waiting for a boss opening")
				return true, nil
			end

			if Preferred then
				local HoldSeconds = ReadEncounterProfile().SwitchSeconds
				local Holding = CurrentTarget
					and CurrentTarget.Pack ~= Preferred.Pack
					and not Urgent
					and os.clock() - State.EncounterTargetAt < HoldSeconds

				Target = Holding and CurrentTarget or Preferred
				if not Holding then
					State.EncounterReason = Reason
				end
			end
		end

		if not Target then
			State.Target = nil
			return false, nil
		end

		if not State.Target or State.Target.Pack ~= Target.Pack or Target.Health < State.TargetHealth then
			State.TargetChangedAt = os.clock()
		end

		if not State.Target or State.Target.Pack ~= Target.Pack then
			if State.Target then
				State.EncounterSwitches += 1
				if State.Features.SmartTarget and State.EncounterReason ~= "" then
					RecordSessionMessage(State.EncounterReason .. ": " .. table.concat(Target.Names, ", "))
				end
			end

			State.EncounterTargetAt = os.clock()
		end

		State.TargetHealth = Target.Health
		State.Target = Target
		if os.clock() - State.TargetChangedAt > FarmSettings.TargetStallSeconds then
			State.Skipped[Target.Pack] = os.clock() + FarmSettings.TargetSkipSeconds
			if IsInPrivateRun() and State.Job and State.Job.Kind == "mission" then
				RecordObjectiveFailure(State.Job, "fight stopped progressing")
			elseif not IsInPrivateRun() and Target.Names[1] then
				RecordObjectiveFailure({
					Kind = "kill",
					World = ReadCurrentWorld(),
					EnemyId = Target.Names[1],
				}, "fight stopped progressing")
			end
			StopCombatOrders()
			RecordSessionMessage("Skipped a fight that stopped progressing")
			return true, nil
		end

		if State.Features.SmartRetreat and State.TeamHealthRatio then
			local Profile = ReadRetreatProfile()
			local Now = os.clock()

			if
				IsInPrivateRun()
				and State.AliveChampions > 0
				and State.TeamHealthRatio <= Profile.RaidHealth
				and BeginRetreat(Target, "team health is low in the raid")
			then
				return true, nil
			end

			if State.FightPack ~= Target.Pack or State.FightWindowAt == 0 then
				State.FightPack = Target.Pack
				State.FightWindowAt = Now
				State.FightTeamRatio = State.TeamHealthRatio
				State.FightEnemyHealth = Target.Health
			elseif Now - State.FightWindowAt >= Profile.WindowSeconds then
				local TeamLoss = State.FightTeamRatio - State.TeamHealthRatio
				local EnemyProgress = (State.FightEnemyHealth - Target.Health) / math.max(1, State.FightEnemyHealth)

				if
					TeamLoss >= Profile.TeamLoss
					and EnemyProgress <= Profile.EnemyProgress
					and BeginRetreat(Target, "team is losing this fight")
				then
					return true, nil
				end

				State.FightWindowAt = Now
				State.FightTeamRatio = State.TeamHealthRatio
				State.FightEnemyHealth = Target.Health
			end
		end

		SetActivityText("Fighting " .. table.concat(Target.Names, ", "))
		if not IsPackAlive(Target) then
			State.Target = nil
			return true, nil
		end

		local Moved, Message = ApproachPosition(Target.Position, FarmSettings.ApproachDistance)

		if Message then
			return nil, Message
		end

		if not Moved then
			return true, nil
		end

		local HumanoidRootPart = FindCharacterRoot()
		local Centroid = Packs.activeCentroid(Target.Pack)

		if not HumanoidRootPart or not Centroid or not IsPackAlive(Target) then
			return true, nil
		end

		if
			(Vector3.new(HumanoidRootPart.Position.X, 0, HumanoidRootPart.Position.Z) - Vector3.new(
				Centroid.X,
				0,
				Centroid.Z
			)).Magnitude > Modules.CombatConfig.ATTACK_ORDER.MAX_DISTANCE
		then
			return true, nil
		end

		if AcquireActionCooldown("Order", FarmSettings.OrderSeconds) then
			local ServerEntity = Modules.Replicator:get_server_entity(Target.Pack)

			if not ServerEntity then
				return nil, "Target pack has no server entity"
			end

			local GameEventSent, Error = SendGameEvent("EngagePack", ServerEntity)

			if not GameEventSent then
				return nil, Error
			end

			State.Orders += 1
		end

		if State.Features.Abilities and AcquireActionCooldown("Abilities", 0.65) then
			for SlotIndex, Uid in ipairs(Peek(Modules.Roster.ActiveRoster) or {}) do
				if not State.Enabled or not IsPackAlive(Target) then
					break
				end

				if Modules.Abilities.IsReady(Uid) then
					Modules.Abilities.ActivateBySlotIndex(SlotIndex)
				end
			end
		end

		return true, nil
	end

	local function TravelToWorld(WorldId: string): (boolean?, string?)
		if IsInPrivateRun() then
			return nil, "Finish the current run before travelling"
		end

		if ReadCurrentWorld() == WorldId then
			return true, nil
		end

		if
			WorldId ~= Modules.Overworld.CITY_ID
			and not Modules.Overworld.isWorldUnlocked(ReadPlayerField("ClearedBosses"), WorldId)
		then
			return nil, "World locked: " .. WorldId
		end

		SetActivityText("Travelling to " .. WorldId)
		if AcquireActionCooldown("Travel", 7) and not Peek(Modules.Travel.Busy) then
			local Accepted = Modules.Travel.Travel(WorldId)

			if not Accepted then
				return nil, "Travel busy or character unavailable"
			end
		end

		return false, nil
	end

	local function ResolveQuestObjective(QuestId: string, QuestContext: any): Job?
		local Quest = Modules.Quests.getQuest(QuestId)

		if not Quest then
			return nil
		end

		local Evaluation = Modules.QuestLogic.evaluateQuest(Quest, QuestContext, QuestContext.questProgress[QuestId])
		local _, Objective = Modules.QuestLogic.nextObjective(Quest, Evaluation)

		if not Objective then
			return nil
		end

		local FarmObjective: FarmObjective = {
			QuestId = QuestId,
			Kind = Objective.kind,
			World = Modules.Quests.worldOf(QuestId),
			NpcId = Modules.Quests.giverOf(QuestId),
		}

		if Objective.kind == "mission" then
			FarmObjective.MissionId = Objective.missionId
		end

		if Objective.kind == "boss" then
			FarmObjective.World = Objective.worldId
		end

		if Objective.kind == "kill" or Objective.kind == "collect" then
			FarmObjective.EnemyId = Objective.enemyId
			FarmObjective.World = Objective.enemyWorld or FarmObjective.World
			if FarmObjective.EnemyId then
				local BossWorld = Modules.Bosses.worldOfBoss(FarmObjective.EnemyId)

				if BossWorld then
					FarmObjective.Kind = "boss"
					FarmObjective.World = BossWorld
				end
			end
		end

		if Objective.kind == "event" and Objective.event == "weekly_challenge_win" then
			FarmObjective.Kind = "raid"
		end

		return FarmObjective
	end

	local function SelectQuestObjective(): Job?
		local QuestContext = Peek(Modules.Context)
		local QuestIds = {}

		for QuestId in pairs(QuestContext.questProgress or {}) do
			table.insert(QuestIds, QuestId)
		end

		table.sort(QuestIds)
		for _, QuestId in ipairs(QuestIds) do
			if Modules.QuestLogic.getQuestState(QuestId, QuestContext) == "in_progress" then
				local FarmObjective = ResolveQuestObjective(QuestId, QuestContext)

				if FarmObjective and FarmObjective.Kind == "mission" then
					local MissionId = FarmObjective.MissionId
					local AvailableAt = MissionId and State.CurrencyMissionUntil[MissionId] or 0

					if AvailableAt > os.time() then
						continue
					end
				end

				if FarmObjective and FarmObjective.Kind == "raid" and RaidCooldownSeconds() > 0 then
					continue
				end

				if FarmObjective and FarmObjective.Kind == "boss" then
					local Gate = FarmObjective.World and Modules.Repairs.forBossGate(FarmObjective.World)

					if Gate and not (ReadPlayerField("Repaired") or {})[Gate.id] then
						local Gold = (ReadPlayerField("Items") or {}).gold or 0

						if
							not State.Features.Repairs
							or Gold - Gate.price < GetGoldReserve()
							or State.GoldSpent + Gate.price > FarmSettings.GoldBudget
						then
							continue
						end
					end
				end

				if
					FarmObjective
					and (
						FarmObjective.Kind == "boss"
						or FarmObjective.Kind == "mission"
						or FarmObjective.Kind == "kill"
						or FarmObjective.Kind == "collect"
						or FarmObjective.Kind == "find"
						or FarmObjective.Kind == "raid"
					)
				then
					return FarmObjective
				end
			end
		end

		return nil
	end

	local function ObserveBossRespawns(): ()
		for _, Marker in ipairs(CollectionService:GetTagged(Modules.Overworld.BossRespawnTag)) do
			if Marker.Parent and Marker:IsDescendantOf(workspace) then
				local CampId = Marker:GetAttribute(Modules.Overworld.BossCampAttribute)
				local WorldId = Marker:GetAttribute(Modules.Overworld.BossWorldAttribute)
				local RespawnAt = Marker:GetAttribute(Modules.Overworld.BossRespawnAtAttribute)

				if typeof(CampId) == "string" and typeof(WorldId) == "string" and typeof(RespawnAt) == "number" then
					State.BossReadyAt[WorldId .. ":" .. CampId] = RespawnAt
				end
			end
		end
	end

	local function FindBossCampPosition(WorldId: string, CampId: string): Vector3?
		for _, Marker in ipairs(CollectionService:GetTagged(Modules.Overworld.BossRespawnTag)) do
			if Marker.Parent and Marker:IsDescendantOf(workspace)
				and Marker:GetAttribute(Modules.Overworld.BossWorldAttribute) == WorldId
				and Marker:GetAttribute(Modules.Overworld.BossCampAttribute) == CampId then
				return FindInstancePosition(Marker)
			end
		end

		return nil
	end

	local function FindEnemyWorld(EnemyId: string): string?
		for _, WorldId in ipairs(Modules.Overworld.getReleasedWorldIds()) do
			if Modules.Overworld.isWorldEnemy(WorldId, EnemyId) then
				return WorldId
			end
		end

		return nil
	end

	local function FindMaterialSource(MaterialId: string): Job?
		local function FindMaterialDrop(Drops: any): any?
			for _, Drop in ipairs(Drops or {}) do
				if (Drop.item or Drop.itemId) == MaterialId then
					return Drop
				end
			end

			return nil
		end

		local Routes = {}
		local CurrentWorld = ReadCurrentWorld()

		local function AddEnemyRoute(EnemyId: string, WorldId: string, DropKind: string, CampId: string?): ()
			for _, Route in ipairs(Modules.EnemyDrops.of(EnemyId)) do
				if Route.worldId ~= WorldId or Route.kind ~= DropKind then
					continue
				end

				local Drop = FindMaterialDrop(Route.drops)

				if Drop then
					table.insert(Routes, {
						Kind = Route.kind == "clear" and "boss" or "kill",
						World = WorldId,
						EnemyId = EnemyId,
						CampId = CampId,
						MaterialId = MaterialId,
						DropKind = Route.kind,
						DropChance = Drop.chance,
						DropAmount = Drop.min or Drop.amount,
					})
				end
			end
		end

		for _, WorldId in ipairs(Modules.Overworld.getReleasedWorldIds()) do
			if Modules.Overworld.isWorldUnlocked(ReadPlayerField("ClearedBosses"), WorldId) then
				for _, EnemyId in ipairs(Modules.Overworld.getWorldEnemyIds(WorldId)) do
					AddEnemyRoute(EnemyId, WorldId, "kill", nil)
				end

				for CampId, Camp in pairs(Modules.Overworld.getCamps(WorldId)) do
					if Camp.bossCharacterId then
						AddEnemyRoute(Camp.bossCharacterId, WorldId, "chest", CampId)
					end

					for _, EnemyId in ipairs((Camp.pack and Camp.pack.characterIds) or {}) do
						AddEnemyRoute(EnemyId, WorldId, "kill", CampId)
					end
				end

				local Boss = Modules.Bosses.get(WorldId)

				if Boss and Boss.featuredEnemyId then
					AddEnemyRoute(Boss.featuredEnemyId, WorldId, "clear", nil)
				end
			end
		end

		table.sort(Routes, function(Left: Job, Right: Job): boolean
			if (Left.DropChance or 0) ~= (Right.DropChance or 0) then
				return (Left.DropChance or 0) > (Right.DropChance or 0)
			end

			local LeftScore = (Left.World == CurrentWorld and 2 or 0) + (Left.DropKind == "chest" and 1 or 0)
			local RightScore = (Right.World == CurrentWorld and 2 or 0) + (Right.DropKind == "chest" and 1 or 0)

			return LeftScore > RightScore
		end)

		if Routes[1] then
			return Routes[1]
		end

		for _, RaidOffer in ipairs(RaidCooldownSeconds() <= 0 and Peek(Modules.Offers.OfferedPairs) or {}) do
			if not RaidTeamAllowed(RaidOffer) then
				continue
			end

			local RaidBase = Modules.RaidRun.getBase(RaidOffer.baseId)

			if RaidBase and RaidBase.rewards then
				for _, RewardKind in ipairs({ "stageClear", "boss" }) do
					local Drop = FindMaterialDrop(RaidBase.rewards[RewardKind])

					if Drop then
						return {
							Kind = "raid",
							RaidId = RaidOffer.baseId,
							MaterialId = MaterialId,
							DropKind = RewardKind == "stageClear" and "raid clear" or "raid boss",
							DropAmount = Drop.amount,
						}
					end
				end
			end
		end

		for _, Mission in ipairs(Modules.Missions.getAll()) do
			if
				FindMaterialDrop(Mission.rewards)
				and not Modules.QuestLogic.missionRefusal(Mission.id, Peek(Modules.Context))
			then
				return { Kind = "mission", World = Mission.worldId, MissionId = Mission.id, MaterialId = MaterialId }
			end
		end

		local QuestContext = Peek(Modules.Context)

		for LineId, Line in pairs(Modules.Quests.getAllLines()) do
			local CurrentIndex = ((QuestContext.claimedQuestlines or {})[LineId] or 0) + 1
			local CurrentQuestId = Line.quests[CurrentIndex]

			if not CurrentQuestId then
				continue
			end

			for QuestIndex = CurrentIndex, #Line.quests do
				local Quest = Modules.Quests.getQuest(Line.quests[QuestIndex])

				for _, Objective in ipairs(Quest.objectives or {}) do
					if Objective.kind == "mission" then
						local Mission = Modules.Missions.get(Objective.missionId)

						if Mission and FindMaterialDrop(Mission.rewards) then
							local QuestState = Modules.QuestLogic.getQuestState(CurrentQuestId, QuestContext)
							local FarmObjective = QuestState == "in_progress"
									and ResolveQuestObjective(CurrentQuestId, QuestContext)
								or { Kind = "quest", QuestId = CurrentQuestId }

							if FarmObjective then
								FarmObjective.MaterialId = MaterialId
								return FarmObjective
							end
						end
					end
				end
			end
		end

		return nil
	end

	local function SelectMaterialObjective(): (Job?, string)
		local MaterialId = FarmSettings.MaterialId
		local TargetCount = FarmSettings.MaterialTarget

		if MaterialId == "Selected evolution" then
			local Champion = (ReadPlayerField("Champions") or {})[FarmSettings.Champion]
			local Recipe = Champion and Modules.EvolveRules.recipeFor(Champion.id)

			if not Recipe then
				return nil, "Select a champion with an evolution"
			end

			for _, Requirement in ipairs(Recipe.requirements) do
				if
					Requirement.item_id ~= "gold"
					and ((ReadPlayerField("Items") or {})[Requirement.item_id] or 0) < Requirement.amount
				then
					MaterialId = Requirement.item_id
					TargetCount = Requirement.amount
					break
				end
			end

			if MaterialId == "Selected evolution" then
				for _, Requirement in ipairs(Recipe.requirements) do
					if
						Requirement.item_id == "gold"
						and ((ReadPlayerField("Items") or {}).gold or 0) < Requirement.amount
					then
						MaterialId = "gold"
						TargetCount = Requirement.amount
						break
					end
				end

				if MaterialId == "Selected evolution" then
					return nil, "Evolution materials collected"
				end
			end
		end

		local Owned = (ReadPlayerField("Items") or {})[MaterialId] or 0

		if Owned >= TargetCount then
			return nil, MaterialId .. " goal complete"
		end

		local FarmObjective = FindMaterialSource(MaterialId)

		if not FarmObjective then
			for MerchantId, Merchant in pairs(Modules.Merchants.getAll()) do
				for _, Offer in ipairs(Merchant.offers) do
					if Offer.itemId == MaterialId then
						return nil,
							string.format(
								"%s sells %s for %d %s; select its offer under Shops & upgrades",
								Merchant.displayName or MerchantId,
								MaterialId,
								Offer.price,
								Merchant.currencyId
							)
					end
				end
			end

			return nil, "No verified source for " .. MaterialId
		end

		return FarmObjective, string.format("%s %d/%d", MaterialId, Owned, TargetCount)
	end

	function ScriptSession.PreviewMaterialGoal(): (Job?, string?)
		return SelectMaterialObjective()
	end

	local SelectCurrencyObjective: (string, boolean?) -> (Job?, string?)
	local SelectProgressionObjective: (boolean?) -> (Job?, string?)

	local function SelectPriorityObjective(Preview: boolean?, OnlyPriority: string?): (Job?, string?)
		ObserveBossRespawns()
		local CurrentWorld = ReadCurrentWorld()
		local Seen = {}
		local Explanation = "No priority is available"

		for PriorityIndex, Priority in ipairs(FarmSettings.Priorities or {}) do
			if OnlyPriority and Priority ~= OnlyPriority then
				continue
			end

			if Seen[Priority] then
				continue
			end

			Seen[Priority] = true
			local FarmObjective = nil
			local Reason = Priority

			if Priority == "Target" and FarmSettings.Enemy ~= "Any" then
				local WorldId = FindEnemyWorld(FarmSettings.Enemy)
				local BossWorld = Modules.Bosses.worldOfBoss(FarmSettings.Enemy)

				if BossWorld then
					FarmObjective = { Kind = "boss", World = BossWorld, EnemyId = FarmSettings.Enemy }
				elseif WorldId and Modules.Overworld.isWorldUnlocked(ReadPlayerField("ClearedBosses"), WorldId) then
					FarmObjective = { Kind = "kill", World = WorldId, EnemyId = FarmSettings.Enemy }
					for CampId, Camp in pairs(Modules.Overworld.getCamps(WorldId)) do
						if Camp.bossCharacterId == FarmSettings.Enemy then
							FarmObjective.CampId = CampId
							break
						end
					end
				end
			elseif Priority == "Materials" then
				FarmObjective, Reason = SelectMaterialObjective()
			elseif Priority == "Progression" and State.Features.AutoProgression then
				FarmObjective, Reason = SelectProgressionObjective(Preview)
			elseif Priority == "Coins" then
				FarmObjective, Reason = SelectCurrencyObjective("gold", Preview)
			elseif Priority == "Gems" then
				FarmObjective, Reason = SelectCurrencyObjective("gems", Preview)
			elseif Priority == "Raids" then
				local Offered = Peek(Modules.Offers.OfferedPairs) or {}
				local Standing = Peek(Modules.Offers.Standing)
				local RaidTier = FarmSettings.AdaptiveRaidTier and State.AdaptiveTier or FarmSettings.RaidTier

				if Standing and RaidTier <= Standing.opened_tier and RaidCooldownSeconds() <= 0 then
					for _, RaidOffer in ipairs(Offered) do
						if
							RaidTeamAllowed(RaidOffer)
							and (FarmSettings.Raid == "Rotation" or RaidOffer.baseId == FarmSettings.Raid)
						then
							FarmObjective = { Kind = "raid" }
							break
						end
					end
				elseif RaidCooldownSeconds() > 0 then
					Reason = string.format("Raids ready in %ds", math.ceil(RaidCooldownSeconds()))
				end
			elseif Priority == "Quests" and State.Features.Quests then
				FarmObjective = SelectQuestObjective()
			elseif Priority == "Missions" and FarmSettings.Mission ~= "" then
				if not Modules.QuestLogic.missionRefusal(FarmSettings.Mission, Peek(Modules.Context)) then
					FarmObjective = { Kind = "mission", MissionId = FarmSettings.Mission }
				end
			elseif Priority == "Bosses" then
				local WorldId = FarmSettings.World == "Current" and CurrentWorld or FarmSettings.World

				if WorldId and Modules.Bosses.get(WorldId) then
					FarmObjective = { Kind = "boss", World = WorldId }
				end
			elseif Priority == "Mobs" then
				FarmObjective = { Kind = "kill", World = CurrentWorld, EnemyId = "Any" }
			end

			if FarmObjective and FarmObjective.CampId then
				local ReadyAt = State.BossReadyAt[FarmObjective.World .. ":" .. FarmObjective.CampId] or 0

				if ReadyAt > workspace:GetServerTimeNow() then
					FarmObjective = nil
					Reason = Priority .. " waits for boss respawn"
				end
			end

			if
				FarmObjective
				and FarmObjective.Kind == "kill"
				and typeof(FarmObjective.EnemyId) == "string"
				and FarmObjective.EnemyId ~= "Any"
			then
				local Away = FarmObjective.World ~= CurrentWorld
				local EnemyId = FarmObjective.EnemyId
				local Waiting = os.clock() < (State.UnavailableUntil[EnemyId] or 0)

				if Waiting or (not Away and #CollectEnemyPacks(EnemyId) == 0) then
					FarmObjective = nil
					Reason = Priority .. " waits for " .. EnemyId
					if not Waiting and not Preview then
						State.UnavailableUntil[EnemyId] = os.clock() + 5
					end
				end
			end

			if FarmObjective then
				local Paused, FailureReason = ObjectivePaused(FarmObjective)

				if Paused then
					Explanation = Priority .. " waits after " .. tostring(FailureReason)
					continue
				end

				local Choice = string.format("%d. %s", PriorityIndex, Priority)

				if not Preview and State.DirectorChoice ~= Choice then
					if State.Target then
						StopCombatOrders()
					end

					State.DirectorChoice = Choice
					State.DirectorReason = Reason
					RecordSessionMessage("Priority " .. Choice .. ": " .. Reason)
				end

				return FarmObjective, Reason
			end

			Explanation = Reason
		end

		if not Preview and not OnlyPriority then
			State.DirectorChoice = ""
			State.DirectorReason = Explanation
		end

		return nil, Explanation
	end

	local function ReadCurrencyEarned(CurrencyId: string): number?
		local Stats = ReadPlayerField("Stats")

		if not Stats then
			return nil
		end

		return CurrencyId == "gems" and Stats.TotalGemsEarned or Stats.TotalGoldEarned
	end

	local function CurrencyRouteKey(FarmObjective: Job): string
		return table.concat({
			FarmObjective.CurrencyId or "",
			FarmObjective.Kind,
			FarmObjective.World or "",
			FarmObjective.CampId or FarmObjective.RaidId or FarmObjective.MissionId or "",
			FarmObjective.Kind == "raid" and tostring(FarmObjective.RaidTier or State.AdaptiveTier) or "",
		}, ":")
	end

	local function EstimateCurrencyDrops(Drops: any, CurrencyId: string): number
		local ExpectedAmount = 0

		for _, Drop in ipairs(Drops or {}) do
			if (Drop.item or Drop.itemId) == CurrencyId then
				local Minimum = Drop.min or Drop.amount or 0
				local Maximum = Drop.max or Drop.amount or Minimum

				ExpectedAmount += (Minimum + Maximum) * 0.5 * (Drop.chance or 1)
			end
		end

		return ExpectedAmount
	end

	local function RecordCurrencyReadError(Label: string, Error: any): ()
		if State.CurrencyReadFailures[Label] then
			return
		end

		State.CurrencyReadFailures[Label] = true
		RecordFarmError(Label .. ": " .. tostring(Error))
	end

	local function SampleCurrencyIncome(): ()
		if not State.Enabled then
			return
		end

		local CurrencyId = (State.Job and State.Job.CurrencyId)
			or (IsInPrivateRun() and State.CurrencyRoute and State.CurrencyRoute.CurrencyId)
			or (FarmSettings.Mode == "Coins" and "gold" or "gems")
		local TotalEarned = ReadCurrencyEarned(CurrencyId)
		local CurrentTime = os.time()

		if not TotalEarned then
			return
		end

		if State.CurrencyStartedAt == 0 then
			State.CurrencyStartedAt = CurrentTime
			State.CurrencyEarnedAtStart = ReadCurrencyEarned("gems") or 0
		end

		if
			State.CurrencyLastAt > 0
			and State.CurrencyRoute
			and State.CurrencyRoute.CurrencyId == CurrencyId
			and (
				FarmSettings.Mode == "Coins"
				or FarmSettings.Mode == "Gems"
				or (FarmSettings.Mode == "Smart" and State.Job and State.Job.CurrencyId == CurrencyId)
				or (FarmSettings.Mode == "Smart" and IsInPrivateRun())
			)
		then
			local ElapsedSeconds = math.max(0, CurrentTime - State.CurrencyLastAt)
			local EarnedCurrency = math.max(0, TotalEarned - State.CurrencyLastEarned)
			local RouteKey = CurrencyRouteKey(State.CurrencyRoute)
			local CurrencyYield = State.CurrencyRates[RouteKey] or { Earned = 0, Seconds = 0, LastAt = CurrentTime }

			CurrencyYield.Earned += EarnedCurrency
			CurrencyYield.Seconds += ElapsedSeconds
			CurrencyYield.LastAt = CurrentTime
			if CurrencyYield.Seconds > 300 then
				CurrencyYield.Earned *= 300 / CurrencyYield.Seconds
				CurrencyYield.Seconds = 300
			end

			State.CurrencyRates[RouteKey] = CurrencyYield
		end

		State.CurrencyLastEarned = TotalEarned
		State.CurrencyLastAt = CurrentTime
	end

	SelectCurrencyObjective = function(CurrencyId: string, Preview: boolean?): (Job?, string?)
		if not Preview then
			ObserveBossRespawns()
		end

		local Items = ReadPlayerField("Items") or {}
		local TargetCount = CurrencyId == "gems" and FarmSettings.GemTarget or FarmSettings.CoinTarget

		if TargetCount > 0 and (Items[CurrencyId] or 0) >= TargetCount then
			return nil, "Currency goal reached"
		end

		local CurrencyRoutes = {}
		local RouteMode = CurrencyId == "gems" and FarmSettings.GemRoute or "Smart"
		local ClearedBosses = ReadPlayerField("ClearedBosses") or {}
		local CurrentRoute = State.CurrencyRoute

		if
			CurrentRoute
			and CurrentRoute.CurrencyId == CurrencyId
			and CurrentRoute.Kind == "mission"
			and State.Runs == State.CurrencyMissionRunCount
			and not ObjectivePaused(CurrentRoute)
		then
			return CurrentRoute, "Finishing " .. (CurrentRoute.MissionId or "mission")
		end

		if CurrencyId == "gems" and (RouteMode == "Smart" or RouteMode == "Missions") then
			local QuestContext = Peek(Modules.Context)
			local BestMission = nil
			local BestGems = 0

			for _, Mission in ipairs(Modules.Missions.getAll()) do
				local Gems = EstimateCurrencyDrops(Mission.rewards, "gems")

				local MissionObjective = { Kind = "mission", World = Mission.worldId, MissionId = Mission.id }

				if
					Gems > BestGems
					and (State.CurrencyMissionUntil[Mission.id] or 0) < os.time()
					and not ObjectivePaused(MissionObjective)
				then
					local MissionRead, Refusal = pcall(Modules.QuestLogic.missionRefusal, Mission.id, QuestContext)

					if MissionRead and not Refusal then
						BestMission = Mission
						BestGems = Gems
					elseif not MissionRead and not Preview then
						RecordCurrencyReadError("Mission " .. Mission.id, Refusal)
					end
				end
			end

			if BestMission then
				local MissionObjective = {
					Kind = "mission",
					World = BestMission.worldId,
					MissionId = BestMission.id,
					CurrencyId = CurrencyId,
				}

				if not Preview then
					State.CurrencyMissionUntil[BestMission.id] = os.time() + 900
					State.CurrencyMissionRunCount = State.Runs
					State.CurrencyRoute = MissionObjective
					State.CurrencyRouteAt = os.time()
				end

				return MissionObjective, string.format("%s offers %d gems", BestMission.id, BestGems)
			end
		end

		if RouteMode ~= "Missions" and RouteMode ~= "Raids" then
			for WorldIndex, WorldId in ipairs(Modules.Overworld.getReleasedWorldIds()) do
				if
					WorldId ~= Modules.Overworld.CITY_ID
					and not Modules.Overworld.isWorldUnlocked(ClearedBosses, WorldId)
				then
					continue
				end

				local WorldPriority = WorldIndex * 3
				local DropsRead, KillDrops = pcall(Modules.Overworld.getKillDrops, WorldId)

				if DropsRead then
					WorldPriority += EstimateCurrencyDrops(KillDrops, CurrencyId)
				elseif not Preview then
					RecordCurrencyReadError("World drops " .. WorldId, KillDrops)
				end

				table.insert(CurrencyRoutes, {
					Objective = { Kind = "kill", World = WorldId, EnemyId = "Any", CurrencyId = CurrencyId },
					TrialPriority = WorldPriority,
				})

				local BestCampRoute = nil
				local BestChestRate = 0

				for CampId, Camp in pairs(Modules.Overworld.getCamps(WorldId)) do
					if Camp.bossCharacterId then
						local ReadyAt = State.BossReadyAt[WorldId .. ":" .. CampId] or 0
						local ChestReward = 0

						for _, Route in ipairs(Modules.EnemyDrops.of(Camp.bossCharacterId)) do
							if Route.worldId == WorldId and Route.kind == "chest" then
								ChestReward = math.max(ChestReward, EstimateCurrencyDrops(Route.drops, CurrencyId))
							end
						end

						if ChestReward > 0 and ReadyAt <= workspace:GetServerTimeNow() then
							local RespawnRead, RespawnSeconds =
								pcall(Modules.Overworld.getCampRespawnSeconds, WorldId, CampId)
							local WaitSeconds = RespawnRead and tonumber(RespawnSeconds) or 180
							if not tonumber(RespawnSeconds) and not Preview then
								RecordCurrencyReadError(
									"Boss return " .. CampId,
									tostring(RespawnSeconds) .. "; using 180 seconds"
								)
							end
							local ChestRate = ChestReward / math.max(30, WaitSeconds)

							if ChestRate > BestChestRate then
								BestCampRoute = {
									Kind = "kill",
									World = WorldId,
									EnemyId = Camp.bossCharacterId,
									CampId = CampId,
									CurrencyId = CurrencyId,
								}
								BestChestRate = ChestRate
							end
						end
					end
				end

				if BestCampRoute then
					table.insert(CurrencyRoutes, { Objective = BestCampRoute, TrialPriority = BestChestRate * 8 })
				end
			end
		end

		if CurrencyId == "gems" and (RouteMode == "Smart" or RouteMode == "Raids") and RaidCooldownSeconds() <= 0 then
			local Standing = Peek(Modules.Offers.Standing)
			local Offered = Peek(Modules.Offers.OfferedPairs) or {}
			local RaidTier = FarmSettings.AdaptiveRaidTier and State.AdaptiveTier or FarmSettings.RaidTier
			local RaidOffer = nil
			local OfferKeys = Peek(Modules.Offers.Keys)
			local OfferDay = Peek(Modules.Offers.Day)

			for _, OfferedRaid in ipairs(Offered) do
				if RaidTeamAllowed(OfferedRaid) then
					RaidOffer = RaidOffer or OfferedRaid

					if OfferKeys and (OfferKeys.freeChestDays or {})[OfferedRaid.baseId] ~= OfferDay then
						RaidOffer = OfferedRaid
						break
					end
				end
			end

			if Standing and RaidTier <= Standing.opened_tier and RaidOffer then
				local GemsRead, RaidGems = pcall(Modules.RaidRun.chestGems, RaidOffer.baseId, RaidTier)
				local TrialPriority = GemsRead and tonumber(RaidGems) or nil
				if not TrialPriority and not Preview then
					RecordCurrencyReadError("Raid chest gems", tostring(RaidGems) .. "; using baseline estimate")
				end

				local Record = State.RaidTierRecords[tostring(RaidTier)]
				local Attempts = Record and Record.Attempts or 0
				local Wins = Record and Record.Wins or 0
				local WinChance = (Wins + 1) / (Attempts + 2)

				table.insert(CurrencyRoutes, {
					Objective = {
						Kind = "raid",
						RaidId = RaidOffer.baseId,
						RaidTier = RaidTier,
						CurrencyId = CurrencyId,
					},
					TrialPriority = TrialPriority and TrialPriority * WinChance / 240 or 3,
				})
			end
		end

		local RaidChoice = nil
		local BestObservedRate = 0

		for _, CandidateRoute in ipairs(CurrencyRoutes) do
			if CandidateRoute.Objective.Kind == "raid" then
				RaidChoice = CandidateRoute
			else
				local CurrencyYield = State.CurrencyRates[CurrencyRouteKey(CandidateRoute.Objective)]

				if CurrencyYield and CurrencyYield.Seconds >= 30 then
					BestObservedRate = math.max(BestObservedRate, CurrencyYield.Earned / CurrencyYield.Seconds)
				end
			end
		end

		if RaidChoice and RaidChoice.TrialPriority > BestObservedRate * 1.15 then
			if not Preview then
				State.CurrencyRoute = RaidChoice.Objective
				State.CurrencyRouteAt = os.time()
				State.CurrencyLastEarned = ReadCurrencyEarned(CurrencyId) or 0
				State.CurrencyLastAt = os.time()
			end

			return RaidChoice.Objective, "Raid pays more than measured farms"
		end

		table.sort(CurrencyRoutes, function(Left: any, Right: any): boolean
			return Left.TrialPriority > Right.TrialPriority
		end)

		if #CurrencyRoutes == 0 then
			return nil, "No unlocked currency route"
		end

		if CurrentRoute and not Preview and os.time() - State.CurrencyRouteAt < FarmSettings.CurrencyRouteSeconds then
			for _, CandidateRoute in ipairs(CurrencyRoutes) do
				if
					CurrencyRouteKey(CandidateRoute.Objective) == CurrencyRouteKey(CurrentRoute)
					and not ObjectivePaused(CurrentRoute)
				then
					return CurrentRoute, "Measuring " .. CurrentRoute.Kind .. " in " .. (CurrentRoute.World or "raid")
				end
			end
		end

		local ChosenRoute = nil
		local BestEarnedPerSecond = -1

		for _, CandidateRoute in ipairs(CurrencyRoutes) do
			if ObjectivePaused(CandidateRoute.Objective) then
				continue
			end

			local CurrencyYield = State.CurrencyRates[CurrencyRouteKey(CandidateRoute.Objective)]

			if not CurrencyYield or CurrencyYield.Seconds < 30 or os.time() - (CurrencyYield.LastAt or 0) >= 1800 then
				ChosenRoute = CandidateRoute.Objective
				break
			end

			local EarnedPerSecond = CurrencyYield.Earned / CurrencyYield.Seconds

			if EarnedPerSecond > BestEarnedPerSecond then
				BestEarnedPerSecond = EarnedPerSecond
				ChosenRoute = CandidateRoute.Objective
			end
		end

		if not ChosenRoute then
			return nil, "No currency route is ready"
		end

		if not Preview then
			State.CurrencyRoute = ChosenRoute
			State.CurrencyRouteAt = os.time()
			State.CurrencyLastEarned = ReadCurrencyEarned(CurrencyId) or 0
			State.CurrencyLastAt = os.time()
		end

		return ChosenRoute, string.format("%s in %s", ChosenRoute.Kind, ChosenRoute.World or "raid")
	end

	local function SelectFarmObjective(): Job?
		if FarmSettings.Mode == "Coins" then
			return SelectCurrencyObjective("gold")
		end

		if FarmSettings.Mode == "Gems" then
			return SelectCurrencyObjective("gems")
		end

		if FarmSettings.Mode == "Smart" then
			return SelectPriorityObjective()
		end

		if FarmSettings.Mode == "Upgrades" then
			return nil
		end

		if FarmSettings.Mode == "Mobs" then
			return {
				Kind = "kill",
				World = FarmSettings.World == "Current" and ReadCurrentWorld() or FarmSettings.World,
			}
		end

		if FarmSettings.Mode == "Bosses" then
			return {
				Kind = "boss",
				World = FarmSettings.World == "Current" and ReadCurrentWorld() or FarmSettings.World,
			}
		end

		if FarmSettings.Mode == "Missions" then
			return { Kind = "mission", MissionId = FarmSettings.Mission }
		end

		if FarmSettings.Mode == "Raids" then
			return { Kind = "raid" }
		end

		if FarmSettings.Mode == "Tower" then
			return { Kind = "tower", TowerId = FarmSettings.TowerId }
		end

		return SelectQuestObjective()
			or { Kind = "kill", World = FarmSettings.World == "Current" and ReadCurrentWorld() or FarmSettings.World }
	end

	function ScriptSession.PreviewSmartPlan(): (Job?, string?)
		return SelectPriorityObjective(true)
	end

	local function AdvanceQuestProgress(): (boolean?, string?)
		if not State.Features.Quests or IsInPrivateRun() or not AcquireActionCooldown("Quests", 2) then
			return false, nil
		end

		local QuestContext = Peek(Modules.Context)

		for QuestId in pairs(QuestContext.questProgress or {}) do
			if Modules.QuestLogic.getQuestState(QuestId, QuestContext) ~= "claimable" then
				continue
			end

			local Npc = Modules.QuestLogic.handInNpc(QuestId, QuestContext)

			SetActivityText("Claiming " .. QuestId)
			if Npc then
				local Target = Modules.QuestGo.target(QuestId, QuestContext)

				if Target and Target.worldId and Target.worldId ~= ReadCurrentWorld() then
					local Arrived, Error = TravelToWorld(Target.worldId)

					if not Arrived then
						return true, Error
					end
				end

				local Model = Modules.NpcModels.shown(Npc)
				local Position = Model and Model.Parent and FindInstancePosition(Model)

				if Position then
					local Arrived, Error = ApproachPosition(Position, 9)

					if not Arrived then
						return true, Error
					end
				end

				local Claimed, Error = InvokeGameRequest("ClaimNpcOffer", Npc, QuestId)

				if Claimed then
					QueueWebhookReport("Quests", "Quest completed", QuestId)
				end

				return Claimed, Error
			end

			local Claimed, Error = InvokeGameRequest("ClaimQuest", QuestId)

			if Claimed then
				QueueWebhookReport("Quests", "Quest completed", QuestId)
			end

			return Claimed, Error
		end

		local Lines = Modules.Quests.getAllLines()
		local Ids = {}

		for QuestId in pairs(Lines) do
			table.insert(Ids, QuestId)
		end

		table.sort(Ids)
		for _, LineId in ipairs(Ids) do
			local Line = Lines[LineId]
			local QuestId = Line.quests[((QuestContext.claimedQuestlines or {})[LineId] or 0) + 1]

			if not QuestId then
				continue
			end

			local Offer = Modules.QuestLogic.getOffer(QuestId, QuestContext)

			if not Offer or not Offer.available then
				continue
			end

			local Target = Modules.QuestGo.target(QuestId, QuestContext)

			if Target and Target.worldId and ReadCurrentWorld() ~= Target.worldId then
				local Arrived, Error = TravelToWorld(Target.worldId)

				if not Arrived then
					return true, Error
				end
			end

			local Model = Modules.NpcModels.shown(Offer.npcId)

			if not Model or not Model.Parent then
				continue
			end

			local Position = FindInstancePosition(Model)

			if not Position then
				continue
			end

			local Arrived, Error = ApproachPosition(Position, 9)

			if not Arrived then
				return true, Error
			end

			local Met, MetError = SendGameEvent("MeetNpc", Offer.npcId)

			if not Met then
				return nil, MetError
			end

			SetActivityText("Accepting " .. QuestId)
			return InvokeGameRequest("AcceptNpcQuest", Offer.npcId, QuestId)
		end

		return false, nil
	end

	local function PurchaseRepair(RepairId: string): (boolean?, string?)
		local Repaired = ReadPlayerField("Repaired") or {}

		if Repaired[RepairId] then
			return true, nil
		end

		if not State.Features.Repairs then
			return nil, "Enable repairs to unlock " .. RepairId
		end

		local RepairDefinition = Modules.Repairs.get(RepairId)

		if not RepairDefinition then
			return nil, "Repair missing: " .. RepairId
		end

		local Plan, PlanError = Modules.RepairRules.planRepair(
			Repaired,
			ReadPlayerField("ClearedBosses"),
			ReadPlayerField("Items"),
			RepairId
		)

		if not Plan then
			return nil, PlanError
		end

		if RepairDefinition.requires and not Repaired[RepairDefinition.requires] then
			return nil, "Repair prerequisite: " .. RepairDefinition.requires
		end

		if
			RepairDefinition.requiredWorld
			and not Modules.Overworld.isWorldUnlocked(ReadPlayerField("ClearedBosses"), RepairDefinition.requiredWorld)
		then
			return nil, "Repair world locked: " .. RepairDefinition.requiredWorld
		end

		local Currency = Modules.Repairs.currencyOf(RepairDefinition)

		if Currency ~= "gold" then
			return nil, "Repair requires separately selected currency: " .. Currency
		end

		local Price = RepairDefinition.price
		local Gold = (ReadPlayerField("Items") or {}).gold or 0

		if not Price or Gold - Price < GetGoldReserve() or State.GoldSpent + Price > FarmSettings.GoldBudget then
			return nil, "Repair gold reserve or budget reached: " .. RepairId
		end

		if not AcquireActionCooldown("Repair:" .. RepairId, 8) then
			return false, nil
		end

		SetActivityText("Repairing " .. RepairDefinition.label)
		local RepairPurchased, Error = InvokeGameRequest("RepairObject", RepairId)

		if not RepairPurchased then
			return nil, Error
		end

		State.GoldSpent += Price
		return false, nil
	end

	function ScriptSession.PreviewSpendingPlan(): any
		local Gold = (ReadPlayerField("Items") or {}).gold or 0
		local Reserve = GetGoldReserve()
		local BudgetLeft = math.max(0, FarmSettings.GoldBudget - State.GoldSpent)
		local Spendable = math.max(0, math.min(Gold - Reserve, BudgetLeft))
		local Upgrade = FarmSettings.UpgradeId ~= "" and Modules.Repairs.get(FarmSettings.UpgradeId)
		local Price = Upgrade and Upgrade.price or 0

		return {
			Gold = Gold,
			Reserve = Reserve,
			Spendable = Spendable,
			UpgradeId = FarmSettings.UpgradeId,
			UpgradePrice = Price,
			UpgradeGap = math.max(0, Price - Spendable),
		}
	end

	local function AdvanceFarmObjective(FarmObjectiveOverride: Job?): (boolean?, string?)
		if IsInPrivateRun() then
			return false, nil
		end

		State.Job = FarmObjectiveOverride or SelectFarmObjective()
		local FarmObjective = State.Job

		if not FarmObjective then
			return false, nil
		end

		if FarmObjective.World and FarmObjective.World ~= ReadCurrentWorld() then
			local Arrived, Error = TravelToWorld(FarmObjective.World)

			return true, Error
		end

		if FarmObjective.Kind == "tower" then
			local TowerId = FarmObjective.TowerId or "infinite"
			local Tower = Modules.TowerMode.getTower(TowerId)

			if not Tower then
				return nil, "Tower unavailable: " .. TowerId
			end

			local Checked, Open = pcall(Modules.TowerMode.isOpen, TowerId, Peek(Modules.Context))
			if not Checked then
				return nil, tostring(Open)
			end
			if not Open then
				return nil, "Tower is locked: " .. TowerId
			end
			if not AcquireActionCooldown("StartTower", 8) then
				return true, nil
			end

			SetActivityText("Entering " .. TowerId .. " tower")
			return InvokeGameRequest("Tower_Start", TowerId)
		end

		if FarmObjective.Kind == "boss" then
			local BossWorldId = FarmObjective.World

			if not BossWorldId or BossWorldId == Modules.Overworld.CITY_ID then
				return nil, "Select a world with a boss"
			end

			local Gate = nil

			for _, BossGate in ipairs(CollectionService:GetTagged("BossGate")) do
				if
					BossGate.Parent
					and BossGate:IsDescendantOf(workspace)
					and BossGate:GetAttribute("WorldId") == BossWorldId
				then
					Gate = BossGate
					break
				end
			end

			if Gate then
				local Position = FindInstancePosition(Gate)

				if Position then
					local Arrived, Error = ApproachPosition(Position, 10)

					if not Arrived then
						return true, Error
					end
				end
			end

			local GateRepair = Modules.Repairs.forBossGate(BossWorldId)

			if GateRepair and not (ReadPlayerField("Repaired") or {})[GateRepair.id] then
				local Repaired, Error = PurchaseRepair(GateRepair.id)

				if not Repaired then
					if Error then
						SetActivityText(Error)
					end

					State.Job = { Kind = "kill", World = BossWorldId }
					return false, nil
				end
			end

			if AcquireActionCooldown("ChallengeBoss", 10) then
				SetActivityText("Challenging " .. Modules.Bosses.getName(BossWorldId))
				return InvokeGameRequest("ChallengeBoss", BossWorldId)
			end

			return true, nil
		end

		if FarmObjective.Kind == "mission" then
			if not FarmObjective.MissionId or FarmObjective.MissionId == "" then
				return nil, "Choose a mission"
			end

			local MissionDefinition = Modules.Missions.get(FarmObjective.MissionId)

			if not MissionDefinition then
				return nil, "Mission unavailable: " .. FarmObjective.MissionId
			end

			local Refusal = Modules.QuestLogic.missionRefusal(FarmObjective.MissionId, Peek(Modules.Context))

			if Refusal then
				return nil, Refusal
			end

			if MissionDefinition.worldId and ReadCurrentWorld() ~= MissionDefinition.worldId then
				local Arrived, Error = TravelToWorld(MissionDefinition.worldId)

				if not Arrived then
					return true, Error
				end
			end

			local Lobby = Peek(Modules.Lobby.CurrentLobby)

			if not Lobby then
				if AcquireActionCooldown("OpenMission", 5) then
					Modules.Lobby.OpenMission(FarmObjective.MissionId)
				end
			elseif Lobby.leaderUserId ~= LocalPlayer.UserId then
				return nil, "Current party is led by another player"
			elseif Lobby.gamemodeData.missionId ~= FarmObjective.MissionId then
				if AcquireActionCooldown("OpenMission", 5) then
					Modules.Lobby.OpenMission(FarmObjective.MissionId)
				end
			elseif Lobby.state == "selecting" and AcquireActionCooldown("ReadyLobby", 6) then
				Modules.Lobby.ToggleReady()
			end

			SetActivityText("Starting " .. FarmObjective.MissionId)
			return true, nil
		end

		if FarmObjective.Kind == "raid" then
			if RaidCooldownSeconds() > 0 then
				return false, nil
			end

			local Offered = {}

			for _, RaidOffer in ipairs(Peek(Modules.Offers.OfferedPairs) or {}) do
				if RaidTeamAllowed(RaidOffer) then
					table.insert(Offered, RaidOffer)
				end
			end

			local Pair = nil
			local Keys = Peek(Modules.Offers.Keys)
			local Day = Peek(Modules.Offers.Day)
			if FarmObjective.RaidId then
				for _, RaidOffer in ipairs(Offered) do
					if RaidOffer.baseId == FarmObjective.RaidId then
						Pair = RaidOffer
						break
					end
				end
			end

			if
				not Pair
				and FarmSettings.Raid == "Rotation"
				and Keys
				and State.LastRaidAction ~= "Retry raid"
			then
				for _, RaidOffer in ipairs(Offered) do
					if
						(Keys.freeChestDays or {})[RaidOffer.baseId] ~= Day
						and (State.LastRaidAction ~= "Next raid" or RaidOffer.baseId ~= State.LastRaidBaseId)
					then
						Pair = RaidOffer
						break
					end
				end
			end

			if not Pair then
				for _, RaidOffer in ipairs(Offered) do
					local MatchesRetry = State.LastRaidAction ~= "Retry raid" or State.LastRaidBaseId == ""

					if RaidOffer.baseId == State.LastRaidBaseId then
						MatchesRetry = true
					end

					if
						(
							FarmSettings.Raid == "Rotation"
							or RaidOffer.baseId == FarmSettings.Raid
						)
						and MatchesRetry
						and (State.LastRaidAction ~= "Next raid" or RaidOffer.baseId ~= State.LastRaidBaseId)
					then
						Pair = RaidOffer
						break
					end
				end
			end

			if not Pair and State.LastRaidAction == "Next raid" then
				for _, RaidOffer in ipairs(Offered) do
					if
						FarmSettings.Raid == "Rotation"
						or RaidOffer.baseId == FarmSettings.Raid
					then
						Pair = RaidOffer
						break
					end
				end
			end

			if not Pair then
				return nil, "Selected raid is outside the current rotation"
			end

			local Standing = Peek(Modules.Offers.Standing)
			local RaidTier = FarmSettings.AdaptiveRaidTier and State.AdaptiveTier or FarmSettings.RaidTier

			if not Standing or RaidTier > Standing.opened_tier then
				return nil, "Raid tier locked"
			end

			local RaidSelectionChanged = State.LastRaidTier ~= RaidTier
				or State.LastRaidBaseId ~= Pair.baseId
				or State.LastRaidWildcardId ~= Pair.wildcardId
			State.LastRaidTier = RaidTier
			State.LastRaidBaseId = Pair.baseId
			State.LastRaidWildcardId = Pair.wildcardId
			if RaidSelectionChanged and FarmSettings.ResumeAfterTeleport then
				local Saved, SaveError = SaveTeleportResume()

				if not Saved then
					RecordFarmError(SaveError or "Raid selection save failed")
				end
			end

			local Lobby = Peek(Modules.Lobby.CurrentLobby)

			if
				not Lobby
				or Lobby.gamemodeId ~= "raid"
				or Lobby.gamemodeData.baseId ~= Pair.baseId
				or Lobby.gamemodeData.tier ~= RaidTier
			then
				if Lobby and Lobby.leaderUserId ~= LocalPlayer.UserId then
					return nil, "Current party is led by another player"
				end

				if AcquireActionCooldown("ChooseRaid", 6) then
					Modules.Lobby.SetChosenChallenge(Pair.baseId, RaidTier)
				end
			elseif Lobby.state == "selecting" and AcquireActionCooldown("ReadyLobby", 6) then
				Modules.Lobby.ToggleReady()
			end

			SetActivityText(string.format("Starting %s tier %d", Pair.baseId, RaidTier))
			return true, nil
		end

		if FarmObjective.Kind == "find" then
			for _, QuestItemModel in ipairs(CollectionService:GetTagged("QuestItem")) do
				if not QuestItemModel.Parent or not QuestItemModel:IsDescendantOf(workspace) then
					continue
				end

				local Spot = QuestItemModel:GetAttribute(Modules.QuestItems.ID_ATTRIBUTE)

				if not Spot or Modules.QuestLogic.spotFound(FarmObjective.QuestId, Spot, Peek(Modules.Context)) then
					continue
				end

				local Quests = Modules.QuestLogic.questsFinding(Spot)

				if not table.find(Quests, FarmObjective.QuestId) then
					continue
				end

				local Position = FindInstancePosition(QuestItemModel)

				if not Position then
					continue
				end

				local Arrived, Error = ApproachPosition(Position, 7)

				if not Arrived then
					return true, Error
				end

				SetActivityText("Collecting " .. Spot)
				return InvokeGameRequest("FindQuestItem", Spot)
			end
		end

		return false, nil
	end

	local function OpenEligibleChests(): (boolean?, string?)
		if
			not State.Features.Loot
			and not (State.Job and State.Job.CampId and (State.Job.MaterialId or State.Job.CurrencyId))
		then
			return false, nil
		end

		local HumanoidRootPart = FindCharacterRoot()

		if not HumanoidRootPart then
			return false, nil
		end

		local MaterialCampPosition = State.Job and State.Job.MaterialId and State.Job.CampId
			and FindBossCampPosition(State.Job.World, State.Job.CampId) or nil
		local Chests = CollectionService:GetTagged("Chest")

		if MaterialCampPosition then
			table.sort(Chests, function(Left: Instance, Right: Instance): boolean
				local LeftPosition = FindInstancePosition(Left)
				local RightPosition = FindInstancePosition(Right)
				local LeftDistance = LeftPosition and (LeftPosition - MaterialCampPosition).Magnitude or math.huge
				local RightDistance = RightPosition and (RightPosition - MaterialCampPosition).Magnitude or math.huge

				return LeftDistance < RightDistance
			end)
		end

		for _, Chest in ipairs(Chests) do
			if not Chest.Parent or not Chest:IsDescendantOf(workspace) then
				continue
			end

			local ChestId = Chest:GetAttribute("ChestId")
			local Position = FindInstancePosition(Chest)

			if not ChestId or not Position then
				continue
			end

			if
				not Modules.ChestClaimants.mayClaim(
					Chest:GetAttribute(Modules.ChestClaimants.ATTRIBUTE),
					LocalPlayer.UserId
				)
			then
				continue
			end

			local ChestKeyId = Chest:GetAttribute(Modules.ChestClaimants.KEY_ATTRIBUTE)

			if
				ChestKeyId
				and not Modules.ChestClaimants.opensFor(
					Chest:GetAttribute(Modules.ChestClaimants.FREE_ATTRIBUTE),
					LocalPlayer.UserId,
					(ReadPlayerField("Items") or {})[ChestKeyId]
				)
			then
				continue
			end

			local NeedsKey = ChestKeyId
				and not Modules.ChestClaimants.opensFor(
					Chest:GetAttribute(Modules.ChestClaimants.FREE_ATTRIBUTE),
					LocalPlayer.UserId,
					0
				)

			if NeedsKey and State.Job and State.Job.CurrencyId and not State.Features.Loot then
				continue
			end

			if
				NeedsKey
				and (
					(FarmSettings.KeyChestLimit > 0 and State.KeyChests >= FarmSettings.KeyChestLimit)
					or ((ReadPlayerField("Items") or {})[ChestKeyId] or 0) <= FarmSettings.KeyReserve
				)
			then
				continue
			end

			local MaterialChest = MaterialCampPosition
				and (Position - MaterialCampPosition).Magnitude <= 100

			if (Position - HumanoidRootPart.Position).Magnitude > 150
				and not IsInPrivateRun() and not MaterialChest then
				continue
			end

			if not AcquireActionCooldown("Chest:" .. tostring(ChestId), 8) then
				continue
			end

			SetActivityText("Opening chest")
			local Arrived, Error = ApproachPosition(Position, 9)

			if not Arrived then
				State.Cooldowns["Chest:" .. tostring(ChestId)] = 0
				return true, Error
			end

			local MaterialId = State.Job and State.Job.MaterialId
			if MaterialId and State.Webhook.LastMaterialCount[MaterialId] == nil then
				State.Webhook.LastMaterialCount[MaterialId] = (ReadPlayerField("Items") or {})[MaterialId] or 0
			end

			local Sent, Message = SendGameEvent("OpenChest", ChestId)
			if Sent and IsInPrivateRun() then
				State.RaidChestRequestedAt = os.clock()
				State.RaidChestRequests += 1
			end

			if Sent and NeedsKey then
				State.KeyChests += 1
			end

			if Sent and MaterialId then
				task.delay(2, function(): ()
					if State.Destroyed then
						return
					end

					local Current = (ReadPlayerField("Items") or {})[MaterialId] or 0
					local Previous = State.Webhook.LastMaterialCount[MaterialId] or Current

					State.Webhook.LastMaterialCount[MaterialId] = Current
					if Current > Previous then
						QueueWebhookReport(
							"Materials",
							"Material collected",
							string.format("%s +%d (%d total)", MaterialId, Current - Previous, Current)
						)
					end
				end)
			end

			return Sent, Message
		end

		return false, nil
	end

	local function HasRaidChestToClaim(): boolean
		for _, Chest in ipairs(CollectionService:GetTagged("Chest")) do
			if Chest.Parent and Chest:IsDescendantOf(workspace) then
				local ClaimRead, Claimable = pcall(
					Modules.ChestClaimants.mayClaim,
					Chest:GetAttribute(Modules.ChestClaimants.ATTRIBUTE),
					LocalPlayer.UserId
				)

				if ClaimRead and Claimable then
					return true
				end
			end
		end

		return false
	end

	local CardScores = {
		Smart = {
			second_wind = 90,
			giant_slayer = 85,
			showdown = 75,
			grievous_wounds = 70,
			double_dose = 65,
			no_respite = 65,
			killer_instinct = 62,
			mend = 55,
			overload = 67,
			quickcast = 63,
			elemental_fury = 70,
			hold_the_line = 50,
			shatter = 65,
			deadeye = 60,
			finisher = 68,
			behind_the_shield = 62,
			triage = 50,
		},
		Damage = {
			giant_slayer = 95,
			finisher = 90,
			showdown = 85,
			elemental_fury = 82,
			overload = 80,
			killer_instinct = 78,
			shatter = 76,
			deadeye = 74,
			behind_the_shield = 72,
			double_dose = 70,
		},
		Survival = {
			second_wind = 100,
			mend = 90,
			hold_the_line = 84,
			triage = 78,
			no_respite = 72,
			grievous_wounds = 70,
		},
	}

	local function ScoreRaidCard(CardId: string, Intermission: any): (number, string)
		local Boon = Modules.RaidRun.getBoon(CardId)

		if not Boon then
			return -100, "unknown card"
		end

		local Preset = CardScores[FarmSettings.CardMode] or CardScores.Smart
		local Score = FarmSettings.CardMode == "Custom" and 0 or (Preset[CardId] or 40)
		local Reason = Boon.line or Boon.name or CardId
		local Taken = Intermission.taken or Intermission.cardsTaken or {}
		local Champions = ReadPlayerField("Champions") or {}
		local TeamClasses = {}
		local TeamElements = {}
		local TeamCount = 0

		for _, Uid in ipairs(ReadPlayerField("EquippedChampions") or {}) do
			local Champion = Champions[Uid]

			if Champion then
				local Definition = Modules.CharacterDefs.get(Champion.id)
				TeamCount += 1

				if Definition.class then
					TeamClasses[Definition.class] = (TeamClasses[Definition.class] or 0) + 1
				end

				if Definition.element then
					TeamElements[Definition.element] = (TeamElements[Definition.element] or 0) + 1
				end
			end
		end

		local WantedClass = Boon.class or (Boon.needs and Boon.needs.class)

		if WantedClass and TeamClasses[WantedClass] then
			Score += math.min(32, TeamClasses[WantedClass] * 11)
			Reason ..= " Matches your " .. WantedClass .. " team."
		elseif WantedClass then
			Score -= 45
		end

		if Boon.element and TeamElements[Boon.element] then
			Score += math.min(25, TeamElements[Boon.element] * 10)
		end

		if Boon.threat and typeof(Intermission.threats) == "table" and Intermission.threats[Boon.threat] then
			Score += 35
			Reason ..= " Answers the next threat."
		end

		if Boon.bossOnly and typeof(Intermission.roundIndex) == "number" then
			local RaidBase = Modules.RaidRun.getBase(State.LastRaidBaseId)
			local RoundCount = RaidBase and #(RaidBase.rounds or {}) or 0

			if RoundCount > 0 then
				Score += math.floor(30 * math.clamp(Intermission.roundIndex / RoundCount, 0, 1))
			end
		end

		for _, PartnerId in ipairs(Boon.combosWith or {}) do
			if Taken[PartnerId] or table.find(Taken, PartnerId) then
				Score += 20
			end
		end

		if Boon.restores and (FarmSettings.CardMode == "Survival" or State.RaidLosses > 0) then
			Score += 15 + math.min(State.RaidLosses, 3) * 5
			Reason ..= " Helps after a difficult run."
		end

		if Boon.restores and TeamCount > 0 and State.TeamHealthRatio then
			Score += math.floor((1 - math.clamp(State.TeamHealthRatio, 0, 1)) * 70)
		end

		if CardId == "mend" and State.LastRaidWildcardId == "weak_supports" and TeamClasses.Support then
			Score += 35
			Reason ..= " Helps your healers in this raid."
		end

		if Taken[CardId] or table.find(Taken, CardId) then
			Score -= 30
		end

		Score += FarmSettings.CardWeights[CardId] or 0

		for PriorityIndex, Wanted in ipairs(FarmSettings.CardPriority) do
			if Wanted == CardId then
				Score += 100 - PriorityIndex
				break
			end
		end

		return Score, Reason
	end

	local function SelectRaidCard(Intermission: any): (string?, string?)
		local BestId = nil
		local BestScore = -math.huge
		local BestReason = nil

		for _, CardId in ipairs(Intermission.cards or {}) do
			local Score, Reason = ScoreRaidCard(CardId, Intermission)

			if Score > BestScore then
				BestId = CardId
				BestScore = Score
				BestReason = Reason
			end
		end

		return BestId, BestReason
	end

	function ScriptSession.RankRaidCards(CardIds: { string }, Taken: { string }?): { any }
		local RankedCards = {}

		for _, CardId in ipairs(CardIds) do
			local Score, Reason = ScoreRaidCard(CardId, { taken = Taken or {} })

			table.insert(RankedCards, { CardId = CardId, Score = Score, Effect = Reason })
		end

		table.sort(RankedCards, function(Left, Right): boolean
			return Left.Score > Right.Score
		end)

		return RankedCards
	end

	local function AdvanceRunProgress(): (boolean?, string?)
		if not State.Features.ContinueRuns then
			return false, nil
		end

		if IsInPrivateRun() and Peek(Modules.Globals.GamemodeId) == "raid" then
			local RaidFolder = ReplicatedStorage:FindFirstChild("GamemodeState")
			local ActivityRead, ActivityId = pcall(function(): any
				return RaidFolder and RaidFolder:GetAttribute("ActivityId")
			end)

			if ActivityRead and typeof(ActivityId) == "string" then
				local Parsed, Base, ActivityTier = pcall(Modules.RaidRun.parseActivityId, ActivityId)

				if Parsed and Base and typeof(ActivityTier) == "number" then
					State.LastRaidBaseId = Base.id
					State.LastRaidTier = ActivityTier

					if State.LastRaidWildcardId == "" then
						for _, RaidOffer in ipairs(Peek(Modules.Offers.OfferedPairs) or {}) do
							if RaidOffer.baseId == Base.id then
								State.LastRaidWildcardId = RaidOffer.wildcardId
								break
							end
						end
					end
				end
			end

			if RaidFolder and State.LastRaidWildcardId == "" then
				local ModifiersRaw = RaidFolder:GetAttribute("StageModifiers")
				local Decoded, Modifiers = pcall(HttpService.JSONDecode, HttpService, ModifiersRaw or "[]")

				if Decoded and typeof(Modifiers) == "table" then
					for _, Modifier in ipairs(Modifiers) do
						if Modifier.kind == "classHealing" and Modifier.class == "Support" then
							State.LastRaidWildcardId = "weak_supports"
							break
						end
					end
				end
			end
		end

		if IsInPrivateRun() and Peek(Modules.Globals.GamemodeId) == "raid" and State.RaidStartedAt == 0 then
			State.RaidStartedAt = os.clock()
		end

		if IsInPrivateRun() and Peek(Modules.Globals.CurrentWindowId) == "Dialogue" then
			if AcquireActionCooldown("Dialogue", 0.8) then
				Modules.Dialogue.Advance()
			end

			SetActivityText("Continuing mission dialogue")
			return true, nil
		end

		if IsInPrivateRun() and State.Features.Quests and Peek(Modules.Globals.CurrentWindowId) == "QuestOffer" then
			if AcquireActionCooldown("QuestOffer", 2) then
				Modules.Npc.AcceptOffer()
			end

			return true, nil
		end

		local Raw = Peek(Modules.Globals.RaidIntermission)

		if Raw and Raw ~= "" then
			local IntermissionDecoded, Intermission = pcall(HttpService.JSONDecode, HttpService, Raw)

			if not IntermissionDecoded then
				return nil, "Invalid raid intermission: " .. tostring(Intermission)
			end

			if not AcquireActionCooldown("Intermission", 1.5) then
				return true, nil
			end

			local Card, Reason = SelectRaidCard(Intermission)
			if Card and not Intermission.gateAt then
				local Sent, Error = SendGameEvent("Raid_VoteCard", Card)

				if not Sent then
					return nil, Error
				end

				if State.CardChoice ~= Card then
					State.CardChoice = Card
					RecordSessionMessage("Raid card " .. Card .. ": " .. tostring(Reason))
				end
			end

			SetActivityText("Raid intermission")
			if Intermission.gateAt then
				return SendGameEvent("Raid_ReadyNextStage")
			end

			return true, nil
		end

		if Peek(Modules.Results.HasMatchResults) and not Peek(Modules.Results.MatchOngoing) then
			if
				State.ResultSnapshot
				and State.ResultSnapshot.gamemodeId == "raid"
				and State.ResultSnapshot.status == "victory"
				and (
					os.clock() - State.ResultReceivedAt < 3
					or (os.clock() - State.ResultReceivedAt < 30 and HasRaidChestToClaim())
				)
			then
				return true, nil
			end

			if AcquireActionCooldown("ResultVote", 5) then
				RecordRunResult(State, State.ResultSnapshot)
				if State.ResultSnapshot and State.ResultSnapshot.gamemodeId == "tower" then
					SetActivityText("Tower run ended")
					ScriptSession.SetAutomationEnabled(false)
					return true, nil
				end

				local Vote = (FarmSettings.Mode == "Progression" or FarmSettings.Mode == "Smart") and "lobby"
					or FarmSettings.ResultVote

				if State.ResultSnapshot and State.ResultSnapshot.gamemodeId == "raid" then
					local AfterRaid = State.ResultSnapshot.status == "victory" and FarmSettings.AfterRaid
						or FarmSettings.AfterRaidDefeat
					State.LastRaidAction = AfterRaid

					if AfterRaid == "Stop automation" then
						ScriptSession.SetAutomationEnabled(false)
						return true, nil
					end

					Vote = AfterRaid == "Next activity" and FarmSettings.Mode ~= "Smart" and "next" or "lobby"
					if Vote == "next" and not State.ResultSnapshot.nextActivityId then
						Vote = "lobby"
					end
				end

				Modules.Results.SetVote(Vote)
				SetActivityText("Run ended: " .. Vote)
				if
					(FarmSettings.MaxRuns > 0 and State.Runs >= FarmSettings.MaxRuns)
					or (
						State.ResultSnapshot
						and State.ResultSnapshot.gamemodeId == "raid"
						and State.LastRaidAction == "Return to lobby"
					)
				then
					ScriptSession.SetAutomationEnabled(false)
				end
			end

			return true, nil
		end

		if IsInPrivateRun() and Peek(Modules.Globals.SceneHold) and AcquireActionCooldown("Scene", 1) then
			return SendGameEvent("StageScene_Continue")
		end

		if Peek(Modules.Globals.GamemodeId) == "defense" and AcquireActionCooldown("DefenseWave", 3) then
			return SendGameEvent("Defense_RequestNextWave")
		end

		return false, nil
	end

	local function EnterNextArena(): (boolean?, string?)
		if not IsInPrivateRun() or not State.Features.ContinueRuns then
			return false, nil
		end

		local StateFolder = ReplicatedStorage:FindFirstChild("GamemodeState")

		if not StateFolder then
			return nil, "GamemodeState unavailable"
		end

		local Current = StateFolder:GetAttribute("CurrentArena")
		local Maximum = StateFolder:GetAttribute("MaxArena")
		local Remaining = StateFolder:GetAttribute("EnemiesRemaining")

		if typeof(Current) ~= "number" or typeof(Maximum) ~= "number" or Remaining ~= 0 or Current >= Maximum then
			return false, nil
		end

		local Maps = workspace:FindFirstChild("Maps")

		if not Maps then
			return nil, "Run maps unavailable"
		end

		for _, Map in ipairs(Maps:GetChildren()) do
			if not Map.Parent then
				continue
			end

			local Arenas = Map:FindFirstChild("Arenas")
			local NextArena = Arenas and Arenas:FindFirstChild(tostring(Current + 1))
			local Center = NextArena and NextArena:FindFirstChild("Center")

			if Center and Center.Parent and Center:IsA("BasePart") and Center:IsDescendantOf(workspace) then
				SetActivityText("Advancing to arena " .. tostring(Current + 1))
				local Arrived, Error = ApproachPosition(Center.Position, 2)

				return true, Error
			end
		end

		return nil, "Next arena has no replicated Center marker"
	end

	local function ClaimEarnedRewards(): (boolean?, string?)
		if not State.Features.Rewards or not AcquireActionCooldown("Rewards", 12) then
			return false, nil
		end

		local QuestContext = Peek(Modules.Context)
		local Bonus = Modules.QuestLogic.getDailyBonusProgress(QuestContext)

		if Bonus and Bonus.state == "claimable" then
			return InvokeGameRequest("ClaimDailyBonus")
		end

		local Milestones = Modules.MilestoneLogic.allReadyTiers({
			stats = ReadPlayerField("Stats") or {},
			discoveredCharacters = ReadPlayerField("DiscoveredCharacters") or {},
			claimedMilestones = ReadPlayerField("ClaimedMilestones") or {},
		})

		if #Milestones > 0 then
			return InvokeGameRequest("ClaimAllMilestones")
		end

		local Discoveries = Modules.DiscoveryRewards.ready(
			ReadPlayerField("DiscoveredCharacters") or {},
			ReadPlayerField("ClaimedDiscoveries") or {}
		)

		if #Discoveries.ids > 0 then
			return InvokeGameRequest("ClaimAllDiscoveries")
		end

		if Modules.Countdown.claimable(ReadPlayerField("CountdownPack"), ReadPlayerField("TutorialStep")) then
			return SendGameEvent("CountdownPack_Claim")
		end

		for ProductId, Available in pairs(ReadPlayerField("FreeClaims") or {}) do
			if Available and not (ReadPlayerField("PurchasedPacks") or {})[ProductId] then
				return InvokeGameRequest("ClaimFreeProduct", ProductId)
			end
		end

		local Season = Peek(Modules.Season.Season)

		if Season then
			local Progress = Modules.SeasonLogic.progressFrom(Season, ReadPlayerField("SeasonPass"))

			if #Modules.SeasonLogic.claimableCells(Season, Progress) > 0 then
				return InvokeGameRequest("ClaimAllSeasonPass")
			end

			if
				Modules.SeasonLogic.claimableRepeatables(
					Season,
					ReadPlayerField("SeasonPass"),
					workspace:GetServerTimeNow()
				) > 0
			then
				for _, Repeatable in ipairs(Season.repeatables) do
					if
						Modules.SeasonLogic.repeatableStanding(Season, ReadPlayerField("SeasonPass"), Repeatable).claims
						> 0
					then
						return InvokeGameRequest("ClaimSeasonRepeatable", Repeatable.id)
					end
				end
			end
		end

		return false, nil
	end

	local function ApplyResourceChoices(): (boolean?, string?)
		local Items = ReadPlayerField("Items") or {}

		if State.Features.Boosters and AcquireActionCooldown("Booster", 8) then
			if State.MaterialsUsed >= FarmSettings.MaterialBudget then
				State.Features.Boosters = false
				return nil, "Material budget reached"
			end

			if not Modules.ItemDefs.isTimedBoost(FarmSettings.Booster) then
				return nil, "Selected item is not a timed booster"
			end

			local BoosterDefinition = Modules.ItemDefs.get(FarmSettings.Booster)

			if not Modules.ItemDefs.isReleased(FarmSettings.Booster) then
				return nil, "Timed boosters are unreleased in this build"
			end

			local Remaining = Modules.Boosts.Remaining
			local Active = Remaining and BoosterDefinition.boost and Remaining[BoosterDefinition.boost.kind]

			if not Active then
				return nil, "Selected booster has no published remaining-time value"
			end

			if Peek(Active) <= 0 and (Items[FarmSettings.Booster] or 0) > 0 then
				local BoosterReply, Error = InvokeGameRequest("UseBooster", FarmSettings.Booster)

				if not BoosterReply then
					return nil, Error
				end

				State.MaterialsUsed += 1
				return true, nil
			end
		end

		if IsInPrivateRun() then
			return false, nil
		end

		if State.Features.Upgrades and AcquireActionCooldown("Upgrade", 8) then
			if FarmSettings.UpgradeId == "" then
				return nil, "Select a permanent upgrade"
			end

			local Changed, Error = PurchaseRepair(FarmSettings.UpgradeId)

			if Changed then
				State.Features.Upgrades = false
			end

			return Changed, Error
		end

		if State.Features.Merchant and AcquireActionCooldown("Merchant", 4) then
			local MerchantId, OfferIndex = string.match(FarmSettings.MerchantOffer, "^([^:]+):(%d+)$")
			local Merchant = MerchantId and Modules.Merchants.get(MerchantId)
			local Offer = Merchant and Merchant.offers[tonumber(OfferIndex)]

			if not Offer then
				return nil, "Select a merchant offer"
			end

			if not Modules.Merchants.isOpen(Merchant, workspace:GetServerTimeNow()) then
				return nil, "Selected merchant is closed"
			end

			if not Modules.Merchants.isOfferUnlocked(Offer, ReadPlayerField("ClearedBosses")) then
				return nil, "Selected merchant offer is locked"
			end

			local PackSize = Modules.Merchants.getPackSize(Offer)
			local PackPrice = Modules.Merchants.getTotalPrice(Offer, PackSize)
			local Reserve = Merchant.currencyId == "gold" and GetGoldReserve() or FarmSettings.MerchantReserve
			local AvailableCurrency = math.max(0, (Items[Merchant.currencyId] or 0) - Reserve)
			local AvailableBudget = math.max(0, FarmSettings.MerchantBudget - State.MerchantSpent)
			local PackCount = math.min(
				math.floor(AvailableCurrency / PackPrice),
				math.floor(AvailableBudget / PackPrice),
				Modules.Merchants.getMaxPurchaseQuantity(Offer) / PackSize
			)

			if Merchant.currencyId == "gold" then
				PackCount = math.min(PackCount, math.floor((FarmSettings.GoldBudget - State.GoldSpent) / PackPrice))
			end

			local Buys = ReadPlayerField("MerchantWeeklyBuys") or {}
			local Remaining = Modules.Merchants.weeklyLeft(
				Offer,
				Buys[Modules.Merchants.weeklyKey(MerchantId, Offer.itemId)],
				Modules.Quests.dailyWeekOf(workspace:GetServerTimeNow())
			)

			if Remaining then
				PackCount = math.min(PackCount, math.floor(Remaining / PackSize))
			end

			if PackCount < 1 then
				return false, nil
			end

			local Quantity = PackCount * PackSize
			local Price = Modules.Merchants.getTotalPrice(Offer, Quantity)
			local PurchaseReply, Error =
				InvokeGameRequest("PurchaseMerchantOffer", MerchantId, tonumber(OfferIndex), Quantity)

			if not PurchaseReply then
				return nil, Error
			end

			State.MerchantSpent += Price
			if Merchant.currencyId == "gold" then
				State.GoldSpent += Price
			end

			return true, nil
		end

		return false, nil
	end

	local function BestChampionUids(Champions: { [string]: any }): { [string]: string }
		local BestById = {}
		local Scores = {}

		for Uid, Champion in pairs(Champions) do
			local Ranked, Score = pcall(Modules.Ranking.score, Champion)

			if Ranked and (not Scores[Champion.id] or Score > Scores[Champion.id]) then
				BestById[Champion.id] = Uid
				Scores[Champion.id] = Score
			end
		end

		return BestById
	end

	local function SelectProgressionTeam(Champions: { [string]: any }, SlotCount: number): { string }
		local BestById = BestChampionUids(Champions)
		local Selected = {}
		local Ranked = {}

		for _, ChampionId in ipairs({ "water_goddess", "wood_sage" }) do
			local Uid = BestById[ChampionId]

			if Uid and #Selected < SlotCount then
				table.insert(Selected, Uid)
			end
		end

		for Uid, Champion in pairs(Champions) do
			local Scored, Score = pcall(Modules.Ranking.score, Champion)

			if Scored then
				table.insert(Ranked, { Uid = Uid, Score = Score })
			end
		end

		table.sort(Ranked, function(Left, Right): boolean
			if Left.Score == Right.Score then
				return Left.Uid < Right.Uid
			end

			return Left.Score > Right.Score
		end)

		for _, RankedChampion in ipairs(Ranked) do
			if #Selected >= SlotCount then
				break
			end

			if not table.find(Selected, RankedChampion.Uid) then
				table.insert(Selected, RankedChampion.Uid)

				if Modules.ChampionRules.teamBlock(Champions, Selected) then
					table.remove(Selected)
				end
			end
		end

		local WoodUid = BestById.wood_sage
		local SoloUid = BestById.solo_hunter
		local WoodIndex = WoodUid and table.find(Selected, WoodUid)
		local SoloIndex = SoloUid and table.find(Selected, SoloUid)

		if WoodIndex and SoloIndex and WoodIndex + 1 ~= SoloIndex then
			table.remove(Selected, WoodIndex)
			SoloIndex = table.find(Selected, SoloUid)
			table.insert(Selected, SoloIndex, WoodUid)
		end

		return Selected
	end

	local function SelectChampionTeam(): { string }
		local Champions = ReadPlayerField("Champions") or {}
		local Equipped = ReadPlayerField("EquippedChampions") or {}
		local SlotCount = ReadPlayerField("EquipSlots") or 1

		if State.Features.AutoProgression then
			return SelectProgressionTeam(Champions, SlotCount)
		end

		if FarmSettings.TeamPreset == "Attack Slot 2" then
			local BestById = BestChampionUids(Champions)
			local Selected = {}

			for _, ChampionId in ipairs(FarmSettings.AttackTeamSlot2 or {}) do
				local Uid = BestById[ChampionId]

				if Uid and #Selected < SlotCount then
					table.insert(Selected, Uid)

					if Modules.ChampionRules.teamBlock(Champions, Selected) then
						table.remove(Selected)
					end
				end
			end

			if #Selected == SlotCount then
				return Selected
			end

			return SelectProgressionTeam(Champions, SlotCount)
		end

		if FarmSettings.TeamPreset == "Balanced" then
			return Modules.Ranking.pickBest(Champions, SlotCount, Equipped)
		end

		local TargetElement = nil

		if FarmSettings.TeamPreset == "Target" and FarmSettings.Enemy ~= "Any" then
			local Found, Definition = pcall(Modules.CharacterDefs.get, FarmSettings.Enemy)

			if Found and Definition then
				TargetElement = Definition.element
			end
		end

		local Ranked = {}

		for Uid, Champion in pairs(Champions) do
			local Definition = Modules.CharacterDefs.get(Champion.id)
			local Role = Definition.class and Modules.CharacterClasses.getTeamRole(Definition.class)
			local Multiplier = 1

			if FarmSettings.TeamPreset == "Damage" and Role == "DPS" then
				Multiplier = 1.3
			elseif FarmSettings.TeamPreset == "Survival" and Role == "Tank" then
				Multiplier = 1.35
			elseif FarmSettings.TeamPreset == "Survival" and Role == "Support" then
				Multiplier = 1.25
			elseif
				FarmSettings.TeamPreset == "Target"
				and TargetElement
				and Definition.element
				and table.find(Modules.ElementConfig.strongAgainst(Definition.element), TargetElement)
			then
				Multiplier = 1.5
			end

			table.insert(Ranked, { Uid = Uid, Score = Modules.Ranking.score(Champion) * Multiplier })
		end

		table.sort(Ranked, function(Left, Right): boolean
			if Left.Score == Right.Score then
				return Left.Uid < Right.Uid
			end

			return Left.Score > Right.Score
		end)
		local Best = {}

		for _, RankedChampion in ipairs(Ranked) do
			if #Best >= SlotCount then
				break
			end

			table.insert(Best, RankedChampion.Uid)
			if Modules.ChampionRules.teamBlock(Champions, Best) then
				table.remove(Best)
			end
		end

		return Best
	end

	local function EquipBestChampions(): (boolean?, string?)
		local Equipped = ReadPlayerField("EquippedChampions") or {}
		local Best = SelectChampionTeam()

		if table.concat(Best, ",") == table.concat(Equipped, ",") then
			return false, nil
		end

		return SendGameEvent("SetEquippedChampions", Best)
	end

	function ScriptSession.PreviewTeam(): { string }
		return SelectChampionTeam()
	end

	local function SelectProgressionBanner(Champions: { [string]: any }): string
		local BestById = BestChampionUids(Champions)
		local WaterUid = BestById.water_goddess
		local Water = WaterUid and Champions[WaterUid]

		if Water and (Water.stars or 0) < 2 then
			return "city"
		end

		for _, BannerId in ipairs(FarmSettings.ProgressionBannerOrder) do
			local ChampionId = FarmSettings.ProgressionBannerTargets[BannerId]

			if ChampionId and not BestById[ChampionId] then
				return BannerId
			end
		end

		for _, BannerId in ipairs(FarmSettings.ProgressionBannerOrder) do
			local ChampionId = FarmSettings.ProgressionBannerTargets[BannerId]
			local Uid = ChampionId and BestById[ChampionId]

			if Uid and (Champions[Uid].stars or 0) < 2 then
				return BannerId
			end
		end

		return FarmSettings.ProgressionBannerOrder[1] or "city"
	end

	local function SelectProgressionFeed(
		Champions: { [string]: any },
		Equipped: { string },
		Items: { [string]: number }
	): (string?, number)
		local FruitId = FarmSettings.Fruit
		local Stock = Items[FruitId] or 0

		if Stock < 1 then
			return nil, 0
		end

		local FoodRead, Food = pcall(Modules.ItemDefs.getFood, FruitId)

		if not FoodRead or not Food or typeof(Food.xp) ~= "number" or Food.xp <= 0 then
			return nil, 0
		end

		local HardCap = Modules.LevelCap.hardForCleared(ReadPlayerField("ClearedBosses"))
		local FeedCap = math.min(HardCap, Food.maxLevel)
		local BestById = BestChampionUids(Champions)
		local TargetUid = nil
		local TargetLevel = math.huge
		local TargetAmount = 0

		for Uid, Champion in pairs(Champions) do
			local Definition = Modules.CharacterDefs.get(Champion.id)
			local Priority = table.find(Equipped, Uid) ~= nil
				or (Definition.rarity == "Secret" and BestById[Champion.id] == Uid)

			if Priority then
				local Level = Modules.LevelConfig.resolve(Champion).level

				if Level < FeedCap and Level < TargetLevel then
					local RequiredXP = Modules.LevelConfig.getTotalXPRequiredForLevel(Champion, FeedCap)
					local MissingXP = math.max(0, RequiredXP - (Champion.total_xp or 0))
					local Amount = math.min(Stock, math.ceil(MissingXP / Food.xp), FarmSettings.ProgressionFeedBatch)

					if Amount > 0 then
						TargetUid = Uid
						TargetLevel = Level
						TargetAmount = Amount
					end
				end
			end
		end

		return TargetUid, TargetAmount
	end

	local function SelectProgressionAscension(
		Champions: { [string]: any },
		Equipped: { string }
	): (string?, { string }?)
		local BestById = BestChampionUids(Champions)
		local function IsEquipped(Uid: string): boolean
			return table.find(Equipped, Uid) ~= nil
		end

		for _, ChampionId in ipairs(FarmSettings.ProgressionAscendOrder) do
			local TargetUid = BestById[ChampionId]
			local Target = TargetUid and Champions[TargetUid]

			if Target and (Target.stars or 0) < 2 then
				local Available = { [TargetUid] = Target }

				for Uid, Copy in pairs(Champions) do
					if
						Uid ~= TargetUid
						and Copy.id == ChampionId
						and (Copy.stars or 0) == 0
						and not Copy.locked
						and not Copy.shiny
						and not IsEquipped(Uid)
						and not next(Copy.traits or {})
					then
						Available[Uid] = Copy
					end
				end

				local Filled, Copies = pcall(Modules.ChampionRules.autoFill, Available, TargetUid, IsEquipped)

				if Filled and #Copies > 0 then
					local Planned, Plan =
						pcall(Modules.ChampionRules.planStarUp, Champions, TargetUid, Copies, IsEquipped)

					if Planned and Plan then
						return TargetUid, Copies
					end
				end
			end
		end

		return nil, nil
	end

	local function SelectProgressionDismantle(Champions: { [string]: any }, Equipped: { string }): { string }
		local Capacity = ReadPlayerField("ChampionStorageCapacity") or 0
		local ChampionCount = 0

		for _ in pairs(Champions) do
			ChampionCount += 1
		end

		if Capacity == 0 or ChampionCount < Capacity - FarmSettings.ProgressionStorageMargin then
			return {}
		end

		local ById = {}
		local Selected = {}

		for Uid, Champion in pairs(Champions) do
			ById[Champion.id] = ById[Champion.id] or {}
			table.insert(ById[Champion.id], Uid)
		end

		for ChampionId, Uids in pairs(ById) do
			local Definition = Modules.CharacterDefs.get(ChampionId)
			local Rarity = Definition.rarity

			if Rarity == "Rare" or Rarity == "Epic" or (Rarity == "Legendary" and ChampionCount >= Capacity - 2) then
				table.sort(Uids, function(Left, Right): boolean
					local LeftScore = Modules.Ranking.score(Champions[Left])
					local RightScore = Modules.Ranking.score(Champions[Right])

					if LeftScore == RightScore then
						return Left < Right
					end

					return LeftScore > RightScore
				end)

				local PreserveCount = FarmSettings.ProgressionPreserveCopies[ChampionId] or 1

				for Index = PreserveCount + 1, #Uids do
					local Uid = Uids[Index]
					local Champion = Champions[Uid]

					if
						not table.find(Equipped, Uid)
						and not Champion.locked
						and not Champion.shiny
						and (Champion.stars or 0) == 0
						and not next(Champion.traits or {})
					then
						table.insert(Selected, Uid)
					end
				end
			end
		end

		table.sort(Selected)

		while #Selected > 20 do
			table.remove(Selected)
		end

		return Selected
	end

	local function SelectUpgradeGoal(
		Champions: { [string]: any },
		Equipped: { string },
		Items: { [string]: number }
	): any
		local BestById = BestChampionUids(Champions)
		local BannerId = SelectProgressionBanner(Champions)
		local ChampionId = FarmSettings.ProgressionGoal

		if ChampionId == "Auto" then
			ChampionId = BestById.water_goddess
					and (Champions[BestById.water_goddess].stars or 0) < 2
					and "water_goddess"
				or FarmSettings.ProgressionBannerTargets[BannerId]
		else
			for CandidateId, Banner in pairs(Modules.BannerConfig) do
				if
					typeof(Banner) == "table"
					and (
						table.find(Banner.legendaries or {}, ChampionId)
						or table.find(Banner.mythics or {}, ChampionId)
						or table.find(Banner.secrets or {}, ChampionId)
					)
				then
					BannerId = CandidateId
					break
				end
			end
		end

		if not ChampionId then
			return { Kind = "complete", Reason = "No upgrade target remains" }
		end

		local Uid = BestById[ChampionId]
		local Champion = Uid and Champions[Uid]
		local Goal = {
			Kind = "summon",
			ChampionId = ChampionId,
			BannerId = BannerId,
			Uid = Uid,
			Stars = Champion and Champion.stars or 0,
			TargetStars = FarmSettings.ProgressionGoalStars,
			MissingCopies = 1,
			Reason = "Find " .. ChampionId,
		}

		if not Champion then
			return Goal
		end

		if (Champion.stars or 0) < Goal.TargetStars then
			local CostRead, StarCost = pcall(Modules.ChampionConfig.getStarUpCost, ChampionId, Champion.stars or 0)

			if not CostRead or typeof(StarCost) ~= "number" then
				Goal.Kind = "hold"
				Goal.Reason = "Star cost unavailable: " .. tostring(StarCost)
				return Goal
			end

			local OwnedWorth = 0

			for CopyUid, Copy in pairs(Champions) do
				if
					CopyUid ~= Uid
					and Copy.id == ChampionId
					and not Copy.locked
					and not Copy.shiny
					and not table.find(Equipped, CopyUid)
					and not next(Copy.traits or {})
				then
					local WorthRead, Worth = pcall(Modules.ChampionConfig.getStarWorth, ChampionId, Copy.stars or 0)

					if WorthRead and typeof(Worth) == "number" then
						OwnedWorth += Worth
					end
				end
			end

			Goal.MissingCopies = math.max(0, StarCost - OwnedWorth)
			Goal.Kind = Goal.MissingCopies > 0 and "copies" or "ascend"
			Goal.Reason = string.format(
				"%s %d/%d stars; %d copy worth missing",
				ChampionId,
				Champion.stars or 0,
				Goal.TargetStars,
				Goal.MissingCopies
			)
			return Goal
		end

		local Recipe = Modules.EvolveRules.recipeFor(ChampionId)

		if Recipe then
			for _, Requirement in ipairs(Recipe.requirements) do
				local Missing = math.max(0, Requirement.amount - (Items[Requirement.item_id] or 0))

				if Missing > 0 then
					Goal.Kind = "material"
					Goal.MaterialId = Requirement.item_id
					Goal.MaterialMissing = Missing
					Goal.Reason = string.format("%s needs %d %s", ChampionId, Missing, Requirement.item_id)
					return Goal
				end
			end

			Goal.Kind = "evolve"
			Goal.Reason = "Evolve " .. ChampionId
			return Goal
		end

		Goal.Kind = "complete"
		Goal.Reason = ChampionId .. " goal complete"
		return Goal
	end

	SelectProgressionObjective = function(Preview: boolean?): (Job?, string?)
		local Goal = State.ProgressionGoal

		if not Goal then
			return nil, "Upgrade goal unavailable"
		end

		if Goal.Kind == "material" then
			local FarmObjective = FindMaterialSource(Goal.MaterialId)

			return FarmObjective, Goal.Reason
		end

		if Goal.Kind == "copies" or Goal.Kind == "summon" then
			local FarmObjective = SelectCurrencyObjective("gems", Preview)

			return FarmObjective, Goal.Reason
		end

		return nil, Goal.Reason
	end

	local function SelectProgressionPurchase(Goal: any): any
		if not State.Features.ProgressionSpend then
			return { Kind = "hold", Reason = "Planned purchases disabled" }
		end

		local WantedId = Goal.Kind == "material" and Goal.MaterialId or nil
		local Missing = Goal.Kind == "material" and Goal.MaterialMissing or 0

		if Goal.Kind == "complete" and Goal.Uid == FarmSettings.Champion and State.Features.Traits then
			local Champion = (ReadPlayerField("Champions") or {})[Goal.Uid]
			local Wanted = false

			for _, TraitId in pairs(Champion and Champion.traits or {}) do
				Wanted = Wanted or table.find(FarmSettings.WantedTraits, TraitId) ~= nil
			end

			if not Wanted then
				WantedId = "trait_tokens"
				Missing = math.max(0, 10 - ((ReadPlayerField("Items") or {}).trait_tokens or 0))
			end
		end

		if not WantedId or Missing < 1 then
			return { Kind = "hold", Reason = "Current upgrade needs no shop purchase" }
		end

		local Items = ReadPlayerField("Items") or {}
		local Best = nil
		local BestCost = math.huge

		for MerchantId, Merchant in pairs(Modules.Merchants.getAll()) do
			if Modules.Merchants.isOpen(Merchant, workspace:GetServerTimeNow()) then
				for OfferIndex, Offer in ipairs(Merchant.offers) do
					if
						Offer.itemId ~= WantedId
						or not Modules.Merchants.isOfferUnlocked(Offer, ReadPlayerField("ClearedBosses"))
					then
						continue
					end

					local Quantity = Modules.Merchants.getPackSize(Offer)
					local Price = Modules.Merchants.getTotalPrice(Offer, Quantity)
					local Reserve = Merchant.currencyId == "gold" and GetGoldReserve()
						or Merchant.currencyId == "raid_medal" and FarmSettings.ProgressionMerchantReserve
						or 0
					local WeeklyBuys = ReadPlayerField("MerchantWeeklyBuys") or {}
					local WeeklyLeft = Modules.Merchants.weeklyLeft(
						Offer,
						WeeklyBuys[Modules.Merchants.weeklyKey(MerchantId, Offer.itemId)],
						Modules.Quests.dailyWeekOf(workspace:GetServerTimeNow())
					)

					if
						(WeeklyLeft == nil or WeeklyLeft >= Quantity)
						and (Items[Merchant.currencyId] or 0) - Price >= Reserve
						and State.MerchantSpent + Price <= FarmSettings.ProgressionMerchantBudget
						and (Merchant.currencyId ~= "gold" or State.GoldSpent + Price <= FarmSettings.GoldBudget)
						and Price / Quantity < BestCost
					then
						Best = {
							Kind = "buy",
							MerchantId = MerchantId,
							OfferIndex = OfferIndex,
							Quantity = Quantity,
							Price = Price,
							CurrencyId = Merchant.currencyId,
							ItemId = WantedId,
							Reason = "Buy " .. WantedId .. " for " .. Goal.ChampionId,
						}
						BestCost = Price / Quantity
					end
				end
			end
		end

		return Best or { Kind = "hold", Reason = "No affordable shop offer for " .. WantedId }
	end

	local function SelectProgressionAction(): any
		local Champions = ReadPlayerField("Champions") or {}
		local Equipped = ReadPlayerField("EquippedChampions") or {}
		local Items = ReadPlayerField("Items") or {}

		if
			game.PlaceId == FarmSettings.ProgressionPlaceId
			and game.PlaceVersion ~= FarmSettings.ProgressionPlaceVersion
		then
			return { Kind = "stop", Reason = "Game updated; review the progression plan" }
		end

		local Goal = SelectUpgradeGoal(Champions, Equipped, Items)

		State.ProgressionGoal = Goal
		State.ProgressionPurchase = SelectProgressionPurchase(Goal)

		local FeedUid, FeedAmount = SelectProgressionFeed(Champions, Equipped, Items)

		if FeedUid then
			return { Kind = "feed", Uid = FeedUid, Amount = FeedAmount }
		end

		local AscendUid, Copies = SelectProgressionAscension(Champions, Equipped)

		if AscendUid then
			return { Kind = "ascend", Uid = AscendUid, Copies = Copies }
		end

		local DismantleUids = SelectProgressionDismantle(Champions, Equipped)

		if #DismantleUids > 0 then
			return { Kind = "dismantle", Copies = DismantleUids }
		end

		if State.ProgressionPurchase.Kind == "buy" then
			return State.ProgressionPurchase
		end

		if Goal.Kind == "evolve" then
			return { Kind = "evolve", Uid = Goal.Uid, BannerId = Goal.BannerId }
		end

		if Goal.Kind == "material" or Goal.Kind == "hold" or Goal.Kind == "complete" then
			return { Kind = "farm", BannerId = Goal.BannerId }
		end

		local BannerId = Goal.BannerId or SelectProgressionBanner(Champions)
		local Banner = Modules.BannerConfig[BannerId]
		local Capacity = ReadPlayerField("ChampionStorageCapacity") or 0
		local ChampionCount = 0

		for _ in pairs(Champions) do
			ChampionCount += 1
		end

		if
			Banner
			and (ReadPlayerField("UnlockedBanners") or {})[BannerId]
			and ChampionCount < Capacity
			and (Items[Banner.pullCurrency] or 0) - Banner.pullCost >= FarmSettings.ProgressionGemReserve
		then
			return { Kind = "summon", BannerId = BannerId }
		end

		return { Kind = "farm", BannerId = BannerId }
	end

	function ScriptSession.PreviewProgression(): any
		return SelectProgressionAction()
	end

	local function AdvanceAutoProgression(): (boolean?, string?)
		if not State.Features.AutoProgression then
			return false, nil
		end

		local Plan = SelectProgressionAction()
		State.ProgressionAction = Plan.Kind
		FarmSettings.Banner = Plan.BannerId or FarmSettings.Banner

		if Plan.Kind == "stop" then
			ScriptSession.SetAutomationEnabled(false)
			return true, Plan.Reason
		end

		if Plan.Kind == "farm" or not AcquireActionCooldown("Auto" .. Plan.Kind, 3) then
			return false, nil
		end

		local Sent, Error = nil, nil

		if Plan.Kind == "feed" then
			SetActivityText("Training " .. (ReadPlayerField("Champions") or {})[Plan.Uid].id)
			Sent, Error = InvokeGameRequest("FeedChampion", Plan.Uid, { [FarmSettings.Fruit] = Plan.Amount })

			if Sent then
				State.MaterialsUsed += Plan.Amount
			end
		elseif Plan.Kind == "ascend" then
			SetActivityText("Ascending " .. (ReadPlayerField("Champions") or {})[Plan.Uid].id)
			Sent, Error = InvokeGameRequest("FuseChampion", Plan.Uid, Plan.Copies)

			if Sent then
				State.MaterialsUsed += #Plan.Copies
			end
		elseif Plan.Kind == "dismantle" then
			SetActivityText("Making room for new champions")
			Sent, Error = InvokeGameRequest("DismantleChampions", Plan.Copies)

			if Sent then
				State.MaterialsUsed += #Plan.Copies
			end
		elseif Plan.Kind == "buy" then
			SetActivityText("Buying " .. Plan.ItemId)
			Sent, Error = InvokeGameRequest("PurchaseMerchantOffer", Plan.MerchantId, Plan.OfferIndex, Plan.Quantity)

			if Sent then
				State.MerchantSpent += Plan.Price
				if Plan.CurrencyId == "gold" then
					State.GoldSpent += Plan.Price
				end
			end
		elseif Plan.Kind == "evolve" then
			local Items = ReadPlayerField("Items") or {}
			local Planned, Evolution =
				pcall(Modules.EvolveRules.plan, ReadPlayerField("Champions") or {}, Items, Plan.Uid)

			if not Planned or not Evolution then
				return nil, "Evolution plan: " .. tostring(Evolution)
			end

			local Gold = -(Evolution.itemDeltas.gold or 0)

			if
				(Items.gold or 0) - Gold < GetGoldReserve()
				or State.GoldSpent + Gold > FarmSettings.GoldBudget
				or State.MaterialsUsed >= FarmSettings.MaterialBudget
			then
				return false, nil
			end

			SetActivityText("Evolving " .. State.ProgressionGoal.ChampionId)
			Sent, Error = InvokeGameRequest("EvolveChampion", Plan.Uid)

			if Sent then
				State.GoldSpent += Gold
				State.MaterialsUsed += 1
			end
		elseif Plan.Kind == "summon" then
			SetActivityText("Summoning from " .. Plan.BannerId)
			Sent, Error = InvokeGameRequest("PullFromBanner", Plan.BannerId, 1)

			if Sent then
				State.Pulls += 1
			end
		end

		return Sent, Error
	end

	local function PullSelectedBanner(): (boolean?, string?)
		if not State.Features.Summon or IsInPrivateRun() then
			return false, nil
		end

		if not AcquireActionCooldown("Summon", 3) then
			return false, nil
		end

		local Items = ReadPlayerField("Items") or {}
		local Banner = Modules.BannerConfig[FarmSettings.Banner]

		if not Banner then
			return nil, "Unknown banner: " .. FarmSettings.Banner
		end

		if not (ReadPlayerField("UnlockedBanners") or {})[FarmSettings.Banner] then
			return nil, "Banner locked: " .. FarmSettings.Banner
		end

		local ChampionCount = 0

		for _ in pairs(ReadPlayerField("Champions") or {}) do
			ChampionCount += 1
		end

		if ChampionCount >= (ReadPlayerField("ChampionStorageCapacity") or 0) then
			State.Features.Summon = false
			return nil, "Champion storage full; summoning stopped"
		end

		if State.Pulls >= FarmSettings.SummonBudget then
			State.Features.Summon = false
			return nil, "Summon budget reached"
		end

		if (Items[Banner.pullCurrency] or 0) - Banner.pullCost < FarmSettings.GemReserve then
			return nil, "Summon currency reserve reached"
		end

		SetActivityText("Summoning from " .. FarmSettings.Banner)
		local SummonReply, Error = InvokeGameRequest("PullFromBanner", FarmSettings.Banner, 1)

		if not SummonReply then
			return nil, Error
		end

		State.Pulls += 1
		if State.Pulls % math.max(1, FarmSettings.WebhookSummonEvery or 10) == 0 then
			QueueWebhookReport(
				"Summons",
				"Banner pulls completed",
				string.format("%d pulls from %s this session", State.Pulls, FarmSettings.Banner)
			)
		end
		return true, nil
	end

	local function ApplyChampionUpgrades(): (boolean?, string?)
		if IsInPrivateRun() or (State.Target and IsPackAlive(State.Target)) then
			return false, nil
		end

		State.Target = nil
		if State.Features.EquipBest and AcquireActionCooldown("EquipBest", 8) then
			local Changed, Error = EquipBestChampions()

			if Changed or Error then
				return Changed, Error
			end
		end

		local Advanced, ProgressionError = AdvanceAutoProgression()

		if Advanced or ProgressionError then
			return Advanced, ProgressionError
		end

		local Items = ReadPlayerField("Items") or {}

		local Summoned, SummonError = PullSelectedBanner()

		if Summoned or SummonError then
			return Summoned, SummonError
		end

		local Champion = (ReadPlayerField("Champions") or {})[FarmSettings.Champion]

		if
			State.Features.Feed
			or State.Features.Evolve
			or State.Features.Traits
			or State.Features.Ascend
			or State.Features.Shiny
		then
			if not Champion then
				return nil, "Choose an existing champion UID"
			end
		end

		if State.Features.Feed and AcquireActionCooldown("Feed", 3) then
			if State.MaterialsUsed >= FarmSettings.MaterialBudget then
				State.Features.Feed = false
				return nil, "Material budget reached"
			end

			if not Modules.ItemDefs.isFeedable(FarmSettings.Fruit) or (Items[FarmSettings.Fruit] or 0) < 1 then
				return nil, "Selected feed fruit unavailable"
			end

			local Level = Modules.LevelConfig.resolve(Champion).level

			if Level >= Modules.LevelCap.hardForCleared(ReadPlayerField("ClearedBosses")) then
				return false, nil
			end

			local FeedReply, Error =
				InvokeGameRequest("FeedChampion", FarmSettings.Champion, { [FarmSettings.Fruit] = 1 })

			if not FeedReply then
				return nil, Error
			end

			State.MaterialsUsed += 1
			return true, nil
		end

		if State.Features.Evolve and AcquireActionCooldown("Evolve", 5) then
			local Recipe = Modules.EvolveRules.recipeFor(Champion.id)

			if not Recipe then
				State.Features.Evolve = false
				return false, nil
			end

			for _, Requirement in ipairs(Recipe.requirements) do
				if (Items[Requirement.item_id] or 0) < Requirement.amount then
					return false, nil
				end
			end

			local Plan, Error = Modules.EvolveRules.plan(ReadPlayerField("Champions"), Items, FarmSettings.Champion)

			if not Plan then
				return nil, Error
			end

			local Gold = -(Plan.itemDeltas.gold or 0)

			if
				Gold > 0
				and (
					(Items.gold or 0) - Gold < FarmSettings.GoldReserve
					or State.GoldSpent + Gold > FarmSettings.GoldBudget
				)
			then
				return nil, "Evolution gold budget reached"
			end

			if State.MaterialsUsed >= FarmSettings.MaterialBudget then
				State.Features.Evolve = false
				return nil, "Material budget reached"
			end

			local EvolutionReply, Message = InvokeGameRequest("EvolveChampion", FarmSettings.Champion)

			if not EvolutionReply then
				return nil, Message
			end

			State.GoldSpent += Gold
			State.MaterialsUsed += 1
			State.Features.Evolve = false
			QueueWebhookReport("Evolution", "Champion evolved", tostring(Champion.id))
			return true, nil
		end

		local Champions = ReadPlayerField("Champions") or {}
		local Equipped = ReadPlayerField("EquippedChampions") or {}

		local function IsEquipped(Uid: string): boolean
			return table.find(Equipped, Uid) ~= nil
		end

		if State.Features.Ascend and AcquireActionCooldown("Ascend", 4) then
			local Available = { [FarmSettings.Champion] = Champion }

			for _, Uid in ipairs(FarmSettings.ConsumeUids) do
				if Champions[Uid] then
					Available[Uid] = Champions[Uid]
				end
			end

			local Copies = Modules.ChampionRules.autoFill(Available, FarmSettings.Champion, IsEquipped)
			local Plan, Error = Modules.ChampionRules.planStarUp(Champions, FarmSettings.Champion, Copies, IsEquipped)

			if not Plan then
				return nil, Error
			end

			if State.MaterialsUsed + #Copies > FarmSettings.MaterialBudget then
				return nil, "Copy consumption budget reached"
			end

			local AscensionReply, Message = InvokeGameRequest("FuseChampion", FarmSettings.Champion, Copies)

			if not AscensionReply then
				return nil, Message
			end

			State.MaterialsUsed += #Copies
			return true, nil
		end

		if State.Features.Shiny and AcquireActionCooldown("Shiny", 4) then
			local Plan, Error =
				Modules.ShinyRules.plan(Champions, Items, FarmSettings.ShinySource, FarmSettings.Champion, IsEquipped)

			if not Plan then
				return nil, Error
			end

			local Gold = -(Plan.itemDeltas.gold or 0)

			if (Items.gold or 0) - Gold < GetGoldReserve() or State.GoldSpent + Gold > FarmSettings.GoldBudget then
				return nil, "Shiny transfer gold budget reached"
			end

			if State.MaterialsUsed >= FarmSettings.MaterialBudget then
				return nil, "Material budget reached"
			end

			local ShinyTransferReply, Message =
				InvokeGameRequest("TransferShiny", FarmSettings.ShinySource, FarmSettings.Champion)

			if not ShinyTransferReply then
				return nil, Message
			end

			State.MaterialsUsed += 1
			State.GoldSpent += Gold
			State.Features.Shiny = false
			return true, nil
		end

		if State.Features.Dismantle and AcquireActionCooldown("Dismantle", 4) then
			local Selected = {}

			for _, Uid in ipairs(FarmSettings.ConsumeUids) do
				local Champion = Champions[Uid]

				if
					Uid ~= FarmSettings.Champion
					and Champion
					and not Modules.ChampionRules.consumeBlock(Champion, IsEquipped(Uid))
				then
					table.insert(Selected, Uid)
				end
			end

			if #Selected == 0 then
				return nil, "Select unequipped, unlocked champions to dismantle"
			end

			if State.MaterialsUsed + #Selected > FarmSettings.MaterialBudget then
				return nil, "Champion consumption budget reached"
			end

			local DismantleReply, Message = InvokeGameRequest("DismantleChampions", Selected)

			if not DismantleReply then
				return nil, Message
			end

			State.MaterialsUsed += #Selected
			State.Features.Dismantle = false
			return true, nil
		end

		if State.Features.Craft and AcquireActionCooldown("Craft", 3) then
			local Recipe = nil

			for _, CraftingRecipe in pairs(Modules.Recipes) do
				if CraftingRecipe.Id == FarmSettings.Recipe then
					Recipe = CraftingRecipe
					break
				end
			end

			if not Recipe then
				return nil, "Choose a crafting recipe"
			end

			if State.MaterialsUsed >= FarmSettings.MaterialBudget then
				State.Features.Craft = false
				return nil, "Material budget reached"
			end

			for _, Ingredient in ipairs(Recipe.Ingredients) do
				if (Items[Ingredient.Id] or 0) < Ingredient.Count then
					return nil, "Missing ingredient: " .. Ingredient.Id
				end

				if
					Ingredient.Id ~= "gold"
					and (Items[Ingredient.Id] or 0) - Ingredient.Count < ReservedMaterialCount(Ingredient.Id)
				then
					return nil, "Material reserved for goal: " .. Ingredient.Id
				end
			end

			local Gold = 0

			for _, Ingredient in ipairs(Recipe.Ingredients) do
				if Ingredient.Id == "gold" then
					Gold += Ingredient.Count
				end
			end

			if
				Gold > 0
				and ((Items.gold or 0) - Gold < GetGoldReserve() or State.GoldSpent + Gold > FarmSettings.GoldBudget)
			then
				return nil, "Crafting gold budget reached"
			end

			local CraftingReply, Error = InvokeGameRequest("CraftRecipe", Recipe.Id, 1)

			if not CraftingReply then
				return nil, Error
			end

			State.MaterialsUsed += 1
			State.GoldSpent += Gold
			return true, nil
		end

		if State.Features.Traits and AcquireActionCooldown("Traits", 3) then
			local Traits = Champion.traits or {}

			if table.find(FarmSettings.WantedTraits, Traits[FarmSettings.TraitSlot]) then
				State.Features.Traits = false
				return true, nil
			end

			if not Modules.TraitDefs.isSlotUnlocked(Champion, FarmSettings.TraitSlot) then
				return nil, "Selected trait slot requires more stars"
			end

			if #FarmSettings.WantedTraits == 0 then
				return nil, "Select at least one wanted trait"
			end

			if
				State.MaterialsUsed >= FarmSettings.MaterialBudget
				or (Items[Modules.TraitDefs.REROLL_CURRENCY] or 0) < Modules.TraitDefs.REROLL_COST
			then
				State.Features.Traits = false
				return nil, "Trait token budget reached"
			end

			local TraitReply, Error =
				InvokeGameRequest("RerollChampionTrait", FarmSettings.Champion, FarmSettings.TraitSlot)

			if not TraitReply then
				return nil, Error
			end

			State.MaterialsUsed += 1
			QueueWebhookReport(
				"Traits",
				"Trait rerolled",
				string.format("%s: %s", tostring(Champion.id), tostring(TraitReply.traitId))
			)
			if table.find(FarmSettings.WantedTraits, TraitReply.traitId) then
				State.Features.Traits = false
			end

			return true, nil
		end

		return false, nil
	end

	local function RecoverChampionTeam(): (boolean?, string?)
		local HumanoidRootPart, Error = FindCharacterRoot()

		if not HumanoidRootPart then
			SetActivityText(Error or "Waiting for character")
			return true, nil
		end

		local Health, MaxHealth, AliveChampions = 0, 0, 0
		local ActiveRoster = Peek(Modules.Roster.ActiveRoster) or {}

		for Entity, Uid in World:query(Components.ChampionUID) do
			local Model = World:get(Entity, Components.CharacterModel)

			if Model and Model.Parent and Model:IsDescendantOf(workspace) and table.find(ActiveRoster, Uid) then
				local CurrentHealth = World:get(Entity, Components.CurrentHealth) or 0

				Health += CurrentHealth
				MaxHealth += World:get(Entity, Components.MaxHealth) or 0
				if CurrentHealth > 0 then
					AliveChampions += 1
				end
			end
		end

		State.AliveChampions = AliveChampions
		if MaxHealth == 0 then
			State.TeamHealthRatio = nil
			return false, nil
		end

		local Ratio = Health / MaxHealth
		State.TeamHealthRatio = Ratio
		if not State.Features.SmartRetreat then
			return false, nil
		end

		local Profile = ReadRetreatProfile()

		if Ratio <= Profile.Health and not IsInPrivateRun() and not State.Recovering then
			BeginRetreat(State.Target, "team health is low")
		end

		if State.Recovering then
			if Ratio >= Profile.Resume and os.clock() >= State.RetreatUntil then
				State.Recovering = false
				RecordSessionMessage("Team recovered")
				return false, nil
			end

			SetActivityText(string.format("Recovering team: %d%%", math.floor(Ratio * 100)))
			return true, nil
		end

		return false, nil
	end

	local function AdvanceSmartPriority(): (boolean?, string?)
		if IsInPrivateRun() then
			local Advanced, Error = EnterNextArena()

			if Advanced or Error then
				return Advanced, Error
			end

			if State.Features.Combat then
				return SendCombatOrders()
			end

			return true, nil
		end

		for _, Priority in ipairs(FarmSettings.Priorities or {}) do
			local Advanced = false
			local Error = nil

			if Priority == "Rewards" and State.Features.Rewards then
				Advanced, Error = ClaimEarnedRewards()
			elseif Priority == "Loot" and State.Features.Loot then
				Advanced, Error = OpenEligibleChests()
			elseif Priority == "Training" then
				Advanced, Error = ApplyChampionUpgrades()
			elseif Priority == "Upgrades" then
				Advanced, Error = ApplyResourceChoices()
			elseif Priority == "Quests" and State.Features.Quests then
				Advanced, Error = AdvanceQuestProgress()
			end

			if Error and (Priority == "Training" or Priority == "Upgrades") then
				local Detail = Priority .. ": " .. Error

				if State.LastError ~= Detail then
					RecordFarmError(Detail)
				end

				Error = nil
			end

			if Advanced or Error then
				return Advanced, Error
			end

			if
				Priority ~= "Target"
				and Priority ~= "Materials"
				and Priority ~= "Coins"
				and Priority ~= "Gems"
				and Priority ~= "Raids"
				and Priority ~= "Quests"
				and Priority ~= "Missions"
				and Priority ~= "Bosses"
				and Priority ~= "Mobs"
			then
				continue
			end

			if not State.Features.Combat then
				continue
			end

			if Priority == "Materials" then
				local MaterialObjective = SelectMaterialObjective()

				if MaterialObjective and MaterialObjective.QuestId and State.Features.Quests then
					Advanced, Error = AdvanceQuestProgress()
					if Advanced or Error then
						return Advanced, Error
					end
				end

				if MaterialObjective and MaterialObjective.CampId then
					State.Job = MaterialObjective
					Advanced, Error = OpenEligibleChests()
					if Advanced or Error then
						return Advanced, Error
					end

					ObserveBossRespawns()
					local CampKey = MaterialObjective.World .. ":" .. MaterialObjective.CampId
					local ReadyAt = State.BossReadyAt[CampKey] or 0
					local WaitSeconds = ReadyAt - workspace:GetServerTimeNow()

					if
						ReadyAt > 0
						and WaitSeconds > -15
						and WaitSeconds <= FarmSettings.MaterialBossWaitSeconds
						and #CollectEnemyPacks(MaterialObjective.EnemyId) == 0
					then
						if MaterialObjective.World ~= ReadCurrentWorld() then
							local Arrived, TravelError = TravelToWorld(MaterialObjective.World)

							return true, TravelError
						end

						if State.Target then
							StopCombatOrders()
						end

						local CampPosition = FindBossCampPosition(MaterialObjective.World, MaterialObjective.CampId)

						if CampPosition then
							local Arrived, ApproachError = ApproachPosition(CampPosition, 12)

							if not Arrived then
								return true, ApproachError
							end
					end

						SetActivityText(
							string.format(
								"Waiting %ds for %s",
								math.max(0, math.ceil(WaitSeconds)),
								MaterialObjective.EnemyId
							)
						)
						return true, nil
					end
				end
			end

			local FarmObjective = SelectPriorityObjective(false, Priority)

			if FarmObjective then
				if (Priority == "Coins" or Priority == "Gems") and FarmObjective.CampId then
					State.Job = FarmObjective
					Advanced, Error = OpenEligibleChests()

					if Advanced or Error then
						return Advanced, Error
					end
				end

				Advanced, Error = AdvanceFarmObjective(FarmObjective)
				if Advanced or Error then
					return Advanced, Error
				end

				if FarmObjective.Kind == "kill" or FarmObjective.Kind == "collect" then
					Advanced, Error = SendCombatOrders()
					if Advanced or Error then
						return Advanced, Error
					end
				end
			end
		end

		State.DirectorChoice = ""
		State.DirectorReason = "No selected job is ready"
		SetActivityText("Waiting for a ready job")
		return true, nil
	end

	local Steps = {
		{
			Name = "Recovery",
			Guard = function(): boolean
				return true
			end,
			AdvanceStep = RecoverChampionTeam,
		},
		{
			Name = "Summon",
			Guard = function(): boolean
				return State.Features.Summon and not IsInPrivateRun()
			end,
			AdvanceStep = PullSelectedBanner,
		},
		{
			Name = "RaidLoot",
			Guard = function(): boolean
				return IsInPrivateRun() and State.Features.Loot
			end,
			AdvanceStep = OpenEligibleChests,
		},
		{
			Name = "Continue",
			Guard = function(): boolean
				return State.Features.ContinueRuns
			end,
			AdvanceStep = AdvanceRunProgress,
		},
		{
			Name = "Smart",
			Guard = function(): boolean
				return FarmSettings.Mode == "Smart"
			end,
			AdvanceStep = AdvanceSmartPriority,
		},
		{
			Name = "Loot",
			Guard = function(): boolean
				return State.Features.Loot
					or (
						State.Job ~= nil
						and State.Job.CampId ~= nil
						and (State.Job.MaterialId ~= nil or State.Job.CurrencyId ~= nil)
					)
			end,
			AdvanceStep = OpenEligibleChests,
		},
		{
			Name = "Rewards",
			Guard = function(): boolean
				return State.Features.Rewards
			end,
			AdvanceStep = ClaimEarnedRewards,
		},
		{
			Name = "Resources",
			Guard = function(): boolean
				return State.Features.Boosters or State.Features.Merchant or State.Features.Upgrades
			end,
			AdvanceStep = ApplyResourceChoices,
		},
		{
			Name = "Economy",
			Guard = function(): boolean
				return true
			end,
			AdvanceStep = ApplyChampionUpgrades,
		},
		{
			Name = "Quests",
			Guard = function(): boolean
				return State.Features.Quests
			end,
			AdvanceStep = AdvanceQuestProgress,
		},
		{
			Name = "Plan",
			Guard = function(): boolean
				return State.Features.Combat
			end,
			AdvanceStep = AdvanceFarmObjective,
		},
		{
			Name = "Arena",
			Guard = function(): boolean
				return State.Features.ContinueRuns
			end,
			AdvanceStep = EnterNextArena,
		},
		{
			Name = "Combat",
			Guard = function(): boolean
				return State.Features.Combat
			end,
			AdvanceStep = SendCombatOrders,
		},
	}

	local function ScheduleFarmTick(): ()
		if State.Destroyed or not State.Enabled or State.Busy then
			return
		end

		local CurrencyId = FarmSettings.Mode == "Coins" and "gold" or FarmSettings.Mode == "Gems" and "gems" or nil
		local TargetCount = CurrencyId == "gold" and FarmSettings.CoinTarget or FarmSettings.GemTarget

		if CurrencyId and TargetCount > 0 and ((ReadPlayerField("Items") or {})[CurrencyId] or 0) >= TargetCount then
			ScriptSession.SetAutomationEnabled(false)
			return
		end

		if
			FarmSettings.SessionMinutes > 0
			and State.ElapsedBefore + os.clock() - State.StartedAt >= FarmSettings.SessionMinutes * 60
		then
			ScriptSession.SetAutomationEnabled(false)
			return
		end

		State.Busy = true
		local ResetCountAtStart = State.ResetCount
		local Worker = coroutine.create(function(): ()
			local FarmTickCompleted, Message = pcall(function(): ()
				for _, Step in ipairs(Steps) do
					if not State.Enabled or State.ResetCount ~= ResetCountAtStart then
						return
					end

					if not Step.Guard() then
						continue
					end

					local Handled, Error = Step.AdvanceStep()

					if Error then
						local Detail = Step.Name .. ": " .. Error

						if State.LastError ~= Detail then
							RecordFarmError(Detail)
						end

						State.Cooldowns["ErrorBackoff"] = os.clock() + 2
					end

					if Handled or Error then
						return
					end
				end

				SetActivityText("Waiting for a target or enabled activity")
			end)

			if not FarmTickCompleted then
				RecordFarmError("Scheduler: " .. tostring(Message))
			end

			if State.ResetCount == ResetCountAtStart then
				State.Busy = false
				State.Worker = nil
			end
		end)

		State.Worker = Worker
		task.spawn(Worker)
		task.delay(FarmSettings.RequestTimeout, function(): ()
			if State.Worker ~= Worker or not State.Busy or State.ResetCount ~= ResetCountAtStart then
				return
			end

			RecordFarmError("Request timed out; stopped to avoid repeating an uncertain action")
			ScriptSession.SetAutomationEnabled(false)
		end)
	end

	function ScriptSession.StartFullRoutine(): (boolean?, string?)
		for _, FeatureName in ipairs({
			"Combat",
			"SmartTarget",
			"SmartRetreat",
			"Abilities",
			"Quests",
			"Rewards",
			"Loot",
			"ContinueRuns",
			"EquipBest",
			"Repairs",
		}) do
			State.Features[FeatureName] = true
			if Toggles[FeatureName] then
				SuppressCallbacks = true
				local ToggleUpdated, Error = pcall(Toggles[FeatureName].Set, Toggles[FeatureName], true, false)

				SuppressCallbacks = false
				if not ToggleUpdated then
					RecordFarmError(tostring(Error))
				end
			end
		end

		return ScriptSession.SetAutomationEnabled(true)
	end

	function ScriptSession.UnloadScript(): (boolean?, string?)
		if State.Destroyed then
			return true, nil
		end

		ScriptSession.SetAutomationEnabled(false)
		State.Destroyed = true
		local Errors = {}

		for _, Connection in ipairs(State.Connections) do
			local ConnectionRemoved, Error = pcall(Connection.Disconnect, Connection)

			if not ConnectionRemoved then
				table.insert(Errors, tostring(Error))
			end
		end

		table.clear(State.Connections)
		if Window then
			local WindowDestroyed, Error = pcall(Window.Destroy, Window)

			if not WindowDestroyed then
				table.insert(Errors, tostring(Error))
			end
		end

		if Environment["Unnamed Script"] == ScriptSession then
			Environment["Unnamed Script"] = nil
		end

		if #Errors > 0 then
			return nil, table.concat(Errors, "; ")
		end

		return true, nil
	end

	function ScriptSession.GetDiagnostics(): any
		return {
			UniverseId = game.GameId,
			PlaceId = game.PlaceId,
			PlaceVersion = game.PlaceVersion,
			Enabled = State.Enabled,
			Status = State.Status,
			Error = State.LastError,
			Mode = FarmSettings.Mode,
			World = ReadCurrentWorld(),
			Gamemode = Peek(Modules.Globals.GamemodeId),
			Orders = State.Orders,
			RetreatCount = State.RetreatCount,
			RaidRetreats = State.RaidRetreats,
			LastRetreatReason = State.LastRetreatReason,
			TeamHealthRatio = State.TeamHealthRatio,
			RetreatPreset = FarmSettings.RetreatPreset,
			TargetOrder = FarmSettings.TargetOrder,
			EncounterPreset = FarmSettings.EncounterPreset,
			EncounterReason = State.EncounterReason,
			EncounterSwitches = State.EncounterSwitches,
			Runs = State.Runs,
			LastRaidBaseId = State.LastRaidBaseId,
			LastRaidWildcardId = State.LastRaidWildcardId,
			LastRaidAction = State.LastRaidAction,
			LastRaidTier = State.LastRaidTier,
			AdaptiveTier = State.AdaptiveTier,
			RaidTierRecords = table.clone(State.RaidTierRecords),
			RaidTierReviewedAt = State.RaidTierReviewedAt,
			RaidWins = State.RaidWins,
			RaidLosses = State.RaidLosses,
			RaidChestRequests = State.RaidChestRequests,
			RaidCooldownSeconds = RaidCooldownSeconds(),
			LastRaidSeconds = State.LastRaidSeconds,
			DirectorChoice = State.DirectorChoice,
			DirectorReason = State.DirectorReason,
			Priorities = table.clone(FarmSettings.Priorities),
			MaterialId = FarmSettings.MaterialId,
			MaterialTarget = FarmSettings.MaterialTarget,
			TeamPreset = FarmSettings.TeamPreset,
			ProgressionAction = State.ProgressionAction,
			ProgressionGoal = State.ProgressionGoal,
			ProgressionPurchase = State.ProgressionPurchase,
			FailureMemory = table.clone(State.FailureMemory),
			ProgressionBanner = FarmSettings.Banner,
			CardChoice = State.CardChoice,
			CardMode = FarmSettings.CardMode,
			AfterRaid = FarmSettings.AfterRaid,
			AfterRaidDefeat = FarmSettings.AfterRaidDefeat,
			GoldSpent = State.GoldSpent,
			Pulls = State.Pulls,
			MaterialsUsed = State.MaterialsUsed,
			MerchantSpent = State.MerchantSpent,
			KeyChests = State.KeyChests,
			CurrencyRoute = State.CurrencyRoute,
			CurrencyRates = table.clone(State.CurrencyRates),
			Webhook = {
				Enabled = FarmSettings.WebhookEnabled,
				Sent = State.Webhook.Sent,
				Failed = State.Webhook.Failed,
				Pending = #State.Webhook.Pending,
				LastError = State.Webhook.LastError,
			},
			GemIncomePerHour = State.CurrencyStartedAt > 0 and math.floor(
				math.max(0, (ReadCurrencyEarned("gems") or 0) - State.CurrencyEarnedAtStart)
					* 3600
					/ math.max(1, os.time() - State.CurrencyStartedAt)
			) or 0,
			Features = table.clone(State.Features),
			History = table.clone(State.History),
		}
	end

	function ScriptSession.VerifyRuntime(): (any?, string?)
		local RuntimeInspected, Report = pcall(function(): any
			local QuestContext = Peek(Modules.Context)
			local Jobs = {}

			for QuestId in pairs(QuestContext.questProgress or {}) do
				local FarmObjective = ResolveQuestObjective(QuestId, QuestContext)

				if FarmObjective then
					Jobs[QuestId] = FarmObjective
				end
			end

			local Observation = {
				Packs = #CollectEnemyPacks(),
				BossEncounter = IsBossEncounter(),
				Jobs = Jobs,
				DataReady = Peek(Modules.PlayerData.Status) == "ready",
				RaidOffers = #(Peek(Modules.Offers.OfferedPairs) or {}),
				RemoteCount = 0,
				MissingRemotes = {},
				TraitSlots = Modules.TraitDefs.slotIds(),
			}

			for _, RemoteName in ipairs({
				"EngagePack",
				"UseChampionAbility",
				"RetreatUnits",
				"ClaimQuest",
				"ClaimNpcOffer",
				"AcceptNpcQuest",
				"FindQuestItem",
				"ChallengeBoss",
				"OpenChest",
				"Raid_VoteCard",
				"Raid_ReadyNextStage",
				"ClaimAllMilestones",
				"ClaimAllDiscoveries",
				"ClaimAllSeasonPass",
				"PullFromBanner",
				"FeedChampion",
				"EvolveChampion",
				"FuseChampion",
				"TransferShiny",
				"CraftRecipe",
				"RerollChampionTrait",
				"PurchaseMerchantOffer",
				"UseBooster",
				"RepairObject",
			}) do
				if Network[RemoteName] then
					Observation.RemoteCount += 1
				else
					table.insert(Observation.MissingRemotes, RemoteName)
				end
			end

			local Season = Peek(Modules.Season.Season)

			if Season then
				local Progress = Modules.SeasonLogic.progressFrom(Season, ReadPlayerField("SeasonPass"))

				Observation.SeasonClaims = #Modules.SeasonLogic.claimableCells(Season, Progress)
				Observation.RepeatableClaims = Modules.SeasonLogic.claimableRepeatables(
					Season,
					ReadPlayerField("SeasonPass"),
					workspace:GetServerTimeNow()
				)
			end

			Observation.MilestoneClaims = #Modules.MilestoneLogic.allReadyTiers({
				stats = ReadPlayerField("Stats") or {},
				discoveredCharacters = ReadPlayerField("DiscoveredCharacters") or {},
				claimedMilestones = ReadPlayerField("ClaimedMilestones") or {},
			})
			Observation.DiscoveryClaims = #Modules.DiscoveryRewards.ready(
				ReadPlayerField("DiscoveredCharacters") or {},
				ReadPlayerField("ClaimedDiscoveries") or {}
			).ids
			Observation.SuggestedTeam = Modules.Ranking.pickBest(
				ReadPlayerField("Champions") or {},
				ReadPlayerField("EquipSlots") or 1,
				ReadPlayerField("EquippedChampions") or {}
			)
			local RunCounts = { Runs = 0, LastRun = "" }

			RecordRunResult(RunCounts, { status = "ongoing", runId = "check" })
			RecordRunResult(RunCounts, { status = "victory", runId = "check" })
			RecordRunResult(RunCounts, { status = "victory", runId = "check" })
			Observation.ResultDeduplication = RunCounts.Runs == 1
			return Observation
		end)

		if not RuntimeInspected then
			return nil, tostring(Report)
		end

		return Report, nil
	end

	local Loaded, Library, LibraryError = pcall(CreateFluent)

	if not Loaded or not Library then
		return nil, "FluentModified: " .. tostring(LibraryError or Library)
	end

	Fluent = Library
	local Built, BuildError = pcall(function(): ()
		Window = Fluent:CreateWindow({
			Title = "Unnamed Script",
			ToggleKey = FarmSettings.ToggleKey,
		})
		local Home = Window:Tab({ Title = "Automation", Icon = "play" })

		ActivityParagraph =
			Home:Paragraph({ Title = "Disabled", Desc = "Select an activity, then start. End stops all automation." })
		SessionParagraph = Home:Paragraph({ Title = "Session", Desc = "0 orders | 0 runs | 0 pulls" })
		AutomationToggle = Home:Toggle({
			Title = "Enable automation",
			Value = false,
			Callback = function(Enabled: boolean): ()
				if not SuppressCallbacks then
					ScriptSession.SetAutomationEnabled(Enabled)
				end
			end,
		})
		local ActivityDropdown = Home:Dropdown({
			Title = "Activity",
			Values = {
				"Smart",
				"Progression",
				"Mobs",
				"Bosses",
				"Missions",
				"Raids",
				"Tower",
				"Coins",
				"Gems",
				"Upgrades",
			},
			Value = FarmSettings.Mode,
			Callback = function(ActivityName: string): ()
				FarmSettings.Mode = ActivityName
				State.Target = nil
				State.Job = nil
				State.CurrencyRoute = nil
			end,
		})
		Home:Button({
			Title = "Start full routine",
			Desc = "Combat, quests, rewards, run continuation, equip best and gold gate repairs within your budget",
			Callback = function(): ()
				ScriptSession.StartFullRoutine()
			end,
		})
		Home:Button({
			Title = "Stop everything",
			Callback = function(): ()
				ScriptSession.SetAutomationEnabled(false)
			end,
		})

		local function AddFeatureToggle(Tab: any, FeatureName: string, Title: string, Description: string): ()
			Toggles[FeatureName] = Tab:Toggle({
				Title = Title,
				Desc = Description,
				Value = false,
				Callback = function(Enabled: boolean): ()
					if not SuppressCallbacks then
						ScriptSession.SetFeatureEnabled(FeatureName, Enabled)
					end
				end,
			})
		end

		local function AddSettingsSlider(
			Tab: any,
			SettingName: string,
			Title: string,
			Minimum: number,
			Maximum: number,
			Step: number,
			OnChange: (() -> ())?
		): ()
			Tab:Slider({
				Title = Title,
				Step = Step,
				Value = { Min = Minimum, Max = Maximum, Default = FarmSettings[SettingName] },
				Callback = function(SettingNumber: number): ()
					FarmSettings[SettingName] = tonumber(SettingNumber) or FarmSettings[SettingName]
					if OnChange then
						OnChange()
					end
				end,
			})
		end

		local CurrencyTab = Window:Tab({ Title = "Coins & gems", Icon = "gem" })
		local CurrencyChoices = CurrencyTab:Section("Choose a farm")
		IncomeParagraph =
			CurrencyChoices:Paragraph({ Title = "Gem income / hour", Desc = "Starts measuring when you farm" })
		CurrencyParagraph = CurrencyChoices:Paragraph({ Title = "Current farm", Desc = "No currency farm selected" })

		local function StartCurrencyFarm(CurrencyId: string): ()
			FarmSettings.Mode = CurrencyId == "gems" and "Gems" or "Coins"
			State.Job = nil
			State.CurrencyRoute = nil
			State.CurrencyRouteAt = 0
			State.CurrencyStartedAt = 0
			State.CurrencyLastAt = 0
			if CurrencyId == "gems" and FarmSettings.RaidTier == 1 and not FarmSettings.AdaptiveRaidTier then
				local StandingRead, Standing = pcall(Peek, Modules.Offers.Standing)
				local HighestRaidTier = tonumber(ReadPlayerField("HighestRaidTier")) or 1

				if StandingRead and Standing then
					FarmSettings.RaidTier = math.clamp(HighestRaidTier, 1, Standing.opened_tier)
					State.AdaptiveTier = FarmSettings.RaidTier
					FarmSettings.AdaptiveRaidTier = true
				elseif not StandingRead then
					RecordCurrencyReadError("Raid standing", Standing)
				end
			end

			if ActivityDropdown and typeof(ActivityDropdown.SetValue) == "function" then
				local Updated, Error = pcall(ActivityDropdown.SetValue, ActivityDropdown, FarmSettings.Mode)

				if not Updated then
					RecordFarmError("Activity choice: " .. tostring(Error))
				end
			end

			for _, FeatureName in ipairs({
				"Combat",
				"Abilities",
				"EquipBest",
				"SmartRetreat",
				"ContinueRuns",
				"Rewards",
			}) do
				local Enabled, Error = ScriptSession.SetFeatureEnabled(FeatureName, true)

				if not Enabled then
					RecordFarmError(Error or "Could not enable " .. FeatureName)
					return
				end
			end

			local Started, Error = ScriptSession.SetAutomationEnabled(true)

			if not Started then
				RecordFarmError(Error or "Could not start currency farm")
			end
		end

		CurrencyChoices:Button({
			Title = "Start coin farm",
			Desc = "Farms gold where your team earns it fastest",
			Callback = function(): ()
				StartCurrencyFarm("gold")
			end,
		})
		CurrencyChoices:Button({
			Title = "Start gem farm",
			Desc = "Tries unlocked farms and keeps the best earner",
			Callback = function(): ()
				StartCurrencyFarm("gems")
			end,
		})
		CurrencyChoices:Button({
			Title = "Stop currency farm",
			Callback = function(): ()
				if FarmSettings.Mode == "Coins" or FarmSettings.Mode == "Gems" then
					ScriptSession.SetAutomationEnabled(false)
				end
			end,
		})

		local CurrencySettings = CurrencyTab:Section("Farm preferences")
		CurrencySettings:Dropdown({
			Title = "Gem farm choice",
			Desc = "Smart compares farms as your team fights",
			Values = { "Smart", "Enemies", "Raids", "Missions" },
			Value = FarmSettings.GemRoute,
			Callback = function(RouteName: string): ()
				FarmSettings.GemRoute = RouteName
				State.CurrencyRoute = nil
			end,
		})
		AddSettingsSlider(CurrencySettings, "CoinTarget", "Stop at this much gold (0 = endless)", 0, 100000000, 1000)
		AddSettingsSlider(CurrencySettings, "GemTarget", "Stop at this many gems (0 = endless)", 0, 1000000, 100)
		AddSettingsSlider(CurrencySettings, "CurrencyRouteSeconds", "Time to measure each farm", 60, 600, 30)

		local SmartTab = Window:Tab({ Title = "Smart planning", Icon = "list-ordered" })
		local PriorityChoices = SmartTab:Section("What to do next")
		local PriorityPresets = {
			["Target then raids"] = {
				"Rewards",
				"Training",
				"Loot",
				"Target",
				"Raids",
				"Progression",
				"Materials",
				"Quests",
				"Upgrades",
				"Bosses",
				"Mobs",
			},
			Progression = {
				"Rewards",
				"Training",
				"Loot",
				"Quests",
				"Progression",
				"Bosses",
				"Mobs",
				"Raids",
				"Materials",
				"Missions",
				"Upgrades",
			},
			["Raid medals"] = {
				"Rewards",
				"Training",
				"Loot",
				"Raids",
				"Quests",
				"Bosses",
				"Mobs",
				"Materials",
				"Upgrades",
			},
			["Champion growth"] = {
				"Rewards",
				"Training",
				"Loot",
				"Materials",
				"Bosses",
				"Mobs",
				"Raids",
				"Quests",
				"Upgrades",
			},
			["Daily rewards"] = {
				"Rewards",
				"Training",
				"Loot",
				"Quests",
				"Raids",
				"Materials",
				"Bosses",
				"Mobs",
				"Upgrades",
			},
			["Gem income"] = { "Rewards", "Gems", "Quests", "Mobs" },
			["Coin income"] = { "Rewards", "Coins", "Mobs" },
		}
		local PriorityParagraph = PriorityChoices:Paragraph({
			Title = "Current order",
			Desc = table.concat(FarmSettings.Priorities, " > "),
		})
		local PriorityPreviewParagraph =
			PriorityChoices:Paragraph({ Title = "Next farm job", Desc = "Press preview to check" })

		local PresetDropdown = PriorityChoices:Dropdown({
			Title = "Plan preset",
			Values = {
				"Target then raids",
				"Progression",
				"Raid medals",
				"Champion growth",
				"Daily rewards",
				"Gem income",
				"Coin income",
				"Custom",
			},
			Value = FarmSettings.PriorityPreset,
			Callback = function(PresetName: string): ()
				FarmSettings.PriorityPreset = PresetName
				if PriorityPresets[PresetName] then
					FarmSettings.Priorities = table.clone(PriorityPresets[PresetName])
					PriorityParagraph:SetDesc(table.concat(FarmSettings.Priorities, " > "))
				end
			end,
		})
		PriorityChoices:Input({
			Title = "Enter your own order",
			Desc = "Example: Target > Raids > Materials > Quests > Mobs",
			Value = "",
			Callback = function(OrderText: string): ()
				if OrderText == "" then
					return
				end

				local Allowed = {
					Target = true,
					Materials = true,
					Progression = true,
					Coins = true,
					Gems = true,
					Raids = true,
					Rewards = true,
					Training = true,
					Loot = true,
					Upgrades = true,
					Quests = true,
					Missions = true,
					Bosses = true,
					Mobs = true,
				}
				local Order = {}
				local Seen = {}

				for Word in string.gmatch(OrderText, "[^>,]+") do
					local Priority = string.match(Word, "^%s*(.-)%s*$")

					if not Allowed[Priority] or Seen[Priority] then
						RecordFarmError(
							"Use each job once: Target, Progression, Materials, Coins, Gems, Raids, Quests, Missions, Bosses, Mobs, "
								.. "Rewards, Training, Loot, Upgrades"
						)
						return
					end

					Seen[Priority] = true
					table.insert(Order, Priority)
				end

				if #Order == 0 then
					return
				end

				FarmSettings.Priorities = Order
				FarmSettings.PriorityPreset = "Custom"
				PriorityParagraph:SetDesc(table.concat(Order, " > "))
				if PresetDropdown and typeof(PresetDropdown.SetValue) == "function" then
					PresetDropdown:SetValue("Custom")
				end
			end,
		})
		PriorityChoices:Button({
			Title = "Preview next farm job",
			Callback = function(): ()
				local FarmObjective, Reason = SelectPriorityObjective(true)
				local Label = FarmObjective and FarmObjective.Kind or "Waiting"

				PriorityPreviewParagraph:SetDesc(Label .. ": " .. tostring(Reason))
			end,
		})
		DecisionParagraph = PriorityChoices:Paragraph({ Title = "Recent decisions", Desc = "No decisions yet" })
		UpgradeParagraph = PriorityChoices:Paragraph({ Title = "Next upgrade", Desc = "Checking your team" })
		GoalPurchaseParagraph = PriorityChoices:Paragraph({ Title = "Shop decision", Desc = "No purchase planned" })
		RaidRecordParagraph = PriorityChoices:Paragraph({ Title = "Raid tier", Desc = "No raid measured yet" })
		local MaterialChoices = SmartTab:Section("Material routes")
		local MaterialIds = { "Selected evolution" }

		for _, MaterialId in ipairs(Modules.ItemDefs.ids()) do
			local Definition = Modules.ItemDefs.get(MaterialId)

			if Definition and Modules.ItemDefs.isReleased(MaterialId) then
				table.insert(MaterialIds, MaterialId)
			end
		end

		MaterialChoices:Dropdown({
			Title = "Material to collect",
			Desc = "Selected evolution follows your chosen champion",
			Values = MaterialIds,
			Value = FarmSettings.MaterialId,
			Callback = function(MaterialId: string): ()
				FarmSettings.MaterialId = MaterialId
			end,
		})
		AddSettingsSlider(MaterialChoices, "MaterialTarget", "Stop at this amount", 1, 1000, 1)
		AddSettingsSlider(MaterialChoices, "MaterialBossWaitSeconds", "Wait for boss (seconds)", 0, 300, 10)
		MaterialProgressParagraph =
			MaterialChoices:Paragraph({ Title = "Material route", Desc = "Choose a material to see its route" })
		MaterialChoices:Paragraph({
			Title = "Selected target",
			Desc = "Pick an enemy under Combat & worlds. The next job starts while it is away.",
		})
		local SmartChoices = SmartTab:Section("Adaptive choices")

		SmartChoices:Toggle({
			Title = "Adjust raid tier",
			Desc = "Picks the raid tier with the best measured return",
			Value = FarmSettings.AdaptiveRaidTier,
			Callback = function(Enabled: boolean): ()
				FarmSettings.AdaptiveRaidTier = Enabled
				if Enabled then
					State.AdaptiveTier = FarmSettings.RaidTier
				end
			end,
		})
		AddSettingsSlider(SmartChoices, "SlowRaidSeconds", "Slow raid after seconds (0 = off)", 0, 900, 30)
		SmartChoices:Dropdown({
			Title = "Team style",
			Desc = "Choose your saved attack team or a fighting style",
			Values = { "Attack Slot 2", "Balanced", "Damage", "Survival", "Target" },
			Value = FarmSettings.TeamPreset,
			Callback = function(TeamPreset: string): ()
				FarmSettings.TeamPreset = TeamPreset
			end,
		})
		local FailureChoices = SmartTab:Section("Failed fights")
		AddSettingsSlider(FailureChoices, "FailureWaitSeconds", "First retry wait", 30, 900, 30)
		AddSettingsSlider(FailureChoices, "FailureMaximumSeconds", "Longest retry wait", 300, 7200, 300)
		local SpendingChoices = SmartTab:Section("Spending plan")

		SpendingParagraph = SpendingChoices:Paragraph({
			Title = "Gold for your goal",
			Desc = "Choose an upgrade under Shops & upgrades to see its cost",
		})

		local CombatTab = Window:Tab({ Title = "Combat & worlds", Icon = "swords" })
		local CombatOrders = CombatTab:Section("Combat orders")

		AddFeatureToggle(CombatOrders, "Combat", "Farm enemy packs", "Walks into fights and engages packs for you")
		AddFeatureToggle(CombatOrders, "Abilities", "Use ready abilities", "Fires abilities the moment they are ready")
		AddFeatureToggle(CombatOrders, "EquipBest", "Equip best team", "Equips your strongest team automatically")
		local TargetChoices = CombatTab:Section("Targets & movement")
		local Worlds = { "Current" }

		for _, WorldId in ipairs(Modules.Overworld.getReleasedWorldIds()) do
			table.insert(Worlds, WorldId)
		end

		TargetChoices:Dropdown({
			Title = "World",
			Values = Worlds,
			Value = FarmSettings.World,
			Callback = function(WorldId: string): ()
				FarmSettings.World = WorldId
				State.Target = nil
			end,
		})
		local Enemies = { "Any" }
		local Seen = {}

		for _, WorldId in ipairs(Modules.Overworld.getReleasedWorldIds()) do
			for _, Enemy in ipairs(Modules.Overworld.getWorldEnemyIds(WorldId)) do
				if not Seen[Enemy] then
					Seen[Enemy] = true
					table.insert(Enemies, Enemy)
				end
			end
		end

		table.sort(Enemies)
		TargetChoices:Dropdown({
			Title = "Enemy filter",
			Values = Enemies,
			Value = FarmSettings.Enemy,
			Callback = function(EnemyId: string): ()
				FarmSettings.Enemy = EnemyId
				State.Target = nil
			end,
		})
		TargetChoices:Dropdown({
			Title = "Movement",
			Values = { "Pivot", "Walk" },
			Value = FarmSettings.Movement,
			Callback = function(MovementMode: string): ()
				FarmSettings.Movement = MovementMode
			end,
		})
		AddSettingsSlider(TargetChoices, "ApproachDistance", "Distance from pack (studs)", 10, 80, 1)
		AddSettingsSlider(TargetChoices, "FarmRadius", "Search radius (studs)", 100, 5000, 50)
		AddSettingsSlider(TargetChoices, "TargetStallSeconds", "Skip stalled pack after seconds", 15, 180, 5)

		local RetreatTab = Window:Tab({ Title = "Retreat & targets", Icon = "shield" })
		local RetreatChoices = RetreatTab:Section("Auto retreat")

		AddFeatureToggle(
			RetreatChoices,
			"SmartRetreat",
			"Pull back from bad fights",
			"Withdraws your team when health or fight progress turns poor"
		)
		local RetreatStyleDropdown = RetreatChoices:Dropdown({
			Title = "Retreat style",
			Desc = "Conservative pulls back sooner; aggressive stays longer",
			Values = { "Conservative", "Balanced", "Aggressive", "Custom" },
			Value = FarmSettings.RetreatPreset,
			Callback = function(RetreatPreset: string): ()
				FarmSettings.RetreatPreset = RetreatPreset
			end,
		})
		RetreatProfileParagraph = RetreatChoices:Paragraph({
			Title = "Current retreat settings",
			Desc = "Select a style to see its health limits",
		})
		RetreatStatusParagraph = RetreatChoices:Paragraph({ Title = "Retreats this session", Desc = "0" })
		local CustomRetreatChoices = RetreatTab:Section("Custom health limits")
		local RetreatUiMounted = false
		local function SelectCustomRetreat(): ()
			if not RetreatUiMounted then
				return
			end

			FarmSettings.RetreatPreset = "Custom"
			if RetreatStyleDropdown and typeof(RetreatStyleDropdown.SetValue) == "function" then
				RetreatStyleDropdown:SetValue("Custom")
			end
		end

		local function AddRetreatPercent(SettingName: string, Title: string, Maximum: number): ()
			CustomRetreatChoices:Slider({
				Title = Title,
				Step = 5,
				Value = { Min = 0, Max = Maximum, Default = math.floor(FarmSettings[SettingName] * 100 + 0.5) },
				Callback = function(Percent: number): ()
					FarmSettings[SettingName] = math.clamp(Percent / 100, 0, 1)
					SelectCustomRetreat()
				end,
			})
		end

		AddRetreatPercent("RecoveryHealth", "Pull back below team health (%)", 90)
		AddRetreatPercent("ResumeHealth", "Resume above team health (%)", 100)
		AddRetreatPercent("RetreatTeamLoss", "Team health lost in a poor fight (%)", 50)
		AddRetreatPercent("RetreatEnemyProgress", "Enemy health lost in a poor fight (%)", 50)
		AddSettingsSlider(
			CustomRetreatChoices,
			"RetreatWindowSeconds",
			"Judge a fight after seconds",
			5,
			40,
			1,
			SelectCustomRetreat
		)
		local RaidRetreatChoices = RetreatTab:Section("Raid recovery")

		RaidRetreatChoices:Slider({
			Title = "Pull back below raid team health (%)",
			Step = 5,
			Value = { Min = 0, Max = 60, Default = math.floor(FarmSettings.RaidRetreatHealth * 100 + 0.5) },
			Callback = function(Percent: number): ()
				FarmSettings.RaidRetreatHealth = math.clamp(Percent / 100, 0, 1)
				SelectCustomRetreat()
			end,
		})
		AddSettingsSlider(RaidRetreatChoices, "RaidRetreatLimit", "Pullbacks per raid", 0, 5, 1, SelectCustomRetreat)
		AddSettingsSlider(
			RaidRetreatChoices,
			"RetreatPauseSeconds",
			"Seconds before fighting again",
			1,
			10,
			1,
			SelectCustomRetreat
		)
		AddSettingsSlider(
			RaidRetreatChoices,
			"RetreatSkipSeconds",
			"Avoid a bad pack for seconds",
			5,
			60,
			1,
			SelectCustomRetreat
		)
		RetreatUiMounted = true
		local BossChoices = RetreatTab:Section("Boss fights")

		AddFeatureToggle(
			BossChoices,
			"SmartTarget",
			"Choose boss threats",
			"Targets coffins, healers and summoned enemies when needed"
		)
		local EncounterPresetDropdown = BossChoices:Dropdown({
			Title = "Boss fight style",
			Desc = "Balanced, rush the boss, protect your team or customize",
			Values = { "Balanced", "Boss rush", "Survival", "Custom" },
			Value = FarmSettings.EncounterPreset,
			Callback = function(EncounterPreset: string): ()
				FarmSettings.EncounterPreset = EncounterPreset
			end,
		})
		EncounterProfileParagraph =
			BossChoices:Paragraph({ Title = "Current fight plan", Desc = "Select a style to see its choices" })
		EncounterTargetParagraph = BossChoices:Paragraph({ Title = "Last fight choice", Desc = "No boss fight yet" })
		local CustomBossChoices = RetreatTab:Section("Custom boss choices")
		local EncounterUiMounted = false
		local function SelectCustomEncounter(): ()
			if not EncounterUiMounted then
				return
			end

			FarmSettings.EncounterPreset = "Custom"
			if EncounterPresetDropdown and typeof(EncounterPresetDropdown.SetValue) == "function" then
				EncounterPresetDropdown:SetValue("Custom")
			end
		end

		for _, BossSetting in ipairs({
			{ Name = "EncounterCoffins", Title = "Clear coffins and objects" },
			{ Name = "EncounterHealers", Title = "Clear healers under pressure" },
			{ Name = "EncounterSummons", Title = "Clear large summoned groups" },
		}) do
			CustomBossChoices:Toggle({
				Title = BossSetting.Title,
				Value = FarmSettings[BossSetting.Name],
				Callback = function(Enabled: boolean): ()
					FarmSettings[BossSetting.Name] = Enabled
					SelectCustomEncounter()
				end,
			})
		end

		for _, BossSetting in ipairs({
			{ Name = "EncounterFinishHealth", Title = "Finish boss below health (%)" },
			{ Name = "EncounterTeamPressure", Title = "Protect team below health (%)" },
		}) do
			CustomBossChoices:Slider({
				Title = BossSetting.Title,
				Step = 5,
				Value = { Min = 0, Max = 100, Default = math.floor(FarmSettings[BossSetting.Name] * 100 + 0.5) },
				Callback = function(Percent: number): ()
					FarmSettings[BossSetting.Name] = math.clamp(Percent / 100, 0, 1)
					SelectCustomEncounter()
				end,
			})
		end

		AddSettingsSlider(
			CustomBossChoices,
			"EncounterAddCount",
			"Clear after this many summons",
			1,
			20,
			1,
			SelectCustomEncounter
		)
		AddSettingsSlider(
			CustomBossChoices,
			"EncounterRadius",
			"Nearby boss threats (studs)",
			40,
			400,
			10,
			SelectCustomEncounter
		)
		AddSettingsSlider(
			CustomBossChoices,
			"EncounterSwitchSeconds",
			"Stay on a new fight for seconds",
			0,
			8,
			0.5,
			SelectCustomEncounter
		)
		EncounterUiMounted = true
		local FightChoices = RetreatTab:Section("Fight selection")

		FightChoices:Dropdown({
			Title = "Which fight first",
			Desc = "Choose nearby, weak, boss or support enemy packs",
			Values = { "Nearest", "Quick kills", "Bosses first", "Support first" },
			Value = FarmSettings.TargetOrder,
			Callback = function(TargetOrder: string): ()
				FarmSettings.TargetOrder = TargetOrder
				State.Target = nil
			end,
		})
		AddSettingsSlider(FightChoices, "OrderSeconds", "Seconds between fight orders", 0.5, 5, 0.5)
		AddSettingsSlider(FightChoices, "TargetSkipSeconds", "Skip a stalled pack for seconds", 5, 120, 5)

		local TowerTab = Window:Tab({ Title = "Tower", Icon = "flag" })
		local TowerSetup = TowerTab:Section("Tower climb")
		TowerProgressParagraph = TowerSetup:Paragraph({
			Title = "Tower progress",
			Desc = "Start a climb to see your floor",
		})
		TowerSetup:Dropdown({
			Title = "Tower",
			Values = Modules.TowerMode.towerIds(),
			Value = FarmSettings.TowerId,
			Callback = function(TowerId: string): ()
				FarmSettings.TowerId = TowerId
			end,
		})
		TowerSetup:Toggle({
			Title = "Claim tower rewards",
			Desc = "Collects eligible rewards when the climb ends",
			Value = FarmSettings.TowerAutoClaim == true,
			Callback = function(Enabled: boolean): ()
				FarmSettings.TowerAutoClaim = Enabled
			end,
		})
		TowerSetup:Button({
			Title = "Start tower climb",
			Desc = "Climbs floors with your equipped team",
			Callback = function(): ()
				FarmSettings.Mode = "Tower"
				State.Job = nil
				for _, FeatureName in ipairs({ "Combat", "SmartTarget", "SmartRetreat", "Abilities", "ContinueRuns" }) do
					local Enabled, Error = ScriptSession.SetFeatureEnabled(FeatureName, true)
					if not Enabled then
						RecordFarmError(Error or "Could not enable " .. FeatureName)
						return
					end
				end

				local Selected, SelectError = pcall(ActivityDropdown.SetValue, ActivityDropdown, "Tower")
				if not Selected then
					RecordFarmError("Tower selection: " .. tostring(SelectError))
				end

				local Started, StartError = ScriptSession.SetAutomationEnabled(true)
				if not Started then
					RecordFarmError(StartError or "Could not start tower climb")
				end
			end,
		})
		TowerSetup:Button({
			Title = "Stop tower climb",
			Callback = function(): ()
				if FarmSettings.Mode == "Tower" then
					ScriptSession.SetAutomationEnabled(false)
				end
			end,
		})

		local RunsTab = Window:Tab({ Title = "Missions & raids", Icon = "flag" })
		local RunSetup = RunsTab:Section("Run setup")

		AddFeatureToggle(
			RunSetup,
			"ContinueRuns",
			"Advance and repeat runs",
			"Votes on results, raid cards and the next stage"
		)
		local MissionNames, MissionIds = {}, {}

		for _, Mission in ipairs(Modules.Missions.getAll()) do
			local MissionLabel = Mission.id

			table.insert(MissionNames, MissionLabel)
			MissionIds[MissionLabel] = Mission.id
		end

		table.sort(MissionNames)
		if not MissionIds[FarmSettings.Mission] then
			FarmSettings.Mission = MissionNames[1] or ""
			for _, MissionId in ipairs(MissionNames) do
				if Modules.QuestLogic.holdsMission(MissionId, Peek(Modules.Context)) then
					FarmSettings.Mission = MissionId
					break
				end
			end
		end

		RunSetup:Dropdown({
			Title = "Mission",
			Values = MissionNames,
			Value = FarmSettings.Mission,
			Callback = function(MissionLabel: string): ()
				FarmSettings.Mission = MissionIds[MissionLabel]
			end,
		})
		local Raids = { "Rotation" }

		for _, RaidId in ipairs(Modules.RaidRun.getBaseIds()) do
			table.insert(Raids, RaidId)
		end

		RunSetup:Dropdown({
			Title = "Raid",
			Values = Raids,
			Value = FarmSettings.Raid,
			Callback = function(RaidId: string): ()
				FarmSettings.Raid = RaidId
			end,
		})
		AddSettingsSlider(RunSetup, "RaidTier", "Raid tier", 1, 20, 1)
		local RaidRewardChoices = RunsTab:Section("Raid reward goals")
		AddSettingsSlider(RaidRewardChoices, "RaidReviewSeconds", "Retry a hard tier after", 300, 7200, 300)
		for _, Reward in ipairs({
			{ Key = "Gems", Title = "Value gems", Maximum = 5, Step = 0.25 },
			{ Key = "Medals", Title = "Value raid medals", Maximum = 100, Step = 5 },
			{ Key = "TraitTokens", Title = "Value rerolls", Maximum = 1000, Step = 50 },
		}) do
			RaidRewardChoices:Slider({
				Title = Reward.Title,
				Step = Reward.Step,
				Value = {
					Min = 0,
					Max = Reward.Maximum,
					Default = FarmSettings.RaidRewardWeights[Reward.Key],
				},
				Callback = function(Weight: number): ()
					FarmSettings.RaidRewardWeights[Reward.Key] = tonumber(Weight) or 0
				end,
			})
		end
		local CardChoices = RunsTab:Section("Raid cards")
		local CardNames = { "None" }
		local CardDescriptions = {}

		for _, BoonId in ipairs(Modules.RaidRun.getBoonIds()) do
			table.insert(CardNames, BoonId)
			local Boon = Modules.RaidRun.getBoon(BoonId)
			CardDescriptions[BoonId] = Boon and Boon.line or "Description unavailable"
		end

		CardChoices:Dropdown({
			Title = "Card scoring",
			Values = { "Smart", "Damage", "Survival", "Custom" },
			Value = FarmSettings.CardMode,
			Callback = function(CardMode: string): ()
				FarmSettings.CardMode = CardMode
			end,
		})
		local CardParagraph = CardChoices:Paragraph({
			Title = "Card effects",
			Desc = "Choose a card below to read its effect. Smart weighs all offered cards.",
		})
		CardChoices:Dropdown({
			Title = "Priority raid card",
			Values = CardNames,
			Value = FarmSettings.CardPriority[1] or "None",
			Callback = function(BoonId: string): ()
				FarmSettings.CardPriority = BoonId == "None" and {} or { BoonId }
				CardParagraph:SetTitle(BoonId == "None" and "Card effects" or BoonId)
				CardParagraph:SetDesc(CardDescriptions[BoonId] or "No priority override")
			end,
		})
		local ScoreEdits = {}

		for CardId, Points in pairs(FarmSettings.CardWeights) do
			table.insert(ScoreEdits, string.format("%s=%d", CardId, Points))
		end

		table.sort(ScoreEdits)
		CardChoices:Input({
			Title = "Card score adjustments",
			Desc = "id=points, id=points. Custom uses only these scores; other presets add them.",
			Value = table.concat(ScoreEdits, ", "),
			Callback = function(ScoreText: string): ()
				local CardWeights = {}

				for CardId, Points in string.gmatch(ScoreText, "([%w_]+)%s*=%s*([%-]?%d+)") do
					if Modules.RaidRun.getBoon(CardId) then
						CardWeights[CardId] = tonumber(Points)
					end
				end

				FarmSettings.CardWeights = CardWeights
			end,
		})
		local RunOutcomes = RunsTab:Section("After each run")
		RunOutcomes:Dropdown({
			Title = "After a raid victory",
			Desc = "Retry and next raid return to the lobby, then launch the chosen raid",
			Values = { "Retry raid", "Next raid", "Next activity", "Return to lobby", "Stop automation" },
			Value = FarmSettings.AfterRaid,
			Callback = function(AfterRaid: string): ()
				FarmSettings.AfterRaid = AfterRaid
			end,
		})
		RunOutcomes:Dropdown({
			Title = "After a raid defeat",
			Values = { "Retry raid", "Next raid", "Next activity", "Return to lobby", "Stop automation" },
			Value = FarmSettings.AfterRaidDefeat,
			Callback = function(AfterRaid: string): ()
				FarmSettings.AfterRaidDefeat = AfterRaid
			end,
		})
		RunOutcomes:Dropdown({
			Title = "After a mission or boss",
			Values = { "retry", "lobby", "next" },
			Value = FarmSettings.ResultVote,
			Callback = function(Vote: string): ()
				FarmSettings.ResultVote = Vote
			end,
		})
		AddSettingsSlider(RunOutcomes, "MaxRuns", "Stop after runs (0 = unlimited)", 0, 100, 1)
		AddSettingsSlider(RunOutcomes, "SessionMinutes", "Stop after minutes (0 = unlimited)", 0, 240, 5)

		local QuestTab = Window:Tab({ Title = "Quests & rewards", Icon = "clipboard-list" })
		local QuestChoices = QuestTab:Section("Quest rewards")

		AddFeatureToggle(
			QuestChoices,
			"Quests",
			"Accept and claim quests",
			"Uses the current quest line, offers and objective rules"
		)
		AddFeatureToggle(
			QuestChoices,
			"Rewards",
			"Claim earned rewards",
			"Daily bonus, milestones and champion discoveries"
		)
		local ChestChoices = QuestTab:Section("Chests & keys")
		AddFeatureToggle(
			ChestChoices,
			"Loot",
			"Open nearby eligible chests",
			"Checks claim eligibility and key availability"
		)
		AddSettingsSlider(ChestChoices, "KeyChestLimit", "Key chests per session (0 = no limit)", 0, 50, 1)
		AddSettingsSlider(ChestChoices, "KeyReserve", "Keep raid keys", 0, 50, 1)
		local RepairChoices = QuestTab:Section("Gate repairs")
		AddFeatureToggle(
			RepairChoices,
			"Repairs",
			"Repair progression gates",
			"Spends gold within the reserve and session budget"
		)
		AddSettingsSlider(RepairChoices, "GoldReserve", "Keep gold", 0, 1000000, 10000)
		AddSettingsSlider(RepairChoices, "GoldBudget", "Repair spending limit", 0, 10000000, 25000)

		local WebhookTab = Window:Tab({ Title = "Webhooks", Icon = "bell" })
		local WebhookConnection = WebhookTab:Section("Discord reports")

		WebhookConnection:Input({
			Title = "Webhook URL",
			Desc = "Paste the destination from your Discord channel",
			Value = "",
			Callback = function(Url: string): ()
				if Url ~= "" then
					FarmSettings.WebhookUrl = string.match(Url, "^%s*(.-)%s*$") or ""
				end
			end,
		})
		local WebhookToggle = nil

		WebhookToggle = WebhookConnection:Toggle({
			Title = "Send webhook reports",
			Desc = "Posts the events you choose to your channel",
			Value = FarmSettings.WebhookEnabled,
			Callback = function(Enabled: boolean): ()
				local Changed, Error = ScriptSession.SetWebhookEnabled(Enabled)

				if not Changed then
					State.Webhook.LastError = Error or "Reports could not be changed"
					if WebhookToggle then
						WebhookToggle:Set(false, false)
					end
				end
			end,
		})
		WebhookConnection:Button({
			Title = "Clear webhook URL",
			Callback = function(): ()
				ScriptSession.SetWebhookEnabled(false)
				FarmSettings.WebhookUrl = ""
				WebhookToggle:Set(false, false)
			end,
		})
		WebhookConnection:Button({
			Title = "Send test report",
			Callback = function(): ()
				local Queued, Error = ScriptSession.SendWebhookTest()

				if not Queued then
					State.Webhook.LastError = Error or "Turn on reports first"
				end
			end,
		})
		WebhookStatusParagraph = WebhookConnection:Paragraph({
			Title = "Delivery",
			Desc = "Reports are off",
		})
		AddSettingsSlider(WebhookConnection, "WebhookSeconds", "Seconds between reports", 1, 15, 1)

		local WebhookEventChoices = WebhookTab:Section("Events to report")
		local WebhookEventLabels = {
			{ Id = "RaidWin", Title = "Raid wins", Desc = "Hear when a raid is won" },
			{ Id = "RaidDefeat", Title = "Raid losses", Desc = "Hear when a raid is lost" },
			{ Id = "BossWin", Title = "Boss wins", Desc = "Hear when a boss is beaten" },
			{ Id = "BossDefeat", Title = "Boss losses", Desc = "Hear when a boss fight is lost" },
			{ Id = "OtherRun", Title = "Other runs", Desc = "Hear about other finished activities" },
			{ Id = "Quests", Title = "Quest claims", Desc = "Hear when a quest reward is collected" },
			{ Id = "Evolution", Title = "Evolutions", Desc = "Hear when a champion evolves" },
			{ Id = "Summons", Title = "Banner pulls", Desc = "Get a count after several pulls" },
			{ Id = "Traits", Title = "Trait rolls", Desc = "Hear which trait a champion received" },
			{ Id = "Rewards", Title = "Other rewards", Desc = "Hear about daily and milestone claims" },
			{ Id = "Materials", Title = "Goal materials", Desc = "Hear when your chosen material drops" },
			{ Id = "Progress", Title = "Progress updates", Desc = "See your balances and current fight" },
			{ Id = "Errors", Title = "Errors", Desc = "Hear when the farm needs attention" },
			{ Id = "Session", Title = "Farm start and stop", Desc = "Hear when the farm changes" },
		}

		for _, Event in ipairs(WebhookEventLabels) do
			local EventId = Event.Id

			WebhookEventChoices:Toggle({
				Title = Event.Title,
				Desc = Event.Desc,
				Value = FarmSettings.WebhookEvents[EventId] == true,
				Callback = function(Enabled: boolean): ()
					FarmSettings.WebhookEvents[EventId] = Enabled
				end,
			})
		end
		AddSettingsSlider(WebhookEventChoices, "WebhookSummonEvery", "Pulls between reports", 1, 50, 1)
		AddSettingsSlider(WebhookEventChoices, "WebhookProgressMinutes", "Minutes between updates", 5, 60, 5)

		local WebhookPings = WebhookTab:Section("Who to ping")
		WebhookPings:Dropdown({
			Title = "Ping target",
			Values = { "None", "User", "Role", "Everyone", "Here" },
			Value = FarmSettings.WebhookPingMode,
			Callback = function(Mode: string): ()
				FarmSettings.WebhookPingMode = Mode
			end,
		})
		WebhookPings:Input({
			Title = "Discord user ID",
			Desc = "Used when ping target is User",
			Value = FarmSettings.WebhookUserId,
			Callback = function(Id: string): ()
				FarmSettings.WebhookUserId = string.match(Id, "^%s*(.-)%s*$") or ""
			end,
		})
		WebhookPings:Input({
			Title = "Discord role ID",
			Desc = "Used when ping target is Role",
			Value = FarmSettings.WebhookRoleId,
			Callback = function(Id: string): ()
				FarmSettings.WebhookRoleId = string.match(Id, "^%s*(.-)%s*$") or ""
			end,
		})
		local PingLabels = {}
		local PingIds = {}
		local SelectedPings = {}

		for _, Event in ipairs(WebhookEventLabels) do
			table.insert(PingLabels, Event.Title)
			PingIds[Event.Title] = Event.Id
			if table.find(FarmSettings.WebhookPingEvents, Event.Id) then
				table.insert(SelectedPings, Event.Title)
			end
		end

		WebhookPings:Dropdown({
			Title = "Ping on these events",
			Values = PingLabels,
			Value = SelectedPings,
			Multi = true,
			Callback = function(Selected: { string }): ()
				local EventIds = {}

				for _, Title in ipairs(Selected) do
					if PingIds[Title] then
						table.insert(EventIds, PingIds[Title])
					end
				end

				FarmSettings.WebhookPingEvents = EventIds
			end,
		})

		local TeamTab = Window:Tab({ Title = "Summon & upgrades", Icon = "users" })
		local ProgressionChoices = TeamTab:Section("Unattended growth")
		AddFeatureToggle(
			ProgressionChoices,
			"AutoProgression",
			"Auto progression",
			"Trains your team and summons as gems come in"
		)
		local UpgradeGoals = { "Auto" }

		for _, ChampionId in ipairs(FarmSettings.ProgressionAscendOrder) do
			table.insert(UpgradeGoals, ChampionId)
		end

		ProgressionChoices:Dropdown({
			Title = "Next champion",
			Values = UpgradeGoals,
			Value = FarmSettings.ProgressionGoal,
			Callback = function(ChampionId: string): ()
				FarmSettings.ProgressionGoal = ChampionId
			end,
		})
		AddFeatureToggle(
			ProgressionChoices,
			"ProgressionSpend",
			"Goal purchases",
			"Buys supplies when your next upgrade needs them"
		)
		AddSettingsSlider(ProgressionChoices, "ProgressionMerchantReserve", "Keep raid medals", 0, 10000, 100)
		AddSettingsSlider(ProgressionChoices, "ProgressionMerchantBudget", "Shop spending limit", 0, 10000, 100)
		local SummonChoices = TeamTab:Section("Summoning")

		SummonChoices:Paragraph({
			Title = "Selected champion only",
			Desc = "Feeding, evolution and trait rolls use the selected UID. Material limits apply per session.",
		})
		AddFeatureToggle(
			SummonChoices,
			"Summon",
			"Auto summon",
			"One pull per request; stops at the gem reserve, pull limit or full storage"
		)
		local Banners = {}

		for BannerId, BannerDefinition in pairs(Modules.BannerConfig) do
			if typeof(BannerDefinition) == "table" and BannerDefinition.pullCost then
				table.insert(Banners, BannerId)
			end
		end

		table.sort(Banners)
		SummonChoices:Dropdown({
			Title = "Banner",
			Values = Banners,
			Value = FarmSettings.Banner,
			Callback = function(BannerId: string): ()
				FarmSettings.Banner = BannerId
			end,
		})
		AddSettingsSlider(SummonChoices, "GemReserve", "Keep summon currency", 0, 10000, 50)
		AddSettingsSlider(SummonChoices, "SummonBudget", "Maximum pulls", 1, 1000, 1)
		local TrainingChoices = TeamTab:Section("Champion training")
		local ChampionNames, ChampionIds = {}, {}

		for Uid, Champion in pairs(ReadPlayerField("Champions") or {}) do
			local ChampionLabel = Modules.CharacterDefs.get(Champion.id).displayName .. " | " .. Uid

			table.insert(ChampionNames, ChampionLabel)
			ChampionIds[ChampionLabel] = Uid
		end

		table.sort(ChampionNames)
		if FarmSettings.Champion == "" and #ChampionNames > 0 then
			FarmSettings.Champion = ChampionIds[ChampionNames[1]]
		end

		local SelectedChampion = nil

		for ChampionLabel, Uid in pairs(ChampionIds) do
			if Uid == FarmSettings.Champion then
				SelectedChampion = ChampionLabel
				break
			end
		end

		TrainingChoices:Dropdown({
			Title = "Champion",
			Values = ChampionNames,
			Value = SelectedChampion,
			Callback = function(ChampionLabel: string): ()
				FarmSettings.Champion = ChampionIds[ChampionLabel]
			end,
		})
		AddFeatureToggle(
			TrainingChoices,
			"Feed",
			"Feed selected champion",
			"One selected fruit at a time, up to the level cap"
		)
		local Fruits = {}

		for _, FruitId in ipairs(Modules.ItemDefs.ids()) do
			if Modules.ItemDefs.isFeedable(FruitId) then
				table.insert(Fruits, FruitId)
			end
		end

		TrainingChoices:Dropdown({
			Title = "Fruit",
			Values = Fruits,
			Value = FarmSettings.Fruit,
			Callback = function(FruitId: string): ()
				FarmSettings.Fruit = FruitId
			end,
		})
		AddFeatureToggle(
			TrainingChoices,
			"Evolve",
			"Evolve selected champion",
			"Uses the game's configured evolution costs"
		)
		AddFeatureToggle(
			TrainingChoices,
			"Traits",
			"Reroll selected trait slot",
			"Stops at a wanted trait or the material budget"
		)
		TrainingChoices:Dropdown({
			Title = "Trait slot",
			Values = Modules.TraitDefs.slotIds(),
			Value = FarmSettings.TraitSlot,
			Callback = function(TraitSlotId: string): ()
				FarmSettings.TraitSlot = TraitSlotId
			end,
		})
		AddSettingsSlider(TrainingChoices, "MaterialBudget", "Fruit / craft / trait action limit", 1, 100, 1)
		local TraitDefs, TraitError = RequireClientModule("TraitDefs", ReplicatedStorage.Shared.TraitDefs)

		if TraitDefs then
			local TraitNames = {}

			for _, TraitId in ipairs(TraitDefs.ids()) do
				table.insert(TraitNames, TraitId)
			end

			TrainingChoices:Dropdown({
				Title = "Stop on traits",
				Values = TraitNames,
				Value = FarmSettings.WantedTraits,
				Multi = true,
				Callback = function(WantedTraitIds: { string }): ()
					FarmSettings.WantedTraits = WantedTraitIds
				end,
			})
		else
			RecordFarmError(TraitError or "Trait definitions unavailable")
		end

		local CraftChoices = TeamTab:Section("Crafting")
		AddFeatureToggle(CraftChoices, "Craft", "Craft selected recipe", "Consumes one recipe batch at a time")
		local RecipeNames, RecipeIds = {}, {}

		for _, Recipe in pairs(Modules.Recipes) do
			local RecipeLabel = tostring(Recipe.Id) .. " | " .. tostring(Recipe.Output.Id)

			table.insert(RecipeNames, RecipeLabel)
			RecipeIds[RecipeLabel] = Recipe.Id
		end

		table.sort(RecipeNames)
		if FarmSettings.Recipe == 0 and RecipeNames[1] then
			FarmSettings.Recipe = RecipeIds[RecipeNames[1]]
		end

		local SelectedRecipe = nil

		for RecipeLabel, RecipeId in pairs(RecipeIds) do
			if RecipeId == FarmSettings.Recipe then
				SelectedRecipe = RecipeLabel
				break
			end
		end

		CraftChoices:Dropdown({
			Title = "Recipe",
			Values = RecipeNames,
			Value = SelectedRecipe,
			Callback = function(RecipeLabel: string): ()
				FarmSettings.Recipe = RecipeIds[RecipeLabel]
			end,
		})
		local CopyChoices = TeamTab:Section("Copies & transfers")
		CopyChoices:Paragraph({
			Title = "Champion consumption",
			Desc = "Ascension and dismantling consume selected champions. Shiny transfer uses its selected source.",
		})
		local SelectedCopies = {}
		local SelectedShiny = nil

		for ChampionLabel, Uid in pairs(ChampionIds) do
			if table.find(FarmSettings.ConsumeUids, Uid) then
				table.insert(SelectedCopies, ChampionLabel)
			end

			if Uid == FarmSettings.ShinySource then
				SelectedShiny = ChampionLabel
			end
		end

		CopyChoices:Dropdown({
			Title = "Champions allowed to be consumed",
			Values = ChampionNames,
			Multi = true,
			Value = SelectedCopies,
			Callback = function(Values: { string }): ()
				local Uids = {}

				for _, ChampionLabel in ipairs(Values) do
					if ChampionIds[ChampionLabel] then
						table.insert(Uids, ChampionIds[ChampionLabel])
					end
				end

				FarmSettings.ConsumeUids = Uids
			end,
		})
		AddFeatureToggle(
			CopyChoices,
			"Ascend",
			"Ascend selected champion",
			"Uses compatible, unlocked copies from your consumption selection"
		)
		AddFeatureToggle(
			CopyChoices,
			"Dismantle",
			"Dismantle selected copies",
			"Deletes selected unlocked, unequipped champions; excludes the upgrade target"
		)
		CopyChoices:Dropdown({
			Title = "Shiny source to consume",
			Values = ChampionNames,
			Value = SelectedShiny,
			Callback = function(ChampionLabel: string): ()
				FarmSettings.ShinySource = ChampionIds[ChampionLabel]
			end,
		})
		AddFeatureToggle(
			CopyChoices,
			"Shiny",
			"Transfer shiny to selected champion",
			"Deletes the chosen shiny source and spends the game's token and gold costs"
		)

		local ResourceTab = Window:Tab({ Title = "Resources & shops", Icon = "package" })
		local BoosterChoices = ResourceTab:Section("Boosters")
		local Boosters = {}

		for _, BoosterId in ipairs(Modules.ItemDefs.ids()) do
			if Modules.ItemDefs.isTimedBoost(BoosterId) and Modules.ItemDefs.isReleased(BoosterId) then
				table.insert(Boosters, BoosterId)
			end
		end

		if #Boosters > 0 then
			AddFeatureToggle(
				BoosterChoices,
				"Boosters",
				"Maintain selected booster",
				"Uses another owned booster when its effect expires; shares the material limit"
			)
			BoosterChoices:Dropdown({
				Title = "Booster",
				Values = Boosters,
				Value = FarmSettings.Booster,
				Callback = function(BoosterId: string): ()
					FarmSettings.Booster = BoosterId
				end,
			})
		else
			BoosterChoices:Paragraph({
				Title = "Timed boosters unavailable",
				Desc = "The game's current item definitions mark XP, damage and gold boosters as unreleased.",
			})
		end

		local ShopChoices = ResourceTab:Section("Shops & upgrades")
		AddFeatureToggle(
			ShopChoices,
			"Merchant",
			"Buy selected merchant offer",
			"One catalog pack per request, within the selected currency budget"
		)
		local OfferNames, OfferIds = {}, {}

		for MerchantId, Merchant in pairs(Modules.Merchants.getAll()) do
			for OfferIndex, Offer in ipairs(Merchant.offers) do
				local OfferLabel = MerchantId
					.. " | "
					.. Offer.itemId
					.. " | "
					.. tostring(Offer.price)
					.. " "
					.. Merchant.currencyId

				table.insert(OfferNames, OfferLabel)
				OfferIds[OfferLabel] = MerchantId .. ":" .. tostring(OfferIndex)
			end
		end

		table.sort(OfferNames)
		local SelectedOffer = nil

		for OfferLabel, OfferId in pairs(OfferIds) do
			if OfferId == FarmSettings.MerchantOffer then
				SelectedOffer = OfferLabel
				break
			end
		end

		ShopChoices:Dropdown({
			Title = "Merchant offer",
			Values = OfferNames,
			Value = SelectedOffer,
			Callback = function(OfferLabel: string): ()
				if State.Enabled then
					RecordFarmError("Stop automation before changing merchant currency")
					return
				end

				FarmSettings.MerchantOffer = OfferIds[OfferLabel]
			end,
		})
		AddSettingsSlider(ShopChoices, "MerchantReserve", "Keep merchant currency", 0, 100000, 1)
		AddSettingsSlider(ShopChoices, "MerchantBudget", "Merchant currency spending limit", 0, 1000000, 10)
		local UpgradeNames, UpgradeIds = {}, {}

		for _, RepairId in ipairs(Modules.Repairs.ids()) do
			local RepairDefinition = Modules.Repairs.get(RepairId)

			if RepairDefinition.released ~= false and Modules.Repairs.currencyOf(RepairDefinition) == "gold" then
				local UpgradeLabel = RepairId .. " | " .. tostring(RepairDefinition.price) .. " gold"

				table.insert(UpgradeNames, UpgradeLabel)
				UpgradeIds[UpgradeLabel] = RepairId
			end
		end

		table.sort(UpgradeNames)
		local SelectedUpgrade = nil

		for UpgradeLabel, UpgradeId in pairs(UpgradeIds) do
			if UpgradeId == FarmSettings.UpgradeId then
				SelectedUpgrade = UpgradeLabel
				break
			end
		end

		ShopChoices:Dropdown({
			Title = "Permanent upgrade",
			Values = UpgradeNames,
			Value = SelectedUpgrade,
			Callback = function(UpgradeLabel: string): ()
				FarmSettings.UpgradeId = UpgradeIds[UpgradeLabel]
			end,
		})
		AddFeatureToggle(
			ShopChoices,
			"Upgrades",
			"Buy selected permanent upgrade",
			"Requires repairs enabled and obeys the shared gold budget"
		)
		local CodeChoices = ResourceTab:Section("Codes")
		CodeChoices:Input({
			Title = "Redeem code",
			Value = "",
			Callback = function(RedemptionCode: string): ()
				FarmSettings.Code = RedemptionCode
			end,
		})
		CodeChoices:Button({
			Title = "Redeem entered code",
			Callback = function(): ()
				if FarmSettings.Code == "" then
					RecordFarmError("Enter a code first")
					return
				end

				if State.Enabled or State.Busy then
					RecordFarmError("Stop automation before redeeming a code")
					return
				end

				task.spawn(function(): ()
					local CodeReply, Error = InvokeGameRequest("RedeemCode", FarmSettings.Code)

					if not CodeReply then
						RecordFarmError(Error or "Code redemption failed")
					end
				end)
			end,
		})

		local ToolsTab = Window:Tab({ Title = "Controls & diagnostics", Icon = "settings" })

		ErrorParagraph = ToolsTab:Paragraph({ Title = "Last error", Desc = "None" })
		ToolsTab:Button({
			Title = "Copy diagnostics",
			Callback = function(): ()
				local InterfaceUpdated, Message = pcall(function(): ()
					if typeof(setclipboard) ~= "function" then
						error("setclipboard unavailable")
					end

					setclipboard(HttpService:JSONEncode(ScriptSession.GetDiagnostics()))
				end)

				if not InterfaceUpdated then
					RecordFarmError(tostring(Message))
				end
			end,
		})
		ToolsTab:Button({
			Title = "Reset session counters",
			Callback = function(): ()
				if State.Enabled then
					RecordFarmError("Stop automation before resetting budgets")
					return
				end

				State.Runs = 0
				State.Orders = 0
				State.GoldSpent = 0
				State.Pulls = 0
				State.MaterialsUsed = 0
				State.MerchantSpent = 0
				State.ElapsedBefore = 0
				State.KeyChests = 0
			end,
		})
		ToolsTab:Button({
			Title = "Clear last error",
			Callback = function(): ()
				State.LastError = ""
			end,
		})
		ToolsTab:Toggle({
			Title = "Resume after game teleports",
			Value = FarmSettings.ResumeAfterTeleport,
			Callback = function(Enabled: boolean): ()
				FarmSettings.ResumeAfterTeleport = Enabled
				if Enabled and State.Enabled then
					local Armed, Error = QueueTeleportResume()

					if not Armed then
						FarmSettings.ResumeAfterTeleport = false
						RecordFarmError(Error or "Teleport resume unavailable")
					end
				end

				local Saved, Error = SaveTeleportResume()

				if not Saved then
					RecordFarmError(Error or "Resume save failed")
				end
			end,
		})
		ToolsTab:Button({
			Title = "Unload script",
			Callback = function(): ()
				ScriptSession.UnloadScript()
			end,
		})
		ToolsTab:Paragraph({
			Title = "Keys",
			Desc = "RightControl: show/hide window\nEnd: stop everything\nAll features start disabled.",
		})
		Home:Select()
	end)

	if not Built then
		if Window then
			pcall(Window.Destroy, Window)
		else
			pcall(Fluent.Destroy, Fluent)
		end

		return nil, "UI setup at " .. tostring(Fluent.LastControl) .. ": " .. tostring(BuildError)
	end

	Environment["Unnamed Script"] = ScriptSession
	if FarmSettings.WebhookEnabled then
		local Enabled, Error = ScriptSession.SetWebhookEnabled(true)

		if not Enabled then
			RecordFarmError("Webhook: " .. tostring(Error))
		end
	end
	if Network.Tower_Result then
		table.insert(
			State.Connections,
			Network.Tower_Result.OnClientEvent:Connect(function(TowerResult: any): ()
				if State.Destroyed or FarmSettings.Mode ~= "Tower" or not FarmSettings.TowerAutoClaim then
					return
				end

				local Claim = typeof(TowerResult) == "table" and TowerResult.claim
				local RunId = typeof(TowerResult) == "table" and TowerResult.runId
				if not Claim or Claim.block or Claim.claimed or typeof(RunId) ~= "string" then
					return
				end
				if State.TowerClaimedRunId == RunId then
					return
				end

				State.TowerClaimedRunId = RunId
				task.spawn(function(): ()
					local Claimed, Error = InvokeGameRequest("Tower_Claim", RunId)
					if not Claimed then
						RecordFarmError(Error or "Tower rewards could not be claimed")
						return
					end

					RecordSessionMessage("Tower rewards claimed")
				end)
			end)
		)
	end

	table.insert(
		State.Connections,
		Network.MatchResults_Snapshot.OnClientEvent:Connect(function(Snapshot: any): ()
			State.ResultSnapshot = Snapshot
			if RecordRunResult(State, Snapshot) then
				State.ResultReceivedAt = os.clock()
				if Snapshot.gamemodeId == "stage" and typeof(Snapshot.activityId) == "string" then
					local MissionObjective = { Kind = "mission", MissionId = Snapshot.activityId }

					if Snapshot.status == "defeat" then
						RecordObjectiveFailure(MissionObjective, "mission defeat")
						State.CurrencyMissionUntil[Snapshot.activityId] = os.time()
					elseif Snapshot.status == "victory" then
						ClearObjectiveFailure(MissionObjective)
					end
				end

				if Snapshot.gamemodeId == "raid" then
					State.RaidRetreats = 0
					State.RetreatUntil = 0
					State.LastRaidSeconds = State.RaidStartedAt > 0 and math.floor(os.clock() - State.RaidStartedAt)
						or 0
					RecordRaidTierOutcome(Snapshot)
					if Snapshot.status == "victory" then
						State.RaidWins += 1
						State.RaidLosses = 0
					elseif Snapshot.status == "defeat" then
						State.RaidLosses += 1
						State.RaidWins = 0
						State.RaidStartedAt = 0
					end

					if FarmSettings.AdaptiveRaidTier then
						local Standing = Peek(Modules.Offers.Standing)
						local OpenedTier = Standing and Standing.opened_tier or State.AdaptiveTier
						local PreviousTier = State.AdaptiveTier

						State.AdaptiveTier = SelectRewardTier(State.LastRaidBaseId, OpenedTier)
						if
							FarmSettings.SlowRaidSeconds > 0
							and State.LastRaidSeconds > FarmSettings.SlowRaidSeconds
						then
							State.AdaptiveTier = math.max(1, math.min(State.AdaptiveTier, PreviousTier - 1))
						end
						if State.AdaptiveTier ~= PreviousTier then
							RecordSessionMessage("Raid tier selected: " .. State.AdaptiveTier)
						end
					end
				end

				RecordSessionMessage(string.format("%s %s", tostring(Snapshot.gamemodeId), tostring(Snapshot.status)))
				if Snapshot.status == "victory" or Snapshot.status == "defeat" then
					local Activity = tostring(Snapshot.activityId or Snapshot.gamemodeId or "Run")
					local Boss = string.find(Activity, "boss", 1, true) ~= nil
					local Raid = Snapshot.gamemodeId == "raid"
					local EventId = Raid and (Snapshot.status == "victory" and "RaidWin" or "RaidDefeat")
						or Boss and (Snapshot.status == "victory" and "BossWin" or "BossDefeat")
						or "OtherRun"
					local Title = string.format("%s %s", Raid and "Raid" or Boss and "Boss" or "Run", Snapshot.status)
					local Duration = Snapshot.clearTimeSeconds
					local Details = Activity
						.. (typeof(Duration) == "number" and string.format(" | %ds", math.floor(Duration)) or "")

					if Raid then
						Details ..= "\n" .. FormatRaidRerollBalance()
					end

					Details ..= "\n" .. SummarizeRunRewards(Snapshot)
					QueueWebhookReport(EventId, Title, Details)
				end
				local Saved, Error = SaveTeleportResume()

				if not Saved then
					RecordFarmError(Error or "Run result save failed")
				end
			end
		end)
	)
	Window:OnDestroy(function(): ()
		if not State.Destroyed then
			ScriptSession.UnloadScript()
		end
	end)
	table.insert(
		State.Connections,
		LocalPlayer.OnTeleport:Connect(function(TeleportState: Enum.TeleportState): ()
			if TeleportState ~= Enum.TeleportState.Started then
				return
			end

			local Saved, Error = SaveTeleportResume()

			if not Saved then
				RecordFarmError(Error or "Teleport save failed")
			end
		end)
	)
	table.insert(
		State.Connections,
		LocalPlayer.CharacterRemoving:Connect(function(): ()
			State.Target = nil
			State.Snapshot = {}
			SetActivityText("Character removed; revalidating after respawn")
		end)
	)
	table.insert(
		State.Connections,
		LocalPlayer.CharacterAdded:Connect(function(): ()
			State.Target = nil
			State.Job = nil
		end)
	)
	table.insert(
		State.Connections,
		UserInputService.InputBegan:Connect(function(KeyPress: InputObject, Processed: boolean): ()
			if KeyPress.KeyCode == FarmSettings.StopKey then
				ScriptSession.SetAutomationEnabled(false)
			end
		end)
	)
	local TickElapsedSeconds, InterfaceElapsedSeconds = 0, 0
	local ShownFeatures = {}

	table.insert(
		State.Connections,
		RunService.Heartbeat:Connect(function(Delta: number): ()
			TickElapsedSeconds += Delta
			InterfaceElapsedSeconds += Delta
			if TickElapsedSeconds >= FarmSettings.TickSeconds then
				TickElapsedSeconds = 0
				if os.clock() >= (State.Cooldowns.ErrorBackoff or 0) then
					ScheduleFarmTick()
				end
			end

			if InterfaceElapsedSeconds >= 1 then
				InterfaceElapsedSeconds = 0
				local InterfaceUpdated, Message = pcall(function(): ()
					SampleCurrencyIncome()
					if
						State.Enabled
						and FarmSettings.WebhookEnabled
						and os.clock() - State.Webhook.LastProgressAt
							>= math.max(5, FarmSettings.WebhookProgressMinutes or 15) * 60
					then
						State.Webhook.LastProgressAt = os.clock()
						local Items = ReadPlayerField("Items") or {}

						QueueWebhookReport(
							"Progress",
							"Progress update",
							string.format(
								"Gold %d | Gems %d | Trait rerolls %d | Earrings %d\n%s\n%s",
								Items.gold or 0,
								Items.gems or 0,
								Items.trait_tokens or 0,
								Items.shattered_earring or 0,
								State.Status,
								FormatRaidRerollBalance()
							)
						)
					end
					ActivityParagraph:SetTitle(State.Status)
					if TowerProgressParagraph then
						local BestFloor = (ReadPlayerField("Stats") or {}).HighestTowerFloor or 0
						local TowerState = ReplicatedStorage:FindFirstChild("GamemodeState")
						local CurrentFloor = TowerState and TowerState:GetAttribute("CurrentArena")
						local FloorText = typeof(CurrentFloor) == "number" and " | Current floor " .. CurrentFloor or ""
						TowerProgressParagraph:SetDesc("Best floor " .. BestFloor .. FloorText)
					end
					SessionParagraph:SetDesc(
						string.format(
							"%d orders | %d runs | %d pulls\nGold spent: %d | Material actions: %d",
							State.Orders,
							State.Runs,
							State.Pulls,
							State.GoldSpent,
							State.MaterialsUsed
						)
					)
					ErrorParagraph:SetDesc(State.LastError ~= "" and State.LastError or "None")
					if IncomeParagraph then
						local ElapsedSeconds = math.max(0, os.time() - State.CurrencyStartedAt)
						local EarnedGems = math.max(0, (ReadCurrencyEarned("gems") or 0) - State.CurrencyEarnedAtStart)
						local IncomeText = State.CurrencyStartedAt > 0
								and ElapsedSeconds >= 30
								and string.format(
									"%d gems/hour | %d earned in %ds",
									math.floor(EarnedGems * 3600 / ElapsedSeconds),
									EarnedGems,
									ElapsedSeconds
								)
							or "Measuring after 30 seconds"

						IncomeParagraph:SetDesc(IncomeText)
					end
					if CurrencyParagraph then
						local Route = State.CurrencyRoute
						local RouteText = Route
								and string.format(
									"%s in %s",
									Route.CampId and "Boss chest" or Route.Kind,
									Route.World or Route.MissionId or "raid"
								)
							or "No currency farm selected"

						CurrencyParagraph:SetDesc(RouteText)
					end
					if DecisionParagraph then
						local Recent = {}

						for index = math.max(1, #State.History - 3), #State.History do
							table.insert(Recent, State.History[index])
						end

						DecisionParagraph:SetDesc(table.concat(Recent, "\n"))
					end
					if UpgradeParagraph then
						UpgradeParagraph:SetDesc(
							State.ProgressionGoal and State.ProgressionGoal.Reason or "Checking your team"
						)
					end
					if GoalPurchaseParagraph then
						GoalPurchaseParagraph:SetDesc(
							State.ProgressionPurchase and State.ProgressionPurchase.Reason or "No purchase planned"
						)
					end
					if RaidRecordParagraph then
						local Tier = State.AdaptiveTier
						local Record = State.RaidTierRecords[tostring(Tier)]
						RaidRecordParagraph:SetDesc(
							Record
									and string.format(
										"Tier %d | %d wins, %d losses | %ds average",
										Tier,
										Record.Wins,
										Record.Losses,
										math.floor(Record.Seconds / math.max(1, Record.Attempts))
									)
								or string.format("Tier %d | no runs measured", Tier)
						)
					end
					if MaterialProgressParagraph then
						local MaterialObjective, MaterialReason = SelectMaterialObjective()
						local Route = "Waiting"

						if MaterialObjective then
							Route = string.format(
								"%s in %s",
								MaterialObjective.DropKind or MaterialObjective.Kind,
								MaterialObjective.World or "this world"
							)
							if MaterialObjective.EnemyId then
								Route ..= " | " .. MaterialObjective.EnemyId
							end
							if MaterialObjective.DropChance then
								Route ..= string.format(" | %.2f%% chance", MaterialObjective.DropChance * 100)
							end
						end

						MaterialProgressParagraph:SetDesc(Route .. "\n" .. MaterialReason)
					end
					if RetreatProfileParagraph then
						local Profile = ReadRetreatProfile()

						RetreatProfileParagraph:SetDesc(
							string.format(
								"Pull back at %d%%, resume at %d%%\nRaid at %d%%, up to %d times\nPoor fight: %d%% team loss after %ds",
								math.floor(Profile.Health * 100),
								math.floor(Profile.Resume * 100),
								math.floor(Profile.RaidHealth * 100),
								Profile.RaidLimit,
								math.floor(Profile.TeamLoss * 100),
								Profile.WindowSeconds
							)
						)
					end
					if RetreatStatusParagraph then
						RetreatStatusParagraph:SetDesc(
							string.format(
								"%d pullbacks | Team %s\n%s",
								State.RetreatCount,
								State.TeamHealthRatio and string.format("%d%%", State.TeamHealthRatio * 100)
									or "unknown",
								State.LastRetreatReason ~= "" and State.LastRetreatReason or "No retreat yet"
							)
						)
					end
					if EncounterProfileParagraph then
						local Profile = ReadEncounterProfile()

						EncounterProfileParagraph:SetDesc(
							string.format(
								"Finish boss below %d%% | Protect team below %d%%\n"
									.. "Clear at %d summons within %d studs\n"
									.. "Coffins %s | Healers %s | Summons %s",
								math.floor(Profile.FinishHealth * 100),
								math.floor(Profile.TeamPressure * 100),
								Profile.AddCount,
								Profile.Radius,
								Profile.Coffins and "on" or "off",
								Profile.Healers and "on" or "off",
								Profile.Summons and "on" or "off"
							)
						)
					end
					if EncounterTargetParagraph then
						local EnemyNames = State.Target and table.concat(State.Target.Names, ", ") or "No target"

						EncounterTargetParagraph:SetDesc(
							string.format(
								"%s\n%s | %d switches",
								EnemyNames,
								State.EncounterReason ~= "" and State.EncounterReason or "No boss choice yet",
								State.EncounterSwitches
							)
						)
					end
					if SpendingParagraph then
						local Plan = ScriptSession.PreviewSpendingPlan()

						SpendingParagraph:SetDesc(
							string.format(
								"Keep %d gold | Spendable %d\n%s costs %d | Still need %d",
								Plan.Reserve,
								Plan.Spendable,
								Plan.UpgradeId ~= "" and Plan.UpgradeId or "Selected upgrade",
								Plan.UpgradePrice,
								Plan.UpgradeGap
							)
						)
					end
					if WebhookStatusParagraph then
						WebhookStatusParagraph:SetDesc(
							string.format(
								"%s | %d sent | %d failed | %d waiting\n%s",
								FarmSettings.WebhookEnabled and "On" or "Off",
								State.Webhook.Sent,
								State.Webhook.Failed,
								#State.Webhook.Pending,
								State.Webhook.LastError ~= "" and State.Webhook.LastError
									or FarmSettings.WebhookUrl ~= "" and "Destination saved"
									or "Add a webhook URL"
							)
						)
					end
					for FeatureName, Toggle in pairs(Toggles) do
						if ShownFeatures[FeatureName] ~= State.Features[FeatureName] then
							Toggle:Set(State.Features[FeatureName], false)
							ShownFeatures[FeatureName] = State.Features[FeatureName]
						end
					end
				end)

				if not InterfaceUpdated then
					RecordFarmError("UI update: " .. tostring(Message))
				end
			end
		end)
	)
	RecordSessionMessage("Loaded for place version " .. tostring(game.PlaceVersion))
	if
		typeof(StartupOptions) == "table"
		and typeof(StartupOptions.Resume) == "table"
		and StartupOptions.Resume.Enabled
	then
		local Saved = StartupOptions.Resume

		if Saved.UserId == LocalPlayer.UserId and Saved.GameId == game.GameId and Saved.Expires >= os.time() then
			for FeatureName, SavedEnabled in pairs(Saved.Features or {}) do
				if State.Features[FeatureName] ~= nil and typeof(SavedEnabled) == "boolean" then
					State.Features[FeatureName] = SavedEnabled
				end
			end

			for _, CounterName in ipairs({
				"Runs",
				"Orders",
				"RetreatCount",
				"GoldSpent",
				"Pulls",
				"MaterialsUsed",
				"MerchantSpent",
				"KeyChests",
				"RaidChestRequests",
				"ElapsedBefore",
				"CurrencyRouteAt",
				"CurrencyEarnedAtStart",
				"CurrencyStartedAt",
				"CurrencyLastEarned",
				"CurrencyLastAt",
				"CurrencyMissionRunCount",
				"LastRaidTier",
				"RaidTierReviewedAt",
			}) do
				if typeof(Saved[CounterName]) == "number" then
					State[CounterName] = Saved[CounterName]
				end
			end

			State.LastRun = Saved.LastRun or ""
			State.LastRaidBaseId = Saved.LastRaidBaseId or ""
			State.LastRaidWildcardId = Saved.LastRaidWildcardId or ""
			State.LastRaidAction = Saved.LastRaidAction or ""
			State.AdaptiveTier = FarmSettings.AdaptiveRaidTier and (Saved.AdaptiveTier or State.AdaptiveTier)
				or FarmSettings.RaidTier
			State.RaidTierRecords = Saved.RaidTierRecords or {}
			State.FailureMemory = Saved.FailureMemory or {}
			State.RaidWins = Saved.RaidWins or 0
			State.RaidLosses = Saved.RaidLosses or 0
			State.CurrencyRoute = Saved.CurrencyRoute
			State.CurrencyRates = Saved.CurrencyRates or {}
			State.CurrencyMissionUntil = Saved.CurrencyMissionUntil or {}
			State.CurrencyReadFailures = Saved.CurrencyReadFailures or {}
			SuppressCallbacks = true
			for FeatureName, Toggle in pairs(Toggles) do
				Toggle:Set(State.Features[FeatureName], false)
			end

			SuppressCallbacks = false
			ScriptSession.SetAutomationEnabled(true)
		end
	end

	return ScriptSession, nil
end

local SessionCreated, ScriptSession, Message = pcall(CreateFarmSession)

if not SessionCreated then
	return nil, tostring(ScriptSession)
end

return ScriptSession, Message

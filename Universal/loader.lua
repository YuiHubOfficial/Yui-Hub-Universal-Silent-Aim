--[[
    🌸🐾💖 Yui Hub    |    WELCOME <Roblox display name> (UI Shell + Neural AI Game & Staff Scanner + War Tycoon Suite) 💖🐾🌸
    Architecture:
      - Local Base64 Avatar Installer -> yui_avatar.jpg (Circular Draggable Toggle Button)
      - Neural AI Scanner v4 [TURBO]: Audits Game Info, Environment & Server Staff/Admin Threats First
      - Sneeky War Tycoon Silent Aim + Dynamic Red/Green FOV (0-inf, default 140) + Wallcheck + FastCast Bullet Redirect
      - Video-Style Player ESP (Name | Health | Studs + Team Highlight)
]]

if not game:IsLoaded() then
    pcall(function()
        game.Loaded:Wait()
    end)
end

----------------------------------------------------------------
-- Local Yui avatar asset installer
-- Writes the bundled JPG into the executor workspace when writefile is available.
-- No network request or upload is performed.
----------------------------------------------------------------
local YUI_AVATAR_FILE = "yui_avatar.jpg"
local YUI_AVATAR_BASE64 = [[
]]

local function decodeYuiAvatarBase64(encoded)
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local lookup = {}
    for index = 1, #alphabet do
        lookup[string.byte(alphabet, index)] = index - 1
    end

    local compact = string.gsub(encoded, "%s", "")
    if compact == "" then
        return nil
    end
    if #compact % 4 ~= 0 then
        error("Invalid bundled avatar data length")
    end

    local output = table.create(math.floor(#compact / 4))
    local outputIndex = 0
    for index = 1, #compact, 4 do
        local char1, char2 = string.byte(compact, index, index + 1)
        local char3, char4 = string.byte(compact, index + 2, index + 3)
        if not char1 or not char2 or not char3 or not char4 or char1 == 61 or char2 == 61 then
            error("Invalid bundled avatar data")
        end

        local value1 = lookup[char1]
        local value2 = lookup[char2]
        local value3 = char3 == 61 and 0 or lookup[char3]
        local value4 = char4 == 61 and 0 or lookup[char4]
        local paddedThird = char3 == 61
        local paddedFourth = char4 == 61
        if value1 == nil or value2 == nil or value3 == nil or value4 == nil
            or (paddedThird and not paddedFourth)
            or ((paddedThird or paddedFourth) and index + 3 ~= #compact) then
            error("Invalid bundled avatar data")
        end

        local firstByte = value1 * 4 + math.floor(value2 / 16)
        local secondByte = (value2 % 16) * 16 + math.floor(value3 / 4)
        local thirdByte = (value3 % 4) * 64 + value4
        outputIndex += 1
        if paddedThird then
            output[outputIndex] = string.char(firstByte)
        elseif paddedFourth then
            output[outputIndex] = string.char(firstByte, secondByte)
        else
            output[outputIndex] = string.char(firstByte, secondByte, thirdByte)
        end
    end

    return table.concat(output)
end

local function installYuiAvatar()
    if type(writefile) ~= "function" then
        return false
    end

    if type(YUI_AVATAR_BASE64) == "string" and YUI_AVATAR_BASE64:match("%S") then
        local decodeOk, imageBytes = pcall(decodeYuiAvatarBase64, YUI_AVATAR_BASE64)
        if decodeOk and type(imageBytes) == "string" and #imageBytes > 0 then
            local writeOk = pcall(writefile, YUI_AVATAR_FILE, imageBytes)
            if writeOk then
                return true
            end
        end
    end

    if type(isfile) == "function" then
        local existsOk, exists = pcall(isfile, YUI_AVATAR_FILE)
        if existsOk and exists then
            return true
        end
    end

    return false
end

pcall(installYuiAvatar)

----------------------------------------------------------------
-- Universal Executor & Service Bridge
----------------------------------------------------------------
local Env = (type(getgenv) == "function" and getgenv()) or _G
for _, oldKey in ipairs({
    "YuiHubPlainUI", "YuiHubEA", "__YUI_HUB_CLEANUP"
}) do
    if Env[oldKey] then
        pcall(Env[oldKey])
        Env[oldKey] = nil
    end
end
Env.__YUI_HUB_LOADED = true
Env.__YUI_WT_NAMECALL_HANDLER = nil
Env.__YUI_WT_INDEX_HANDLER = nil
Env.__YUI_WT_NC_PLANNER = nil
Env.__YUI_WT_INDEX_PLANNER = nil
Env.__YUI_WT_LIVE_REFS = nil
Env.__YUI_WT_LIVE_REFS_V10 = nil
Env.__YUI_WT_LIVE_REFS_V11 = nil
Env.__YUI_WT_LIVE_REFS_V15 = nil
Env.__YUI_WT_LIVE_REFS_V36 = nil
Env.__YUI_WT_NC_HANDLER_V36 = nil
Env.__YUI_WT_IDX_HANDLER_V36 = nil
Env.__YUI_AC_HANDLER = nil
Env.__YUI_ROCKET_HANDLER = nil

if Env.sneeky_silent_aim == nil then Env.sneeky_silent_aim = true end
if Env.sneeky_fov_size == nil then Env.sneeky_fov_size = 140 end
if Env.sneeky_wallcheck == nil then Env.sneeky_wallcheck = true end
if Env.sneeky_wallbang == nil then Env.sneeky_wallbang = false end
if Env.sneeky_fov_toggle == nil then Env.sneeky_fov_toggle = true end
if Env.sneeky_esp == nil then Env.sneeky_esp = true end
if Env.sneeky_vehicle_esp == nil then Env.sneeky_vehicle_esp = true end
if Env.sneeky_vehicle_esp_cat_colors == nil then Env.sneeky_vehicle_esp_cat_colors = false end
if Env.sneeky_legacy_mm == nil then Env.sneeky_legacy_mm = true end
Env.sneeky_lock_aircraft = nil
Env.sneeky_ac130_only = nil
if Env.sneeky_lock_submarines == nil then Env.sneeky_lock_submarines = true end
if Env.sneeky_lock_ac130 == nil then Env.sneeky_lock_ac130 = true end
if Env.sneeky_lock_drones == nil then Env.sneeky_lock_drones = true end
if Env.sneeky_aimbot == nil then Env.sneeky_aimbot = false end
if Env.sneeky_aimbot_stickiness == nil then Env.sneeky_aimbot_stickiness = 65 end
if Env.sneeky_aimbot_part == nil then Env.sneeky_aimbot_part = "Head" end
if Env.sneeky_aimbot_mode == nil then Env.sneeky_aimbot_mode = "Always" end
if Env.sneeky_aimbot_lock_mode == nil then Env.sneeky_aimbot_lock_mode = "Dynamic" end
if Env.sneeky_aimbot_floating_switch == nil then Env.sneeky_aimbot_floating_switch = false end
if Env.sneeky_teamcheck == nil then Env.sneeky_teamcheck = false end
if Env.sneeky_bf_target_type == nil then Env.sneeky_bf_target_type = "Both" end
if Env.sneeky_bf_lock_bosses == nil then Env.sneeky_bf_lock_bosses = true end
if Env.sneeky_bf_skill_predict == nil then Env.sneeky_bf_skill_predict = true end
if Env.sneeky_bf_safezone_skip == nil then Env.sneeky_bf_safezone_skip = true end

local cloneref = (type(cloneref) == "function" and cloneref)
    or (type(clonereference) == "function" and clonereference)
    or function(inst) return inst end

local clonefunction = (type(clonefunction) == "function" and clonefunction)
    or function(f) return f end

local newcclosure = (type(newcclosure) == "function" and newcclosure)
    or clonefunction

local hookfunction = (type(hookfunction) == "function" and hookfunction)
    or (type(replaceclosure) == "function" and replaceclosure)
    or nil

local checkcaller = (type(checkcaller) == "function" and checkcaller)
    or function() return false end

local getnamecallmethod = (type(getnamecallmethod) == "function" and getnamecallmethod)
    or nil

local setnamecallmethod = (type(setnamecallmethod) == "function" and setnamecallmethod)
    or nil

local hookmetamethod = (type(hookmetamethod) == "function" and hookmetamethod)
    or nil

local getrawmetatable = (type(getrawmetatable) == "function" and getrawmetatable)
    or (debug and type(debug.getmetatable) == "function" and debug.getmetatable)
    or nil

local setreadonly = (type(setreadonly) == "function" and setreadonly)
    or (make_writeable and function(t, ro) if ro and make_readonly then make_readonly(t) elseif not ro then make_writeable(t) end end)
    or nil

local getUpvaluesFn = (type(getupvalues) == "function" and getupvalues)
    or (debug and type(debug.getupvalues) == "function" and debug.getupvalues)
    or nil

local setUpvalueFn = (type(setupvalue) == "function" and setupvalue)
    or (debug and type(debug.setupvalue) == "function" and debug.setupvalue)
    or nil

local getConstantsFn = (type(getconstants) == "function" and getconstants)
    or (debug and type(debug.getconstants) == "function" and debug.getconstants)
    or nil

local isLClosureFn = (type(islclosure) == "function" and islclosure)
    or (debug and type(debug.info) == "function" and function(fn)
        local ok, srcStr = pcall(debug.info, fn, "s")
        return ok and srcStr ~= "[C]"
    end)
    or nil

local isOurClosureFn = (type(isexecutorclosure) == "function" and isexecutorclosure)
    or (type(is_synapse_function) == "function" and is_synapse_function)
    or (type(isourclosure) == "function" and isourclosure)
    or nil

local function safeHookMetamethod(obj, method, fn)
    if hookmetamethod then
        local ok, orig = pcall(hookmetamethod, obj, method, newcclosure(fn))
        if ok and type(orig) == "function" then
            return orig
        end
    end
    if getrawmetatable and hookfunction then
        local okMt, mt = pcall(getrawmetatable, obj)
        if okMt and type(mt) == "table" and type(mt[method]) == "function" then
            if setreadonly then pcall(setreadonly, mt, false) end
            local okH, orig = pcall(hookfunction, mt[method], newcclosure(fn))
            if setreadonly then pcall(setreadonly, mt, true) end
            if okH and type(orig) == "function" then
                return orig
            end
        end
    end
    return nil
end

local function SafeService(name)
    local ok, svc = pcall(function() return cloneref(game:GetService(name)) end)
    return (ok and svc) or game:GetService(name)
end

local Services = {
    Players           = SafeService("Players"),
    UIS               = SafeService("UserInputService"),
    TweenService      = SafeService("TweenService"),
    RunService        = SafeService("RunService"),
    Lighting          = SafeService("Lighting"),
    Stats             = SafeService("Stats"),
    HttpService       = SafeService("HttpService"),
    Marketplace       = SafeService("MarketplaceService"),
    ReplicatedStorage = SafeService("ReplicatedStorage"),
    GuiService        = SafeService("GuiService"),
    TextChatService   = SafeService("TextChatService"),
    TeleportService   = SafeService("TeleportService"),
}

local Players           = Services.Players
local UIS               = Services.UIS
local TweenService      = Services.TweenService
local RunService        = Services.RunService
local Lighting          = Services.Lighting
local Stats             = Services.Stats
local HttpService       = Services.HttpService
local ReplicatedStorage = Services.ReplicatedStorage
local GuiService        = Services.GuiService
local TextChatService   = Services.TextChatService
local Player            = Players.LocalPlayer or Players.PlayerAdded:Wait()

local M = {
    clock  = os.clock,
    floor  = math.floor,
    ceil   = math.ceil,
    min    = math.min,
    max    = math.max,
    clamp  = math.clamp,
    abs    = math.abs,
    sin    = math.sin,
    cos    = math.cos,
    pi     = math.pi,
    sqrt   = math.sqrt,
    log10  = math.log10,
    huge   = math.huge,
    fmtStr = string.format,
}

local function parseFovInput(rawText)
    if type(rawText) == "number" then
        if rawText ~= rawText or rawText < 0 then return nil end
        return rawText
    end
    if type(rawText) ~= "string" then return nil end
    local trimmed = rawText:match("^%s*(.-)%s*$"):lower()
    if trimmed == "" then return nil end
    if trimmed == "inf" or trimmed == "infinite" or trimmed == "infinity" or trimmed == "math.huge" then
        return math.huge
    end
    local num = tonumber(trimmed)
    if num and num == num and num >= 0 then
        return num
    end
    return nil
end

local function formatFovValue(val)
    if type(val) ~= "number" or val ~= val then
        return "140"
    end
    if val == math.huge or val >= 1e9 then
        return "inf"
    end
    return tostring(M.floor(val * 100 + 0.5) / 100)
end

----------------------------------------------------------------
-- Core State & UI Runtime
----------------------------------------------------------------
local Core = {}
local GameInfo = {
    placeId     = game.PlaceId,
    gameId      = game.GameId,
    jobId       = game.JobId,
    creatorType = tostring(game.CreatorType.Name),
    creatorId   = game.CreatorId,
    gameName    = "Fetching Place Info...",
    creatorName = "Unknown",
    fetched     = false,
}

local OriginalState = {
    GlobalShadows = Lighting.GlobalShadows,
    FogStart = Lighting.FogStart,
    FogEnd = Lighting.FogEnd,
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    Ambient = Lighting.Ambient,
    EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
    EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
    QualityLevel = Enum.QualityLevel.Automatic,
    SavedQualityLevel = Enum.SavedQualitySetting.Automatic,
    FramerateCap = 60,
    VSync = true,
    IncomingReplicationLag = 0,
    AllowSleep = true,
    PhysicsEnvironmentalThrottle = nil,
    InterpolationThrottling = nil,
    EagerBulkExecution = nil,
    WaterWaveSize = 0.15,
    WaterWaveSpeed = 10,
    WaterReflectance = 1,
    WaterTransparency = 0.3,
    Decoration = true,
    Atmospheres = {},
    Clouds = {},
    ModifiedFFlags = {},
    WalkSpeed = 16,
    Captured = false,
}

local DefaultConfig = {
    KorbloxRight     = false,
    Headless         = false,
    HideNameEnabled  = false,
    HideNameAlias    = "ANONYMOUS",

    GunFireRateEnabled    = false,
    GunFireRateValue      = 2400,

    AutoCollectCash       = false,
    AutoBuyUpgrades       = false,
    AutoRebirth           = false,
    AutoBuyReturnPos      = true,

    VehicleESPSkipOwn     = true,

    ScriptZeroLag    = true,
    AIPerfMode       = false,
    FPSBoost         = false,
    Disable3DRender  = false,
    RemoveFog        = false,
    PingBoost        = false,
    PerfOverlay      = false,
    FPSCap           = 120,
    CycleJump        = 1,
    CycleRate        = 100,

    FlyEnabled       = false,
    FlySpeed         = 80,
    NoFallDamage     = true,
    WalkOnWater      = false,
    WalkSpeedEnabled = false,
    WalkSpeedValue   = 100,

    Active           = true,
    Minimized        = false,
}

local Config = {}
for k, v in pairs(DefaultConfig) do Config[k] = v end
local Visuals, Telemetry, Perf

local Runtime = {
    Gen               = 1,
    conns             = {},
    combatConns       = {},
    UI                = {},
    Pages             = {},
    TabButtons        = {},
    RGBLightningItems = {},
    activeTabName     = "Main",
    MeowSounds        = {},
    SoundContainer    = nil,
    FovDraw           = nil,
    ESP               = {
        Gui       = nil,
        Entries   = {},
        Conn      = nil,
        LeaveConn = nil,
    },
    VehicleESP        = {
        Folder   = nil,
        Pool     = {},
        Tracked  = {},
        Conns    = {},
        CamConn  = nil,
        StepConn = nil,
    },
    HookStatus        = "Pending...",
    Aimbot            = {
        active         = false,
        bound          = false,
        rmbDown        = false,
        lmbDown        = false,
        sliderDragging = false,
        manualPlr      = nil,
        manualNpc      = nil,
        manualVeh      = nil,
        currentPlr     = nil,
        currentNpc     = nil,
        currentVeh     = nil,
        currentPart    = nil,
        currentName    = "Auto",
        lastSwitchT    = 0,
        floatGui       = nil,
        floatTitle     = nil,
        conns          = {},
    },
    BloxFruits        = {
        detected       = nil,
        lastDetectT    = -100,
        lastScanT      = -100,
        npcCache       = setmetatable({}, {__mode = "k"}),
        skillRedirs    = 0,
        m1Redirs       = 0,
        gunRedirs      = 0,
        hitRedirs      = 0,
    },
}

do
    local function getStealthParent()
        if type(gethui) == "function" then
            local ok, hui = pcall(gethui)
            if ok and hui then return hui end
        end
        if type(get_hidden_gui) == "function" then
            local ok, hui = pcall(get_hidden_gui)
            if ok and hui then return hui end
        end
        local okCore, core = pcall(function() return SafeService("CoreGui") end)
        if okCore and core then return core:FindFirstChild("RobloxGui") or core end
        return Player:WaitForChild("PlayerGui")
    end

    Core.StealthRoot = getStealthParent()
    Core.IsInPlayerGui = (Core.StealthRoot == Player:FindFirstChildOfClass("PlayerGui"))

    function Core.getDisplayOrder(coreOrder, playerGuiOrder)
        if Core.IsInPlayerGui then
            return playerGuiOrder
        end
        return coreOrder
    end

    function Core.randomGuidName()
        local ok, id = pcall(function() return HttpService:GenerateGUID(false):sub(1, 12) end)
        return (ok and ("AX_" .. id)) or ("AX_" .. tostring(math.random(100000, 999999)))
    end

    function Core.protectGui(gui)
        pcall(function()
            if syn and syn.protect_gui and not gethui then
                syn.protect_gui(gui)
            elseif type(protect_gui) == "function" and not gethui then
                protect_gui(gui)
            end
        end)
        gui.Name = Core.randomGuidName()
        gui.Parent = Core.StealthRoot
        return gui
    end

    function Core.detectExecutor()
        if type(identifyexecutor) == "function" then
            local ok, name, ver = pcall(identifyexecutor)
            if ok and name then
                return tostring(name) .. (ver and (" " .. tostring(ver)) or "")
            end
        end
        if type(getexecutorname) == "function" then
            local ok, name = pcall(getexecutorname)
            if ok and name then
                return tostring(name)
            end
        end
        return "Universal Executor"
    end
    Core.ExecutorName = Core.detectExecutor()

    function Core.track(c)
        if c then
            Runtime.conns[#Runtime.conns + 1] = c
        end
        return c
    end

    function Core.trackCombat(c)
        if c then
            Runtime.combatConns[#Runtime.combatConns + 1] = c
        end
        return c
    end

    function Core.fetchGameMetadata()
        if GameInfo.fetched then return end
        local ok, info = pcall(function()
            return Services.Marketplace:GetProductInfo(game.PlaceId)
        end)
        if ok and type(info) == "table" then
            GameInfo.fetched = true
            if info.Name and info.Name ~= "" then
                GameInfo.gameName = tostring(info.Name)
            end
            if type(info.Creator) == "table" and info.Creator.Name then
                GameInfo.creatorName = tostring(info.Creator.Name)
            end
        else
            GameInfo.gameName = "Place #" .. tostring(game.PlaceId)
        end
    end

    function Core.makeWindowDraggable(frame, dragZones, trackGlobalConnFn)
        local wDrag, wInput, wStart, wPos = false, nil, nil, nil
        local cList = {}
        for _, z in ipairs(dragZones) do
            local c0 = z.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    wDrag = true
                    wInput = input
                    wStart = Vector2.new(input.Position.X, input.Position.Y)
                    wPos = frame.Position
                end
            end)
            cList[#cList + 1] = c0
        end
        local c1 = UIS.InputChanged:Connect(function(input)
            if not wDrag or not frame.Parent then return end
            if input == wInput or input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                local d = Vector2.new(input.Position.X, input.Position.Y) - wStart
                frame.Position = UDim2.new(wPos.X.Scale, wPos.X.Offset + d.X, wPos.Y.Scale, wPos.Y.Offset + d.Y)
            end
        end)
        local c2 = UIS.InputEnded:Connect(function(input)
            if wDrag and (input == wInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                wDrag = false
                wInput = nil
            end
        end)
        if trackGlobalConnFn then
            for _, c in ipairs(cList) do trackGlobalConnFn(c) end
            trackGlobalConnFn(c1)
            trackGlobalConnFn(c2)
        end
        return c1, c2
    end

    function OriginalState.saveFFlag(flagName)
        if OriginalState.ModifiedFFlags[flagName] ~= nil then return end
        local known, cur = false, nil
        local gff = (Env and Env.getfflag) or (getfenv and getfenv().getfflag)
        if type(gff) == "function" then
            local ok, val = pcall(gff, flagName)
            local s = (ok and val ~= nil) and tostring(val) or ""
            if s ~= "" then
                known = true
                cur = s
            end
        end
        OriginalState.ModifiedFFlags[flagName] = {known = known, orig = cur}
    end

    function OriginalState.captureOnce()
        if OriginalState.Captured then return end
        OriginalState.Captured = true
        pcall(function() OriginalState.QualityLevel = settings().Rendering.QualityLevel end)
        pcall(function()
            local ugs = UserSettings():GetService("UserGameSettings")
            OriginalState.SavedQualityLevel = ugs.SavedQualityLevel
            OriginalState.FramerateCap = ugs.FramerateCap
            OriginalState.VSync = ugs.VSync
        end)
        pcall(function() OriginalState.IncomingReplicationLag = settings().Network.IncomingReplicationLag end)
        pcall(function() OriginalState.AllowSleep = settings().Physics.AllowSleep end)
        pcall(function() OriginalState.PhysicsEnvironmentalThrottle = settings().Physics.PhysicsEnvironmentalThrottle end)
        pcall(function() OriginalState.InterpolationThrottling = workspace.InterpolationThrottling end)
        pcall(function() OriginalState.EagerBulkExecution = settings().Rendering.EagerBulkExecution end)
        pcall(function()
            local terrain = workspace:FindFirstChildOfClass("Terrain")
            if terrain then
                OriginalState.WaterWaveSize = terrain.WaterWaveSize
                OriginalState.WaterWaveSpeed = terrain.WaterWaveSpeed
                OriginalState.WaterReflectance = terrain.WaterReflectance
                OriginalState.WaterTransparency = terrain.WaterTransparency
                pcall(function() OriginalState.Decoration = terrain.Decoration end)
            end
        end)
        for _, child in ipairs(Lighting:GetChildren()) do
            if child:IsA("Atmosphere") then
                OriginalState.Atmospheres[child] = {Density = child.Density, Haze = child.Haze, Offset = child.Offset, Glare = child.Glare}
            end
        end
    end
    OriginalState.captureOnce()

    local SuffixMap = {}
    local SuffixPairs = {
        {"K",3},{"M",6},{"B",9},{"T",12},{"Qa",15},{"Qi",18},{"Sx",21},{"Sp",24},{"Oc",27},
        {"No",30},{"Dc",33},{"Ud",36},{"Dd",39},{"Td",42},{"Qad",45},{"Qid",48},{"Sxd",51},
        {"Spd",54},{"Ocd",57},{"Nod",60},{"Vg",63},{"Ce",303}
    }
    for _, p in ipairs(SuffixPairs) do SuffixMap[p[1]:lower()] = p[2] end
    local Suffixes = {"","K","M","B","T","Qa","Qi","Sx","Sp","Oc","No","Dc","Ud","Dd","Td","Qad","Qid","Sxd","Spd","Ocd","Nod","Vg"}

    function Core.parseSmartInput(rawInput)
        local trimmed = tostring(rawInput or "0"):gsub("^%s+", ""):gsub("%s+$", "")
        local lowTrim = trimmed:lower()
        local hadOpenTag = false
        if lowTrim:sub(-6) == "[open]" then
            local before = trimmed:sub(1, #trimmed - 6):gsub("%s+$", "")
            if before ~= "" then
                trimmed = before
                hadOpenTag = true
            end
        end
        if trimmed:match("^[%+%-]?[%d,]*%.?%d+[a-zA-Z%%]*%s*%b()$") then
            trimmed = trimmed:gsub("%s*%b()$", "")
        end
        local clean = trimmed:gsub("%s+", ""):gsub(",", "")
        if clean == "" then clean = "0" end
        local low = clean:lower()

        if low == "nan" then
            return {num = 0 / 0, isNaN = true, isInf = false, isPercent = false, pct = 0, opensLimit = false}
        end
        if low == "inf" or low == "infinite" or low == "infinity" then
            return {num = M.huge, isNaN = false, isInf = true, isPercent = false, pct = 100, opensLimit = true}
        end
        local pctNum = low:match("^([%+%-]?%d*%.?%d+)%%$")
        if pctNum then
            local p = M.max(0, tonumber(pctNum) or 0)
            local openL = (p >= 100) or hadOpenTag
            return {num = p, isNaN = false, isInf = openL, isPercent = true, pct = p, opensLimit = openL}
        end
        local numPart, sufPart = clean:match("^([%+%-]?%d*%.?%d+)([a-zA-Z]*)$")
        if not numPart then
            return {num = 0, isNaN = false, isInf = false, isPercent = false, pct = 0, opensLimit = false, invalid = true}
        end
        local exp = (sufPart ~= "" and SuffixMap[sufPart:lower()]) or 0
        local val = M.max(0, tonumber(numPart) or 0) * (10 ^ exp)
        local openL = (val == M.huge) or hadOpenTag
        return {num = val, isNaN = false, isInf = (val == M.huge), isPercent = false, pct = 0, opensLimit = openL}
    end

    function Core.fmt(n)
        n = tonumber(n) or 0
        if n ~= n then return "NaN" end
        if n == M.huge then return "Inf" end
        local sign = n < 0 and "-" or ""
        n = M.abs(n)
        if n < 1000 then
            return (n % 1 == 0) and (sign .. tostring(n)) or M.fmtStr("%s%.2f", sign, n)
        end
        local i = M.min(M.floor(M.log10(n) / 3), #Suffixes - 1)
        local v = n / (10 ^ (i * 3))
        if v >= 999.995 and i < #Suffixes - 1 then i += 1; v = n / (10 ^ (i * 3)) end
        return M.fmtStr("%s%.2f%s", sign, v, Suffixes[i + 1])
    end

    function Core.fmtCompact(n)
        n = tonumber(n) or 0
        if n ~= n or n <= 0 then return "0" end
        if n == M.huge then return "Inf" end
        if n < 1000 then
            if n >= 100 or n % 1 == 0 then return tostring(M.floor(n + 0.5)) end
            if n >= 10 then return M.fmtStr("%.1f", n):gsub("%.0$", "") end
            return M.fmtStr("%.2f", n):gsub("0+$", ""):gsub("%.$", "")
        end
        local i = M.min(M.floor(M.log10(n) / 3), #Suffixes - 1)
        local v = n / (10 ^ (i * 3))
        if v >= 999.95 and i < #Suffixes - 1 then i += 1; v = n / (10 ^ (i * 3)) end
        local numStr = (v >= 100) and M.fmtStr("%.0f", v) or M.fmtStr("%.1f", v):gsub("%.0$", "")
        return numStr .. Suffixes[i + 1]
    end

    -- Soft Sakura Meow SFX (optional local wav if writefile + getcustomasset exist)
    Runtime.SoundContainer = Instance.new("ScreenGui")
    Runtime.SoundContainer.ResetOnSpawn = false
    Core.protectGui(Runtime.SoundContainer)

    local function buildMeowWav(pitchShift)
        local RATE, DUR = 11025, 0.36
        local N = M.floor(RATE * DUR)
        local function smooth(t) return t * t * (3 - 2 * t) end
        local function pitch(t)
            if t < 0.28 then return (470 * pitchShift) + ((950 - 470) * pitchShift) * smooth(t / 0.28) end
            return (950 * pitchShift) + ((520 - 950) * pitchShift) * smooth((t - 0.28) / 0.72)
        end
        local p1, p2, pcm, peak = 0, 0, table.create(N), 0
        for i = 0, N - 1 do
            local f0 = pitch((i / RATE) / DUR)
            p1 += 2 * math.pi * f0 / RATE
            p2 += 2 * math.pi * (f0 * 1.498) / RATE
            local s = (M.sin(p1) * 0.72 + M.sin(p2) * 0.28) * (M.sin(math.pi * (i / N)) ^ 0.45)
            pcm[i + 1] = s
            if M.abs(s) > peak then peak = M.abs(s) end
        end
        local gain = peak > 0 and (0.90 / peak) or 1
        local bytes = table.create(N)
        for i = 1, N do
            local v = M.floor(M.clamp(pcm[i] * gain, -1, 1) * 32767)
            if v < 0 then v += 65536 end
            bytes[i] = string.char(v % 256, M.floor(v / 256))
        end
        local data = table.concat(bytes)
        local function le32(n) return string.char(n % 256, M.floor(n / 256) % 256, M.floor(n / 65536) % 256, M.floor(n / 16777216) % 256) end
        local function le16(n) return string.char(n % 256, M.floor(n / 256) % 256) end
        return "RIFF" .. le32(36 + #data) .. "WAVEfmt " .. le32(16) .. le16(1) .. le16(1) .. le32(RATE)
            .. le32(RATE * 2) .. le16(2) .. le16(16) .. "data" .. le32(#data) .. data
    end

    task.spawn(function()
        pcall(function()
            local getAsset = (type(getcustomasset) == "function" and getcustomasset)
                or (type(getsynasset) == "function" and getsynasset)
                or nil
            if type(writefile) == "function" and getAsset then
                for _, f in ipairs({
                    {name = "yui_sakura_meow1.wav", shift = 1.00},
                    {name = "yui_sakura_meow2.wav", shift = 1.09},
                }) do
                    if type(isfile) ~= "function" or not isfile(f.name) then
                        pcall(writefile, f.name, buildMeowWav(f.shift))
                    end
                    if type(isfile) ~= "function" or isfile(f.name) then
                        local okA, asset = pcall(getAsset, f.name)
                        if okA and asset then
                            local s = Instance.new("Sound")
                            s.Name = Core.randomGuidName()
                            s.SoundId = asset
                            s.Volume = 0.75
                            s.Parent = Runtime.SoundContainer
                            table.insert(Runtime.MeowSounds, s)
                        end
                    end
                end
            end
        end)
    end)

    function Core.playMeowSFX()
        if #Runtime.MeowSounds > 0 then
            local s = Runtime.MeowSounds[math.random(1, #Runtime.MeowSounds)]
            pcall(function()
                s.TimePosition = 0
                s:Play()
            end)
        end
    end
end

----------------------------------------------------------------
-- Theme & Cyber-Sakura UI Construction Primitives
----------------------------------------------------------------
local Theme = {
    Bg           = Color3.fromRGB(11, 9, 17),
    BgGlass      = Color3.fromRGB(17, 13, 26),
    Header       = Color3.fromRGB(32, 16, 44),
    HeaderAccent = Color3.fromRGB(255, 92, 162),
    SakuraPink   = Color3.fromRGB(255, 138, 194),
    SakuraSoft   = Color3.fromRGB(255, 182, 217),
    CyberCyan    = Color3.fromRGB(92, 242, 214),
    TabBar       = Color3.fromRGB(16, 12, 24),
    TabPill      = Color3.fromRGB(235, 68, 138),
    Panel        = Color3.fromRGB(15, 11, 23),
    Card         = Color3.fromRGB(24, 18, 36),
    SwitchOff    = Color3.fromRGB(44, 34, 62),
    SwitchOn     = Color3.fromRGB(240, 72, 145),
    Green        = Color3.fromRGB(88, 245, 158),
    Red          = Color3.fromRGB(242, 74, 96),
    ThreatRed    = Color3.fromRGB(255, 36, 66),
    Yellow       = Color3.fromRGB(255, 210, 92),
    Text         = Color3.fromRGB(248, 244, 255),
    Muted        = Color3.fromRGB(166, 152, 188),
    Stroke       = Color3.fromRGB(84, 52, 118),
}

local UILib = {}
do
    local RGBSeq = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 45, 95)),
        ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 220, 40)),
        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(55, 255, 135)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(45, 245, 255)),
        ColorSequenceKeypoint.new(0.67, Color3.fromRGB(95, 115, 255)),
        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(245, 65, 255)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 45, 95)),
    })

    function UILib.new(class, props, parent)
        local inst = Instance.new(class)
        for k, v in pairs(props) do
            inst[k] = v
        end
        if parent then
            inst.Parent = parent
        end
        return inst
    end

    function UILib.corner(p, r)
        return UILib.new("UICorner", {CornerRadius = r or UDim.new(0, 8)}, p)
    end

    function UILib.stroke(p, col, th, tr)
        return UILib.new("UIStroke", {Color = col or Theme.Stroke, Thickness = th or 1, Transparency = tr or 0}, p)
    end

    function UILib.gradient(p, c1, c2, rot)
        return UILib.new("UIGradient", {Color = ColorSequence.new(c1, c2), Rotation = rot or 0}, p)
    end

    function UILib.attachRGBLightning(targetInst, thickness, baseTransparency, activeTransparency, phaseOffset, pageTag)
        local st = UILib.new("UIStroke", {
            Color = Color3.new(1, 1, 1),
            Thickness = thickness or 1.4,
            Transparency = baseTransparency or 0.28,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }, targetInst)
        local grad = UILib.new("UIGradient", {Color = RGBSeq, Rotation = (phaseOffset or 0) % 360}, st)
        local item = {
            stroke      = st,
            grad        = grad,
            baseTrans   = baseTransparency or 0.28,
            activeTrans = activeTransparency or 0.02,
            isActive    = false,
            phase       = phaseOffset or 0,
            pageTag     = pageTag,
        }
        Runtime.RGBLightningItems[#Runtime.RGBLightningItems + 1] = item
        return item
    end

    function UILib.attachPressSpring(btn)
        local sc = UILib.new("UIScale", {Scale = 1}, btn)
        btn.MouseButton1Down:Connect(function()
            TweenService:Create(sc, TweenInfo.new(0.09, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 0.94}):Play()
        end)
        local function restore()
            TweenService:Create(sc, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
        end
        btn.MouseButton1Up:Connect(restore)
        btn.MouseLeave:Connect(restore)
    end

    -- Floating Circular Avatar Toggle Button (Uses YUI_AVATAR_BASE64 -> yui_avatar.jpg)
    function UILib.createOpenButton(UI)
        UI.OpenButton = UILib.new("TextButton", {
            Size = UDim2.fromOffset(52, 52),
            Position = UDim2.new(0, 16, 0.38, 0),
            BackgroundColor3 = Theme.BgGlass,
            Text = "",
            AutoButtonColor = false,
            ClipsDescendants = true,
        }, UI.ToggleGui)
        UILib.corner(UI.OpenButton, UDim.new(1, 0))
        UILib.attachRGBLightning(UI.OpenButton, 2.4, 0.08, 0.0, 0, "_ALWAYS").isActive = true
        UILib.attachPressSpring(UI.OpenButton)

        local AvatarMask = UILib.new("Frame", {
            Size = UDim2.new(1, -4, 1, -4),
            Position = UDim2.fromOffset(2, 2),
            BackgroundTransparency = 1,
            ClipsDescendants = true,
        }, UI.OpenButton)
        UILib.corner(AvatarMask, UDim.new(1, 0))

        UI.Avatar = UILib.new("ImageLabel", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            ScaleType = Enum.ScaleType.Crop,
            Image = "",
        }, AvatarMask)
        UILib.corner(UI.Avatar, UDim.new(1, 0))

        local loadedCustom = false
        pcall(function()
            local getAsset = (type(getcustomasset) == "function" and getcustomasset)
                or (type(getsynasset) == "function" and getsynasset)
                or nil
            if getAsset and (type(isfile) ~= "function" or isfile(YUI_AVATAR_FILE)) then
                local id = getAsset(YUI_AVATAR_FILE)
                if type(id) == "string" and id ~= "" then
                    UI.Avatar.Image = id
                    loadedCustom = true
                end
            end
        end)

        if not loadedCustom then
            local FallbackLbl = UILib.new("TextLabel", {
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1,
                Text = "YUI\n♡",
                TextColor3 = Theme.SakuraSoft,
                Font = Enum.Font.GothamBold,
                TextSize = 11,
            }, AvatarMask)
            UI.FallbackAvatarText = FallbackLbl
        end

        local lastToggleT = 0
        local function triggerHubToggle()
            local now = M.clock()
            if (now - lastToggleT) < 0.08 then return end
            lastToggleT = now
            Core.playMeowSFX()
            if UI.Main then
                local vis = not UI.Main.Visible
                UI.Main.Visible = vis
                if vis and UI.MainScale then
                    local baseS = UI.BaseWindowScale or 1
                    UI.MainScale.Scale = baseS * 0.90
                    TweenService:Create(UI.MainScale, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = baseS}):Play()
                end
            end
        end

        local function isBracketToggleKey(input)
            if input.KeyCode == Enum.KeyCode.RightBracket then
                return true
            end
            if input.UserInputType == Enum.UserInputType.Keyboard then
                local okS, keyStr = pcall(UIS.GetStringForKeyCode, UIS, input.KeyCode)
                if okS and (keyStr == "}" or keyStr == "]") then
                    return true
                end
            end
            return false
        end

        Core.track(UIS.InputBegan:Connect(function(input)
            if not (Config.Active and UI.Main and UI.Main.Parent) then return end
            if UIS:GetFocusedTextBox() ~= nil then return end
            if isBracketToggleKey(input) then
                triggerHubToggle()
            end
        end))

        local dragging, activeInput, dragStartPos, buttonStartPos, moved = false, nil, nil, nil, false
        UI.OpenButton.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                activeInput = input
                dragStartPos = Vector2.new(input.Position.X, input.Position.Y)
                buttonStartPos = UI.OpenButton.Position
                moved = false
            end
        end)
        Core.track(UIS.InputChanged:Connect(function(input)
            if not dragging then return end
            if input == activeInput or input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                local d = Vector2.new(input.Position.X, input.Position.Y) - dragStartPos
                if d.Magnitude > 14 then
                    moved = true
                end
                if moved then
                    UI.OpenButton.Position = UDim2.new(
                        buttonStartPos.X.Scale,
                        buttonStartPos.X.Offset + d.X,
                        buttonStartPos.Y.Scale,
                        buttonStartPos.Y.Offset + d.Y
                    )
                end
            end
        end))
        Core.track(UIS.InputEnded:Connect(function(input)
            if dragging and (input == activeInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                dragging = false
                activeInput = nil
                if not moved then
                    triggerHubToggle()
                end
            end
        end))
    end

    function UILib.startPetalPool(UI, myGen, fullW, fullH)
        local petalPool = {}
        local emojis = {"🌸", "💮", "✨", "🐾", "💖"}
        for idx = 1, 5 do
            petalPool[idx] = UILib.new("TextLabel", {
                Size = UDim2.fromOffset(22, 22),
                BackgroundTransparency = 1,
                Text = emojis[((idx - 1) % #emojis) + 1],
                TextSize = 18,
                TextTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Visible = false,
                ZIndex = 26,
            }, UI.VFXLayer)
        end
        task.spawn(function()
            local pIdx = 1
            while Config.Active and myGen == Runtime.Gen and UI.Main and UI.Main.Parent do
                if UI.Main.Visible and not Config.Minimized and not Config.FPSBoost and not Config.Disable3DRender and not Config.ScriptZeroLag then
                    local petal = petalPool[pIdx]
                    pIdx = (pIdx % #petalPool) + 1
                    local side = math.random(1, 4)
                    local sx = (side <= 2) and math.random(0, fullW) or ((side == 3) and -8 or fullW + 8)
                    local sy = (side >= 3) and math.random(0, fullH) or ((side == 1) and -8 or fullH + 8)
                    petal.Position = UDim2.fromOffset(sx, sy)
                    petal.TextTransparency = 0.14
                    petal.Rotation = 0
                    petal.Visible = true
                    TweenService:Create(petal, TweenInfo.new(2.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Position = UDim2.fromOffset(sx + math.random(-55, 55), sy + ((side == 1) and 75 or -75)),
                        TextTransparency = 1,
                        Rotation = math.random(-140, 140),
                    }):Play()
                    task.wait(0.75)
                else
                    task.wait(1.25)
                end
            end
        end)
    end

    function UILib.startRGBLoop(UI, myGen, mainStrokeGrad, statusLED)
        task.spawn(function()
            local t = 0
            local lastMainRot, lastLedTr = -1, -1
            while Config.Active and myGen == Runtime.Gen and UI.Main and UI.Main.Parent do
                local vis = UI.Main.Visible
                local mainVis = vis and not Config.Minimized
                local heavyPause = Config.Disable3DRender or (Perf and Perf.frameProtectActive)
                local waitDt
                if heavyPause then
                    waitDt = 0.85
                elseif Config.ScriptZeroLag then
                    waitDt = mainVis and 0.22 or (vis and 0.55 or 0.70)
                else
                    waitDt = mainVis and 0.12 or (vis and 0.28 or 0.45)
                end
                t += waitDt
                if not heavyPause and (vis or not Config.ScriptZeroLag) then
                    -- Calm slow-drift RGB (28 deg/sec, ~6x slower & dirty-checked for ultra-low GUI lag!)
                    local baseRot = M.floor((t * 28) % 360)
                    if vis then
                        local mRot = M.floor((baseRot * 0.85) % 360)
                        if mRot ~= lastMainRot then
                            lastMainRot = mRot
                            mainStrokeGrad.Rotation = mRot
                        end
                        local ledTr = M.floor((0.18 + M.abs(M.sin(t * 1.3)) * 0.44) * 50) / 50
                        if ledTr ~= lastLedTr then
                            lastLedTr = ledTr
                            statusLED.BackgroundTransparency = ledTr
                        end
                    end
                    local activeTab = Runtime.activeTabName
                    local pulseGlow = 0.5 + 0.5 * M.sin(t * 1.6)
                    for i = 1, #Runtime.RGBLightningItems do
                        local item = Runtime.RGBLightningItems[i]
                        if item.stroke and item.stroke.Parent then
                            local isAlways = (item.pageTag == "_ALWAYS")
                            if isAlways or (mainVis and item.pageTag == activeTab) then
                                local rot = (baseRot + item.phase) % 360
                                if item.lastRot ~= rot then
                                    item.lastRot = rot
                                    item.grad.Rotation = rot
                                end
                                local tr = item.isActive
                                    and (M.floor((item.activeTrans + (1 - pulseGlow) * 0.14) * 50) / 50)
                                    or item.baseTrans
                                if item.lastTrans ~= tr then
                                    item.lastTrans = tr
                                    item.stroke.Transparency = tr
                                end
                            end
                        end
                    end
                end
                task.wait(waitDt)
            end
        end)
    end

    function UILib.createMainChrome(UI, myGen, fullW, fullH, minH, tabCount)
        UI.ToggleGui = UILib.new("ScreenGui", {ResetOnSpawn = false, DisplayOrder = Core.getDisplayOrder(5, 55), IgnoreGuiInset = true})
        Core.protectGui(UI.ToggleGui)
        UI.GUI = UILib.new("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = Core.getDisplayOrder(4, 45),
            IgnoreGuiInset = true,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        })
        Core.protectGui(UI.GUI)

        UILib.createOpenButton(UI)

        UI.Main = UILib.new("Frame", {
            Size = UDim2.fromOffset(fullW, fullH),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Theme.Bg,
            BackgroundTransparency = 0.04,
            BorderSizePixel = 0,
            Visible = true,
            Active = true,
        }, UI.GUI)
        UILib.corner(UI.Main, UDim.new(0, 12))
        UILib.gradient(UI.Main, Color3.fromRGB(16, 12, 26), Color3.fromRGB(9, 7, 15), 135)
        local mainStrokeGrad = UILib.gradient(UILib.stroke(UI.Main, Theme.SakuraPink, 1.8), Theme.SakuraPink, Theme.CyberCyan, 0)

        local vp = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
        UI.BaseWindowScale = M.min(vp.X, vp.Y) < 540 and M.clamp(M.min(vp.X, vp.Y) / 498, 0.72, 1) or 1
        UI.MainScale = UILib.new("UIScale", {Scale = UI.BaseWindowScale * 0.92}, UI.Main)
        TweenService:Create(UI.MainScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = UI.BaseWindowScale}):Play()

        local CyberAccentLine = UILib.new("Frame", {
            Size = UDim2.new(1, -24, 0, 1),
            Position = UDim2.fromOffset(12, 34),
            BackgroundColor3 = Theme.CyberCyan,
            BackgroundTransparency = 0.55,
            BorderSizePixel = 0,
            ZIndex = 6,
        }, UI.Main)
        UILib.gradient(CyberAccentLine, Theme.SakuraPink, Theme.CyberCyan, 0)

        UI.VFXLayer = UILib.new("Frame", {
            Size = UDim2.new(1, 60, 1, 60),
            Position = UDim2.fromOffset(-30, -30),
            BackgroundTransparency = 1,
            ClipsDescendants = false,
            ZIndex = 25,
        }, UI.Main)
        UILib.startPetalPool(UI, myGen, fullW, fullH)

        local Header = UILib.new("Frame", {
            Size = UDim2.new(1, 0, 0, 34),
            BackgroundColor3 = Theme.Header,
            BorderSizePixel = 0,
            ZIndex = 5,
        }, UI.Main)
        UILib.corner(Header, UDim.new(0, 12))
        UILib.gradient(Header, Color3.fromRGB(46, 18, 60), Color3.fromRGB(20, 14, 34), 0)

        local StatusLED = UILib.new("Frame", {
            Size = UDim2.fromOffset(8, 8),
            Position = UDim2.fromOffset(10, 13),
            BackgroundColor3 = Theme.CyberCyan,
            BorderSizePixel = 0,
            ZIndex = 7,
        }, Header)
        UILib.corner(StatusLED, UDim.new(1, 0))

        local dispName = (Player.DisplayName and Player.DisplayName ~= "") and Player.DisplayName or Player.Name
        UILib.new("TextLabel", {
            Size = UDim2.new(1, -145, 1, 0),
            Position = UDim2.fromOffset(23, 0),
            BackgroundTransparency = 1,
            Text = "🌸 Yui Hub  |  WELCOME " .. dispName,
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 6,
        }, Header)

        UILib.new("TextLabel", {
            Size = UDim2.fromOffset(78, 14),
            Position = UDim2.new(1, -138, 0.5, -7),
            BackgroundTransparency = 1,
            Text = "EARLY ACCESS",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Right,
            ZIndex = 6,
        }, Header)

        local MinBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(24, 20),
            Position = UDim2.new(1, -56, 0.5, -10),
            BackgroundColor3 = Color3.fromRGB(64, 28, 82),
            Text = "—",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            ZIndex = 7,
        }, Header)
        UILib.corner(MinBtn, UDim.new(0, 6))
        UILib.stroke(MinBtn, Theme.SakuraPink, 1, 0.5)
        UILib.attachPressSpring(MinBtn)

        local CloseBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(24, 20),
            Position = UDim2.new(1, -28, 0.5, -10),
            BackgroundColor3 = Color3.fromRGB(165, 28, 68),
            Text = "X",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            ZIndex = 7,
        }, Header)
        UILib.corner(CloseBtn, UDim.new(0, 6))
        UILib.attachPressSpring(CloseBtn)
        CloseBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            UI.Main.Visible = false
        end)

        UILib.startRGBLoop(UI, myGen, mainStrokeGrad, StatusLED)

        local edge = 10
        Core.makeWindowDraggable(UI.Main, {
            Header,
            UILib.new("Frame", {Size = UDim2.new(1, edge * 2, 0, edge), Position = UDim2.fromOffset(-edge, -edge), BackgroundTransparency = 1, Active = true, ZIndex = 1}, UI.Main),
            UILib.new("Frame", {Size = UDim2.new(1, edge * 2, 0, edge), Position = UDim2.new(0, -edge, 1, 0), BackgroundTransparency = 1, Active = true, ZIndex = 1}, UI.Main),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, edge * 2), Position = UDim2.fromOffset(-edge, -edge), BackgroundTransparency = 1, Active = true, ZIndex = 1}, UI.Main),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, edge * 2), Position = UDim2.new(1, 0, 0, -edge), BackgroundTransparency = 1, Active = true, ZIndex = 1}, UI.Main),
        }, Core.track)

        UI.TabBar = UILib.new("Frame", {
            Size = UDim2.new(1, -16, 0, 28),
            Position = UDim2.fromOffset(8, 39),
            BackgroundColor3 = Theme.TabBar,
            BorderSizePixel = 0,
            ZIndex = 2,
        }, UI.Main)
        UILib.corner(UI.TabBar, UDim.new(0, 7))
        UILib.stroke(UI.TabBar, Theme.Stroke, 1, 0.35)

        local ActiveTabPill = UILib.new("Frame", {
            Size = UDim2.new(1 / tabCount, -4, 1, -4),
            Position = UDim2.fromOffset(2, 2),
            BackgroundColor3 = Theme.TabPill,
            BorderSizePixel = 0,
            ZIndex = 3,
        }, UI.TabBar)
        UILib.corner(ActiveTabPill, UDim.new(0, 5))
        UILib.gradient(ActiveTabPill, Theme.HeaderAccent, Color3.fromRGB(168, 48, 128), 45)

        local TabBtnHolder = UILib.new("Frame", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            ZIndex = 4,
        }, UI.TabBar)
        UILib.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 0)}, TabBtnHolder)

        UI.Content = UILib.new("Frame", {
            Size = UDim2.new(1, -16, 1, -78),
            Position = UDim2.fromOffset(8, 71),
            BackgroundColor3 = Theme.Panel,
            BorderSizePixel = 0,
            ZIndex = 2,
        }, UI.Main)
        UILib.corner(UI.Content, UDim.new(0, 9))
        UILib.stroke(UI.Content, Theme.Stroke, 1, 0.4)

        MinBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            Config.Minimized = not Config.Minimized
            MinBtn.Text = Config.Minimized and "+" or "—"
            if Config.Minimized then
                UI.TabBar.Visible = false
                UI.Content.Visible = false
                CyberAccentLine.Visible = false
                if UI.KillConfirmTab then UI.KillConfirmTab.Visible = false end
                TweenService:Create(UI.Main, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(fullW, minH)}):Play()
            else
                TweenService:Create(UI.Main, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(fullW, fullH)}):Play()
                task.delay(0.10, function()
                    if not Config.Minimized and UI.TabBar and UI.Content then
                        UI.TabBar.Visible = true
                        UI.Content.Visible = true
                        CyberAccentLine.Visible = true
                    end
                end)
            end
        end)

        return ActiveTabPill, TabBtnHolder
    end

    function UILib.createTabPages(UI, Pages, TabButtons, TabNames, TabBtnHolder, ActiveTabPill)
        local function switchTab(tabName)
            Runtime.activeTabName = tabName
            for idx, name in ipairs(TabNames) do
                if name == tabName then
                    TweenService:Create(ActiveTabPill, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        Position = UDim2.new((idx - 1) / #TabNames, 2, 0, 2)
                    }):Play()
                    break
                end
            end
            for name, page in pairs(Pages) do
                local isTarget = (name == tabName)
                page.Visible = isTarget
                if isTarget then
                    page.CanvasPosition = Vector2.new(0, 0)
                end
            end
            for name, btn in pairs(TabButtons) do
                TweenService:Create(btn, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    TextColor3 = (name == tabName) and Theme.Text or Theme.Muted
                }):Play()
            end
        end

        for _, tName in ipairs(TabNames) do
            local btn = UILib.new("TextButton", {
                Size = UDim2.new(1 / #TabNames, 0, 1, 0),
                BackgroundTransparency = 1,
                Text = tName,
                TextColor3 = Theme.Muted,
                Font = Enum.Font.GothamBold,
                TextSize = (#TabNames >= 7) and 8 or 9,
                ZIndex = 5,
            }, TabBtnHolder)
            TabButtons[tName] = btn

            local page = UILib.new("ScrollingFrame", {
                Name = tName .. "Page",
                Size = UDim2.new(1, -12, 1, -10),
                Position = UDim2.fromOffset(6, 5),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 3,
                ScrollBarImageColor3 = Theme.SakuraPink,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.new(),
                Visible = false,
                ZIndex = 3,
            }, UI.Content)
            UILib.new("UIPadding", {
                PaddingLeft   = UDim.new(0, 4),
                PaddingRight  = UDim.new(0, 4),
                PaddingTop    = UDim.new(0, 4),
                PaddingBottom = UDim.new(0, 4),
            }, page)
            UILib.new("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, page)
            Pages[tName] = page

            btn.MouseButton1Click:Connect(function()
                Core.playMeowSFX()
                switchTab(tName)
            end)
        end
        return switchTab
    end
end

----------------------------------------------------------------
-- NEURAL AI SCANNER v5 [UNIVERSAL] — Any-Game Engine & Staff Audit
----------------------------------------------------------------
local ThreatScanner = {
    playerCache = {},
    engineProfile = {
        combatType = "Detecting...",
        hasActiveCast = false,
        hasFastCast = false,
        hasACS = false,
        hasGunSystem = false,
        benchUs = 0,
    },
}

do
    local THREAT_KW = {
        "co-owner", "co owner", "coowner", "game owner", "owner", "founder", "game creator",
        "administrator", "admin", "moderator", "head admin", "head mod", "staff",
        "lead developer", "game developer",
    }

    local WEAPON_TOOL_KW = {
        "flash", "bang", "flashbang", "grenade", "frag", "smoke", "molotov", "c4", "mine",
        "claymore", "rifle", "pistol", "sniper", "shotgun", "smg", "lmg", "rpg", "launcher",
        "missile", "rocket", "gun", "carbine", "ak", "m4", "ar", "glock", "deagle", "mp5",
        "uzi", "knife", "sword", "blade", "melee", "medkit", "bandage", "heal", "armor",
        "vest", "helmet", "shield", "binoculars", "drone", "parachute", "repair", "blowtorch",
        "wrench", "stinger", "javelin", "nuke", "airstrike", "ammo", "turret",
    }

    local ADMIN_TOOL_EXACT = {
        ["btools"]             = true,
        ["building tools"]     = true,
        ["f3x"]                = true,
        ["f3x building tools"] = true,
        ["admin panel"]        = true,
        ["admin tool"]         = true,
        ["admin tools"]        = true,
        ["ban hammer"]         = true,
        ["banhammer"]          = true,
        ["hd admin"]           = true,
        ["adonis"]             = true,
    }

    local function isAdminOnlyTool(item)
        if not item or not item:IsA("Tool") then return false end
        local tn = item.Name:lower():gsub("^%s+", ""):gsub("%s+$", "")
        for _, wkw in ipairs(WEAPON_TOOL_KW) do
            if tn:find(wkw, 1, true) then
                return false
            end
        end
        if item:FindFirstChild("ACS_Modulo") or item:FindFirstChild("GunScript") or item:FindFirstChild("Ammo")
            or item:GetAttribute("Ammo") ~= nil or item:GetAttribute("Damage") ~= nil then
            return false
        end
        return ADMIN_TOOL_EXACT[tn] == true
    end

    local function matchStaffKw(str)
        if not str or str == "" then return nil end
        local low = str:lower()
        for _, kw in ipairs(THREAT_KW) do
            if low:find("%f[%a]" .. kw:gsub("%-", "%%-") .. "%f[%A]") then
                return kw:upper()
            end
        end
        return nil
    end

    function ThreatScanner.detectUniversalEngine()
        local ep = ThreatScanner.engineProfile
        local bfs = ReplicatedStorage:FindFirstChild("BulletFireSystem")
        local fcr = (bfs and bfs:FindFirstChild("FastCastRedux")) or ReplicatedStorage:FindFirstChild("FastCastRedux", true)
        local acMod = fcr and fcr:FindFirstChild("ActiveCast")
        local acsEngine = ReplicatedStorage:FindFirstChild("ACS_Engine") or workspace:FindFirstChild("ACS_WorkSpace", true)
        local gunSys = ReplicatedStorage:FindFirstChild("WeaponsSystem") or ReplicatedStorage:FindFirstChild("GunSystem") or ReplicatedStorage:FindFirstChild("Remotes")

        ep.hasActiveCast = (acMod ~= nil)
        ep.hasFastCast = (fcr ~= nil)
        ep.hasACS = (acsEngine ~= nil)
        ep.hasGunSystem = (gunSys ~= nil)

        local isBFNow = Core.isBloxFruits and Core.isBloxFruits()
        ep.isBloxFruits = isBFNow
        if isBFNow then
            ep.combatType = "Blox Fruits — Native Skills / M1 / Guns / NPCs & Camlock"
        elseif ep.hasActiveCast then
            ep.combatType = "War Tycoon — FastCastRedux / ActiveCast (Head-Only + Wallbang)"
        elseif ep.hasACS then
            ep.combatType = "ACS Engine (Universal Raycast / Visuals)"
        elseif ep.hasFastCast then
            ep.combatType = "FastCast Generic (FOV + Visuals)"
        elseif ep.hasGunSystem then
            ep.combatType = "Custom Gun/Weapon System (Universal)"
        else
            ep.combatType = "Universal Roblox Experience (ESP / Perf / Visuals)"
        end
        return ep
    end

    function ThreatScanner.inspectPlayer(plr, forceFresh)
        if not plr or plr == Player or plr.UserId == Player.UserId or plr.Name == Player.Name then
            return nil
        end
        local uid = plr.UserId
        local cached = (not forceFresh) and ThreatScanner.playerCache[uid] or nil
        if cached and (M.clock() - cached.t < 45) then
            return cached.res
        end

        local reasons, severity = {}, "HIGH"

        if game.CreatorType == Enum.CreatorType.User and game.CreatorId > 0 and uid == game.CreatorId then
            reasons[#reasons + 1] = "Game Owner (CreatorId Match)"
            severity = "CRITICAL"
        end

        -- Instant non-yielding local checks (Attributes, Leaderstats, Overhead Tags, Tools, Team, Name)
        pcall(function()
            for attrName, attrVal in pairs(plr:GetAttributes()) do
                local kLow = tostring(attrName):lower()
                if (kLow:find("admin") or kLow:find("staff") or kLow:find("owner") or kLow:find("mod") or kLow:find("dev") or kLow:find("tester"))
                    and (attrVal == true or (type(attrVal) == "number" and attrVal > 0)) then
                    reasons[#reasons + 1] = M.fmtStr("Attr Flag: %s=%s", tostring(attrName), tostring(attrVal))
                elseif type(attrVal) == "string" and matchStaffKw(attrVal) then
                    reasons[#reasons + 1] = M.fmtStr("Attr Role: %s", attrVal)
                end
            end
        end)

        pcall(function()
            for _, box in ipairs({plr, plr:FindFirstChild("leaderstats"), plr:FindFirstChild("Data"), plr:FindFirstChild("Stats")}) do
                if box then
                    for _, c in ipairs(box:GetChildren()) do
                        if c:IsA("ValueBase") then
                            local cn = c.Name:lower()
                            if (cn:find("admin") or cn:find("staff") or cn:find("mod") or cn:find("dev") or cn:find("tester") or cn:find("owner"))
                                and (c.Value == true or (type(c.Value) == "number" and c.Value > 0)) then
                                reasons[#reasons + 1] = "ValueObj: " .. c.Name
                            elseif type(c.Value) == "string" and (cn:find("rank") or cn:find("role") or cn:find("tag") or cn:find("title")) and matchStaffKw(c.Value) then
                                reasons[#reasons + 1] = "Rank Tag: " .. c.Value
                            end
                        end
                    end
                end
            end
        end)

        pcall(function()
            local pGui = plr:FindFirstChildOfClass("PlayerGui")
            if pGui then
                for _, g in ipairs(pGui:GetChildren()) do
                    local gl = g.Name:lower()
                    if gl:find("adonis") or gl:find("hdadmin") or gl:find("kohl") or gl:find("cmdr") or gl:find("adminpanel") then
                        reasons[#reasons + 1] = "Admin Panel GUI: " .. g.Name
                        severity = "CRITICAL"
                    end
                end
            end
        end)

        if plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            if head then
                local espGui = Runtime.ESP and Runtime.ESP.Gui
                for _, bb in ipairs(head:GetChildren()) do
                    if bb:IsA("BillboardGui") and (not espGui or not bb:IsDescendantOf(espGui)) then
                        for _, d in ipairs(bb:GetDescendants()) do
                            if d:IsA("TextLabel") and d.Text ~= "" then
                                local dLow = d.Text:lower()
                                if not (dLow:find("health:", 1, true) or dLow:find("studs:", 1, true)) and matchStaffKw(d.Text) then
                                    reasons[#reasons + 1] = "Overhead Tag: " .. d.Text:sub(1, 24)
                                    break
                                end
                            end
                        end
                    end
                end
            end
        end

        for _, box in ipairs({plr:FindFirstChildOfClass("Backpack"), plr.Character}) do
            if box then
                for _, item in ipairs(box:GetChildren()) do
                    if isAdminOnlyTool(item) then
                        reasons[#reasons + 1] = "Admin Tool: " .. item.Name
                    end
                end
            end
        end

        pcall(function()
            if plr.Team and plr.Team.Name ~= "" then
                local tKw = matchStaffKw(plr.Team.Name)
                if tKw then
                    reasons[#reasons + 1] = "Staff Team: " .. plr.Team.Name
                end
            end
        end)

        for _, nStr in ipairs({plr.Name, plr.DisplayName}) do
            if nStr and (nStr:find("%[") or nStr:find("_")) then
                local kw = matchStaffKw(nStr)
                if kw then
                    reasons[#reasons + 1] = M.fmtStr("Name Tag [%s]", kw)
                    break
                end
            end
        end

        -- Parallel timeout-guarded Roblox Staff, Creator Group & Owner Friend checks
        local netDone = 0
        local checkCreatorFriend = (game.CreatorType == Enum.CreatorType.User and game.CreatorId > 0 and uid ~= game.CreatorId)
        local netTotal = 1 + ((game.CreatorType == Enum.CreatorType.Group and game.CreatorId > 0) and 1 or 0) + (checkCreatorFriend and 1 or 0)

        task.spawn(function()
            local okRbx, isRbxAdmin = pcall(plr.IsInGroup, plr, 1200769)
            if okRbx and isRbxAdmin then
                reasons[#reasons + 1] = "Roblox Official Staff/Admin"
                severity = "CRITICAL"
            end
            netDone += 1
        end)

        if game.CreatorType == Enum.CreatorType.Group and game.CreatorId > 0 then
            task.spawn(function()
                local okRank, rank = pcall(plr.GetRankInGroup, plr, game.CreatorId)
                local okRole, role = pcall(plr.GetRoleInGroup, plr, game.CreatorId)
                if okRole and type(role) == "string" and role ~= "" then
                    if matchStaffKw(role) then
                        reasons[#reasons + 1] = M.fmtStr("Group Role: %s (Rank %d)", role, tonumber(rank) or 0)
                        severity = "CRITICAL"
                    elseif okRank and type(rank) == "number" and rank >= 150 then
                        reasons[#reasons + 1] = M.fmtStr("High Group Rank: %s (%d)", role, rank)
                        severity = "CRITICAL"
                    end
                end
                netDone += 1
            end)
        end

        if checkCreatorFriend then
            task.spawn(function()
                local okFr, isFriend = pcall(plr.IsFriendsWith, plr, game.CreatorId)
                if okFr and isFriend then
                    reasons[#reasons + 1] = "Friend of Game Owner"
                end
                netDone += 1
            end)
        end

        local waitT0 = M.clock()
        while netDone < netTotal and (M.clock() - waitT0) < 1.15 do
            task.wait(0.03)
        end

        local res = nil
        if #reasons > 0 then
            res = {
                player      = plr,
                username    = plr.Name,
                displayName = plr.DisplayName,
                userId      = uid,
                severity    = severity,
                reasons     = reasons,
            }
        end
        ThreatScanner.playerCache[uid] = {res = res, t = M.clock()}
        return res
    end

    function ThreatScanner.auditServerParallel(forceFresh, maxWaitSec)
        local otherPlayers = {}
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= Player and plr.UserId ~= Player.UserId and plr.Name ~= Player.Name then
                otherPlayers[#otherPlayers + 1] = plr
            end
        end
        local threats = {}
        local doneCount = 0
        local total = #otherPlayers
        for _, plr in ipairs(otherPlayers) do
            task.spawn(function()
                local okI, t = pcall(ThreatScanner.inspectPlayer, plr, forceFresh)
                if okI and t then
                    threats[#threats + 1] = t
                end
                doneCount += 1
            end)
        end
        local t0 = M.clock()
        local cap = maxWaitSec or 1.45
        while doneCount < total and (M.clock() - t0) < cap do
            task.wait(0.03)
        end
        return threats, otherPlayers
    end

    function ThreatScanner.runLoadingScanner(onProceed, onAbort)
        local LoadGui = UILib.new("ScreenGui", {ResetOnSpawn = false, DisplayOrder = 500, IgnoreGuiInset = true})
        Core.protectGui(LoadGui)

        local Backdrop = UILib.new("Frame", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = Color3.fromRGB(7, 5, 12),
            BackgroundTransparency = 0.08,
        }, LoadGui)
        UILib.gradient(Backdrop, Color3.fromRGB(20, 10, 32), Color3.fromRGB(6, 4, 11), 45)

        local Card = UILib.new("Frame", {
            Size = UDim2.fromOffset(524, 392),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Theme.Bg,
            BorderSizePixel = 0,
            Active = true,
        }, Backdrop)
        UILib.corner(Card, UDim.new(0, 12))
        local cardStroke = UILib.stroke(Card, Theme.SakuraPink, 1.8)
        local strokeGrad = UILib.gradient(cardStroke, Theme.SakuraPink, Theme.CyberCyan, 0)

        local vp = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
        local minDim = M.min(vp.X, vp.Y)
        local baseScale = minDim < 580 and M.clamp(minDim / 550, 0.72, 1) or 1
        local cardScale = UILib.new("UIScale", {Scale = baseScale * 0.92}, Card)
        TweenService:Create(cardScale, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = baseScale}):Play()

        local TopHeader = UILib.new("Frame", {
            Size = UDim2.new(1, 0, 0, 36),
            BackgroundColor3 = Theme.Header,
            BorderSizePixel = 0,
            Active = true,
        }, Card)
        UILib.corner(TopHeader, UDim.new(0, 12))
        UILib.gradient(TopHeader, Color3.fromRGB(52, 18, 68), Color3.fromRGB(20, 14, 36), 0)

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -124, 1, 0),
            Position = UDim2.fromOffset(12, 0),
            BackgroundTransparency = 1,
            Text = "🌸 Yui Hub  |  NEURAL AI SCANNER v5 [UNIVERSAL]",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, TopHeader)

        local RiskPill = UILib.new("TextLabel", {
            Size = UDim2.fromOffset(106, 20),
            Position = UDim2.new(1, -114, 0.5, -10),
            BackgroundColor3 = Color3.fromRGB(26, 20, 42),
            Text = "🔍 AUDITING...",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
        }, TopHeader)
        UILib.corner(RiskPill, UDim.new(1, 0))
        local riskStroke = UILib.stroke(RiskPill, Theme.CyberCyan, 1, 0.25)

        local dragConns = {}
        local edge = 14
        local cD1, cD2 = Core.makeWindowDraggable(Card, {
            TopHeader,
            UILib.new("Frame", {Size = UDim2.new(1, 12, 0, edge), Position = UDim2.fromOffset(-6, -6), BackgroundTransparency = 1, Active = true, ZIndex = 12}, Card),
            UILib.new("Frame", {Size = UDim2.new(1, 12, 0, edge), Position = UDim2.new(0, -6, 1, -edge + 6), BackgroundTransparency = 1, Active = true, ZIndex = 12}, Card),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, 12), Position = UDim2.fromOffset(-6, -6), BackgroundTransparency = 1, Active = true, ZIndex = 12}, Card),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, 12), Position = UDim2.new(1, -edge + 6, 0, -6), BackgroundTransparency = 1, Active = true, ZIndex = 12}, Card),
        })
        dragConns[1], dragConns[2] = cD1, cD2

        local MetricStrip = UILib.new("Frame", {
            Size = UDim2.new(1, -20, 0, 22),
            Position = UDim2.fromOffset(10, 40),
            BackgroundColor3 = Theme.Card,
            BorderSizePixel = 0,
        }, Card)
        UILib.corner(MetricStrip, UDim.new(0, 6))
        UILib.stroke(MetricStrip, Theme.Stroke, 1, 0.45)

        local MetricLabel = UILib.new("TextLabel", {
            Size = UDim2.new(1, -12, 1, 0),
            Position = UDim2.fromOffset(6, 0),
            BackgroundTransparency = 1,
            Text = M.fmtStr("VM: %s  |  PlaceId: %d  |  Players: %d  |  Score: --%%", Core.ExecutorName, game.PlaceId, #Players:GetPlayers()),
            TextColor3 = Theme.SakuraSoft,
            Font = Enum.Font.GothamSemibold,
            TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }, MetricStrip)

        local StatusText = UILib.new("TextLabel", {
            Size = UDim2.new(1, -20, 0, 15),
            Position = UDim2.fromOffset(10, 65),
            BackgroundTransparency = 1,
            Text = "[AI-v4] Scanning current game metadata & auditing server staff...",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamMedium,
            TextSize = 9,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, Card)

        local BarBg = UILib.new("Frame", {
            Size = UDim2.new(1, -20, 0, 7),
            Position = UDim2.fromOffset(10, 82),
            BackgroundColor3 = Color3.fromRGB(16, 12, 26),
            BorderSizePixel = 0,
        }, Card)
        UILib.corner(BarBg, UDim.new(1, 0))
        UILib.stroke(BarBg, Theme.Stroke, 1)

        local BarFill = UILib.new("Frame", {
            Size = UDim2.new(0, 0, 1, 0),
            BackgroundColor3 = Theme.SakuraPink,
            BorderSizePixel = 0,
        }, BarBg)
        UILib.corner(BarFill, UDim.new(1, 0))
        UILib.gradient(BarFill, Theme.SakuraPink, Theme.CyberCyan, 0)

        local ScanTabBar = UILib.new("Frame", {
            Size = UDim2.new(1, -20, 0, 24),
            Position = UDim2.fromOffset(10, 94),
            BackgroundTransparency = 1,
        }, Card)
        UILib.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 3)}, ScanTabBar)

        local ScanListFrame = UILib.new("ScrollingFrame", {
            Size = UDim2.new(1, -20, 0, 222),
            Position = UDim2.fromOffset(10, 122),
            BackgroundColor3 = Theme.Panel,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = Theme.SakuraPink,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(),
        }, Card)
        UILib.corner(ScanListFrame, UDim.new(0, 8))
        UILib.stroke(ScanListFrame, Theme.Stroke, 1)
        UILib.new("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5)}, ScanListFrame)
        UILib.new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, ScanListFrame)

        local ScanCategories = {
            {key = "ALL",        label = "All (0)",      w = 0.140},
            {key = "PERFECT",    label = "✅ Perf (0)",  w = 0.165},
            {key = "PARTIAL",    label = "⚡ Part (0)",  w = 0.165},
            {key = "RESTRICTED", label = "⚠️ Rest (0)",  w = 0.165},
            {key = "ERROR",      label = "❌ Err (0)",   w = 0.125},
            {key = "THREAT",     label = "🛡️ Threats",   w = 0.240},
        }
        local scanTabBtns, allScanRows, detectedThreats, activeFilter = {}, {}, {}, "ALL"
        local threatGlowStroke, safeRowFrame = nil, nil

        local function applyScanFilter(filterKey)
            activeFilter = filterKey
            local hasThreat = #detectedThreats > 0
            for k, btn in pairs(scanTabBtns) do
                if k == "THREAT" and hasThreat then
                    btn.BackgroundColor3 = (filterKey == "THREAT") and Theme.ThreatRed or Color3.fromRGB(130, 16, 36)
                    btn.TextColor3 = Theme.Text
                else
                    btn.BackgroundColor3 = (k == filterKey) and Theme.TabPill or Theme.Card
                    btn.TextColor3 = (k == filterKey) and Theme.Text or Theme.Muted
                end
            end
            for _, r in ipairs(allScanRows) do
                if filterKey == "THREAT" then
                    r.frame.Visible = (r.cat == "THREAT")
                elseif filterKey == "ALL" then
                    r.frame.Visible = (r.cat ~= "THREAT") or hasThreat
                else
                    r.frame.Visible = (r.cat == filterKey)
                end
            end
        end

        for _, sc in ipairs(ScanCategories) do
            local b = UILib.new("TextButton", {
                Size = UDim2.new(sc.w, -3, 1, 0),
                BackgroundColor3 = (sc.key == "ALL") and Theme.TabPill or Theme.Card,
                Text = sc.label,
                TextColor3 = (sc.key == "ALL") and Theme.Text or Theme.Muted,
                Font = Enum.Font.GothamBold,
                TextSize = 8,
                ZIndex = 3,
            }, ScanTabBar)
            UILib.corner(b, UDim.new(0, 5))
            if sc.key == "THREAT" then
                threatGlowStroke = UILib.stroke(b, Theme.ThreatRed, 1.5, 0.96)
            end
            scanTabBtns[sc.key] = b
            b.MouseButton1Click:Connect(function()
                Core.playMeowSFX()
                applyScanFilter(sc.key)
            end)
        end

        local RescanBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(78, 30),
            Position = UDim2.new(1, -242, 1, -38),
            BackgroundColor3 = Color3.fromRGB(36, 24, 54),
            Text = "🔄 Re-Scan",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 9,
            Active = false,
            AutoButtonColor = false,
        }, Card)
        UILib.corner(RescanBtn, UDim.new(0, 7))
        UILib.stroke(RescanBtn, Theme.CyberCyan, 1, 0.45)
        UILib.attachPressSpring(RescanBtn)

        local ProceedBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(148, 30),
            Position = UDim2.new(1, -158, 1, -38),
            BackgroundColor3 = Color3.fromRGB(40, 30, 56),
            Text = "⏳ SCANNING...",
            TextColor3 = Theme.Muted,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            Active = false,
            AutoButtonColor = false,
        }, Card)
        UILib.corner(ProceedBtn, UDim.new(0, 7))
        local proceedStroke = UILib.stroke(ProceedBtn, Theme.Stroke, 1.2)
        UILib.attachPressSpring(ProceedBtn)

        local SummaryLabel = UILib.new("TextLabel", {
            Size = UDim2.new(1, -258, 0, 32),
            Position = UDim2.fromOffset(10, 353),
            BackgroundTransparency = 1,
            Text = "Scanning game identity & server staff presence...",
            TextColor3 = Theme.Muted,
            Font = Enum.Font.GothamMedium,
            TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextWrapped = true,
        }, Card)

        local counts = {PERFECT = 0, PARTIAL = 0, RESTRICTED = 0, ERROR = 0}
        local function updateCounters()
            local total = counts.PERFECT + counts.PARTIAL + counts.RESTRICTED + counts.ERROR
            scanTabBtns["ALL"].Text        = M.fmtStr("All (%d)", total)
            scanTabBtns["PERFECT"].Text    = M.fmtStr("✅ Perf (%d)", counts.PERFECT)
            scanTabBtns["PARTIAL"].Text    = M.fmtStr("⚡ Part (%d)", counts.PARTIAL)
            scanTabBtns["RESTRICTED"].Text = M.fmtStr("⚠️ Rest (%d)", counts.RESTRICTED)
            scanTabBtns["ERROR"].Text      = M.fmtStr("❌ Err (%d)", counts.ERROR)
            scanTabBtns["THREAT"].Text     = (#detectedThreats > 0) and M.fmtStr("🚨 Threats (%d)", #detectedThreats) or "🛡️ Threats (0)"
        end

        local function addRow(cat, title, detail, idx, customColor, customBadge)
            if cat ~= "THREAT" then
                counts[cat] = (counts[cat] or 0) + 1
            end
            updateCounters()

            local col = customColor or Theme.Green
            local badge = customBadge or "OPTIMAL"
            if not customColor then
                if cat == "PARTIAL" then
                    col = Theme.Yellow
                    badge = "PARTIAL"
                elseif cat == "RESTRICTED" then
                    col = Color3.fromRGB(255, 140, 60)
                    badge = "ALERT"
                elseif cat == "ERROR" then
                    col = Theme.Red
                    badge = "OFFLINE"
                elseif cat == "THREAT" then
                    col = Theme.ThreatRed
                    badge = "THREAT"
                end
            end

            local row = UILib.new("Frame", {
                Size = UDim2.new(1, -4, 0, 36),
                BackgroundColor3 = (cat == "THREAT" and col == Theme.ThreatRed) and Color3.fromRGB(48, 12, 22) or Theme.Card,
                BorderSizePixel = 0,
                LayoutOrder = idx,
                Visible = (activeFilter == "ALL" and (cat ~= "THREAT" or #detectedThreats > 0)) or (activeFilter == cat),
            }, ScanListFrame)
            UILib.corner(row, UDim.new(0, 5))
            UILib.stroke(row, col, 1, 0.38)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -96, 0, 14),
                Position = UDim2.fromOffset(8, 3),
                BackgroundTransparency = 1,
                Text = title,
                TextColor3 = Theme.Text,
                Font = Enum.Font.GothamBold,
                TextSize = 9,
                TextXAlignment = Enum.TextXAlignment.Left,
            }, row)

            UILib.new("TextLabel", {
                Size = UDim2.fromOffset(86, 14),
                Position = UDim2.new(1, -90, 0, 3),
                BackgroundTransparency = 1,
                Text = badge,
                TextColor3 = col,
                Font = Enum.Font.GothamBold,
                TextSize = 8,
                TextXAlignment = Enum.TextXAlignment.Right,
            }, row)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -16, 0, 14),
                Position = UDim2.fromOffset(8, 18),
                BackgroundTransparency = 1,
                Text = "└─ " .. detail,
                TextColor3 = Theme.Muted,
                Font = Enum.Font.GothamMedium,
                TextSize = 8,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }, row)

            table.insert(allScanRows, {cat = cat, frame = row})
            ScanListFrame.CanvasPosition = Vector2.new(0, 9999)
            return row
        end

        local scanSpin, threatJoinConn = true, nil
        local function stopScannerCleanup()
            scanSpin = false
            if threatJoinConn then
                pcall(function() threatJoinConn:Disconnect() end)
                threatJoinConn = nil
            end
            for _, c in ipairs(dragConns) do
                pcall(function() c:Disconnect() end)
            end
        end

        local function updateRiskPill()
            if #detectedThreats > 0 then
                RiskPill.Text = M.fmtStr("🚨 %d THREAT(S)", #detectedThreats)
                RiskPill.TextColor3 = Theme.ThreatRed
                riskStroke.Color = Theme.ThreatRed
                cardStroke.Color = Theme.ThreatRed
            else
                RiskPill.Text = "🛡️ SAFE SERVER"
                RiskPill.TextColor3 = Theme.Green
                riskStroke.Color = Theme.Green
            end
        end

        local function showThreatWarningModal()
            local WarnOverlay = UILib.new("Frame", {
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundColor3 = Color3.fromRGB(6, 3, 10),
                BackgroundTransparency = 0.14,
                Active = true,
                ZIndex = 60,
            }, Backdrop)

            local WarnCard = UILib.new("Frame", {
                Size = UDim2.fromOffset(370, 192),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                BackgroundColor3 = Theme.BgGlass,
                BorderSizePixel = 0,
                ZIndex = 61,
            }, WarnOverlay)
            UILib.corner(WarnCard, UDim.new(0, 12))
            UILib.stroke(WarnCard, Theme.ThreatRed, 2.0)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -24, 0, 28),
                Position = UDim2.fromOffset(12, 14),
                BackgroundTransparency = 1,
                Text = "are you sure?",
                TextColor3 = Theme.ThreatRed,
                Font = Enum.Font.GothamBold,
                TextSize = 18,
                ZIndex = 62,
            }, WarnCard)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -28, 0, 76),
                Position = UDim2.fromOffset(14, 48),
                BackgroundTransparency = 1,
                Text = "you're gonna get banned if not becarefull\n\ndon't blame me if you get banned and don't drag me into your problem",
                TextColor3 = Theme.Text,
                Font = Enum.Font.GothamSemibold,
                TextSize = 11,
                TextWrapped = true,
                ZIndex = 62,
            }, WarnCard)

            local ClosedLeftBtn = UILib.new("TextButton", {
                Size = UDim2.fromOffset(146, 34),
                Position = UDim2.new(0, 16, 1, -46),
                BackgroundColor3 = Color3.fromRGB(48, 34, 62),
                Text = "closed",
                TextColor3 = Theme.Text,
                Font = Enum.Font.GothamBold,
                TextSize = 12,
                ZIndex = 62,
            }, WarnCard)
            UILib.corner(ClosedLeftBtn, UDim.new(0, 7))
            UILib.stroke(ClosedLeftBtn, Theme.Stroke, 1.2)
            UILib.attachPressSpring(ClosedLeftBtn)

            local ProceedRightBtn = UILib.new("TextButton", {
                Size = UDim2.fromOffset(162, 34),
                Position = UDim2.new(1, -178, 1, -46),
                BackgroundColor3 = Theme.ThreatRed,
                Text = "Good Luck gng🥀",
                TextColor3 = Theme.Text,
                Font = Enum.Font.GothamBold,
                TextSize = 12,
                ZIndex = 62,
            }, WarnCard)
            UILib.corner(ProceedRightBtn, UDim.new(0, 7))
            UILib.attachPressSpring(ProceedRightBtn)

            ProceedRightBtn.MouseButton1Click:Connect(function()
                Core.playMeowSFX()
                stopScannerCleanup()
                pcall(function() LoadGui:Destroy() end)
                if onProceed then
                    local okP, errP = xpcall(onProceed, debug.traceback)
                    if not okP then warn("[YuiHub] Launch error: " .. tostring(errP)) end
                end
            end)

            ClosedLeftBtn.MouseButton1Click:Connect(function()
                Core.playMeowSFX()
                WarnCard.Visible = false

                local GoodChoiceCard = UILib.new("Frame", {
                    Size = UDim2.fromOffset(270, 134),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    BackgroundColor3 = Theme.BgGlass,
                    BorderSizePixel = 0,
                    ZIndex = 63,
                }, WarnOverlay)
                UILib.corner(GoodChoiceCard, UDim.new(0, 12))
                UILib.stroke(GoodChoiceCard, Theme.Green, 1.8)

                UILib.new("TextLabel", {
                    Size = UDim2.new(1, -20, 0, 54),
                    Position = UDim2.fromOffset(10, 16),
                    BackgroundTransparency = 1,
                    Text = "Good Choice👍",
                    TextColor3 = Theme.Text,
                    Font = Enum.Font.GothamBold,
                    TextSize = 18,
                    ZIndex = 64,
                }, GoodChoiceCard)

                local OkBtn = UILib.new("TextButton", {
                    Size = UDim2.fromOffset(130, 34),
                    Position = UDim2.new(0.5, -65, 1, -46),
                    BackgroundColor3 = Theme.Green,
                    Text = "OK",
                    TextColor3 = Color3.fromRGB(10, 18, 14),
                    Font = Enum.Font.GothamBold,
                    TextSize = 13,
                    ZIndex = 64,
                }, GoodChoiceCard)
                UILib.corner(OkBtn, UDim.new(0, 7))
                UILib.attachPressSpring(OkBtn)

                OkBtn.MouseButton1Click:Connect(function()
                    Core.playMeowSFX()
                    stopScannerCleanup()
                    pcall(function() LoadGui:Destroy() end)
                    if onAbort then onAbort() end
                end)
            end)
        end

        task.spawn(function()
            local pulseT = 0
            while scanSpin and LoadGui.Parent do
                strokeGrad.Rotation = (strokeGrad.Rotation + 2) % 360
                pulseT += 0.14
                if #detectedThreats > 0 and threatGlowStroke and threatGlowStroke.Parent then
                    local pulse = 0.5 + 0.5 * M.sin(pulseT * 2.4)
                    threatGlowStroke.Transparency = 0.04 + (1 - pulse) * 0.25
                    local tBtn = scanTabBtns["THREAT"]
                    if tBtn and activeFilter ~= "THREAT" then
                        tBtn.BackgroundColor3 = Color3.fromRGB(M.floor(115 + pulse * 95), 14, 34)
                    end
                end
                task.wait(0.14)
            end
        end)

        local function refreshThreatRows(forceFresh)
            for i = #allScanRows, 1, -1 do
                if allScanRows[i].cat == "THREAT" then
                    pcall(function() allScanRows[i].frame:Destroy() end)
                    table.remove(allScanRows, i)
                end
            end
            safeRowFrame = nil
            local threats, allPlayers = ThreatScanner.auditServerParallel(forceFresh, 1.35)
            detectedThreats = threats
            updateCounters()
            updateRiskPill()
            if #detectedThreats > 0 then
                for ti, tInfo in ipairs(detectedThreats) do
                    addRow(
                        "THREAT",
                        M.fmtStr("🚨 %s (@%s) [ID: %d]", tInfo.displayName, tInfo.username, tInfo.userId),
                        table.concat(tInfo.reasons, " | "),
                        200 + ti,
                        Theme.ThreatRed,
                        tInfo.severity
                    )
                end
            else
                safeRowFrame = addRow(
                    "THREAT",
                    M.fmtStr("✅ Server Clean (%d/%d Players Audited)", #allPlayers, #allPlayers),
                    "0 Owners, Admins, Mods, Devs, Staff or Testers detected in this server",
                    200,
                    Theme.Green,
                    "SAFE"
                )
            end
            applyScanFilter(activeFilter)
            return #allPlayers
        end

        task.spawn(function()
            local ping, memMb, benchUs = 0, 0, 0
            local metaDone, engineDone, threatDone = false, false, false
            local playerCount = #Players:GetPlayers()
            local ep = ThreatScanner.engineProfile

            task.spawn(function()
                local t0 = M.clock()
                local acc = 0
                for k = 1, 30000 do acc += (k % 7) end
                benchUs = M.floor((M.clock() - t0) * 1000000)
                ep.benchUs = benchUs
                pcall(function() ping = math.round(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) end)
                pcall(function() memMb = M.floor(Stats:GetTotalMemoryUsageMb() + 0.5) end)
            end)

            task.spawn(function()
                Core.fetchGameMetadata()
                metaDone = true
            end)

            task.spawn(function()
                pcall(ThreatScanner.detectUniversalEngine)
                engineDone = true
            end)

            task.spawn(function()
                playerCount = refreshThreatRows(false)
                threatDone = true
            end)

            local syncT0 = M.clock()
            while not (metaDone and engineDone and threatDone) and (M.clock() - syncT0) < 1.55 do
                task.wait(0.04)
            end

            threatJoinConn = Players.PlayerAdded:Connect(function(newPlr)
                if not LoadGui.Parent or not newPlr or newPlr == Player or newPlr.UserId == Player.UserId then return end
                task.spawn(function()
                    local t = ThreatScanner.inspectPlayer(newPlr, true)
                    if t and LoadGui.Parent then
                        detectedThreats[#detectedThreats + 1] = t
                        if safeRowFrame then safeRowFrame.Visible = false end
                        addRow(
                            "THREAT",
                            M.fmtStr("🚨 %s (@%s) [ID: %d]", t.displayName, t.username, t.userId),
                            table.concat(t.reasons, " | "),
                            200 + #detectedThreats,
                            Theme.ThreatRed,
                            t.severity
                        )
                        updateRiskPill()
                        applyScanFilter(activeFilter)
                        if ProceedBtn.Active then
                            ProceedBtn.Text = "⚠️ LAUNCH ANYWAY"
                            ProceedBtn.BackgroundColor3 = Theme.ThreatRed
                            proceedStroke.Color = Theme.Yellow
                        end
                    end
                end)
            end)

            local scanMs = M.floor((M.clock() - syncT0) * 1000)
            local jobPreview = (type(game.JobId) == "string" and #game.JobId >= 8) and game.JobId:sub(1, 8) or "Local"
            local hasAvatarFile = (type(isfile) == "function" and isfile(YUI_AVATAR_FILE))
            local hasHook = (type(hookfunction) == "function")
            local hasReq = (type(require) == "function")
            local hasDraw = (Drawing ~= nil or DrawingImmediate ~= nil)
            local hasFpsCap = (setfpscap ~= nil or set_fps_cap ~= nil or setfps ~= nil or setfflag ~= nil)
            local ok3d, has3dVal = pcall(function() return RunService.Set3dRenderingEnabled ~= nil end)
            local has3dToggle = (ok3d and has3dVal == true)

            local steps = {
                {
                    "[1/10] Identifying Game & Experience Metadata...",
                    GameInfo.fetched and "PERFECT" or "PARTIAL",
                    "Universal Game Identity",
                    M.fmtStr("%s | PlaceId: %d | GameId: %d", GameInfo.gameName, GameInfo.placeId, GameInfo.gameId),
                },
                {
                    "[2/10] Verifying Game Creator & Group Registry...",
                    (GameInfo.creatorId > 0) and "PERFECT" or "PARTIAL",
                    "Creator & Ownership Check",
                    M.fmtStr("Creator: %s | Type: %s | ID: %d", GameInfo.creatorName, GameInfo.creatorType, GameInfo.creatorId),
                },
                {
                    "[3/10] Benchmarking Executor VM & Hook API...",
                    (hasHook and hasReq) and "PERFECT" or "PARTIAL",
                    "Executor VM & Capability Matrix",
                    M.fmtStr("%s (%d µs) | hook=%s req=%s draw=%s fps=%s 3d=%s", Core.ExecutorName, benchUs, tostring(hasHook), tostring(hasReq), tostring(hasDraw), tostring(hasFpsCap), tostring(has3dToggle)),
                },
                {
                    "[4/10] Checking Server Instance, Latency & Memory...",
                    "PERFECT",
                    "Server & Network Telemetry",
                    M.fmtStr("Job: %s... | Ping: %dms | Mem: %dMB | Scan: %dms", jobPreview, ping, memMb, scanMs),
                },
                {
                    "[5/10] Fingerprinting Game Combat & Physics Engine...",
                    ep.hasActiveCast and "PERFECT" or "PARTIAL",
                    "Combat Architecture Detection",
                    ep.combatType,
                },
                {
                    "[6/10] Arming Closest-Player Silent Aim, FOV & Wallbang...",
                    (ep.hasActiveCast and hasHook) and "PERFECT" or "PARTIAL",
                    "Silent Aim + Wallcheck + Wallbang",
                    M.fmtStr("Closest-in-FOV Head-Only | Wallbang=%s | ActiveCast=%s", tostring(Env.sneeky_wallbang), tostring(ep.hasActiveCast)),
                },
                {
                    "[7/10] Initializing Zero-Lag ESP & Client Visuals...",
                    "PERFECT",
                    "Dirty-Checked ESP & Avatar Visuals",
                    M.fmtStr("20Hz dirty-checked ESP | Korblox & Headless | Avatar=%s", tostring(hasAvatarFile)),
                },
                {
                    "[8/10] Calibrating Universal Potato GFX & AI Perf v2...",
                    "PERFECT",
                    "Reversible Potato GFX + AI Perf v2",
                    "Reversible Material/Mesh/SurfaceAppearance vault + Zero-GFX Neural Governor",
                },
                {
                    "[9/10] Auditing Active Players, Admins & Friend Links...",
                    (#detectedThreats > 0) and "RESTRICTED" or "PERFECT",
                    "Universal Staff & Admin Scan",
                    M.fmtStr("Audited %d/%d player(s) (Adonis/HD/GroupRank/OwnerFriends)", playerCount, #Players:GetPlayers()),
                },
                {
                    "[10/10] Finalizing Universal Threat Assessment...",
                    (#detectedThreats > 0) and "RESTRICTED" or "PERFECT",
                    "Server Security Verdict",
                    (#detectedThreats > 0)
                        and M.fmtStr("ALERT: %d Staff/Admin/Owner threat(s) found! Check Threats tab", #detectedThreats)
                        or M.fmtStr("Clean Server: 0 Threats across %d player(s)", playerCount),
                },
            }

            local stepWait = 0.075
            for i, st in ipairs(steps) do
                if not LoadGui.Parent then return end
                StatusText.Text = st[1]
                TweenService:Create(BarFill, TweenInfo.new(stepWait * 0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(i / #steps, 0, 1, 0)}):Play()
                addRow(st[2], st[3], st[4], i)
                local scorePct = M.floor(((counts.PERFECT + counts.PARTIAL * 0.65) / M.max(1, i)) * 100)
                MetricLabel.Text = M.fmtStr(
                    "Game: %s  |  Ping: %dms  |  Players: %d  |  Score: %d%%",
                    GameInfo.gameName,
                    ping,
                    #Players:GetPlayers(),
                    scorePct
                )
                task.wait(stepWait)
            end

            local finalScore = M.floor(((counts.PERFECT + counts.PARTIAL * 0.65) / #steps) * 100)
            MetricLabel.Text = M.fmtStr(
                "Game: %s  |  Ping: %dms  |  Players: %d  |  Score: %d%%",
                GameInfo.gameName,
                ping,
                #Players:GetPlayers(),
                finalScore
            )

            if #detectedThreats > 0 then
                StatusText.Text = M.fmtStr("🚨 [THREAT DETECTED] %d Staff/Admin/Owner in server! Check Threats tab!", #detectedThreats)
                StatusText.TextColor3 = Theme.ThreatRed
                SummaryLabel.Text = M.fmtStr("⚠️ %d Threat(s) detected. Launching carries ban risk.", #detectedThreats)
                SummaryLabel.TextColor3 = Theme.ThreatRed
                ProceedBtn.Text = "⚠️ LAUNCH ANYWAY"
                ProceedBtn.BackgroundColor3 = Theme.ThreatRed
                proceedStroke.Color = Theme.Yellow
            else
                StatusText.Text = M.fmtStr("[AI-v5 READY] ✅ %d Optimal | ⚡ %d Partial | Score %d%% | 0 Threats", counts.PERFECT, counts.PARTIAL, finalScore)
                StatusText.TextColor3 = Theme.Green
                SummaryLabel.Text = "10/10 Universal AI checks passed (0 threats). Tap LAUNCH HUB."
                SummaryLabel.TextColor3 = Theme.CyberCyan
                ProceedBtn.Text = "🌸 LAUNCH HUB"
                ProceedBtn.BackgroundColor3 = Theme.TabPill
                proceedStroke.Color = Theme.CyberCyan
            end

            ProceedBtn.Active = true
            ProceedBtn.AutoButtonColor = true
            ProceedBtn.TextColor3 = Theme.Text
            RescanBtn.Active = true
            RescanBtn.AutoButtonColor = true

            local rescanning = false
            RescanBtn.MouseButton1Click:Connect(function()
                if rescanning or not LoadGui.Parent then return end
                rescanning = true
                Core.playMeowSFX()
                RescanBtn.Text = "⏳ ..."
                StatusText.Text = "[AI-v5] Re-scanning script engine, game & server players..."
                StatusText.TextColor3 = Theme.CyberCyan
                task.spawn(function()
                    Core.fetchGameMetadata()
                    pcall(ThreatScanner.detectUniversalEngine)
                    local nPlr = refreshThreatRows(true)
                    if LoadGui.Parent then
                        if #detectedThreats > 0 then
                            StatusText.Text = M.fmtStr("🚨 [RE-SCAN] %d Threat(s) found across %d player(s)!", #detectedThreats, nPlr)
                            StatusText.TextColor3 = Theme.ThreatRed
                            ProceedBtn.Text = "⚠️ LAUNCH ANYWAY"
                            ProceedBtn.BackgroundColor3 = Theme.ThreatRed
                            proceedStroke.Color = Theme.Yellow
                        else
                            StatusText.Text = M.fmtStr("✅ [RE-SCAN CLEAN] 0 Threats across %d player(s) | %s", nPlr, GameInfo.gameName)
                            StatusText.TextColor3 = Theme.Green
                            ProceedBtn.Text = "🌸 LAUNCH HUB"
                            ProceedBtn.BackgroundColor3 = Theme.TabPill
                            proceedStroke.Color = Theme.CyberCyan
                        end
                        RescanBtn.Text = "🔄 Re-Scan"
                    end
                    rescanning = false
                end)
            end)

            local proceeded = false
            ProceedBtn.MouseButton1Click:Connect(function()
                if proceeded then return end
                proceeded = true
                Core.playMeowSFX()
                if #detectedThreats > 0 then
                    showThreatWarningModal()
                else
                    stopScannerCleanup()
                    pcall(function() LoadGui:Destroy() end)
                    if onProceed then
                        local okP, errP = xpcall(onProceed, debug.traceback)
                        if not okP then warn("[YuiHub] Launch error: " .. tostring(errP)) end
                    end
                end
            end)
        end)
    end
end

----------------------------------------------------------------
-- Sneeky War Tycoon Silent Aim, Closest-Player FOV, Wallcheck, Wallbang & ESP
----------------------------------------------------------------
local PlayerCache = {}
local playerCacheLoopStarted = false
local lastCombatDt = 1 / 60
local GunMods = {}
local RocketProxyStats = {
    moduleFns = 0,
    bindableFns = 0,
    upvalueClosures = 0,
    tableFields = 0,
    redirects = 0,
    turretAimRedirs = 0,
    turretFireRedirs = 0,
    turretHitRedirs = 0,
    rocketHitRedirs = 0,
    legacyHooked = false,
}
local RemoteNameCache = setmetatable({}, {__mode = "k"})
local function getSafeInstName(inst)
    if typeof(inst) ~= "Instance" then return nil end
    local cached = RemoteNameCache[inst]
    if cached ~= nil then
        return cached ~= false and cached or nil
    end
    local ok, n = pcall(function() return inst.Name end)
    if ok and type(n) == "string" then
        RemoteNameCache[inst] = n
        return n
    end
    RemoteNameCache[inst] = false
    return nil
end

local function isPlayerShielded(plr, char, hum)
    if not (char and char.Parent) then return false end
    if char:FindFirstChildOfClass("ForceField") then
        return true
    end
    local okRec, ff = pcall(char.FindFirstChildWhichIsA, char, "ForceField", true)
    if okRec and ff and not ff:FindFirstAncestorOfClass("Tool") then
        return true
    end
    if hum and (hum.MaxHealth == math.huge or hum.Health == math.huge or hum.MaxHealth >= 1e8 or hum.Health >= 1e8) then
        return true
    end
    if char:GetAttribute("ForceField") == true or char:GetAttribute("SpawnProtection") == true
        or char:GetAttribute("Invincible") == true or char:GetAttribute("GodMode") == true then
        return true
    end
    if Env.sneeky_bf_safezone_skip ~= false and Core.isBloxFruits and Core.isBloxFruits() then
        if char:GetAttribute("SafeZone") == true or char:GetAttribute("InSafeZone") == true
            or char:GetAttribute("PvpDisabled") == true or char:GetAttribute("PvPDisabled") == true
            or (plr and (plr:GetAttribute("PvpDisabled") == true or plr:GetAttribute("PvPDisabled") == true or plr:GetAttribute("InSafeZone") == true)) then
            return true
        end
        if char:FindFirstChild("SafeZone") ~= nil then
            return true
        end
    end
    return false
end

local ActiveShieldParts = {}
local shieldRp = RaycastParams.new()
shieldRp.FilterType = Enum.RaycastFilterType.Include
shieldRp.IgnoreWater = true

local function isActiveBaseShieldBarrier(inst)
    if not (inst and inst:IsA("BasePart") and inst.Parent) then
        return false
    end
    if inst.Transparency >= 0.92 then
        return false
    end
    local sz = inst.Size
    if M.max(sz.X, sz.Y, sz.Z) < 22 then
        return false
    end
    if inst.Material == Enum.Material.ForceField then
        return true
    end
    if inst.Name:lower():find("shield", 1, true) and inst.CanCollide and inst.Transparency > 0.05 then
        return true
    end
    return false
end

local function refreshEnemyBaseShields()
    local nextList = {}
    local tycRoot = workspace:FindFirstChild("Tycoon")
    local tycoons = (tycRoot and tycRoot:FindFirstChild("Tycoons")) or workspace:FindFirstChild("Tycoons")
    if tycoons then
        for _, tycoon in ipairs(tycoons:GetChildren()) do
            local ownerVal = tycoon:FindFirstChild("Owner")
            local isMine = (ownerVal and ownerVal:IsA("ObjectValue") and ownerVal.Value == Player)
            if not isMine then
                local po = tycoon:FindFirstChild("PurchasedObjects")
                if po then
                    local bs = po:FindFirstChild("Base Shield") or po:FindFirstChild("BaseShield")
                    if bs then
                        for _, d in ipairs(bs:GetDescendants()) do
                            if isActiveBaseShieldBarrier(d) then
                                nextList[#nextList + 1] = d
                            end
                        end
                    end
                end
            end
        end
    end
    ActiveShieldParts = nextList
end

local function refreshPlayerCacheEntry(plr)
    if not plr or not plr.Parent then
        PlayerCache[plr] = nil
        return nil
    end
    local char = plr.Character
    local entry = PlayerCache[plr]
    if not entry then
        entry = {}
        PlayerCache[plr] = entry
    end
    if char and char.Parent then
        local sameChar = (entry.char == char)
        if not sameChar then
            entry.lastTrackPos = nil
            entry.obsVel = nil
            entry.lastStreamReq = nil
        end
        if not (sameChar and entry.hum and entry.hum.Parent == char) then
            entry.hum = char:FindFirstChildOfClass("Humanoid")
        end
        if not (sameChar and entry.head and entry.head.Parent == char) then
            entry.head = char:FindFirstChild("Head")
        end
        if not (sameChar and entry.torso and entry.torso.Parent == char) then
            entry.torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("LowerTorso")
        end
        if not (sameChar and entry.root and entry.root.Parent == char) then
            entry.root = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart or entry.torso
        end
        if not (sameChar and entry.primary and entry.primary.Parent == char) then
            entry.primary = char.PrimaryPart or entry.root
        end
        entry.ff = isPlayerShielded(plr, char, entry.hum) or nil
        entry.char = char
        entry.targetPart = entry.head
    else
        entry.char = char
        entry.hum = nil
        entry.head = nil
        entry.torso = nil
        entry.root = nil
        entry.primary = nil
        entry.ff = nil
        entry.targetPart = nil
        entry.lastTrackPos = nil
        entry.obsVel = nil
        entry.lastStreamReq = nil
    end
    return entry
end

local function bindCharCacheSignals(plr, newChar)
    if not newChar then return end
    local childAddConn, childRemConn, attrConn
    childAddConn = Core.trackCombat(newChar.ChildAdded:Connect(function(child)
        if child and (child:IsA("ForceField") or child:IsA("Humanoid") or child.Name == "Head" or child.Name == "HumanoidRootPart") then
            refreshPlayerCacheEntry(plr)
        end
    end))
    childRemConn = Core.trackCombat(newChar.ChildRemoved:Connect(function(child)
        if child and (child:IsA("ForceField") or child:IsA("Humanoid") or child.Name == "Head" or child.Name == "HumanoidRootPart") then
            refreshPlayerCacheEntry(plr)
        end
    end))
    attrConn = Core.trackCombat(newChar.AttributeChanged:Connect(function()
        refreshPlayerCacheEntry(plr)
    end))
    Core.trackCombat(newChar.AncestryChanged:Connect(function(_, parent)
        if not parent then
            if childAddConn then pcall(function() childAddConn:Disconnect() end) end
            if childRemConn then pcall(function() childRemConn:Disconnect() end) end
            if attrConn then pcall(function() attrConn:Disconnect() end) end
        end
    end))
end

local function hookPlayerCache(plr)
    refreshPlayerCacheEntry(plr)
    if plr.Character then
        bindCharCacheSignals(plr, plr.Character)
    end
    Core.trackCombat(plr.CharacterAdded:Connect(function(newChar)
        refreshPlayerCacheEntry(plr)
        bindCharCacheSignals(plr, newChar)
    end))
    Core.trackCombat(plr.CharacterRemoving:Connect(function()
        local entry = PlayerCache[plr]
        if entry then
            entry.char = nil
            entry.hum = nil
            entry.head = nil
            entry.root = nil
            entry.primary = nil
            entry.ff = nil
            entry.targetPart = nil
            entry.lastTrackPos = nil
            entry.obsVel = nil
            entry.lastStreamReq = nil
        end
    end))
end

local function initPlayerCache()
    for k in pairs(PlayerCache) do
        PlayerCache[k] = nil
    end
    ActiveShieldParts = {}
    for _, existingPlr in ipairs(Players:GetPlayers()) do
        hookPlayerCache(existingPlr)
    end
    refreshEnemyBaseShields()
    Core.trackCombat(Players.PlayerAdded:Connect(hookPlayerCache))
    Core.trackCombat(Players.PlayerRemoving:Connect(function(leavingPlr)
        PlayerCache[leavingPlr] = nil
    end))
    local cacheGen = Runtime.Gen
    playerCacheLoopStarted = true
    task.spawn(function()
        while cacheGen == Runtime.Gen and Config.Active and playerCacheLoopStarted do
            for _, plr in ipairs(Players:GetPlayers()) do
                refreshPlayerCacheEntry(plr)
            end
            refreshEnemyBaseShields()
            task.wait(0.65)
        end
    end)
end

local function getPartVelocity(part, entry)
    if not (part and part.Parent) then
        return Vector3.zero
    end
    local basePos = part.Position
    local asmVel = part.AssemblyLinearVelocity
    local hum = entry and entry.hum
    local seat = hum and hum.SeatPart
    if seat and seat:IsA("BasePart") then
        local seatVel = seat.AssemblyLinearVelocity
        if seatVel.Magnitude > asmVel.Magnitude then
            asmVel = seatVel
        end
    end
    local okArp, arp = pcall(function() return part.AssemblyRootPart end)
    if okArp and arp and arp ~= part and arp:IsA("BasePart") then
        local rootVel = arp.AssemblyLinearVelocity + arp.AssemblyAngularVelocity:Cross(basePos - arp.Position)
        if rootVel.Magnitude > asmVel.Magnitude then
            asmVel = rootVel
        end
    end

    local obsVel = (entry and entry.obsVel) or Vector3.zero
    local asmMag, obsMag = asmVel.Magnitude, obsVel.Magnitude
    if asmMag > 22 then
        -- Fast physics bodies (Jets, Helicopters, Tanks): trust instantaneous physics velocity (zero lag!)
        if obsMag > 10 and asmVel:Dot(obsVel) > 0 then
            return asmVel * 0.85 + obsVel * 0.15
        end
        return asmVel
    elseif obsMag > 2.0 and asmMag < obsMag * 0.35 then
        -- CFrame-driven models (AC-130, Drones): use full observed velocity
        return obsVel
    elseif asmMag > 1.5 and obsMag > 1.5 then
        return asmVel * 0.70 + obsVel * 0.30
    end
    return (asmMag >= obsMag) and asmVel or obsVel
end

local function getPredictedPartPos(part, entry, dtLead)
    if not (part and part.Parent) then
        return Vector3.zero
    end
    return part.Position + getPartVelocity(part, entry) * M.clamp(dtLead or lastCombatDt, 0, 0.06)
end

local function solveBallisticIntercept(origin, targetPart, entry, projSpeed, gravityVec)
    local targetPos = (targetPart and targetPart.Parent) and targetPart.Position or Vector3.zero
    local vel = (targetPart and targetPart.Parent) and getPartVelocity(targetPart, entry) or Vector3.zero
    local speed = tonumber(projSpeed) or 600
    if speed <= 1 then speed = 600 end
    local accel = (typeof(gravityVec) == "Vector3") and gravityVec or Vector3.zero
    local rel = targetPos - origin
    if rel.Magnitude < 0.001 then
        return Vector3.new(0, 0, -1), targetPos
    end

    local t = M.clamp(rel.Magnitude / speed, 0.001, 15)
    for _ = 1, 10 do
        local q = rel + vel * t - accel * (0.5 * t * t)
        local qLen = q.Magnitude
        if qLen < 0.001 then break end
        local err = qLen - speed * t
        if M.abs(err) < 0.05 then
            return q / qLen, origin + q
        end
        local deriv = q:Dot(vel - accel * t) / qLen - speed
        if M.abs(deriv) < 0.001 then break end
        local nextT = t - err / deriv
        if nextT <= 0 or nextT > 15 then break end
        t = nextT
    end

    local q = rel + vel * t - accel * (0.5 * t * t)
    if q.Magnitude > 0.001 then
        return q.Unit, origin + q
    end
    local fallbackPred = targetPos + vel * M.clamp(rel.Magnitude / speed, 0.01, 0.45)
    return (fallbackPred - origin).Unit, fallbackPred
end

local function worldToScreenInf(cam, worldPos)
    local p = cam:WorldToViewportPoint(worldPos)
    if p.Z <= 0 then
        return p, false
    end
    local vp = cam.ViewportSize
    return p, (p.X >= 0 and p.X <= vp.X and p.Y >= 0 and p.Y <= vp.Y)
end

local VEHICLE_CONTAINER_NAMES = {
    ["Boat Workspace"]       = true,
    ["Ship Workspace"]       = true,
    ["Naval Workspace"]      = true,
    ["Submarine Workspace"]  = true,
    ["Tank Workspace"]       = true,
    ["Vehicle Workspace"]    = true,
    ["Helicopter Workspace"] = true,
    ["Heli Workspace"]       = true,
    ["Hovercraft Workspace"] = true,
    ["Plane Workspace"]      = true,
    ["Jet Workspace"]        = true,
    ["Aircraft Workspace"]   = true,
    ["Gunship Workspace"]    = true,
    ["Drone Workspace"]      = true,
    ["RC Workspace"]         = true,
    ["Turret Workspace"]     = true,
    ["ACS_WorkSpace"]        = true,
    ["Game Systems"]         = true,
    ["Vehicles"]             = true,
}

local STOP_CONTAINER_NAMES = {
    ["Workspace"] = true,
    ["PurchasedObjects"] = true,
    ["Tycoons"] = true,
}
for k, v in pairs(VEHICLE_CONTAINER_NAMES) do
    STOP_CONTAINER_NAMES[k] = v
end

local function isVehicleWorkspaceContainer(inst)
    if not inst then return false end
    local n = inst.Name
    if VEHICLE_CONTAINER_NAMES[n] then
        return n ~= "ACS_WorkSpace" and n ~= "Game Systems"
    end
    local nl = n:lower()
    if nl:find("acs", 1, true) or nl:find("fire", 1, true) or nl:find("fx", 1, true)
        or nl:find("sound", 1, true) or nl:find("debris", 1, true) or nl:find("projectile", 1, true) then
        return false
    end
    local hasVehKw = nl:find("heli", 1, true) or nl:find("plane", 1, true) or nl:find("jet", 1, true)
        or nl:find("aircraft", 1, true) or nl:find("boat", 1, true) or nl:find("ship", 1, true)
        or nl:find("sub", 1, true) or nl:find("naval", 1, true) or nl:find("tank", 1, true)
        or nl:find("veh", 1, true) or nl:find("hover", 1, true) or nl:find("gunship", 1, true)
        or nl:find("drone", 1, true)
    if hasVehKw then
        if nl:find("workspace", 1, true) or (inst.Parent and inst.Parent.Name == "Game Systems") then
            return true
        end
    end
    return false
end

local function getVehicleModelFromPart(part, charToSkip)
    if not part or not part:IsA("Instance") then
        return nil
    end
    local cur = part
    local bestModel = nil
    while cur and cur ~= workspace do
        if cur:IsA("Model") and cur ~= charToSkip then
            if STOP_CONTAINER_NAMES[cur.Name] then
                break
            end
            bestModel = cur
            local p = cur.Parent
            if p == workspace or (p and STOP_CONTAINER_NAMES[p.Name]) then
                return cur
            end
        elseif STOP_CONTAINER_NAMES[cur.Name] then
            break
        end
        cur = cur.Parent
    end
    return bestModel
end

local function getLocalVehicleAndSeat()
    local myEntry = PlayerCache[Player]
    local char = Player.Character
    local hum = (myEntry and myEntry.hum and myEntry.hum.Parent == char and myEntry.hum) or (char and char:FindFirstChildOfClass("Humanoid"))
    local seat = hum and hum.SeatPart
    if seat and seat:IsA("BasePart") then
        local myVeh = getVehicleModelFromPart(seat, char)
        if myVeh then
            return myVeh, seat
        end
    end
    -- Fallback 1: custom welded minigun / gunner / turret / submarine / ship seats where SeatPart may be nil
    local root = (myEntry and myEntry.root and myEntry.root.Parent == char and myEntry.root) or (char and char:FindFirstChild("HumanoidRootPart"))
    if root then
        local okW, rootPart = pcall(root.GetRootPart, root)
        if okW and rootPart and rootPart ~= root and not rootPart:IsDescendantOf(char) then
            local myVeh = getVehicleModelFromPart(rootPart, char)
            if myVeh then
                return myVeh, rootPart
            end
        end
    end
    -- Fallback 2: camera-controlled remote turrets, submarine periscopes, drones, AC-130 gunship optics, ship turrets
    local cam = workspace.CurrentCamera
    local subj = cam and cam.CameraSubject
    if subj and subj:IsA("BasePart") and (not char or not subj:IsDescendantOf(char)) then
        local camVeh = getVehicleModelFromPart(subj, char)
        if camVeh then
            return camVeh, subj
        end
    end
    return nil, nil
end

local function getLocalVehicleClass(myVeh, mySeat)
    if not (myVeh and myVeh.Parent) then
        return nil, false
    end
    local pName = (myVeh.Parent and myVeh.Parent.Name or ""):lower()
    local mName = myVeh.Name:lower()
    local sName = (mySeat and mySeat.Name or ""):lower()
    local isGunnerSeat = sName:find("gunner", 1, true) ~= nil
        or sName:find("turret", 1, true) ~= nil
        or sName:find("minigun", 1, true) ~= nil
        or sName:find("copilot", 1, true) ~= nil
        or sName:find("weapon", 1, true) ~= nil
        or sName:find("passenger", 1, true) ~= nil

    if pName:find("heli", 1, true) or pName:find("plane", 1, true) or pName:find("jet", 1, true)
        or pName:find("aircraft", 1, true) or pName:find("gunship", 1, true) or pName:find("drone", 1, true)
        or mName:find("heli", 1, true) or mName:find("apache", 1, true) or mName:find("viper", 1, true)
        or mName:find("chinook", 1, true) or mName:find("hind", 1, true) or mName:find("blackhawk", 1, true)
        or mName:find("littlebird", 1, true) or mName:find("huey", 1, true) or mName:find("cheyenne", 1, true)
        or mName:find("osprey", 1, true) or mName:find("comanche", 1, true) or mName:find("havoc", 1, true)
        or mName:find("eurocopter", 1, true) or mName:find("super stallion", 1, true) or mName:find("valkyrie", 1, true)
        or mName:find("mi-", 1, true) or mName:find("ka-", 1, true) or mName:find("ah-", 1, true) or mName:find("uh-", 1, true)
        or mName:find("ch-", 1, true) or mName:find("v-22", 1, true) or mName:find("mq-", 1, true)
        or mName:find("jet", 1, true) or mName:find("plane", 1, true) or mName:find("f-14", 1, true)
        or mName:find("f-15", 1, true) or mName:find("f-16", 1, true) or mName:find("f-18", 1, true)
        or mName:find("f-22", 1, true) or mName:find("f-35", 1, true) or mName:find("f-4", 1, true)
        or mName:find("su-", 1, true) or mName:find("mig", 1, true) or mName:find("gripen", 1, true)
        or mName:find("eurofighter", 1, true) or mName:find("typhoon", 1, true) or mName:find("rafale", 1, true)
        or mName:find("spitfire", 1, true) or mName:find("mustang", 1, true) or mName:find("stuka", 1, true)
        or mName:find("a-10", 1, true) or mName:find("harrier", 1, true) or mName:find("bomber", 1, true)
        or mName:find("raider", 1, true) or mName:find("b-2", 1, true) or mName:find("b-29", 1, true)
        or mName:find("ac-130", 1, true) or mName:find("gunship", 1, true) or mName:find("drone", 1, true) then
        return "Aircraft", isGunnerSeat
    end

    if pName:find("sub", 1, true) or pName:find("boat", 1, true) or pName:find("ship", 1, true)
        or pName:find("naval", 1, true) or pName:find("hover", 1, true)
        or mName:find("sub", 1, true) or mName:find("ship", 1, true)
        or mName:find("boat", 1, true) or mName:find("destroyer", 1, true) or mName:find("zumwalt", 1, true)
        or mName:find("u-boat", 1, true) or mName:find("patrol", 1, true) or mName:find("corvette", 1, true)
        or mName:find("frigate", 1, true) or mName:find("carrier", 1, true) or mName:find("battleship", 1, true)
        or mName:find("cruiser", 1, true) or mName:find("los angeles", 1, true) or mName:find("ohio", 1, true)
        or mName:find("virginia", 1, true) or mName:find("akula", 1, true) or mName:find("hovercraft", 1, true)
        or mName:find("lcac", 1, true) or mName:find("pg-", 1, true) or mName:find("uss", 1, true) then
        return "Naval", isGunnerSeat
    end

    return "Ground", isGunnerSeat
end

local cachedTycoonTurrets = {}
local lastTycoonTurretScan = -100

local function isTurretOrMinigunModelName(nl)
    if nl:find("door", 1, true) or nl:find("hatch", 1, true) or nl:find("camera", 1, true)
        or nl:find("shield", 1, true) or nl:find("panel", 1, true) or nl:find("start", 1, true)
        or nl:find("wall", 1, true) or nl:find("gate", 1, true) or nl:find("fence", 1, true)
        or nl:find("button", 1, true) or nl:find("pad", 1, true) then
        return false
    end
    return nl:find("minigun", 1, true) ~= nil or nl:find("turret", 1, true) ~= nil
        or nl:find("cram", 1, true) ~= nil or nl:find("c-ram", 1, true) ~= nil
        or nl:find("c_ram", 1, true) ~= nil or nl:find("ciws", 1, true) ~= nil
        or nl:find("phalanx", 1, true) ~= nil or nl:find("air defense", 1, true) ~= nil
        or nl:find("artillery", 1, true) ~= nil or nl:find("anti-air", 1, true) ~= nil
        or nl:find("antiair", 1, true) ~= nil or nl:find("aa gun", 1, true) ~= nil
        or nl:find("aa ", 1, true) ~= nil or nl:find("cannon", 1, true) ~= nil
        or nl:find("patriot", 1, true) ~= nil or nl:find("flak", 1, true) ~= nil
        or nl:find("bunker gun", 1, true) ~= nil or nl:find("sentry", 1, true) ~= nil
        or nl:find("sam ", 1, true) ~= nil or nl == "sam"
end

local function getLocalTycoonModel()
    local tycRoot = workspace:FindFirstChild("Tycoon")
    local tycoons = (tycRoot and tycRoot:FindFirstChild("Tycoons")) or workspace:FindFirstChild("Tycoons")
    if not tycoons then return nil end
    local teamName = Player.Team and Player.Team.Name or nil
    for _, tycoon in ipairs(tycoons:GetChildren()) do
        local ownerVal = tycoon:FindFirstChild("Owner")
        if ownerVal then
            if ownerVal:IsA("ObjectValue") and ownerVal.Value == Player then
                return tycoon
            elseif ownerVal:IsA("StringValue") and (ownerVal.Value == Player.Name or ownerVal.Value == Player.DisplayName) then
                return tycoon
            elseif ownerVal:IsA("IntValue") and ownerVal.Value == Player.UserId then
                return tycoon
            end
        end
        if teamName and tycoon.Name == teamName then
            return tycoon
        end
    end
    return nil
end

local function getLocalTycoonTurrets(forceFresh)
    local now = M.clock()
    if (not forceFresh) and (now - lastTycoonTurretScan) < 2.0 then
        return cachedTycoonTurrets
    end
    lastTycoonTurretScan = now
    local found, seen = {}, {}
    local function scanContainer(root, depth)
        if not root or depth > 2 then return end
        for _, ch in ipairs(root:GetChildren()) do
            if ch:IsA("Model") or ch:IsA("Folder") then
                if not seen[ch] and isTurretOrMinigunModelName(ch.Name:lower()) then
                    seen[ch] = true
                    found[#found + 1] = ch
                elseif ch:IsA("Folder") and depth < 2 then
                    scanContainer(ch, depth + 1)
                end
            end
        end
    end
    local myTycoon = getLocalTycoonModel()
    if myTycoon then
        scanContainer(myTycoon:FindFirstChild("PurchasedObjects"), 0)
        scanContainer(myTycoon:FindFirstChild("Essentials"), 0)
    end
    cachedTycoonTurrets = found
    return found
end

local function isPointOverHubWindow(x, y)
    local UI = Runtime.UI
    local frame = UI and UI.Main
    if not (frame and frame.Visible and not Config.Minimized) then
        return false
    end
    local pos = frame.AbsolutePosition
    local sz = frame.AbsoluteSize
    return x >= pos.X and x <= (pos.X + sz.X) and y >= (pos.Y - 36) and y <= (pos.Y + sz.Y + 36)
end

local function isNearCenterOrCursor(cam, x, y)
    local center1 = Vector2.zero
    local vp = cam.ViewportSize
    local center2 = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
    local mouseLoc = UIS:GetMouseLocation()
    if UIS.TouchEnabled or UIS.MouseBehavior == Enum.MouseBehavior.LockCenter then
        center1 = center2
    else
        center1 = mouseLoc
    end
    local inset = Vector2.zero
    pcall(function()
        if GuiService then
            inset = GuiService:GetGuiInset()
        end
    end)
    local center3 = mouseLoc - inset
    for _, c in ipairs({center1, center2, mouseLoc, center3}) do
        local dx, dy = x - c.X, y - c.Y
        if (dx * dx + dy * dy) <= 7225 then
            return true
        end
    end
    return false
end

local function isWindowOrPassPart(inst, inEnemyVeh)
    if not inst or not inst:IsA("BasePart") then
        return false
    end
    if inst:IsA("Seat") or inst:IsA("VehicleSeat") then
        return true
    end
    if isActiveBaseShieldBarrier(inst) then
        return false
    end
    if inst.Material == Enum.Material.ForceField then
        return true
    end
    local p = inst.Parent
    if p and (p:IsA("Accessory") or p:IsA("Tool")) then
        return true
    end
    if inst:GetAttribute("BulletPassthrough") == true then
        return true
    end
    local n = inst.Name:lower()
    if n:find("window", 1, true) or n:find("glass", 1, true) or n:find("windshield", 1, true) or n:find("windscreen", 1, true) or n:find("canopy", 1, true) or n:find("visor", 1, true)
        or n == "water" or n:find("waterplane", 1, true) or n:find("watersurface", 1, true) or n:find("ocean", 1, true) or n:find("sea", 1, true) then
        return true
    end
    if inst.Material == Enum.Material.Glass then
        return true
    end
    local tr = inst.Transparency
    if tr >= 0.15 and tr <= 0.95 then
        if inst.Material ~= Enum.Material.Neon and (inEnemyVeh or inst.Material == Enum.Material.SmoothPlastic or inst.Material == Enum.Material.Plastic or not inst.CanCollide or M.min(inst.Size.X, inst.Size.Y, inst.Size.Z) <= 2.5) then
            return true
        end
    end
    if not inst.CanCollide and tr > 0.95 then
        if n:find("hitbox", 1, true) or n:find("armor", 1, true) or n:find("hull", 1, true) or n:find("shield", 1, true) then
            return false
        end
        return not inEnemyVeh
    end
    return false
end

do
    -- CLEAN VEHICLE / TANK / HELI / PLANE / SHIP / SUBMARINE / MINIGUN MOD ENGINE (v20)
    -- Strictly Fire Rate, Bullet Speed & Max Range. 100% real damage, 100% reversible, zero gun/item code.

    -- First: restore & wipe any vaults left behind by earlier script versions in the same server
    for _, oldVaultKey in ipairs({
        "__YUI_GUNMODS_VAULTS",
        "__YUI_VEHMODS_VAULTS_V17",
        "__YUI_VEHMODS_VAULTS_V19",
    }) do
        local ov = Env[oldVaultKey]
        if type(ov) == "table" then
            if type(ov.TableVault) == "table" then
                for tbl, keys in pairs(ov.TableVault) do
                    if type(tbl) == "table" and type(keys) == "table" then
                        for k, rec in pairs(keys) do
                            if type(rec) == "table" and rec.orig ~= nil then
                                pcall(function() tbl[k] = rec.orig end)
                            end
                        end
                    end
                end
            end
            if type(ov.ValueVault) == "table" then
                for valObj, rec in pairs(ov.ValueVault) do
                    if type(rec) == "table" and rec.orig ~= nil then
                        pcall(function() if valObj and valObj.Parent then valObj.Value = rec.orig end end)
                    end
                end
            end
            if type(ov.AttrVault) == "table" then
                for inst, attrs in pairs(ov.AttrVault) do
                    if inst and inst.Parent and type(attrs) == "table" then
                        for attrName, rec in pairs(attrs) do
                            if type(rec) == "table" and rec.orig ~= nil then
                                pcall(inst.SetAttribute, inst, attrName, rec.orig)
                            end
                        end
                    end
                end
            end
            Env[oldVaultKey] = nil
        end
    end

    local vaults = Env.__YUI_VEHMODS_VAULTS_V20
    if type(vaults) ~= "table" then
        vaults = {
            TableVault = {}, -- Strong map so GC can NEVER drop an original value before revert
            ValueVault = {},
            AttrVault  = {},
        }
        Env.__YUI_VEHMODS_VAULTS_V20 = vaults
    end
    local TableVault = vaults.TableVault
    local ValueVault = vaults.ValueVault
    local AttrVault  = vaults.AttrVault

    local WeaponTablesSet = setmetatable({}, {__mode = "k"})
    local WeaponTablesList = {} -- entries: {tbl = t, wKind = "explosive"|"mg"|"rocket", veh = model, origSpeed = num|nil}
    local VehWeaponProfiles = setmetatable({}, {__mode = "k"}) -- vehModel -> list of {wKind, origSpeed}
    local watcherConns = {}
    local vehModOpGen = 0
    local ModStats = {tablesTracked = 0, keysPatched = 0, gcTables = 0, acCalls = 0, acSilent = 0, sanitizedSends = 0}
    local TurretStockStats = setmetatable({}, {__mode = "k"}) -- turretModel/moduleParent -> {FireRate=orig, BulletSpeed=orig, ...}
    local StrykerSkippedTables = setmetatable({}, {__mode = "k"}) -- NEVER touch Fire Rate on any Stryker!
    GunMods.Stats = ModStats
    GunMods.TableVault = TableVault
    GunMods.TurretStockStats = TurretStockStats
    GunMods.RecentRemotes = {}
    GunMods.SanitizedRemotes = {}
    GunMods.LastTurretAimSig = nil

    local function describeTableKeysShort(tbl)
        local keys = {}
        local n = 0
        for k, v in pairs(tbl) do
            n += 1
            if n > 8 then keys[#keys + 1] = "..."; break end
            local tv = typeof(v)
            if tv == "Instance" then
                keys[#keys + 1] = tostring(k) .. "=" .. v.Name
            elseif tv == "number" or tv == "boolean" then
                keys[#keys + 1] = tostring(k) .. "=" .. tostring(v)
            elseif tv == "string" then
                keys[#keys + 1] = tostring(k) .. "=" .. v:sub(1, 12)
            else
                keys[#keys + 1] = tostring(k) .. ":" .. tv
            end
        end
        return "{" .. table.concat(keys, ",") .. "}"
    end

    function GunMods.logRemoteCall(rName, method, args, nArgs)
        local rl = tostring(rName or ""):lower()
        if rl == "" then return end
        if rl:find("move", 1, true) or rl:find("tilt", 1, true) or rl:find("look", 1, true)
            or rl:find("steer", 1, true) or rl:find("chat", 1, true) or rl:find("ping", 1, true)
            or rl:find("sync", 1, true) or rl:find("step", 1, true) or rl:find("anim", 1, true)
            or rl:find("sound", 1, true) or rl:find("audio", 1, true) or rl:find("horn", 1, true) then
            return
        end
        if not (rl:find("fire", 1, true) or rl:find("bullet", 1, true) or rl:find("turret", 1, true)
            or rl:find("hit", 1, true) or rl:find("dmg", 1, true) or rl:find("damage", 1, true)
            or rl:find("shoot", 1, true) or rl:find("rocket", 1, true) or rl:find("missile", 1, true)
            or rl:find("cram", 1, true) or rl:find("cannon", 1, true) or rl:find("gun", 1, true)
            or rl:find("explod", 1, true) or rl:find("shell", 1, true) or rl:find("weapon", 1, true)
            or rl:find("overheat", 1, true) or rl:find("cool", 1, true) or rl:find("wire", 1, true)
            or rl:find("cast", 1, true) or rl:find("proj", 1, true) or rl:find("reload", 1, true)) then
            return
        end
        local parts = {}
        for i = 1, M.min(nArgs or 0, 6) do
            local v = args[i]
            local tv = typeof(v)
            if tv == "Instance" then
                parts[#parts + 1] = v.ClassName .. ":" .. v.Name
            elseif tv == "table" then
                parts[#parts + 1] = "tbl" .. describeTableKeysShort(v)
            elseif tv == "number" or tv == "boolean" or tv == "string" then
                parts[#parts + 1] = tostring(v):sub(1, 24)
            else
                parts[#parts + 1] = tv
            end
        end
        local rec = M.fmtStr("%s:%s(%s)", tostring(rName), tostring(method), table.concat(parts, ", "))
        -- Keep noisy TurretAim out of the 10-slot combat log so real bullet/rocket/hit remotes stay visible!
        if rl == "turretaim" or rl:find("turretaim", 1, true) then
            GunMods.LastTurretAimSig = rec
            return
        end
        local log = GunMods.RecentRemotes
        if log[#log] ~= rec then
            log[#log + 1] = rec
            if #log > 12 then
                table.remove(log, 1)
            end
        end
    end

    local STOCK_STAT_KEYS = {
        "FireRate", "BulletSpeed", "velocity", "BulletDrop", "BulletSpread",
        "OverheatIncrement", "OverheatCount", "CooldownTime", "RegenDelay",
        "RPM", "ShotsPerSecond", "FireDelay", "FireCooldown",
    }

    local function captureTurretStockFromTable(ownerModel, tbl)
        if not (ownerModel and type(tbl) == "table") then return nil end
        local existing = TurretStockStats[ownerModel]
        if existing and existing.FireRate ~= nil then
            return existing
        end
        local bv = TableVault[tbl]
        local st = existing or {}
        local any = false
        for _, k in ipairs(STOCK_STAT_KEYS) do
            local origV = (bv and bv[k] and bv[k].orig ~= nil) and bv[k].orig or rawget(tbl, k)
            if type(origV) == "number" and origV > 0 and st[k] == nil then
                st[k] = origV
                any = true
            end
        end
        if any then
            TurretStockStats[ownerModel] = st
            return st
        end
        return existing
    end

    -- Safe non-namecall precacher: called when entering a vehicle or scanning base turrets (NEVER inside __namecall!)
    local PrecachedVehicles = setmetatable({}, {__mode = "k"})
    -- Capture stock stats ONLY on exact turret model (modInst.Parent) — NEVER parent p2 (prevents cross-turret stat mismatch!)
    local function captureTurretHierarchyStock(modInst, tbl, _rootModel)
        if not (modInst and type(tbl) == "table") then return end
        local p1 = modInst.Parent
        if p1 and p1 ~= workspace then
            captureTurretStockFromTable(p1, tbl)
        end
    end

    function GunMods.precacheVehicleStock(rootModel)
        if typeof(rootModel) ~= "Instance" or not rootModel.Parent or PrecachedVehicles[rootModel] then
            return
        end
        PrecachedVehicles[rootModel] = true
        for _, d in ipairs(rootModel:GetDescendants()) do
            if d:IsA("ModuleScript") then
                local dn = d.Name:lower()
                if dn == "settings" or dn == "rocketsettings" or dn:find("settings", 1, true) then
                    local okR, tbl = pcall(require, d)
                    if okR and type(tbl) == "table" then
                        captureTurretHierarchyStock(d, tbl, rootModel)
                    end
                end
            end
        end
    end

    -- Pure-Lua O(1) lookup ONLY (safe inside __namecall: ZERO Roblox method calls, ZERO require!)
    function GunMods.getTurretStockStats(turretInst)
        if turretInst == nil then return nil end
        return TurretStockStats[turretInst]
    end

    local function cloneAndRestoreTableWithStock(tbl, stockMap, depth)
        local clone = nil
        local changed = false
        local function ensureClone()
            if not clone then
                clone = {}
                for tk, tv in pairs(tbl) do clone[tk] = tv end
            end
        end

        -- 1. Restore any TableVault-tracked originals
        local bv = TableVault[tbl]
        if bv then
            for rk, rec in pairs(bv) do
                if rec and rec.orig ~= nil and rawget(tbl, rk) ~= rec.orig then
                    ensureClone()
                    clone[rk] = rec.orig
                    changed = true
                end
            end
        end

        -- 2. Restore by turret stock stats (catches freshly constructed/cloned tables like RegisterTurretHit arg5!)
        if stockMap then
            for sk, sv in pairs(stockMap) do
                local cur = rawget(tbl, sk)
                if type(cur) == "number" and M.abs(cur - sv) > 1e-4 then
                    ensureClone()
                    clone[sk] = sv
                    changed = true
                end
            end
        end

        -- 3. Recurse 1 level into nested tables
        if depth < 1 then
            for tk, tv in pairs(tbl) do
                if type(tv) == "table" then
                    local rep, ch = cloneAndRestoreTableWithStock(tv, stockMap, depth + 1)
                    if ch then
                        ensureClone()
                        clone[tk] = rep
                        changed = true
                    end
                end
            end
        end

        return changed and clone or tbl, changed
    end

    -- Exact-turret pure-Lua remote table sanitizer (ZERO Roblox method calls — 100% safe inside __namecall!).
    -- Restores arg5.FireRate / BulletSpeed / BulletDrop / BulletSpread ONLY for the exact turret model (args[1])!
    function GunMods.sanitizeRemoteArgs(args, nArgs, rName)
        if nArgs <= 0 then return false end
        local rl = type(rName) == "string" and rName:lower() or ""
        local stockMap = nil
        if rl == "registerturrethit" or rl == "turrethit" or rl:find("registerturrethit", 1, true) then
            local tInst = args[1]
            if tInst ~= nil then
                stockMap = TurretStockStats[tInst]
            end
        else
            for i = 1, M.min(nArgs, 3) do
                local a = args[i]
                if a ~= nil and TurretStockStats[a] then
                    stockMap = TurretStockStats[a]
                    break
                end
            end
        end

        if not stockMap and not GunMods.hasAnyMod() and next(TableVault) == nil then
            return false
        end

        local changed = false
        for i = 1, M.min(nArgs, 8) do
            local v = args[i]
            if type(v) == "table" then
                local rep, ch = cloneAndRestoreTableWithStock(v, stockMap, 0)
                if ch then
                    args[i] = rep
                    changed = true
                end
            end
        end
        if changed then
            ModStats.sanitizedSends += 1
            if rName then
                GunMods.SanitizedRemotes[rName] = (GunMods.SanitizedRemotes[rName] or 0) + 1
            end
        end
        return changed
    end

    local VEHICLE_WS_LIST = {
        "Tank Workspace", "Vehicle Workspace", "Helicopter Workspace", "Plane Workspace",
        "Boat Workspace", "Submarine Workspace", "Hovercraft Workspace", "Gunship Workspace",
        "Drone Workspace", "RC Workspace", "Jet Workspace", "Ship Workspace", "Heli Workspace",
        "Naval Workspace", "Aircraft Workspace", "Turret Workspace",
    }

    local RPM_KEY_SET = {
        rpm = true, roundsperminute = true, fireraterpm = true,
    }

    local SPS_KEY_SET = {
        shotspersecond = true,
    }

    local RATE_KEY_SET = {
        firerate = true, shootrate = true, rateoffire = true, rof = true,
        turretfirerate = true, cannonfirerate = true, rocketfirerate = true,
        minigunfirerate = true, cyclerate = true,
    }

    local DELAY_KEY_SET = {
        firecooldown = true, shootcooldown = true, firedelay = true,
        shotdelay = true, shootdelay = true, firetime = true, shoottime = true,
        timebetweenshots = true, delaybetweenshots = true, fireinterval = true,
        shotcooldown = true, rocketcooldown = true, rocketdelay = true,
        missilecooldown = true, missiledelay = true, cannoncooldown = true,
        cannondelay = true, turretcooldown = true, turretdelay = true,
        torpedocooldown = true, torpedodelay = true, bombcooldown = true,
        bombdelay = true, barragecooldown = true, salvocooldown = true,
        burstcooldown = true, burstdelay = true,
    }

    local function isStrykerName(name)
        if type(name) ~= "string" or name == "" then return false end
        local nl = name:lower()
        return nl:find("stryker", 1, true) ~= nil or nl:find("shorad", 1, true) ~= nil
    end

    local function isStrykerInstance(inst)
        local cur = inst
        for _ = 1, 7 do
            if typeof(cur) ~= "Instance" or cur == workspace or cur == game then break end
            if isStrykerName(cur.Name) then return true end
            cur = cur.Parent
        end
        return false
    end

    local function isStrykerWeaponTable(tbl, inst, ownerVeh)
        if type(tbl) ~= "table" then return false end
        if StrykerSkippedTables[tbl] then return true end
        if isStrykerInstance(ownerVeh) or isStrykerInstance(inst) then
            StrykerSkippedTables[tbl] = true
            return true
        end
        -- Signature safeguard for getgc(true) tables belonging to Stryker M-SHORAD
        local trig = rawget(tbl, "Trigger")
        if type(trig) == "table" and rawget(trig, 1) == "Mid Turret" then
            StrykerSkippedTables[tbl] = true
            return true
        end
        local rn = rawget(tbl, "RocketName")
        local tmd = rawget(tbl, "TargetMaxDistance")
        if (rn == "Air" and tmd == 2500) or (rn == "Ground" and tmd == 2000 and rawget(tbl, "WireGuided") == true) then
            StrykerSkippedTables[tbl] = true
            return true
        end
        local ohc = rawget(tbl, "OverheatCount")
        local ohi = rawget(tbl, "OverheatIncrement")
        local bs = rawget(tbl, "BulletSpeed")
        if ohc == 80 and ohi == 0.3 and (bs == 2000 or bs == 1800) then
            StrykerSkippedTables[tbl] = true
            return true
        end
        return false
    end

    function GunMods.getFireRates()
        if not Config.GunFireRateEnabled then
            return nil, nil, nil
        end
        local raw = tonumber(Config.GunFireRateValue)
        if raw == nil or raw ~= raw then raw = 2400 end
        local rpm, sps, delay
        if raw == M.huge or raw >= 6000 or raw <= 0 then
            rpm = 6000
            sps = rpm / 60
            delay = 60 / rpm
        elseif raw < 1 then
            delay = M.max(0.01, raw)
            sps = 1 / delay
            rpm = 60 / delay
        else
            rpm = M.clamp(raw, 1, 6000)
            sps = rpm / 60
            delay = 60 / rpm
        end
        return rpm, sps, delay
    end

    -- Bullet Speed mod removed cleanly

    local function ensureVehicleWeaponProfiles(myVeh)
        if not (myVeh and myVeh.Parent) then return nil end
        local profiles = VehWeaponProfiles[myVeh]
        if type(profiles) == "table" and #profiles > 0 then
            return profiles
        end
        profiles = {}
        VehWeaponProfiles[myVeh] = profiles
        for _, d in ipairs(myVeh:GetDescendants()) do
            if d:IsA("ModuleScript") then
                local dn = d.Name:lower()
                if dn == "settings" or dn:find("settings", 1, true) or dn:find("rocket", 1, true)
                    or dn:find("missile", 1, true) or dn:find("torpedo", 1, true) or dn:find("turret", 1, true) then
                    local okR, tbl = pcall(require, d)
                    if okR and type(tbl) == "table" then
                        if d.Parent then captureTurretStockFromTable(d.Parent, tbl) end
                        local bv = TableVault[tbl]
                        local spd = (bv and bv.BulletSpeed and bv.BulletSpeed.orig)
                            or (bv and bv.velocity and bv.velocity.orig)
                            or tonumber(rawget(tbl, "BulletSpeed"))
                            or tonumber(rawget(tbl, "velocity"))
                            or tonumber(rawget(tbl, "RocketSpeed"))
                            or tonumber(rawget(tbl, "MissileSpeed"))
                            or tonumber(rawget(tbl, "TorpedoSpeed"))
                        if spd and spd > 50 then
                            local isRocket = (rawget(tbl, "RocketAmount") ~= nil)
                                or (rawget(tbl, "WireGuided") ~= nil)
                                or (rawget(tbl, "MissileAmount") ~= nil)
                                or (rawget(tbl, "TorpedoAmount") ~= nil)
                                or (dn:find("rocket", 1, true) ~= nil)
                                or (dn:find("missile", 1, true) ~= nil)
                                or (dn:find("torpedo", 1, true) ~= nil)
                            local drop = (bv and bv.BulletDrop and bv.BulletDrop.orig) or tonumber(rawget(tbl, "BulletDrop")) or 0.025
                            local rawGrav = rawget(tbl, "gravity") or rawget(tbl, "Gravity")
                            local gravVec = Vector3.zero
                            if typeof(rawGrav) == "Vector3" then
                                gravVec = rawGrav
                            elseif type(rawGrav) == "number" and rawGrav ~= 0 then
                                gravVec = Vector3.new(0, -M.abs(rawGrav), 0)
                            end
                            local maxRange = tonumber(rawget(tbl, "Distance")) or tonumber(rawget(tbl, "Range")) or 3500
                            local turnSpd = tonumber(rawget(tbl, "WireTurnSpeed")) or tonumber(rawget(tbl, "TurnSpeed")) or 80
                            profiles[#profiles + 1] = {
                                tbl = tbl,
                                inst = d,
                                parent = d.Parent,
                                wKind = isRocket and "rocket" or "gun",
                                origSpeed = spd,
                                drop = drop,
                                gravity = gravVec,
                                wireGuided = (rawget(tbl, "WireGuided") == true),
                                lockRequired = (rawget(tbl, "LockOnRequired") == true),
                                turnSpeed = turnSpd,
                                maxRange = maxRange,
                            }
                        end
                    end
                end
            end
        end
        return profiles
    end

    function GunMods.getVehicleBaseSpeed(myVeh, mySeat)
        local profiles = ensureVehicleWeaponProfiles(myVeh)
        if not (type(profiles) == "table" and #profiles > 0) then
            return 2200, 0.025, 3500
        end
        local seatParent = mySeat and mySeat.Parent or nil
        local bestGun, fallbackGun, bestAny = nil, nil, nil
        for i = 1, #profiles do
            local pr = profiles[i]
            if pr.origSpeed and pr.origSpeed > 50 then
                bestAny = bestAny or pr
                if pr.wKind ~= "rocket" then
                    if seatParent and pr.parent and (pr.parent == seatParent or pr.parent:IsDescendantOf(seatParent) or seatParent:IsDescendantOf(pr.parent)) then
                        bestGun = pr
                        break
                    end
                    fallbackGun = fallbackGun or pr
                end
            end
        end
        local pick = bestGun or fallbackGun or bestAny
        if pick then
            local curSpd = tonumber(rawget(pick.tbl, "BulletSpeed")) or tonumber(rawget(pick.tbl, "velocity")) or pick.origSpeed
            local curDrop = tonumber(rawget(pick.tbl, "BulletDrop")) or pick.drop or 0.025
            return curSpd, curDrop, pick.maxRange or 3500
        end
        return 2200, 0.025, 3500
    end

    local RocketTurnVault = setmetatable({}, {__mode = "k"})
    function GunMods.boostGuidedMissileTurnSpeed(myVeh, enable)
        if not enable then
            for tbl, rec in pairs(RocketTurnVault) do
                if type(tbl) == "table" and type(rec) == "table" then
                    for k, origV in pairs(rec) do
                        pcall(function() tbl[k] = origV end)
                    end
                end
                RocketTurnVault[tbl] = nil
            end
            return
        end
        if not (myVeh and myVeh.Parent) then return end
        local profiles = ensureVehicleWeaponProfiles(myVeh)
        if type(profiles) ~= "table" then return end
        for i = 1, #profiles do
            local pr = profiles[i]
            if pr and pr.wKind == "rocket" and type(pr.tbl) == "table" then
                local tbl = pr.tbl
                if table and table.isfrozen and table.isfrozen(tbl) then
                    if setreadonly then pcall(setreadonly, tbl, false) end
                end
                if not (table and table.isfrozen and table.isfrozen(tbl)) then
                local bak = RocketTurnVault[tbl]
                for _, tk in ipairs({"WireTurnSpeed", "TurnSpeed"}) do
                    local cur = rawget(tbl, tk)
                    if type(cur) == "number" and cur > 0 and cur < 500 then
                        if not bak then bak = {}; RocketTurnVault[tbl] = bak end
                        if bak[tk] == nil then bak[tk] = cur end
                        pcall(function() tbl[tk] = 500 end)
                    end
                end
                local tmd = rawget(tbl, "TargetMaxDistance")
                if type(tmd) == "number" and tmd > 0 and tmd < 4000 then
                    if not bak then bak = {}; RocketTurnVault[tbl] = bak end
                    if bak.TargetMaxDistance == nil then bak.TargetMaxDistance = tmd end
                    pcall(function() tbl.TargetMaxDistance = 4000 end)
                end
                end
            end
        end
    end

    function GunMods.getVehicleRocketProfile(myVeh, preferWire, podHint)
        local profiles = ensureVehicleWeaponProfiles(myVeh)
        local pick = nil
        if type(profiles) == "table" then
            if podHint then
                local hintLow = (type(podHint) == "string") and podHint:lower() or nil
                for i = 1, #profiles do
                    local pr = profiles[i]
                    if pr.wKind == "rocket" then
                        local pNameLow = (pr.parent and pr.parent.Name:lower()) or ""
                        local rNameLow = tostring(rawget(pr.tbl, "RocketName") or ""):lower()
                        if (typeof(podHint) == "Instance" and pr.parent and (pr.parent == podHint or pr.parent:IsDescendantOf(podHint) or podHint:IsDescendantOf(pr.parent)))
                            or (hintLow and (pNameLow == hintLow or pNameLow:find(hintLow, 1, true) or hintLow:find(pNameLow, 1, true) or (rNameLow ~= "" and rNameLow == hintLow))) then
                            pick = pr
                            break
                        end
                    end
                end
            end
            if not pick then
                for i = 1, #profiles do
                    local pr = profiles[i]
                    if pr.wKind == "rocket" then
                        if preferWire and pr.wireGuided then
                            pick = pr
                            break
                        elseif (not preferWire) and pr.lockRequired then
                            pick = pr
                            break
                        elseif not pick then
                            pick = pr
                        end
                    end
                end
            end
        end
        if pick then
            local curSpd = tonumber(rawget(pick.tbl, "velocity"))
                or tonumber(rawget(pick.tbl, "RocketSpeed"))
                or tonumber(rawget(pick.tbl, "MissileSpeed"))
                or tonumber(rawget(pick.tbl, "TorpedoSpeed"))
                or pick.origSpeed or 560
            local curTurn = tonumber(rawget(pick.tbl, "WireTurnSpeed")) or tonumber(rawget(pick.tbl, "TurnSpeed")) or pick.turnSpeed or 80
            return curSpd, pick.gravity or Vector3.zero, pick.wireGuided == true, pick.maxRange or 4000, curTurn
        end
        return 560, Vector3.zero, false, 4000, 80
    end

    local function isSafeTable(tbl)
        if type(tbl) ~= "table" then return false end
        if tbl == Config or tbl == DefaultConfig or tbl == Env or tbl == Runtime
            or tbl == OriginalState or tbl == Core or tbl == Visuals or tbl == GunMods
            or tbl == TableVault or tbl == ValueVault or tbl == AttrVault then
            return false
        end
        if table and table.isfrozen and table.isfrozen(tbl) then
            if setreadonly then pcall(setreadonly, tbl, false) end
            if table.isfrozen(tbl) then return false end
        end
        if getrawmetatable then
            local okM, mt = pcall(getrawmetatable, tbl)
            if okM and type(mt) == "table" and (type(rawget(mt, "__newindex")) == "function" or type(rawget(mt, "__index")) == "function") then
                return false
            end
        end
        return true
    end

    local function isNonWeaponVehicleTable(tbl)
        if rawget(tbl, "SkinParts") ~= nil or rawget(tbl, "SkinConfig") ~= nil or rawget(tbl, "IgnoreFaces") ~= nil then
            return true
        end
        if rawget(tbl, "GunList") ~= nil and rawget(tbl, "FireRate") == nil then
            return true
        end
        if rawget(tbl, "YawRight") ~= nil and rawget(tbl, "YawLeft") ~= nil and rawget(tbl, "FireRate") == nil then
            return true
        end
        local c = 0
        for _, k in ipairs({
            "MaxSteer", "Horsepower", "Torque", "WheelRadius", "Suspension", "GearRatios",
            "Throttle", "FinalDrive", "SpringDamping", "WheelDensity", "BrakePower",
            "PitchSpeed", "RollSpeed", "YawSpeed", "Lift", "HoverPower", "RotorSpeed", "StallSpeed"
        }) do
            if rawget(tbl, k) ~= nil then c += 1 end
        end
        return c >= 2
    end

    local function classifyVehicleWeaponKind(tbl, inst)
        if typeof(inst) == "Instance" then
            local nl = inst.Name:lower()
            if nl:find("rocket", 1, true) or nl:find("missile", 1, true) or nl:find("torpedo", 1, true) then
                return "rocket"
            end
        end
        if type(tbl) == "table" then
            if rawget(tbl, "RocketAmount") ~= nil or rawget(tbl, "WireGuided") ~= nil
                or rawget(tbl, "MissileAmount") ~= nil or rawget(tbl, "TorpedoAmount") ~= nil then
                return "rocket"
            end
            if rawget(tbl, "Sequential") == true or rawget(tbl, "BulletSize") ~= nil
                or rawget(tbl, "ExplosionRadius") ~= nil or rawget(tbl, "ExpRadius") ~= nil
                or rawget(tbl, "SplashDamage") ~= nil then
                return "explosive"
            end
            local ds = rawget(tbl, "DamageSettings")
            if type(ds) == "table" and (rawget(ds, "BaseShield") ~= nil or (tonumber(rawget(ds, "Tank")) or 0) >= 20) then
                return "explosive"
            end
        end
        return "mg"
    end

    local function isVehicleWeaponModuleScript(inst)
        if not (inst and inst:IsA("ModuleScript")) then return false end
        local nl = inst.Name:lower()
        if nl == "skins" or nl == "tankconfig" or nl == "constraints" or nl == "chassis"
            or nl:find("skin", 1, true) or nl:find("sound", 1, true) or nl:find("anim", 1, true)
            or nl:find("flight", 1, true) or nl:find("physics", 1, true) or nl:find("camera", 1, true)
            or nl:find("handler", 1, true) or nl:find("controller", 1, true) or nl:find("client", 1, true)
            or nl:find("server", 1, true) or nl:find("system", 1, true) or nl:find("redux", 1, true)
            or nl:find("gamepass", 1, true) or nl:find("shop", 1, true) or nl:find("purchase", 1, true)
            or nl:find("visual", 1, true) or nl:find("effect", 1, true) or nl:find("fx", 1, true) then
            return false
        end
        return nl == "settings" or nl == "config" or nl == "configuration" or nl == "stats"
            or nl:find("settings", 1, true) ~= nil or nl:find("config", 1, true) ~= nil
            or nl:find("rocket", 1, true) ~= nil or nl:find("missile", 1, true) ~= nil
            or nl:find("torpedo", 1, true) ~= nil or nl:find("turret", 1, true) ~= nil
            or nl:find("minigun", 1, true) ~= nil or nl:find("cannon", 1, true) ~= nil
            or nl:find("weapon", 1, true) ~= nil or nl:find("gun", 1, true) ~= nil
            or nl:find("bomb", 1, true) ~= nil or nl:find("cram", 1, true) ~= nil
            or nl:find("ciws", 1, true) ~= nil or nl:find("phalanx", 1, true) ~= nil
    end

    local function classifyVehicleModKey(rawKey, wKind)
        if type(rawKey) ~= "string" or rawKey == "" then return nil, nil end
        local kl = rawKey:lower():gsub("_", "")
        if kl:find("accuracy", 1, true) or kl:find("recovery", 1, true) or kl:find("decay", 1, true)
            or kl:find("damp", 1, true) or kl:find("sound", 1, true) or kl:find("audio", 1, true)
            or kl:find("anim", 1, true) or kl:find("cost", 1, true) or kl:find("price", 1, true)
            or kl:find("walkspeed", 1, true) or kl:find("jumppower", 1, true) or kl:find("maxspeed", 1, true)
            or kl:find("turnspeed", 1, true) or kl:find("flyspeed", 1, true) or kl:find("angularspeed", 1, true)
            or kl:find("gamepass", 1, true) or kl:find("productid", 1, true) or kl:find("robux", 1, true) then
            return nil, nil
        end
        if kl == "cooldowntime" or kl == "overheatcount" or kl == "overheatincrement" or kl == "regendelay" then
            -- Never mutate overheat/cooldown keys (keeps client & server overheat counters 100% synced!)
            return nil, nil
        elseif kl == "bulletspread" then
            return "firerate", "spread"
        elseif RPM_KEY_SET[kl] then
            return "firerate", "rpm"
        elseif SPS_KEY_SET[kl] then
            return "firerate", "sps"
        elseif RATE_KEY_SET[kl] then
            return "firerate", "rate"
        elseif DELAY_KEY_SET[kl] then
            return "firerate", "delay"
        end
        return nil, nil
    end

    local function computeModdedValue(cat, mode, origVal, wKind)
        if typeof(origVal) ~= "number" or origVal ~= origVal or origVal <= 0 then
            return nil
        end
        if cat == "firerate" then
            if not Config.GunFireRateEnabled then
                return nil
            end
            if mode == "spread" then
                -- Tight laser spread while arg5 sanitization preserves stock table on server
                return 0.02
            end
            local _, _, desiredDelay = GunMods.getFireRates()
            local origDelay, unitKind
            if mode == "delay" then
                origDelay = origVal; unitKind = "delay"
            elseif mode == "sps" then
                origDelay = 1 / origVal; unitKind = "sps"
            elseif mode == "rpm" then
                origDelay = 60 / origVal; unitKind = "rpm"
            else
                if origVal < 1 then
                    origDelay = origVal; unitKind = "delay"
                else
                    origDelay = 60 / origVal; unitKind = "rpm"
                end
            end
            -- Real-Damage Fire Rate Calibration (Stryker 100% skipped, single-shot 100mm/120mm+ skipped!):
            --   • BMPT Terminator 30mm Autocannon & Explosive MGs (wKind == "explosive", < 900 RPM): 1.20x stock RPM (325 -> 390 RPM, 100% real damage!)
            --   • C-RAM / Rotary (>= 900 RPM, e.g. CRAM 1000): 1.25x stock RPM (1000 -> 1250 RPM)
            --   • Multi-Rocket Pods (wKind == "rocket", e.g. BMPT 140): 1.22x stock RPM (140 -> 171 RPM)
            --   • Machine Guns (wKind == "mg", e.g. Coax MG 625, Humvee/Heli/Boat MGs): 2.20x stock RPM (625 -> 1375 RPM)
            local origRpm = 60 / origDelay
            local desiredRpm = 60 / M.max(0.008, desiredDelay)
            local mult
            if wKind == "mg" then
                mult = 2.20
            elseif wKind == "rocket" then
                mult = 1.22
            elseif origRpm >= 900 then
                mult = 1.25
            else
                mult = 1.20
            end
            local maxSafeRpm = origRpm * mult
            local effRpm = M.min(M.max(origRpm, desiredRpm), M.max(origRpm, maxSafeRpm))
            effRpm = M.max(1, M.floor(effRpm + 0.5))
            local effDelay = 60 / effRpm
            if unitKind == "delay" then return effDelay
            elseif unitKind == "sps" then return 1 / effDelay
            else return effRpm end
        end
        return nil
    end

    local MG_ALLOW_KW = {
        "machine gun", "machinegun", "explosive mg", "minigun", "autocannon", "auto cannon",
        "vulcan", "gau", "rotary", "gatling", "c-ram", "cram", "ciws", "phalanx",
        "coax", "coaxial", "50cal", ".50", "20mm", "25mm", "30mm", "35mm", "40mm",
        "aa gun", "flak", "browning", "dshk", "kord", "m134", "m240", "pkt", "mg ", " mg",
    }

    local HEAVY_TANK_CANNON_KW = {
        "75mm", "76mm", "85mm", "88mm", "90mm", "100mm", "105mm", "115mm", "120mm",
        "122mm", "125mm", "128mm", "130mm", "150mm", "152mm", "155mm", "183mm",
        "howitzer", "artillery", "railgun", "main cannon", "tank cannon", "mortar",
    }

    -- Skips ONLY genuine single-shot / single-ammo heavy tank cannons (100mm, 120mm, 125mm, etc.)!
    -- NEVER skips machine guns, explosive machine guns, autocannons, coax MGs, miniguns, C-RAM, or multi-rocket pods!
    local function isSingleShotWeaponTable(tbl, wKind, inst)
        if type(tbl) ~= "table" then return false end
        local bv = TableVault[tbl]
        local function getStockNum(key)
            if bv and bv[key] and type(bv[key].orig) == "number" then
                return bv[key].orig
            end
            local v = rawget(tbl, key)
            return (type(v) == "number") and v or nil
        end

        -- Build module hierarchy name string (e.g. "Explosive MG.Settings" vs "120mm Cannon.Settings")
        local nameChain = ""
        if typeof(inst) == "Instance" then
            local parts = {inst.Name}
            local p1 = inst.Parent
            if p1 and p1 ~= workspace then
                parts[#parts + 1] = p1.Name
                local p2 = p1.Parent
                if p2 and p2 ~= workspace and not isVehicleWorkspaceContainer(p2) then
                    parts[#parts + 1] = p2.Name
                end
            end
            nameChain = (" " .. table.concat(parts, " ") .. " "):lower()
        end

        -- 1. EXPLICIT ALLOWLIST: Machine guns, explosive MGs, autocannons, 20-40mm, miniguns, C-RAM are NEVER skipped!
        if nameChain ~= "" then
            for _, kw in ipairs(MG_ALLOW_KW) do
                if nameChain:find(kw, 1, true) then
                    return false
                end
            end
        end

        -- 2. MULTI-SHOT / HIGH-AMMO ALLOWLIST: Any weapon that fires 3+ shots before overheat/reload is NEVER single-shot!
        local ohCount = getStockNum("OverheatCount")
        local ohInc = getStockNum("OverheatIncrement")
        if ohCount and ohCount >= 3 then
            if (not ohInc) or ohInc <= 0 or (ohCount / ohInc) >= 2.5 then
                return false
            end
        end
        for _, multiKey in ipairs({
            "Ammo", "MaxAmmo", "MagSize", "MagazineSize", "ClipSize",
            "Shells", "MaxShells", "ShotsBeforeReload"
        }) do
            local mv = getStockNum(multiKey)
            if mv ~= nil and mv >= 3 then
                return false
            end
        end
        local rAmt = getStockNum("RocketAmount") or getStockNum("MissileAmount") or 0
        if rAmt >= 2 then
            return false
        end

        -- 3. TRUE SINGLE-SHOT / SINGLE-AMMO TANK CANNON DETECTION:
        if rawget(tbl, "SingleShot") == true or rawget(tbl, "SingleFire") == true or rawget(tbl, "OneShot") == true then
            return true
        end

        -- Explicit 1-shot ammo / 1-shot overheat / 1-shot shell capacity
        for _, capKey in ipairs({
            "Ammo", "MaxAmmo", "MagSize", "MagazineSize", "ClipSize",
            "Shells", "MaxShells", "ShotsBeforeReload", "OverheatCount",
            "RocketAmount", "MissileAmount", "BombAmount", "TorpedoAmount"
        }) do
            local capVal = getStockNum(capKey)
            if capVal ~= nil and capVal > 0 and capVal <= 1.05 then
                return true
            end
        end

        -- Overheat fills 100% on a single shot (e.g. OverheatCount == OverheatIncrement)
        if ohCount and ohInc and ohInc > 0 and (ohCount / ohInc) <= 1.25 then
            return true
        end

        -- Heavy tank cannon caliber/name (100mm, 105mm, 120mm, 125mm, 152mm, 155mm, artillery, howitzer, etc.)
        if nameChain ~= "" then
            for _, kw in ipairs(HEAVY_TANK_CANNON_KW) do
                if nameChain:find(kw, 1, true) then
                    return true
                end
            end
        end

        -- True single-shell tank reload cadence ONLY (<= 35 RPM, i.e. >= 1.71s per single shell like Abrams/T-90/Leopard!)
        -- Note: Explosive machine guns & autocannons fire far faster than 35 RPM and are NEVER caught here!
        local stockRpm = nil
        local fr = getStockNum("FireRate") or getStockNum("RPM") or getStockNum("RoundsPerMinute") or getStockNum("RateOfFire")
        if fr and fr > 0 then
            stockRpm = (fr < 1) and (60 / fr) or fr
        else
            local fd = getStockNum("FireDelay") or getStockNum("FireCooldown") or getStockNum("ShotDelay") or getStockNum("ShootDelay") or getStockNum("CannonCooldown")
            if fd and fd > 0 then
                stockRpm = 60 / fd
            end
        end
        if stockRpm ~= nil and stockRpm <= 35 then
            return true
        end

        return false
    end

    local function patchTable(tbl, wKind, depth, visited, inst, ownerVeh)
        if depth > 2 or not isSafeTable(tbl) or isNonWeaponVehicleTable(tbl) then return end
        visited = visited or {}
        if visited[tbl] then return end
        visited[tbl] = true

        local skipFireRate = isStrykerWeaponTable(tbl, inst, ownerVeh) or isSingleShotWeaponTable(tbl, wKind, inst)

        for k, v in pairs(tbl) do
            if type(k) == "string" and type(v) == "number" then
                local cat, mode = classifyVehicleModKey(k, wKind)
                if cat then
                    local bv = TableVault[tbl]
                    if cat == "firerate" and skipFireRate then
                        -- Guarantee single-shot tank cannons (100mm/120mm/etc.) remain 100% stock
                        if bv and bv[k] and bv[k].orig ~= nil then
                            pcall(function() tbl[k] = bv[k].orig end)
                            bv[k] = nil
                        end
                    else
                        local savedOrig = (bv and bv[k] and bv[k].orig ~= nil) and bv[k].orig or v
                        local newVal = computeModdedValue(cat, mode, savedOrig, wKind)
                        if newVal ~= nil and M.abs(v - newVal) > 1e-4 then
                            if not bv then bv = {}; TableVault[tbl] = bv end
                            if not bv[k] then
                                bv[k] = {cat = cat, orig = v}
                                ModStats.keysPatched += 1
                            end
                            pcall(function() tbl[k] = newVal end)
                        end
                    end
                end
            end
        end
    end

    local function registerAndPatchVehicleModule(inst, ownerVeh)
        local okR, tbl = pcall(require, inst)
        if not (okR and type(tbl) == "table" and isSafeTable(tbl) and not isNonWeaponVehicleTable(tbl)) then
            return
        end
        captureTurretHierarchyStock(inst, tbl, ownerVeh)
        local wKind = classifyVehicleWeaponKind(tbl, inst)
        local hasWeaponKey = false
        for k, v in pairs(tbl) do
            if type(k) == "string" and type(v) == "number" then
                if classifyVehicleModKey(k, wKind) then
                    hasWeaponKey = true
                    break
                end
            end
        end
        if not hasWeaponKey then return end

        local bv = TableVault[tbl]
        local origSpd = (bv and bv.BulletSpeed and bv.BulletSpeed.orig)
            or (bv and bv.velocity and bv.velocity.orig)
            or tonumber(rawget(tbl, "BulletSpeed"))
            or tonumber(rawget(tbl, "velocity"))
        local origDrop = (bv and bv.BulletDrop and bv.BulletDrop.orig) or tonumber(rawget(tbl, "BulletDrop")) or 0.025
        if ownerVeh and origSpd and origSpd > 1 then
            local plist = VehWeaponProfiles[ownerVeh]
            if not plist then plist = {}; VehWeaponProfiles[ownerVeh] = plist end
            local exists = false
            for i = 1, #plist do
                if plist[i].tbl == tbl then exists = true; break end
            end
            if not exists then
                plist[#plist + 1] = {tbl = tbl, wKind = wKind, origSpeed = origSpd, drop = origDrop}
            end
        end

        local rec = WeaponTablesSet[tbl]
        if not rec then
            rec = {tbl = tbl, wKind = wKind, veh = ownerVeh, origSpeed = origSpd, inst = inst}
            WeaponTablesSet[tbl] = rec
            WeaponTablesList[#WeaponTablesList + 1] = rec
            ModStats.tablesTracked = #WeaponTablesList
        else
            rec.wKind = wKind
            rec.inst = rec.inst or inst
        end
        patchTable(tbl, rec.wKind, 0, nil, rec.inst, ownerVeh)
    end

    local function patchVehicleTree(root)
        if not (root and root.Parent) then return end
        local function processInst(inst)
            if inst:IsA("ModuleScript") and isVehicleWeaponModuleScript(inst) then
                registerAndPatchVehicleModule(inst, root)
            end
        end
        processInst(root)
        for _, d in ipairs(root:GetDescendants()) do
            processInst(d)
        end
    end

    local function getAllVehicleWorkspaceFolders()
        local roots, seen = {}, {}
        local function addFolder(f)
            if f and not seen[f] then
                seen[f] = true
                roots[#roots + 1] = f
            end
        end
        local gs = workspace:FindFirstChild("Game Systems")
        if gs then
            for _, folderName in ipairs(VEHICLE_WS_LIST) do
                addFolder(gs:FindFirstChild(folderName))
            end
            for _, ch in ipairs(gs:GetChildren()) do
                if isVehicleWorkspaceContainer(ch) then addFolder(ch) end
            end
        end
        for _, folderName in ipairs(VEHICLE_WS_LIST) do
            addFolder(workspace:FindFirstChild(folderName))
        end
        return roots
    end

    local function patchAllSpawnedVehiclesAsync(myOpGen)
        task.spawn(function()
            local roots = getAllVehicleWorkspaceFolders()
            local patched = 0
            for _, folder in ipairs(roots) do
                for _, vehModel in ipairs(folder:GetChildren()) do
                    if not (Config.Active and GunMods.hasAnyMod()) or (myOpGen and myOpGen ~= vehModOpGen) then
                        return
                    end
                    if vehModel:IsA("Model") or vehModel:IsA("Folder") then
                        patchVehicleTree(vehModel)
                        patched += 1
                        if patched % 3 == 0 then task.wait() end
                    end
                end
            end
        end)
    end

    function GunMods.hasAnyMod()
        return Config.GunFireRateEnabled
    end

    function GunMods.hasAnyTableMod()
        return GunMods.hasAnyMod()
    end

    function GunMods.restoreCategory(cat)
        vehModOpGen += 1
        for tbl, keys in pairs(TableVault) do
            if isSafeTable(tbl) then
                local hasRemaining = false
                for k, rec in pairs(keys) do
                    if rec.cat == cat then
                        pcall(function() tbl[k] = rec.orig end)
                        keys[k] = nil
                    else
                        hasRemaining = true
                    end
                end
                if not hasRemaining then
                    TableVault[tbl] = nil
                end
            else
                TableVault[tbl] = nil
            end
        end
        for valObj, rec in pairs(ValueVault) do
            if rec.cat == cat then
                pcall(function()
                    if valObj and valObj.Parent then valObj.Value = rec.orig end
                end)
                ValueVault[valObj] = nil
            end
        end
        for inst, attrs in pairs(AttrVault) do
            if inst and inst.Parent then
                for attrName, rec in pairs(attrs) do
                    if rec.cat == cat then
                        pcall(inst.SetAttribute, inst, attrName, rec.orig)
                        attrs[attrName] = nil
                    end
                end
            else
                AttrVault[inst] = nil
            end
        end
    end

    function GunMods.restoreAll()
        vehModOpGen += 1
        GunMods.restoreCategory("firerate")
        pcall(GunMods.boostGuidedMissileTurnSpeed, nil, false)
    end

    local function looksLikeLiveWeaponSettingsTable(tbl)
        if not isSafeTable(tbl) or isNonWeaponVehicleTable(tbl) then return false end
        local hasRateOrSpeed = (type(rawget(tbl, "FireRate")) == "number")
            or (type(rawget(tbl, "BulletSpeed")) == "number")
            or (type(rawget(tbl, "velocity")) == "number")
        if not hasRateOrSpeed then return false end
        -- Reject runtime controller / turret object tables (which hold functions or RBXScriptConnections)
        for _, v in pairs(tbl) do
            local tv = typeof(v)
            if tv == "function" or tv == "RBXScriptConnection" or tv == "thread" then
                return false
            end
        end
        return rawget(tbl, "OverheatCount") ~= nil
            or rawget(tbl, "OverheatIncrement") ~= nil
            or rawget(tbl, "DamageSettings") ~= nil
            or rawget(tbl, "RocketAmount") ~= nil
            or rawget(tbl, "BulletSpread") ~= nil
            or rawget(tbl, "BulletDrop") ~= nil
            or rawget(tbl, "CooldownTime") ~= nil
            or rawget(tbl, "ReloadTime") ~= nil
            or rawget(tbl, "BulletSize") ~= nil
            or rawget(tbl, "Sequential") ~= nil
            or rawget(tbl, "WireGuided") ~= nil
    end

    local function patchLiveGCWeaponTables()
        if type(getgc) ~= "function" then return end
        local okG, gcObjs = pcall(getgc, true)
        if not (okG and type(gcObjs) == "table") then return end
        local hits = 0
        for i = 1, #gcObjs do
            local obj = gcObjs[i]
            if type(obj) == "table" and looksLikeLiveWeaponSettingsTable(obj) then
                local wKind = classifyVehicleWeaponKind(obj, nil)
                local rec = WeaponTablesSet[obj]
                if not rec then
                    local bv = TableVault[obj]
                    local origSpd = (bv and bv.BulletSpeed and bv.BulletSpeed.orig)
                        or (bv and bv.velocity and bv.velocity.orig)
                        or tonumber(rawget(obj, "BulletSpeed"))
                        or tonumber(rawget(obj, "velocity"))
                    rec = {tbl = obj, wKind = wKind, veh = nil, origSpeed = origSpd}
                    WeaponTablesSet[obj] = rec
                    WeaponTablesList[#WeaponTablesList + 1] = rec
                    ModStats.tablesTracked = #WeaponTablesList
                end
                patchTable(obj, wKind, 0, nil, rec and rec.inst or nil, rec and rec.veh or nil)
                hits += 1
            end
        end
        ModStats.gcTables = hits
    end

    -- Pre-mark every Stryker / M-SHORAD weapon table BEFORE GC scanning so NO Stryker fire rate is ever touched!
    local function markExcludedVehicleTables()
        local function markTree(vehModel)
            if not (vehModel and vehModel.Parent and isStrykerInstance(vehModel)) then return end
            for _, d in ipairs(vehModel:GetDescendants()) do
                if d:IsA("ModuleScript") and isVehicleWeaponModuleScript(d) then
                    local okR, tbl = pcall(require, d)
                    if okR and type(tbl) == "table" then
                        StrykerSkippedTables[tbl] = true
                        local bv = TableVault[tbl]
                        if bv then
                            for k, rec in pairs(bv) do
                                if rec and rec.orig ~= nil then
                                    pcall(function() tbl[k] = rec.orig end)
                                end
                                bv[k] = nil
                            end
                            TableVault[tbl] = nil
                        end
                    end
                end
            end
        end
        local myVeh = getLocalVehicleAndSeat()
        if myVeh and myVeh.Parent then markTree(myVeh) end
        for _, folder in ipairs(getAllVehicleWorkspaceFolders()) do
            for _, vehModel in ipairs(folder:GetChildren()) do
                if (vehModel:IsA("Model") or vehModel:IsA("Folder")) and isStrykerInstance(vehModel) then
                    markTree(vehModel)
                end
            end
        end
    end

    function GunMods.applyAll()
        if not Config.Active or not GunMods.hasAnyMod() then return end
        vehModOpGen += 1
        local myOpGen = vehModOpGen

        pcall(markExcludedVehicleTables)

        local myVeh = getLocalVehicleAndSeat()
        if myVeh and myVeh.Parent then
            patchVehicleTree(myVeh)
        end

        -- Also patch local handheld gun Tools in Character & Backpack
        for _, box in ipairs({Player.Character, Player:FindFirstChildOfClass("Backpack")}) do
            if box and box.Parent then
                for _, item in ipairs(box:GetChildren()) do
                    if item:IsA("Tool") then
                        patchVehicleTree(item)
                    end
                end
            end
        end

        for _, turretModel in ipairs(getLocalTycoonTurrets(false)) do
            if turretModel and turretModel.Parent then
                patchVehicleTree(turretModel)
            end
        end

        pcall(patchLiveGCWeaponTables)

        for _, rec in ipairs(WeaponTablesList) do
            patchTable(rec.tbl, rec.wKind, 0, nil, rec.inst, rec.veh)
        end

        patchAllSpawnedVehiclesAsync(myOpGen)
    end

    local function serializeTableBrief(tbl, depth, maxItems, visited)
        depth = depth or 0
        visited = visited or {}
        if type(tbl) ~= "table" or visited[tbl] or depth > 2 then return "{...}" end
        visited[tbl] = true
        local parts = {}
        local n = 0
        for k, v in pairs(tbl) do
            if type(v) ~= "function" then
                n += 1
                if n > (maxItems or 24) then
                    parts[#parts + 1] = "..."
                    break
                end
                if type(v) == "table" then
                    if depth < 2 then
                        parts[#parts + 1] = tostring(k) .. "=" .. serializeTableBrief(v, depth + 1, 12, visited)
                    else
                        parts[#parts + 1] = tostring(k) .. "={tbl}"
                    end
                else
                    parts[#parts + 1] = tostring(k) .. "=" .. tostring(v)
                end
            end
        end
        return "{" .. table.concat(parts, ", ") .. "}"
    end

    function GunMods.sanitizeAscii(text, singleLine)
        local s = tostring(text or ""):gsub("\r\n", "\n"):gsub("\r", "\n"):gsub("\t", " ")
        if singleLine then
            s = s:gsub("\n+", " || ")
            s = s:gsub("[^\32-\126]", "")
            s = s:gsub("%s+", " ")
        else
            s = s:gsub("[^\32-\126\n]", "")
        end
        return s
    end

    function GunMods.tryCopyToClipboard(text, forceSingleLine)
        local payload = GunMods.sanitizeAscii(text, forceSingleLine == true)
        local fns, seen = {}, {}
        local function addFn(f)
            if type(f) == "function" and not seen[f] then
                seen[f] = true
                fns[#fns + 1] = f
            end
        end
        addFn(setclipboard)
        addFn(toclipboard)
        addFn(set_clipboard)
        addFn(writeclipboard)
        addFn(copyclipboard)
        if type(getfenv) == "function" then
            local okF, fe = pcall(getfenv)
            if okF and type(fe) == "table" then
                addFn(fe.setclipboard)
                addFn(fe.toclipboard)
                addFn(fe.set_clipboard)
                addFn(fe.writeclipboard)
                addFn(fe.copyclipboard)
            end
        end
        if type(Env) == "table" then
            addFn(Env.setclipboard)
            addFn(Env.toclipboard)
            addFn(Env.set_clipboard)
            addFn(Env.writeclipboard)
            addFn(Env.copyclipboard)
            if type(Env.Clipboard) == "table" then addFn(Env.Clipboard.set) end
        end
        if type(Clipboard) == "table" then addFn(Clipboard.set) end
        if type(syn) == "table" then addFn(syn.write_clipboard) end

        local getClipFn = (type(getclipboard) == "function" and getclipboard)
            or (type(Env) == "table" and type(Env.getclipboard) == "function" and Env.getclipboard)
            or nil

        local function tryWriteAll(str)
            local anyOk, verified = false, false
            for _, fn in ipairs(fns) do
                local ok = pcall(fn, str)
                if ok then
                    anyOk = true
                    if getClipFn then
                        local okR, cur = pcall(getClipFn)
                        if okR and type(cur) == "string" and #cur >= M.min(#str, 20) and cur:sub(1, 20) == str:sub(1, 20) then
                            verified = true
                            return true, true
                        end
                    end
                end
            end
            return anyOk, verified
        end

        local ok1, ver1 = tryWriteAll(payload)
        -- If getclipboard exists and multiline failed to stick on Android JNI, auto-retry in 1-line mode!
        if getClipFn and not ver1 and not forceSingleLine then
            local compact = GunMods.sanitizeAscii(text, true)
            local ok2, ver2 = tryWriteAll(compact)
            if ver2 or ok2 then
                return true, ver2, true
            end
        end
        return ok1, ver1, (forceSingleLine == true)
    end

    local function safeRequireWithTimeout(modScript, maxWait)
        local done, okR, res = false, false, nil
        task.spawn(function()
            okR, res = pcall(require, modScript)
            done = true
        end)
        local t0 = M.clock()
        local cap = maxWait or 0.08
        while not done and (M.clock() - t0) < cap do
            task.wait(0.01)
        end
        if done and okR then
            return true, res
        end
        return false, nil
    end

    function GunMods.buildDiagnosticDump()
        local out = {"=== YUI HUB WAR TYCOON VEHICLE & CRAM DUMP v47 ==="}
        local compactParts = {"YUI_DUMP_v47"}
        local function addLine(s) out[#out + 1] = tostring(s) end

        pcall(function()
            local h1 = M.fmtStr("Exec: %s | hookfn=%s clip=%s | FireRate=%s(%s)",
                Core.ExecutorName, tostring(type(hookfunction) == "function"),
                tostring(type(setclipboard) == "function" or type(toclipboard) == "function"),
                tostring(Config.GunFireRateEnabled), formatFovValue(Config.GunFireRateValue))
            local h2 = M.fmtStr("VehMods: tracked=%d gcTbl=%d keys=%d san=%d | AC=%d silent=%d | Silent=%s WB=%s FOV=%s AutoAim=%s RocketRedir=%d RktHit=%d AimRedir=%d HitRedir=%d",
                ModStats.tablesTracked, ModStats.gcTables, ModStats.keysPatched, ModStats.sanitizedSends,
                ModStats.acCalls, ModStats.acSilent,
                tostring(Env.sneeky_silent_aim), tostring(Env.sneeky_wallbang), formatFovValue(Env.sneeky_fov_size),
                tostring(Env.sneeky_legacy_mm), RocketProxyStats.redirects, RocketProxyStats.rocketHitRedirs,
                RocketProxyStats.turretAimRedirs, RocketProxyStats.turretHitRedirs)
            addLine(h1)
            addLine(h2)
            compactParts[#compactParts + 1] = h1
            compactParts[#compactParts + 1] = h2
            local sanParts = {}
            for rn, cnt in pairs(GunMods.SanitizedRemotes) do
                sanParts[#sanParts + 1] = tostring(rn) .. "=" .. tostring(cnt)
            end
            if #sanParts > 0 then
                local sLine = "Sanitized Remotes: " .. table.concat(sanParts, ", ")
                addLine(sLine)
                compactParts[#compactParts + 1] = sLine
            end
            if GunMods.LastTurretAimSig then
                addLine("Last TurretAim: " .. tostring(GunMods.LastTurretAimSig))
            end
            if Env.__YUI_LAST_ROCKET_SIG then
                addLine("Last Rocket Call: " .. tostring(Env.__YUI_LAST_ROCKET_SIG))
                compactParts[#compactParts + 1] = "RKT:" .. tostring(Env.__YUI_LAST_ROCKET_SIG)
            end
        end)

        local function dumpModelModules(model, label, limit)
            local modCount = 0
            for _, d in ipairs(model:GetDescendants()) do
                if modCount >= (limit or 10) then break end
                if d:IsA("ModuleScript") and isVehicleWeaponModuleScript(d) then
                    local okR, tbl = safeRequireWithTimeout(d, 0.08)
                    if okR and type(tbl) == "table" and not isNonWeaponVehicleTable(tbl) then
                        modCount += 1
                        local wk = classifyVehicleWeaponKind(tbl, d)
                        local ssTag = isStrykerWeaponTable(tbl, d, model) and "|STRYKER-SKIP" or (isSingleShotWeaponTable(tbl, wk, d) and "|1-SHOT-SKIP" or "")
                        local bv = TableVault[tbl]
                        local origFR = bv and bv.FireRate and bv.FireRate.orig
                        local origBS = (bv and bv.BulletSpeed and bv.BulletSpeed.orig) or (bv and bv.velocity and bv.velocity.orig)
                        local modTag = M.fmtStr("%s.%s[%s%s] FR=%s(orig:%s) BS=%s(orig:%s) CD=%s OH=%s",
                            d.Parent and d.Parent.Name or "?", d.Name, wk, ssTag,
                            tostring(rawget(tbl, "FireRate")), tostring(origFR or rawget(tbl, "FireRate")),
                            tostring(rawget(tbl, "BulletSpeed") or rawget(tbl, "velocity")),
                            tostring(origBS or rawget(tbl, "BulletSpeed") or rawget(tbl, "velocity")),
                            tostring(rawget(tbl, "CooldownTime")), tostring(rawget(tbl, "OverheatCount")))
                        compactParts[#compactParts + 1] = modTag
                        addLine("  " .. label .. " [" .. (d.Parent and d.Parent.Name or "?") .. "." .. d.Name .. "] [" .. wk .. ssTag .. "]: " .. serializeTableBrief(tbl, 0, 18))
                    end
                end
            end
            return modCount
        end

        pcall(function()
            local myVeh, mySeat = getLocalVehicleAndSeat()
            if myVeh then
                local vClass, isGunner = getLocalVehicleClass(myVeh, mySeat)
                local vLine = M.fmtStr("Vehicle: %s | Class=%s | Gunner=%s | Seat=%s",
                    myVeh:GetFullName(), tostring(vClass), tostring(isGunner), mySeat and mySeat.Name or "nil")
                addLine(vLine)
                compactParts[#compactParts + 1] = vLine
                dumpModelModules(myVeh, "Mod", 10)
                -- Ground Vehicle Speed removed
            else
                addLine("Vehicle: NONE (sit in a vehicle/tank/heli/plane/ship/sub/cram first)")
                compactParts[#compactParts + 1] = "Vehicle: NONE"
            end
        end)

        pcall(function()
            local turrets = getLocalTycoonTurrets(true)
            addLine("Base Turrets/CRAM Found: " .. tostring(#turrets))
            for i = 1, M.min(#turrets, 6) do
                local tm = turrets[i]
                if tm and tm.Parent then
                    addLine("  Turret[" .. tostring(i) .. "]: " .. tm.Name)
                    dumpModelModules(tm, "CRAM", 4)
                end
            end
        end)

        pcall(function()
            if type(GunMods.dumpSubAndAC130) == "function" then
                GunMods.dumpSubAndAC130(addLine, compactParts)
            end
        end)

        pcall(function()
            local log = GunMods.RecentRemotes
            addLine("Recent Combat Remotes (" .. tostring(#log) .. "):")
            for i = 1, #log do
                addLine("  -> " .. log[i])
                compactParts[#compactParts + 1] = "REM:" .. log[i]
            end
        end)

        local text = GunMods.sanitizeAscii(table.concat(out, "\n"), false)
        local compactText = GunMods.sanitizeAscii(table.concat(compactParts, " || "), true)
        local copied, verified, usedOneLine = GunMods.tryCopyToClipboard(text, false)
        local saved = false
        if type(writefile) == "function" then
            saved = pcall(writefile, "yui_wt_dump.txt", text)
        end
        print(text)
        if type(rconsoleprint) == "function" then
            pcall(rconsoleprint, text .. "\n")
        end
        return text, compactText, copied, verified, usedOneLine, saved
    end

    function GunMods.clearWatchers()
        for i = #watcherConns, 1, -1 do
            pcall(function() watcherConns[i]:Disconnect() end)
            watcherConns[i] = nil
        end
    end

    function GunMods.initWatchers()
        GunMods.clearWatchers()

        for _, vf in ipairs(getAllVehicleWorkspaceFolders()) do
            watcherConns[#watcherConns + 1] = Core.trackCombat(vf.ChildAdded:Connect(function(vehModel)
                if Config.Active and vehModel and (vehModel:IsA("Model") or vehModel:IsA("Folder")) and GunMods.hasAnyMod() then
                    task.delay(0.18, function()
                        if Config.Active and vehModel.Parent and GunMods.hasAnyMod() then
                            patchVehicleTree(vehModel)
                        end
                    end)
                end
            end))
        end

        -- Watch local tycoon PurchasedObjects so newly purchased/respawned C-RAM & base turrets patch automatically
        local myTycoon = getLocalTycoonModel()
        local myPO = myTycoon and myTycoon:FindFirstChild("PurchasedObjects")
        if myPO then
            watcherConns[#watcherConns + 1] = Core.trackCombat(myPO.ChildAdded:Connect(function(obj)
                if Config.Active and obj and (obj:IsA("Model") or obj:IsA("Folder")) and isTurretOrMinigunModelName(obj.Name:lower()) then
                    lastTycoonTurretScan = -100
                    if GunMods.hasAnyMod() then
                        task.delay(0.25, function()
                            if Config.Active and obj.Parent and GunMods.hasAnyMod() then
                                patchVehicleTree(obj)
                            end
                        end)
                    end
                end
            end))
        end

        task.spawn(function()
            for _, tm in ipairs(getLocalTycoonTurrets(true)) do
                if tm and tm.Parent then GunMods.precacheVehicleStock(tm) end
            end
        end)

        local function bindSeatWatcher(char)
            if not char then return end
            local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 5)
            if hum then
                watcherConns[#watcherConns + 1] = Core.trackCombat(hum.Seated:Connect(function(active)
                    if active and Config.Active then
                        task.defer(function()
                            local v = getLocalVehicleAndSeat()
                            if v then GunMods.precacheVehicleStock(v) end
                            if GunMods.hasAnyMod() then GunMods.applyAll() end
                        end)
                        if GunMods.hasAnyMod() then
                            task.delay(0.35, GunMods.applyAll)
                        end
                    end
                end))
            end
        end
        bindSeatWatcher(Player.Character)
        watcherConns[#watcherConns + 1] = Core.trackCombat(Player.CharacterAdded:Connect(bindSeatWatcher))

        local lastTick, lastVehSeen = 0, nil
        watcherConns[#watcherConns + 1] = Core.trackCombat(RunService.Heartbeat:Connect(function()
            if not Config.Active or not GunMods.hasAnyMod() then return end
            local now = M.clock()
            if (now - lastTick) >= 0.30 then
                lastTick = now
                local curVeh = getLocalVehicleAndSeat()
                if curVeh ~= lastVehSeen then
                    lastVehSeen = curVeh
                    if curVeh then
                        task.defer(GunMods.applyAll)
                    end
                end
            end
        end))
    end
end
local rp = RaycastParams.new()
rp.FilterType = Enum.RaycastFilterType.Exclude
rp.IgnoreWater = true

local MAX_RAY_SEG = 14500
local cachedFilterList = {}
local lastFilterRefresh = -100
local cachedTargetPart, cachedTargetPos, cachedTargetPlayer, cachedTargetChar, cachedTargetMode, cachedTargetVeh, cachedTargetT, cachedTargetOrigin = nil, nil, nil, nil, nil, nil, -100, nil

local function raycastInfinite(origin, targetPos, params)
    local delta = targetPos - origin
    local totalDist = delta.Magnitude
    if totalDist <= MAX_RAY_SEG then
        return workspace:Raycast(origin, delta, params)
    end
    local unit = delta / totalDist
    local curOrigin = origin
    local remaining = totalDist
    for _ = 1, 20 do
        if remaining <= 0.05 then break end
        local segLen = M.min(remaining, MAX_RAY_SEG)
        local hit = workspace:Raycast(curOrigin, unit * segLen, params)
        if hit then
            return hit
        end
        curOrigin = curOrigin + unit * segLen
        remaining -= segLen
    end
    return nil
end

local function refreshRayFilter(char)
    local myVeh = getLocalVehicleAndSeat()
    local now = M.clock()
    if (now - lastFilterRefresh) >= 2.0 or #cachedFilterList == 0 then
        lastFilterRefresh = now
        local cam = workspace.CurrentCamera
        local list = {char, myVeh or char, cam or char}
        local lps = workspace:FindFirstChild("LocalPartStorage")
        if lps then
            list[#list + 1] = lps
        end
        local gs = workspace:FindFirstChild("Game Systems")
        if gs then
            for _, childName in ipairs({
                "ACS_WorkSpace",
                "FireDamage",
            }) do
                local sub = gs:FindFirstChild(childName)
                if sub then
                    list[#list + 1] = sub
                end
            end
        end
        cachedFilterList = list
    else
        cachedFilterList[1] = char
        cachedFilterList[2] = myVeh or char
        cachedFilterList[3] = workspace.CurrentCamera or char
    end
    rp.FilterDescendantsInstances = cachedFilterList
end

local function isHitOnSeatedVehicle(hitInst, targetChar, enemyVeh)
    if not (hitInst and hitInst:IsA("BasePart")) then
        return false
    end
    if enemyVeh and hitInst:IsDescendantOf(enemyVeh) then
        return true
    end
    if not targetChar then return false end
    local tHum = targetChar:FindFirstChildOfClass("Humanoid")
    local tSeat = tHum and tHum.SeatPart
    if tSeat and tSeat:IsA("BasePart") then
        if hitInst == tSeat then
            return true
        end
        local okH, hitRoot = pcall(hitInst.GetRootPart, hitInst)
        local okS, seatRoot = pcall(tSeat.GetRootPart, tSeat)
        if okH and okS and hitRoot and seatRoot and hitRoot == seatRoot then
            return true
        end
    end
    return false
end

local function evaluateEnemyExposure(origin, aimPart, targetChar, entry, allowMapWallbang)
    local localChar = Player.Character
    if not (localChar and aimPart) then
        return false, nil, nil, nil
    end

    local targetPos = aimPart.Position
    local dirVec = targetPos - origin
    local dist = dirVec.Magnitude
    if dist <= 0.05 then
        return true, aimPart, "HEAD", nil
    end
    local unitDir = dirVec / dist

    if #ActiveShieldParts > 0 then
        local validShields = {}
        for i = 1, #ActiveShieldParts do
            local sp = ActiveShieldParts[i]
            if isActiveBaseShieldBarrier(sp) then
                validShields[#validShields + 1] = sp
            end
        end
        if #validShields > 0 then
            shieldRp.FilterDescendantsInstances = validShields
            local sHit = raycastInfinite(origin, targetPos, shieldRp)
            if sHit and isActiveBaseShieldBarrier(sHit.Instance) and (not targetChar or not sHit.Instance:IsDescendantOf(targetChar)) then
                return false, nil, nil, nil
            end
        end
    end

    local hum = entry and entry.hum
    local seat = hum and hum.SeatPart
    local enemyVeh = nil
    if seat and seat:IsA("BasePart") then
        enemyVeh = getVehicleModelFromPart(seat, targetChar)
    elseif targetChar and targetChar.Parent and targetChar.Parent ~= workspace then
        enemyVeh = getVehicleModelFromPart(targetChar.Parent, targetChar)
    end

    if enemyVeh then
        if allowMapWallbang then
            local vehOnlyParams = RaycastParams.new()
            vehOnlyParams.FilterType = Enum.RaycastFilterType.Include
            vehOnlyParams.FilterDescendantsInstances = targetChar and {enemyVeh, targetChar} or {enemyVeh}
            vehOnlyParams.IgnoreWater = true

            local curOrigin = origin
            for _ = 1, 12 do
                if (targetPos - curOrigin):Dot(unitDir) <= 0.1 then
                    return true, aimPart, "HEAD", enemyVeh
                end
                local hit = raycastInfinite(curOrigin, targetPos, vehOnlyParams)
                if not hit or (targetChar and hit.Instance:IsDescendantOf(targetChar)) then
                    return true, aimPart, "HEAD", enemyVeh
                end
                if isWindowOrPassPart(hit.Instance, true) then
                    curOrigin = hit.Position + unitDir * 0.12
                else
                    return true, hit.Instance, "VEHICLE", enemyVeh
                end
            end
            return true, aimPart, "HEAD", enemyVeh
        else
            refreshRayFilter(localChar)
            local curOrigin = origin
            for _ = 1, 12 do
                if (targetPos - curOrigin):Dot(unitDir) <= 0.1 then
                    return true, aimPart, "HEAD", enemyVeh
                end
                local hit = raycastInfinite(curOrigin, targetPos, rp)
                if not hit or (targetChar and hit.Instance:IsDescendantOf(targetChar)) then
                    return true, aimPart, "HEAD", enemyVeh
                end
                if isActiveBaseShieldBarrier(hit.Instance) then
                    return false, nil, nil, nil
                end
                local inVeh = isHitOnSeatedVehicle(hit.Instance, targetChar, enemyVeh)
                if isWindowOrPassPart(hit.Instance, inVeh) then
                    curOrigin = hit.Position + unitDir * 0.12
                elseif inVeh then
                    return true, hit.Instance, "VEHICLE", enemyVeh
                else
                    if Env.sneeky_wallcheck then
                        return false, nil, nil, nil
                    end
                    -- Wallcheck OFF & Wallbang OFF behind map wall: check whether vehicle has enclosed armor
                    local vehOnlyParams = RaycastParams.new()
                    vehOnlyParams.FilterType = Enum.RaycastFilterType.Include
                    vehOnlyParams.FilterDescendantsInstances = targetChar and {enemyVeh, targetChar} or {enemyVeh}
                    vehOnlyParams.IgnoreWater = true
                    local vehOrigin = origin
                    for _ = 1, 10 do
                        if (targetPos - vehOrigin):Dot(unitDir) <= 0.1 then
                            return true, aimPart, "HEAD_BLOCKED", enemyVeh
                        end
                        local vHit = raycastInfinite(vehOrigin, targetPos, vehOnlyParams)
                        if not vHit or (targetChar and vHit.Instance:IsDescendantOf(targetChar)) then
                            return true, aimPart, "HEAD_BLOCKED", enemyVeh
                        end
                        if isWindowOrPassPart(vHit.Instance, true) then
                            vehOrigin = vHit.Position + unitDir * 0.12
                        else
                            return true, vHit.Instance, "VEHICLE_BLOCKED", enemyVeh
                        end
                    end
                    return true, aimPart, "HEAD_BLOCKED", enemyVeh
                end
            end
            return true, aimPart, "HEAD", enemyVeh
        end
    end

    if allowMapWallbang then
        return true, aimPart, "HEAD", nil
    end

    refreshRayFilter(localChar)
    local curOrigin = origin
    for _ = 1, 8 do
        if (targetPos - curOrigin):Dot(unitDir) <= 0.1 then
            return true, aimPart, "HEAD", nil
        end
        local hit = raycastInfinite(curOrigin, targetPos, rp)
        if not hit or (targetChar and hit.Instance:IsDescendantOf(targetChar)) then
            return true, aimPart, "HEAD", nil
        end
        if isActiveBaseShieldBarrier(hit.Instance) then
            return false, nil, nil, nil
        end
        if isWindowOrPassPart(hit.Instance, false) then
            curOrigin = hit.Position + unitDir * 0.12
        else
            if Env.sneeky_wallcheck then
                return false, nil, nil, nil
            end
            return true, aimPart, "HEAD_BLOCKED", nil
        end
    end
    return true, aimPart, "HEAD", nil
end

local function isVisible(part, origin)
    local okVis = evaluateEnemyExposure(origin, part, part and part.Parent, nil, false)
    return okVis
end

local lastVpX, lastVpY, cachedCenterVec = -1, -1, Vector2.new(0, 0)
local function getAimScreenCenter(cam)
    local isPureTouch = UIS.TouchEnabled and not UIS.MouseEnabled
    local lockedMouse = (UIS.MouseBehavior == Enum.MouseBehavior.LockCenter or UIS.MouseBehavior == Enum.MouseBehavior.LockCurrentPosition)
    if isPureTouch or lockedMouse or Env.sneeky_aimbot then
        local vp = cam.ViewportSize
        if vp.X ~= lastVpX or vp.Y ~= lastVpY then
            lastVpX = vp.X
            lastVpY = vp.Y
            cachedCenterVec = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
        end
        return cachedCenterVec
    end
    return UIS:GetMouseLocation()
end

local function isBlockedByEnemyBaseShield(origin, targetPos, targetChar)
    if #ActiveShieldParts == 0 then return false end
    local validShields = {}
    for i = 1, #ActiveShieldParts do
        local sp = ActiveShieldParts[i]
        if isActiveBaseShieldBarrier(sp) then
            validShields[#validShields + 1] = sp
        end
    end
    if #validShields == 0 then return false end
    shieldRp.FilterDescendantsInstances = validShields
    local sHit = raycastInfinite(origin, targetPos, shieldRp)
    return sHit ~= nil and isActiveBaseShieldBarrier(sHit.Instance) and (not targetChar or not sHit.Instance:IsDescendantOf(targetChar))
end

local function getEnemyVehicleModel(char, entry)
    if not (char and char.Parent) then return nil end
    local hum = (entry and entry.hum and entry.hum.Parent == char and entry.hum) or char:FindFirstChildOfClass("Humanoid")
    local seat = hum and hum.SeatPart
    if seat and seat:IsA("BasePart") then
        local veh = getVehicleModelFromPart(seat, char)
        if veh then return veh end
    end
    if char.Parent and char.Parent ~= workspace then
        local veh = getVehicleModelFromPart(char.Parent, char)
        if veh then return veh end
    end
    local root = (entry and entry.root and entry.root.Parent == char and entry.root) or char:FindFirstChild("HumanoidRootPart")
    if root then
        local okW, rPart = pcall(root.GetRootPart, root)
        if okW and rPart and rPart ~= root and not rPart:IsDescendantOf(char) then
            local veh = getVehicleModelFromPart(rPart, char)
            if veh then return veh end
        end
    end
    return nil
end

-- Resolves whether to headshot enemy directly (on foot, penetrable vehicle window, or Wallbang ON)
-- or hit the enemy's vehicle/plane/heli first (solid armor when Wallbang is OFF).
local function resolveTargetHitMode(origin, headPart, targetChar, entry)
    local localChar = Player.Character
    if not (localChar and headPart and headPart.Parent) then
        return false, nil, nil, nil, false
    end

    -- Wallbang ON: 100% guaranteed direct HEADSHOT regardless of vehicle, tank, jet, heli, wall, shield or terrain!
    -- Completely ignores the hit-vehicle-first rule and forces Head.CanQuery = true for enclosed riders.
    if Env.sneeky_wallbang then
        if not headPart.CanQuery then
            pcall(function() headPart.CanQuery = true end)
        end
        return true, headPart, "HEAD", nil, true
    end

    local enemyVeh = getEnemyVehicleModel(targetChar, entry)

    local targetPos = headPart.Position
    local dirVec = targetPos - origin
    local dist = dirVec.Magnitude
    if dist <= 0.05 then
        return true, headPart, "HEAD", enemyVeh, false
    end
    local unitDir = dirVec / dist

    if Env.sneeky_wallcheck and isBlockedByEnemyBaseShield(origin, targetPos, targetChar) then
        return false, nil, nil, nil, false
    end

    refreshRayFilter(localChar)

    -- Enemy inside a vehicle / plane / heli / boat / tank
    if enemyVeh then
        local curOrigin = origin
        local passedWindow = false
        for _ = 1, 14 do
            if (targetPos - curOrigin):Dot(unitDir) <= 0.1 then
                return true, headPart, "HEAD", enemyVeh, passedWindow
            end
            local hit = raycastInfinite(curOrigin, targetPos, rp)
            if not hit or (targetChar and hit.Instance:IsDescendantOf(targetChar)) then
                return true, headPart, "HEAD", enemyVeh, passedWindow
            end
            if isActiveBaseShieldBarrier(hit.Instance) then
                if Env.sneeky_wallcheck then
                    return false, nil, nil, nil, false
                end
                curOrigin = hit.Position + unitDir * 0.15
                continue
            end
            local inVeh = isHitOnSeatedVehicle(hit.Instance, targetChar, enemyVeh)
            if isWindowOrPassPart(hit.Instance, inVeh) then
                if inVeh then passedWindow = true end
                curOrigin = hit.Position + unitDir * 0.12
            elseif inVeh then
                -- Solid vehicle armor blocking the enemy's head -> hit the vehicle first!
                return true, hit.Instance, "VEHICLE", enemyVeh, false
            else
                -- Map wall in front of the vehicle
                if Env.sneeky_wallcheck then
                    return false, nil, nil, nil, false
                end
                -- Wallcheck OFF: check the vehicle hull itself (penetrable window -> Head, solid armor -> Vehicle)
                local vehOnlyParams = RaycastParams.new()
                vehOnlyParams.FilterType = Enum.RaycastFilterType.Include
                vehOnlyParams.FilterDescendantsInstances = targetChar and {enemyVeh, targetChar} or {enemyVeh}
                vehOnlyParams.IgnoreWater = true
                local vOrigin = origin
                local vWin = false
                for _ = 1, 12 do
                    if (targetPos - vOrigin):Dot(unitDir) <= 0.1 then
                        return true, headPart, "HEAD", enemyVeh, vWin
                    end
                    local vHit = raycastInfinite(vOrigin, targetPos, vehOnlyParams)
                    if not vHit or (targetChar and vHit.Instance:IsDescendantOf(targetChar)) then
                        return true, headPart, "HEAD", enemyVeh, vWin
                    end
                    if isWindowOrPassPart(vHit.Instance, true) then
                        vWin = true
                        vOrigin = vHit.Position + unitDir * 0.12
                    else
                        return true, vHit.Instance, "VEHICLE", enemyVeh, false
                    end
                end
                return true, headPart, "HEAD", enemyVeh, vWin
            end
        end
        return true, headPart, "HEAD", enemyVeh, passedWindow
    end

    -- Enemy on foot: ALWAYS Headshot
    if not Env.sneeky_wallcheck then
        return true, headPart, "HEAD", nil, false
    end

    local curOrigin = origin
    local passedWindow = false
    for _ = 1, 10 do
        if (targetPos - curOrigin):Dot(unitDir) <= 0.1 then
            return true, headPart, "HEAD", nil, passedWindow
        end
        local hit = raycastInfinite(curOrigin, targetPos, rp)
        if not hit or (targetChar and hit.Instance:IsDescendantOf(targetChar)) then
            return true, headPart, "HEAD", nil, passedWindow
        end
        if isActiveBaseShieldBarrier(hit.Instance) then
            return false, nil, nil, nil, false
        end
        if isWindowOrPassPart(hit.Instance, false) then
            passedWindow = true
            curOrigin = hit.Position + unitDir * 0.12
        else
            return false, nil, nil, nil, false
        end
    end
    return true, headPart, "HEAD", nil, passedWindow
end

local VehicleTargetCache = setmetatable({}, {__mode = "k"})
local TrackedSubAndAC130 = {}
local lastSubAC130Scan = -100

local function isAC130Model(model)
    if not (model and model.Parent) then return false end
    local ml = model.Name:lower()
    local pl = (model.Parent and model.Parent.Name or ""):lower()
    if ml:find("spawner", 1, true) or ml:find("pad", 1, true) or ml:find("button", 1, true)
        or ml:find("screen", 1, true) or ml:find("console", 1, true) or ml:find("panel", 1, true)
        or ml:find("room", 1, true) or ml:find("bunker", 1, true) then
        return false
    end
    return ml:find("ac-130", 1, true) ~= nil
        or ml:find("ac130", 1, true) ~= nil
        or ml:find("ac 130", 1, true) ~= nil
        or ml:find("gunship", 1, true) ~= nil
        or ml:find("spectre", 1, true) ~= nil
        or pl:find("gunship", 1, true) ~= nil
        or pl:find("ac-130", 1, true) ~= nil
        or pl:find("ac130", 1, true) ~= nil
end

local SubScanCfg = {
    nameKw = {
        "submarine", "sub ", " sub", "u-boat", "uboat", "los angeles", "ohio", "typhoon",
        "akula", "virginia", "seawolf", "borei", "nautilus", "columbia", "astute", "kilo",
        "kursk", "yasen", "oscar", "delta", "scorpene", "barracuda", "vanguard", "triumphant",
        "trafalgar", "soryu", "taigei", "gotland", "type 212", "type 094", "type 093",
        "project 941", "red october", "ssn-", "ssbn", "ssgn", "k-141", "i-400", "surcouf",
        "albacore", "barbel", "skipjack", "permit", "sturgeon", "narwhal", "boomer",
    },
    structKw = {
        "periscope", "torpedo", "ballast", "conning", "diveplane", "dive plane",
        "submerge", "sonar", "subconfig", "submarineconfig", "depthgauge", "depth",
    },
    droneNameKw = {
        "drone", "uav", "ucav", "reaper", "predator", "mq-9", "mq-1", "mq-20", "mq-28",
        "rq-4", "rq-170", "global hawk", "bayraktar", "tb2", "tb-2", "shahed", "lancet",
        "switchblade", "fpv", "kamikaze", "quadcopter", "hexacopter", "octocopter",
        "loitering", "recon drone", "grenade drone", "emp drone", "destroyer drone",
        "attack drone", "combat drone", "gun drone", "machine gun drone", "bomb drone",
        "rc car", "rc tank", "rc boat", "rc plane", "rc heli", "rc drone", "micro drone",
    },
    droneStructKw = {
        "droneconfig", "uavconfig", "battery", "selfdestruct", "self_destruct",
        "propeller", "rotor", "dropgrenade", "grenadedrop", "empblast", "dronecamera",
    },
    skipFolders = {
        ["acs_workspace"] = true, ["firedamage"] = true, ["debris"] = true,
        ["crates"] = true, ["collectibles"] = true, ["airdrops"] = true,
        ["capturepoints"] = true, ["warehouse"] = true, ["map"] = true,
    },
    cache = setmetatable({}, {__mode = "k"}),
    droneCache = setmetatable({}, {__mode = "k"}),
}

local function isSubmarineModel(model, hintCat)
    if not (model and model.Parent) then return false end
    local ml = model.Name:lower()
    local pl = (model.Parent and model.Parent.Name or ""):lower()
    if ml:find("spawner", 1, true) or ml:find("dock", 1, true) or ml:find("pad", 1, true)
        or ml:find("button", 1, true) or ml:find("door", 1, true) or ml:find("hatch", 1, true)
        or ml:find("console", 1, true) or ml:find("panel", 1, true) or ml:find("room", 1, true)
        or ml:find("bunker", 1, true) or ml:find("building", 1, true) then
        return false
    end
    if hintCat == "Submarine" or pl:find("sub", 1, true) ~= nil then
        return true
    end
    local padded = " " .. ml .. " "
    for _, kw in ipairs(SubScanCfg.nameKw) do
        if padded:find(kw, 1, true) or ml:find(kw, 1, true) then
            return true
        end
    end
    if ml:find("sub", 1, true) and not ml:find("substation", 1, true) and not ml:find("subway", 1, true) then
        return true
    end
    -- Structural fallback: catches ANY submarine class/name in War Tycoon (even inside Boat/Ship/Naval Workspace!)
    if pl:find("boat", 1, true) or pl:find("ship", 1, true) or pl:find("naval", 1, true)
        or pl:find("water", 1, true) or pl:find("sea", 1, true) or pl:find("veh", 1, true)
        or pl == "game systems" or pl == "workspace" then
        local cached = SubScanCfg.cache[model]
        if cached ~= nil then return cached end
        local hits = 0
        for _, d in ipairs(model:GetDescendants()) do
            local dl = d.Name:lower()
            for _, kw in ipairs(SubScanCfg.structKw) do
                if dl:find(kw, 1, true) then
                    if kw == "periscope" or kw == "ballast" or kw == "conning" or kw == "submerge"
                        or kw == "subconfig" or kw == "submarineconfig" or kw == "diveplane" or kw == "dive plane" then
                        SubScanCfg.cache[model] = true
                        return true
                    end
                    hits += 1
                    if hits >= 2 then
                        SubScanCfg.cache[model] = true
                        return true
                    end
                    break
                end
            end
        end
        SubScanCfg.cache[model] = false
    end
    return false
end

local function isDroneModel(model, hintCat)
    if not (model and model.Parent) then return false end
    local ml = model.Name:lower()
    local pl = (model.Parent and model.Parent.Name or ""):lower()
    if ml:find("spawner", 1, true) or ml:find("pad", 1, true) or ml:find("button", 1, true)
        or ml:find("screen", 1, true) or ml:find("console", 1, true) or ml:find("panel", 1, true)
        or ml:find("station", 1, true) or ml:find("room", 1, true) or ml:find("bunker", 1, true)
        or ml:find("building", 1, true) or ml:find("hangar", 1, true) or ml:find("dock", 1, true)
        or ml:find("desk", 1, true) or ml:find("terminal", 1, true) then
        return false
    end
    if hintCat == "Drone" or pl:find("drone", 1, true) ~= nil or pl:find("uav", 1, true) ~= nil or pl == "rc workspace" then
        return true
    end
    local padded = " " .. ml .. " "
    for _, kw in ipairs(SubScanCfg.droneNameKw) do
        if padded:find(kw, 1, true) or ml:find(kw, 1, true) then
            return true
        end
    end
    if pl:find("rc", 1, true) and (pl:find("workspace", 1, true) or pl == "rc") then
        return true
    end
    -- Structural fallback: catches custom/renamed drones inside Game Systems / Aircraft / Heli / Workspace
    if pl == "game systems" or pl == "workspace" or pl:find("air", 1, true) or pl:find("heli", 1, true)
        or pl:find("plane", 1, true) or pl:find("killstreak", 1, true) then
        local cached = SubScanCfg.droneCache[model]
        if cached ~= nil then return cached end
        -- Skip manned vehicles that have an actual seated player
        local hasSeatedPlr = false
        for _, d in ipairs(model:GetDescendants()) do
            if (d:IsA("Seat") or d:IsA("VehicleSeat")) and d.Occupant ~= nil then
                hasSeatedPlr = true
                break
            end
        end
        if not hasSeatedPlr then
            local hits = 0
            for _, d in ipairs(model:GetDescendants()) do
                local dl = d.Name:lower()
                for _, kw in ipairs(SubScanCfg.droneStructKw) do
                    if dl:find(kw, 1, true) then
                        if kw == "droneconfig" or kw == "uavconfig" or kw == "dronecamera" or kw == "dropgrenade" or kw == "grenadedrop" or kw == "empblast" then
                            SubScanCfg.droneCache[model] = true
                            return true
                        end
                        hits += 1
                        if hits >= 2 then
                            SubScanCfg.droneCache[model] = true
                            return true
                        end
                        break
                    end
                end
            end
        end
        SubScanCfg.droneCache[model] = false
    end
    return false
end

-- Detects Submarines, AC-130 Gunships, and ALL Drones/UAVs across Game Systems & workspace!
local function classifySubOrAC130(model, hintCat)
    if not (model and model.Parent and model:IsA("Model")) then return nil end
    local p = model.Parent
    while p and p ~= workspace do
        if p.Name == "PurchasedObjects" or p.Name == "Tycoons" or p.Name == "Tycoon" then
            return nil
        end
        p = p.Parent
    end
    if isAC130Model(model) then
        return "AC130"
    end
    if isDroneModel(model, hintCat) then
        return "Drone"
    end
    if isSubmarineModel(model, hintCat) then
        return "Submarine"
    end
    return nil
end

local function isTargetVehicleAlive(model)
    if not (model and model.Parent and model:IsA("Model")) then return false end
    if model:GetAttribute("Destroyed") == true or model:GetAttribute("Dead") == true or model:GetAttribute("Exploded") == true then
        return false
    end
    local hpAttr = model:GetAttribute("Health")
    if type(hpAttr) == "number" and hpAttr <= 0 then return false end
    local hpVal = model:FindFirstChild("Health")
    if hpVal and (hpVal:IsA("NumberValue") or hpVal:IsA("IntValue")) and hpVal.Value <= 0 then
        return false
    end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if hum and hum.Health <= 0 then return false end
    return true
end

local function isModelOwnedByLocalPlayer(model, myVeh)
    if not model then return true end
    if myVeh and model == myVeh then return true end
    local myName = Player.Name
    local myDisp = Player.DisplayName
    local myUid = Player.UserId
    local myTeam = Player.Team and Player.Team.Name or nil

    local function matchesMe(val)
        if val == nil then return false end
        if val == Player then return true end
        local tv = type(val)
        if tv == "string" then
            if val == myName or val == myDisp then return true end
            if myTeam and myTeam ~= "" and val == myTeam then return true end
        elseif tv == "number" then
            if val == myUid then return true end
        end
        return false
    end

    local function checkContainerOwnership(inst)
        for _, attrName in ipairs({"Owner", "OwnerName", "OwnerId", "Player", "PlayerId", "DroneOwner", "Controller", "Pilot", "Operator", "Team", "Tycoon", "Creator", "UserId"}) do
            if matchesMe(inst:GetAttribute(attrName)) then
                return true
            end
        end
        for _, valName in ipairs({"Owner", "OwnerName", "OwnerId", "Player", "PlayerId", "DroneOwner", "Controller", "Pilot", "Operator", "Team", "Tycoon", "Creator"}) do
            local obj = inst:FindFirstChild(valName)
            if obj and obj:IsA("ValueBase") and matchesMe(obj.Value) then
                return true
            end
        end
        return false
    end
    -- Also catch player-named drones like "PlayerName's Drone" or "Drone_PlayerName"
    if myName and myName ~= "" and model.Name:lower():find(myName:lower(), 1, true) then
        return true
    end

    if checkContainerOwnership(model) then
        return true
    end
    for _, subName in ipairs({"Misc", "Config", "Values", "Stats", "Info", "Settings"}) do
        local sub = model:FindFirstChild(subName)
        if sub and (sub:IsA("Folder") or sub:IsA("Configuration")) and checkContainerOwnership(sub) then
            return true
        end
    end
    local myChar = Player.Character
    if myChar and myChar:IsDescendantOf(model) then
        return true
    end
    return false
end

local function getBestVehicleTargetPart(model, cat)
    if not (model and model.Parent) then return nil end
    local vEntry = VehicleTargetCache[model]
    if vEntry and vEntry.aimPart and vEntry.aimPart.Parent and vEntry.aimPart:IsDescendantOf(model) then
        return vEntry.aimPart, vEntry.boundRadius or 20
    end

    local okP, pivCF = pcall(model.GetPivot, model)
    local centerPos = (okP and pivCF) and pivCF.Position or nil
    local okBB, _, bbSz = pcall(model.GetBoundingBox, model)
    local minRad = (cat == "Drone") and 4 or 8
    local boundRadius = (okBB and bbSz) and M.clamp(bbSz.Magnitude * 0.30, minRad, 85) or ((cat == "Drone") and 6 or 22)

    local bestPart, bestScore = nil, -1e9
    local prim = model.PrimaryPart
    local minPartMag = (cat == "Drone") and 0.20 or 1.2

    for _, d in ipairs(model:GetDescendants()) do
        if d:IsA("BasePart") then
            local sz = d.Size
            local mag = sz.Magnitude
            if mag >= minPartMag then
                local nl = d.Name:lower()
                local isHitboxName = nl:find("hitbox", 1, true) ~= nil
                    or nl:find("hull", 1, true) ~= nil
                    or nl:find("fuselage", 1, true) ~= nil
                    or nl:find("body", 1, true) ~= nil
                    or nl:find("chassis", 1, true) ~= nil
                    or nl:find("main", 1, true) ~= nil
                    or nl:find("core", 1, true) ~= nil
                    or nl:find("cabin", 1, true) ~= nil
                    or nl:find("tower", 1, true) ~= nil
                    or nl:find("sail", 1, true) ~= nil
                    or nl:find("conning", 1, true) ~= nil
                    or nl:find("periscope", 1, true) ~= nil
                    or nl:find("engine", 1, true) ~= nil
                    or nl:find("wing", 1, true) ~= nil

                local isBadPart = nl:find("rotor", 1, true) ~= nil
                    or nl:find("blade", 1, true) ~= nil
                    or nl:find("prop", 1, true) ~= nil
                    or nl:find("smoke", 1, true) ~= nil
                    or nl:find("muzzle", 1, true) ~= nil
                    or nl:find("flare", 1, true) ~= nil
                    or nl:find("light", 1, true) ~= nil
                    or nl:find("trail", 1, true) ~= nil
                    or nl:find("beam", 1, true) ~= nil
                    or nl:find("water", 1, true) ~= nil
                    or nl:find("bubble", 1, true) ~= nil
                    or nl:find("glass", 1, true) ~= nil
                    or nl:find("window", 1, true) ~= nil
                    or nl:find("wheel", 1, true) ~= nil
                    or nl:find("camera", 1, true) ~= nil
                    or d:IsA("Seat") or d:IsA("VehicleSeat")

                if not isBadPart and (d.Transparency < 0.96 or isHitboxName) then
                    local score = M.min(sz.X * sz.Y * sz.Z, 8000) * 0.08 + mag * 12
                    if isHitboxName then score += 4500 end
                    if nl:find("hitbox", 1, true) or nl:find("hull", 1, true) or nl:find("fuselage", 1, true) then
                        score += 2500
                    end
                    if prim and d == prim then score += 2000 end
                    if d.CanQuery then score += 1200 end
                    if d.CanCollide then score += 800 end
                    if centerPos then
                        score -= (d.Position - centerPos).Magnitude * 8
                    end
                    if cat == "Submarine" then
                        if nl:find("tower", 1, true) or nl:find("sail", 1, true) or nl:find("conning", 1, true) or nl:find("hull", 1, true) then
                            score += 2600
                        end
                        score += M.clamp(d.Position.Y * 18, -800, 1200)
                    elseif cat == "Drone" then
                        if nl:find("drone", 1, true) or nl:find("uav", 1, true) or nl:find("frame", 1, true)
                            or nl:find("body", 1, true) or nl:find("core", 1, true) or nl:find("hitbox", 1, true) then
                            score += 2800
                        end
                    end
                    if score > bestScore then
                        bestScore = score
                        bestPart = d
                    end
                end
            end
        end
    end

    if not bestPart then
        bestPart = prim or model:FindFirstChildWhichIsA("BasePart", true)
    end
    if not vEntry then
        vEntry = {}
        VehicleTargetCache[model] = vEntry
    end
    vEntry.aimPart = bestPart
    vEntry.boundRadius = boundRadius
    vEntry.cat = cat
    return bestPart, boundRadius
end

local function refreshSubAndAC130List()
    local now = M.clock()
    if (now - lastSubAC130Scan) < 0.55 then
        return TrackedSubAndAC130
    end
    lastSubAC130Scan = now
    local list, seen = {}, {}
    local function tryAdd(m, hintCat)
        if not (m and m.Parent and m:IsA("Model")) or seen[m] then return end
        local cat = classifySubOrAC130(m, hintCat)
        if cat then
            seen[m] = true
            list[#list + 1] = {model = m, cat = cat}
        end
    end

    -- 1. Live VehicleESP tracked models
    local vesTracked = Runtime.VehicleESP and Runtime.VehicleESP.Tracked
    if type(vesTracked) == "table" then
        for m, hintCat in pairs(vesTracked) do
            tryAdd(m, hintCat)
        end
    end

    -- 2. Scan ALL non-debris folders & models inside Game Systems (catches Submarines regardless of folder name!)
    local gs = workspace:FindFirstChild("Game Systems")
    if gs then
        for _, ch in ipairs(gs:GetChildren()) do
            if ch:IsA("Model") then
                tryAdd(ch, nil)
            elseif ch:IsA("Folder") then
                local nl = ch.Name:lower()
                if not SubScanCfg.skipFolders[nl] then
                    local hint = (nl:find("drone", 1, true) or nl:find("uav", 1, true) or nl == "rc workspace") and "Drone"
                        or (nl:find("sub", 1, true) and "Submarine")
                        or nil
                    for _, sub in ipairs(ch:GetChildren()) do
                        if sub:IsA("Model") then
                            tryAdd(sub, hint)
                        elseif sub:IsA("Folder") then
                            local snl = sub.Name:lower()
                            local subHint = (snl:find("drone", 1, true) or snl:find("uav", 1, true)) and "Drone"
                                or (snl:find("sub", 1, true) and "Submarine")
                                or hint
                            for _, sub2 in ipairs(sub:GetChildren()) do
                                if sub2:IsA("Model") then
                                    tryAdd(sub2, subHint)
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    -- 3. Scan top-level workspace for directly-spawned AC-130 Gunships, Drones/UAVs, or Submarines
    for _, ch in ipairs(workspace:GetChildren()) do
        if ch:IsA("Model") then
            tryAdd(ch, nil)
        elseif ch:IsA("Folder") then
            local nl = ch.Name:lower()
            if nl:find("gunship", 1, true) or nl:find("ac-130", 1, true) or nl:find("ac130", 1, true)
                or nl:find("drone", 1, true) or nl:find("uav", 1, true) or nl == "rc workspace"
                or nl:find("sub", 1, true) or nl:find("boat", 1, true) or nl:find("ship", 1, true) or nl:find("naval", 1, true) then
                local hint = (nl:find("drone", 1, true) or nl:find("uav", 1, true) or nl == "rc workspace") and "Drone"
                    or (nl:find("sub", 1, true) and "Submarine")
                    or nil
                for _, sub in ipairs(ch:GetChildren()) do
                    if sub:IsA("Model") then
                        tryAdd(sub, hint)
                    end
                end
            end
        end
    end

    TrackedSubAndAC130 = list
    return list
end

function GunMods.dumpSubAndAC130(addLine, compactParts)
    lastSubAC130Scan = -100
    local subList = refreshSubAndAC130List()
    addLine("Detected Submarines, AC-130s & Drones (" .. tostring(#subList) .. "):")
    local myVehNow = getLocalVehicleAndSeat()
    for i = 1, M.min(#subList, 8) do
        local rec = subList[i]
        local m = rec.model
        if m and m.Parent then
            local owned = isModelOwnedByLocalPlayer(m, myVehNow)
            local alive = isTargetVehicleAlive(m)
            local part = getBestVehicleTargetPart(m, rec.cat)
            local line = M.fmtStr("  [%s] %s | alive=%s own=%s part=%s",
                tostring(rec.cat), m:GetFullName(), tostring(alive), tostring(owned), part and part.Name or "nil")
            addLine(line)
            compactParts[#compactParts + 1] = M.fmtStr("%s:%s(own=%s)", tostring(rec.cat), m.Name, tostring(owned))
        end
    end
    local gs = workspace:FindFirstChild("Game Systems")
    if gs then
        local navalNames = {}
        for _, f in ipairs(gs:GetChildren()) do
            local fl = f.Name:lower()
            if fl:find("sub", 1, true) or fl:find("boat", 1, true) or fl:find("ship", 1, true) or fl:find("naval", 1, true) or fl:find("gunship", 1, true) or fl:find("drone", 1, true) or fl:find("uav", 1, true) or fl == "rc workspace" then
                local chN = {}
                for _, c in ipairs(f:GetChildren()) do chN[#chN + 1] = c.Name end
                navalNames[#navalNames + 1] = f.Name .. "[" .. table.concat(chN, ",") .. "]"
            end
        end
        if #navalNames > 0 then
            local nLine = "Naval/Gunship Folders: " .. table.concat(navalNames, " | ")
            addLine(nLine)
            compactParts[#compactParts + 1] = nLine
        end
    end
end

local function resolveVehicleTargetVisibility(origin, aimPart, vehModel, vCat)
    local localChar = Player.Character
    if not (localChar and aimPart and aimPart.Parent and vehModel and vehModel.Parent) then
        return false, nil
    end
    if Env.sneeky_wallbang or not Env.sneeky_wallcheck then
        return true, aimPart
    end

    local targetPos = aimPart.Position
    local dirVec = targetPos - origin
    local dist = dirVec.Magnitude
    if dist <= 0.05 then
        return true, aimPart
    end
    local unitDir = dirVec / dist

    if isBlockedByEnemyBaseShield(origin, targetPos, nil) then
        return false, nil
    end

    refreshRayFilter(localChar)
    local curOrigin = origin
    for _ = 1, 14 do
        if (targetPos - curOrigin):Dot(unitDir) <= 0.1 then
            return true, aimPart
        end
        local hit = raycastInfinite(curOrigin, targetPos, rp)
        if not hit then
            return true, aimPart
        end
        if hit.Instance:IsDescendantOf(vehModel) then
            if isWindowOrPassPart(hit.Instance, true) then
                curOrigin = hit.Position + unitDir * 0.12
            else
                return true, hit.Instance
            end
        elseif isActiveBaseShieldBarrier(hit.Instance) then
            return false, nil
        elseif isWindowOrPassPart(hit.Instance, false) then
            curOrigin = hit.Position + unitDir * 0.12
        elseif vCat == "Submarine" and (hit.Material == Enum.Material.Water or hit.Instance:IsA("Terrain")) and hit.Position.Y <= 12 then
            -- Submerged submarines lie below water/ocean level: allow lock cleanly!
            return true, aimPart
        else
            return false, nil
        end
    end
    return true, aimPart
end

-- Unified Advanced Target Selector (Enemy Players + Remote/Unmanned Submarines + AC-130 Gunships):
--   - Wallbang ON: 100% direct HEADSHOT on any enemy player regardless of vehicle, armor, wall, base shield, or cover
--   - True 360-degree targeting when FOV == inf (works for both infantry Silent Aim & vehicles!)
--   - Multi-point FOV detection (Head -> Root -> Enemy Vehicle Pivot) so riders inside tanks/jets/helis lock cleanly onto Head
--   - StreamingEnabled auto-stream assist + multi-origin cover-clip fallback when Wallbang OFF
local BF_PLACE_IDS = {
    [2753915549] = true, -- First Sea
    [4442272183] = true, -- Second Sea
    [7449423635] = true, -- Third Sea
}

function Core.isBloxFruits()
    local bf = Runtime.BloxFruits
    local now = M.clock()
    if bf.detected ~= nil and (now - bf.lastDetectT) < 5.0 then
        return bf.detected
    end
    bf.lastDetectT = now
    if game.GameId == 994732206 or BF_PLACE_IDS[game.PlaceId] then
        bf.detected = true
        return true
    end
    local hasEnemies = workspace:FindFirstChild("Enemies") ~= nil
    local hasChars = workspace:FindFirstChild("Characters") ~= nil
    local hasOrigin = workspace:FindFirstChild("_WorldOrigin") ~= nil
    local hasNet = (ReplicatedStorage:FindFirstChild("Remotes") ~= nil and ReplicatedStorage.Remotes:FindFirstChild("CommF_") ~= nil)
        or (ReplicatedStorage:FindFirstChild("Modules") ~= nil and ReplicatedStorage.Modules:FindFirstChild("Net") ~= nil)
    bf.detected = (hasEnemies and (hasChars or hasOrigin or hasNet))
    return bf.detected
end

function Core.isBloxFruitsBossModel(model, hum)
    if not model then return false end
    if model.Parent and model.Parent.Name == "SeaBeasts" then return true end
    local nl = model.Name:lower()
    if nl:find("boss", 1, true) or nl:find("sea beast", 1, true) or nl:find("seabeast", 1, true)
        or nl:find("terrorshark", 1, true) or nl:find("leviathan", 1, true)
        or nl:find("rip_indra", 1, true) or nl:find("dough king", 1, true)
        or nl:find("cake queen", 1, true) or nl:find("soul reaper", 1, true)
        or nl:find("darkbeard", 1, true) or nl:find("cursed captain", 1, true)
        or nl:find("tyrant", 1, true) or nl:find("captain elephant", 1, true)
        or nl:find("beautiful pirate", 1, true) or nl:find("stone", 1, true) then
        return true
    end
    if hum and hum.MaxHealth >= 25000 then
        return true
    end
    return false
end

function Core.isBloxFruitsAlly(plr)
    if not (plr and Player and plr ~= Player) then return false end
    local pName = plr.Name
    local myAllies = Player:FindFirstChild("Allies")
    if myAllies and (myAllies:FindFirstChild(pName) or myAllies:FindFirstChild(tostring(plr.UserId))) then
        return true
    end
    local okGui, allied = pcall(function()
        local pg = Player:FindFirstChildOfClass("PlayerGui")
        local main = pg and pg:FindFirstChild("Main")
        local alliesFrame = main and main:FindFirstChild("Allies")
        local cont = alliesFrame and alliesFrame:FindFirstChild("Container")
        local alliesList = cont and cont:FindFirstChild("Allies")
        local scroll = alliesList and alliesList:FindFirstChild("ScrollingFrame")
        if scroll then
            for _, ch in ipairs(scroll:GetChildren()) do
                if ch.Name == pName then return true end
            end
        end
        return false
    end)
    return okGui and allied == true
end

function Core.isTeammatePlayer(plr)
    if not Env.sneeky_teamcheck then return false end
    if not (plr and Player and plr ~= Player) then return false end
    if Core.isBloxFruits() then
        -- Blox Fruits rule: Marines cannot damage Marines; Pirates CAN fight Pirates unless Allied!
        if Player.Team and plr.Team and Player.Team.Name == "Marines" and plr.Team.Name == "Marines" then
            return true
        end
        if Core.isBloxFruitsAlly(plr) then
            return true
        end
        return false
    end
    if plr.Neutral or Player.Neutral then return false end
    if plr.Team ~= nil and Player.Team ~= nil and plr.Team == Player.Team then
        return true
    end
    return false
end

function Core.getBloxFruitsNpcFolders()
    local folders = {}
    local en = workspace:FindFirstChild("Enemies")
    if en then folders[#folders + 1] = en end
    if Env.sneeky_bf_lock_bosses ~= false then
        local sb = workspace:FindFirstChild("SeaBeasts")
        if sb then folders[#folders + 1] = sb end
    end
    return folders
end

function Core.pickNpcAimPart(model, prefPart, cam, screenRef)
    if not (model and model.Parent) then return nil end
    local head = model:FindFirstChild("Head")
    local torso = model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso") or model:FindFirstChild("LowerTorso")
    local root = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart or torso
    if prefPart == "Head" then
        return head or root or torso or model:FindFirstChildWhichIsA("BasePart")
    elseif prefPart == "Torso" then
        return torso or root or head or model:FindFirstChildWhichIsA("BasePart")
    elseif prefPart == "Closest" and cam and screenRef then
        local bestP, bestD = nil, math.huge
        for _, cand in ipairs({head, torso, root}) do
            if cand and cand.Parent then
                local vp = cam:WorldToViewportPoint(cand.Position)
                if vp.Z > 0 then
                    local sd = (Vector2.new(vp.X, vp.Y) - screenRef).Magnitude
                    if sd < bestD then bestD = sd; bestP = cand end
                end
            end
        end
        return bestP or root or head or torso or model:FindFirstChildWhichIsA("BasePart")
    end
    return root or head or torso or model:FindFirstChildWhichIsA("BasePart")
end

function Core.pickPlayerAimPart(char, entry, prefPart, cam, screenRef)
    local head  = (entry and entry.head and entry.head.Parent == char) and entry.head or char:FindFirstChild("Head")
    local torso = (entry and entry.torso and entry.torso.Parent == char) and entry.torso or (char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("LowerTorso"))
    local root  = (entry and entry.root and entry.root.Parent == char) and entry.root or (char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart)

    if prefPart == "Torso" then
        return torso or root or head
    elseif prefPart == "HumanoidRootPart" or prefPart == "Root" then
        return root or torso or head
    elseif prefPart == "Closest" and cam and screenRef then
        local bestP, bestD = nil, math.huge
        for _, cand in ipairs({head, torso, root}) do
            if cand and cand.Parent then
                local vp = cam:WorldToViewportPoint(cand.Position)
                if vp.Z > 0 then
                    local sd = (Vector2.new(vp.X, vp.Y) - screenRef).Magnitude
                    if sd < bestD then
                        bestD = sd
                        bestP = cand
                    end
                end
            end
        end
        return bestP or head or torso or root
    end
    return head or torso or root or char:FindFirstChildWhichIsA("BasePart")
end

local function getTarget(origin, forVehicle, bypassSilentCheck, overridePartName)
    if not Config.Active then
        return nil, nil, nil, nil, nil, nil, false
    end
    if not bypassSilentCheck and not Env.sneeky_silent_aim and not Env.sneeky_aimbot then
        return nil, nil, nil, nil, nil, nil, false
    end

    local cam = workspace.CurrentCamera
    if not cam then
        return nil, nil, nil, nil, nil, nil, false
    end
    local camPos = cam.CFrame.Position
    origin = origin or camPos

    local myEntry = PlayerCache[Player]
    local myHead = myEntry and myEntry.head and myEntry.head.Parent and myEntry.head or (Player.Character and Player.Character:FindFirstChild("Head"))
    local myRoot = myEntry and myEntry.root and myEntry.root.Parent and myEntry.root or (Player.Character and Player.Character:FindFirstChild("HumanoidRootPart"))
    local fallbackOrigin1 = (myHead and myHead.Position) or origin
    local fallbackOrigin2 = (myRoot and (myRoot.Position + Vector3.new(0, 1.5, 0))) or fallbackOrigin1

    local fovSize = tonumber(Env.sneeky_fov_size) or 140
    local isInfFov = (fovSize == math.huge or fovSize >= 1e9)
    local maxFovDist = isInfFov and math.huge or fovSize
    local screenRef = getAimScreenCenter(cam)
    local myVehNow, mySeatNow = getLocalVehicleAndSeat()
    local inVehicle = forVehicle or (myVehNow ~= nil)
    local myVehClass = myVehNow and getLocalVehicleClass(myVehNow, mySeatNow) or "Ground"
    local wallbangOn = (Env.sneeky_wallbang == true)
    local desiredPart = overridePartName or "Head"
    local now = M.clock()

    -- Manual / Locked Target Priority (Easy Target Switching for Mobile & PC!)
    local ab = Runtime.Aimbot
    if ab and ab.manualPlr then
        local mPlr = ab.manualPlr
        if mPlr and mPlr.Parent and mPlr ~= Player and not Core.isTeammatePlayer(mPlr) then
            local mEntry = PlayerCache[mPlr] or refreshPlayerCacheEntry(mPlr)
            local mChar = (mEntry and mEntry.char and mEntry.char.Parent) and mEntry.char or mPlr.Character
            local mHum = mChar and ((mEntry and mEntry.hum and mEntry.hum.Parent == mChar) and mEntry.hum or mChar:FindFirstChildOfClass("Humanoid"))
            if mChar and mChar.Parent and (not mHum or mHum.Health > 0) and not ((mEntry and mEntry.ff) or isPlayerShielded(mPlr, mChar, mHum)) then
                local mPart = Core.pickPlayerAimPart(mChar, mEntry, desiredPart, cam, screenRef)
                if mPart and mPart.Parent then
                    local okHit, hitPart, hitMode, hitVeh, pierceWin = resolveTargetHitMode(origin, mPart, mChar, mEntry)
                    if not okHit and (fallbackOrigin1 - origin).Magnitude > 0.5 then
                        okHit, hitPart, hitMode, hitVeh, pierceWin = resolveTargetHitMode(fallbackOrigin1, mPart, mChar, mEntry)
                    end
                    if okHit and hitPart and hitPart.Parent then
                        if Env.sneeky_aimbot_lock_mode == "Locked" or (now - (ab.lastSwitchT or 0)) < 1.25 then
                            return hitPart, nil, mChar, mPlr, hitMode, hitVeh, pierceWin
                        end
                        local mp = cam:WorldToViewportPoint(hitPart.Position)
                        if isInfFov or (mp.Z > 0 and (Vector2.new(mp.X, mp.Y) - screenRef).Magnitude <= (maxFovDist * 1.15)) then
                            return hitPart, nil, mChar, mPlr, hitMode, hitVeh, pierceWin
                        else
                            ab.manualPlr = nil
                        end
                    end
                end
            else
                ab.manualPlr = nil
            end
        else
            ab.manualPlr = nil
        end
    elseif ab and ab.manualNpc then
        local mNpc = ab.manualNpc
        if mNpc and mNpc.Parent then
            local mHum = mNpc:FindFirstChildOfClass("Humanoid")
            if not mHum or mHum.Health > 0 then
                local mPart = Core.pickNpcAimPart(mNpc, desiredPart, cam, screenRef)
                if mPart and mPart.Parent then
                    local okHit, hitPart, hitMode, hitVeh, pierceWin = resolveTargetHitMode(origin, mPart, mNpc, nil)
                    if not okHit and (fallbackOrigin1 - origin).Magnitude > 0.5 then
                        okHit, hitPart, hitMode, hitVeh, pierceWin = resolveTargetHitMode(fallbackOrigin1, mPart, mNpc, nil)
                    end
                    if okHit and hitPart and hitPart.Parent then
                        if Env.sneeky_aimbot_lock_mode == "Locked" or (now - (ab.lastSwitchT or 0)) < 1.25 then
                            return hitPart, nil, mNpc, nil, hitMode, hitVeh, pierceWin
                        end
                        local mp = cam:WorldToViewportPoint(hitPart.Position)
                        if isInfFov or (mp.Z > 0 and (Vector2.new(mp.X, mp.Y) - screenRef).Magnitude <= (maxFovDist * 1.15)) then
                            return hitPart, nil, mNpc, nil, hitMode, hitVeh, pierceWin
                        else
                            ab.manualNpc = nil
                        end
                    end
                end
            else
                ab.manualNpc = nil
            end
        else
            ab.manualNpc = nil
        end
    end

    local isBF = Core.isBloxFruits()
    local targetModeBF = isBF and tostring(Env.sneeky_bf_target_type or "Both") or "Players"
    local scanPlayers = (not isBF) or (targetModeBF == "Players" or targetModeBF == "Both")
    local scanNpcs = isBF and (targetModeBF == "NPCs" or targetModeBF == "Both")

    local cPart, cScore = nil, math.huge
    local cChar, cPlr, cMode, cVeh, cPierceWin = nil, nil, nil, nil, false
    local foundPlayerTarget = false

    -- 1. Enemy Players (Universal R6/R15/Custom + Vehicle Riders + Blox Fruits PvP)
    for _, player in next, (scanPlayers and Players:GetPlayers() or {}) do
        if player == Player then continue end
        if Core.isTeammatePlayer(player) then continue end

        local entry = PlayerCache[player]
        local char = (entry and entry.char and entry.char.Parent) and entry.char or player.Character
        if not (char and char.Parent) then continue end

        local hum = (entry and entry.hum and entry.hum.Parent == char) and entry.hum or char:FindFirstChildOfClass("Humanoid")
        if hum and hum.Health <= 0 then continue end
        if (entry and entry.ff) or isPlayerShielded(player, char, hum) then continue end

        local headPart = Core.pickPlayerAimPart(char, entry, desiredPart, cam, screenRef)
        if not headPart then
            if entry and (now - (entry.lastStreamReq or -100)) >= 1.5 then
                entry.lastStreamReq = now
                local okP, pCF = pcall(char.GetPivot, char)
                if okP and pCF and Player.RequestStreamAroundAsync then
                    task.spawn(pcall, Player.RequestStreamAroundAsync, Player, pCF.Position)
                end
            end
        end
        if not (headPart and headPart.Parent) then continue end

        local pos = cam:WorldToViewportPoint(headPart.Position)
        local screenDist
        if pos.Z <= 0 then
            -- Behind camera: allow full 360-degree targeting whenever FOV is inf!
            if not isInfFov then
                continue
            end
            screenDist = 10000 + (headPart.Position - origin).Magnitude
        else
            screenDist = (Vector2.new(pos.X, pos.Y) - screenRef).Magnitude
            if not isInfFov and screenDist > maxFovDist then
                -- Multi-point FOV assist: check Root + Vehicle Pivot so aiming at an enemy's vehicle/body still snaps straight to Head!
                local matchedInFov = false
                local rootPart = (entry and entry.root and entry.root.Parent == char) and entry.root or char:FindFirstChild("HumanoidRootPart")
                if rootPart and rootPart.Parent then
                    local rPos = cam:WorldToViewportPoint(rootPart.Position)
                    if rPos.Z > 0 then
                        local rDist = (Vector2.new(rPos.X, rPos.Y) - screenRef).Magnitude
                        if rDist <= maxFovDist then
                            screenDist = rDist
                            matchedInFov = true
                        end
                    end
                end
                if not matchedInFov then
                    local eVeh = getEnemyVehicleModel(char, entry)
                    if eVeh and eVeh.Parent then
                        local okP, vCF = pcall(eVeh.GetPivot, eVeh)
                        if okP and vCF then
                            local vPos = cam:WorldToViewportPoint(vCF.Position)
                            if vPos.Z > 0 then
                                local vDist = (Vector2.new(vPos.X, vPos.Y) - screenRef).Magnitude
                                if vDist <= (maxFovDist + (wallbangOn and 45 or 20)) then
                                    screenDist = vDist
                                    matchedInFov = true
                                end
                            end
                        end
                    end
                end
                if not matchedInFov then
                    continue
                end
            end
        end

        local okHit, hitPart, hitMode, hitVeh, pierceWin = resolveTargetHitMode(origin, headPart, char, entry)
        if not okHit and (fallbackOrigin1 - origin).Magnitude > 0.5 then
            okHit, hitPart, hitMode, hitVeh, pierceWin = resolveTargetHitMode(fallbackOrigin1, headPart, char, entry)
        end
        if not okHit and (fallbackOrigin2 - fallbackOrigin1).Magnitude > 0.5 then
            okHit, hitPart, hitMode, hitVeh, pierceWin = resolveTargetHitMode(fallbackOrigin2, headPart, char, entry)
        end
        if not okHit or not hitPart then continue end

        local worldDist = (hitPart.Position - origin).Magnitude
        local score = isInfFov and worldDist or screenDist
        -- Slight screen-center + low-HP finish bias when Wallbang is ON for faster kills
        if wallbangOn and not isInfFov then
            if hum and hum.Health > 0 and hum.MaxHealth > 0 then
                score = score * (0.88 + 0.12 * M.clamp(hum.Health / hum.MaxHealth, 0, 1))
            end
        end
        if inVehicle and not wallbangOn then
            local rangeLimit = (myVehClass == "Aircraft" or myVehClass == "Naval") and 6500 or 4200
            if worldDist > rangeLimit then
                score = score + 100000 + worldDist
            end
        end

        if score < cScore then
            cPart = hitPart
            cScore = score
            cChar = char
            cPlr = player
            cMode = hitMode
            cVeh = hitVeh
            cPierceWin = pierceWin
            foundPlayerTarget = true
        end
    end

    -- 1b. Blox Fruits NPCs, Bosses, Raid Bosses & Sea Beasts (workspace.Enemies + workspace.SeaBeasts)
    if scanNpcs then
        local npcFolders = Core.getBloxFruitsNpcFolders()
        local bossPri = (Env.sneeky_bf_lock_bosses ~= false)
        for fi = 1, #npcFolders do
            local folder = npcFolders[fi]
            if folder and folder.Parent then
                for _, npc in ipairs(folder:GetChildren()) do
                    if npc:IsA("Model") and npc ~= Player.Character then
                        local hum = npc:FindFirstChildOfClass("Humanoid")
                        if not hum or hum.Health > 0 then
                            local aimPart = Core.pickNpcAimPart(npc, desiredPart, cam, screenRef)
                            if aimPart and aimPart.Parent then
                                local pos = cam:WorldToViewportPoint(aimPart.Position)
                                local screenDist
                                if pos.Z <= 0 then
                                    if not isInfFov then continue end
                                    screenDist = 10000 + (aimPart.Position - origin).Magnitude
                                else
                                    screenDist = (Vector2.new(pos.X, pos.Y) - screenRef).Magnitude
                                    if not isInfFov and screenDist > maxFovDist then
                                        continue
                                    end
                                end
                                local okHit, hitPart, hitMode, hitVeh, pierceWin = resolveTargetHitMode(origin, aimPart, npc, nil)
                                if not okHit and (fallbackOrigin1 - origin).Magnitude > 0.5 then
                                    okHit, hitPart, hitMode, hitVeh, pierceWin = resolveTargetHitMode(fallbackOrigin1, aimPart, npc, nil)
                                end
                                if okHit and hitPart and hitPart.Parent then
                                    local worldDist = (hitPart.Position - origin).Magnitude
                                    local score = isInfFov and worldDist or screenDist
                                    if bossPri and Core.isBloxFruitsBossModel(npc, hum) then
                                        score = score * 0.72
                                    end
                                    if score < cScore then
                                        cPart = hitPart
                                        cScore = score
                                        cChar = npc
                                        cPlr = nil
                                        cMode = hitMode or "HEAD"
                                        cVeh = hitVeh
                                        cPierceWin = pierceWin
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    -- 2. Remote / Unmanned Enemy Submarines, AC-130 Gunships & ALL Drones/UAVs! (Skipped in Blox Fruits)
    local lockSub = (not isBF) and (Env.sneeky_lock_submarines ~= false)
    local lockAC130 = (not isBF) and (Env.sneeky_lock_ac130 ~= false)
    local lockDrones = (not isBF) and (Env.sneeky_lock_drones ~= false)
    if (lockSub or lockAC130 or lockDrones) and not (wallbangOn and foundPlayerTarget) then
        local vehList = refreshSubAndAC130List()
        local vpMin = M.min(cam.ViewportSize.X, cam.ViewportSize.Y)
        for i = 1, #vehList do
            local rec = vehList[i]
            local vModel = rec.model
            local vCat = rec.cat
            local allowed = (vCat == "Submarine" and lockSub)
                or (vCat == "AC130" and lockAC130)
                or (vCat == "Drone" and lockDrones)

            if allowed and isTargetVehicleAlive(vModel) and not isModelOwnedByLocalPlayer(vModel, myVehNow) then
                local aimPart, boundRadius = getBestVehicleTargetPart(vModel, vCat)
                if aimPart and aimPart.Parent then
                    local aimWorldPos = aimPart.Position
                    local pos = cam:WorldToViewportPoint(aimWorldPos)
                    local screenDist
                    if pos.Z <= 0 then
                        if not isInfFov then
                            continue
                        end
                        screenDist = 10000 + (aimWorldPos - origin).Magnitude
                    else
                        screenDist = (Vector2.new(pos.X, pos.Y) - screenRef).Magnitude
                        if not isInfFov and screenDist > maxFovDist then
                            -- Angular silhouette grace (plus 16px lock grace for small fast Drones/UAVs!)
                            local baseMinGrace = (vCat == "Drone") and 16 or 0
                            local angPx = M.clamp((boundRadius / M.max(pos.Z, 1)) * vpMin * 0.65, baseMinGrace, 80)
                            local effDist = M.max(0, screenDist - angPx)
                            if effDist > maxFovDist then
                                continue
                            end
                            screenDist = effDist
                        end
                    end

                    local okVis, hitPart = resolveVehicleTargetVisibility(origin, aimPart, vModel, vCat)
                    if not okVis and (fallbackOrigin1 - origin).Magnitude > 0.5 then
                        okVis, hitPart = resolveVehicleTargetVisibility(fallbackOrigin1, aimPart, vModel, vCat)
                    end
                    if not okVis or not hitPart then continue end

                    local worldDist = (hitPart.Position - origin).Magnitude
                    local score = isInfFov and worldDist or screenDist
                    if inVehicle and worldDist > 9000 then
                        score = score + 100000 + worldDist
                    end

                    if score < cScore then
                        cPart = hitPart
                        cScore = score
                        cChar = nil
                        cPlr = nil
                        cMode = "VEHICLE"
                        cVeh = vModel
                        cPierceWin = false
                    end
                end
            end
        end
    end

    return cPart, nil, cChar, cPlr, cMode, cVeh, cPierceWin
end

Env.__YUI_SILENT_GET_TARGET = getTarget

local DrawLib = {}
DrawLib.__index = DrawLib

function DrawLib.new(sFOV, tFunc, mCenter)
    local self = setmetatable({}, DrawLib)
    self.size = tonumber(sFOV) or 140
    self.func = tFunc
    self.on = false
    self.center = mCenter and true or false
    self.lastRadius = -1
    self.lastGreen = nil
    self.lastPosX = -1
    self.lastPosY = -1
    self.lastFromX = -1
    self.lastFromY = -1
    self.lastToX = -1
    self.lastToY = -1

    self.p = Instance.new("ScreenGui")
    self.p.ResetOnSpawn = false
    self.p.IgnoreGuiInset = true
    self.p.DisplayOrder = Core.getDisplayOrder(1, 40)
    Core.protectGui(self.p)

    do
        self.fov = Instance.new("Frame", self.p)
        self.fov.Name = Core.randomGuidName()
        self.fov.AnchorPoint = Vector2.new(0.5, 0.5)
        local r = M.clamp(self.size == math.huge and 9999 or self.size, 0, 9999)
        self.fov.Size = UDim2.fromOffset(r * 2, r * 2)
        self.fov.Position = UDim2.fromOffset(0, 0)
        self.fov.BackgroundTransparency = 1
        self.fov.ZIndex = 8
        self.fov.Visible = self.on

        local corner = Instance.new("UICorner", self.fov)
        corner.Name = Core.randomGuidName()
        corner.CornerRadius = UDim.new(1, 0)

        local stroke = Instance.new("UIStroke", self.fov)
        stroke.Name = Core.randomGuidName()
        stroke.Color = Color3.new(1, 0, 0)
        stroke.Thickness = 1.6
        stroke.LineJoinMode = Enum.LineJoinMode.Round
        stroke.Transparency = 0
        self.fovStroke = stroke
    end

    do
        self.line = Instance.new("Frame", self.p)
        self.line.Name = Core.randomGuidName()
        self.line.AnchorPoint = Vector2.new(0.5, 0.5)
        self.line.BorderSizePixel = 0
        self.line.Size = UDim2.fromOffset(0, 2)
        self.line.Position = UDim2.fromOffset(0, 0)
        self.line.BackgroundColor3 = Color3.new(0, 1, 0)
        self.line.BackgroundTransparency = 0.15
        self.line.ZIndex = 9
        self.line.Visible = false
    end

    local function cSet(modeState)
        if self.lastGreen == modeState then return end
        self.lastGreen = modeState
        local colour
        if modeState == "MISSILE" then
            colour = Color3.fromRGB(0, 235, 255)
        elseif modeState == "WALLBANG" then
            colour = Color3.fromRGB(255, 55, 200)
        elseif modeState then
            colour = Color3.new(0, 1, 0)
        else
            colour = Color3.new(1, 0, 0)
        end
        if self.fovStroke then
            self.fovStroke.Color = colour
        end
        if self.line then
            self.line.BackgroundColor3 = colour
        end
    end

    self.connection = RunService.RenderStepped:Connect(function()
        local cam = workspace.CurrentCamera
        if self.on and Config.Active and cam and self.p and self.p.Parent then
            local pos = getAimScreenCenter(cam)
            local renderRadius = M.clamp(self.size == math.huge and 9999 or self.size, 0, 9999)

            if self.fov then
                if self.lastPosX ~= pos.X or self.lastPosY ~= pos.Y then
                    self.lastPosX = pos.X
                    self.lastPosY = pos.Y
                    self.fov.Position = UDim2.fromOffset(pos.X, pos.Y)
                end
                if self.lastRadius ~= renderRadius then
                    self.lastRadius = renderRadius
                    self.fov.Size = UDim2.fromOffset(renderRadius * 2, renderRadius * 2)
                end
                if not self.fov.Visible then self.fov.Visible = true end
            end

            if self.line then
                local inVeh = (getLocalVehicleAndSeat() ~= nil)
                local previewAllowed = Env.sneeky_silent_aim or Env.sneeky_aimbot or (Env.sneeky_legacy_mm and inVeh)
                local c, cpos = nil, nil
                if previewAllowed then
                    local prefP = (Env.sneeky_aimbot and not Env.sneeky_silent_aim) and (Env.sneeky_aimbot_part or "Head") or "Head"
                    c, cpos = self.func(cam.CFrame.Position, inVeh, true, prefP)
                end
                if c or cpos then
                    local worldPos = cpos or (c.ClassName == "Model" and c:GetPivot().Position or c.Position)
                    local p3d = cam:WorldToViewportPoint(worldPos)
                    if p3d.Z > 0 then
                        if (not self.line.Visible)
                            or M.abs(p3d.X - self.lastToX) >= 0.5 or M.abs(p3d.Y - self.lastToY) >= 0.5
                            or M.abs(pos.X - self.lastFromX) >= 0.5 or M.abs(pos.Y - self.lastFromY) >= 0.5 then
                            self.lastFromX = pos.X
                            self.lastFromY = pos.Y
                            self.lastToX = p3d.X
                            self.lastToY = p3d.Y
                            local p = Vector2.new(p3d.X, p3d.Y)
                            local npos = (pos + p) * 0.5
                            local l = (pos - p).Magnitude
                            local a = math.atan2(p.Y - pos.Y, p.X - pos.X)

                            self.line.Position = UDim2.fromOffset(npos.X, npos.Y)
                            self.line.Size = UDim2.fromOffset(l, 2)
                            self.line.Rotation = math.deg(a)
                        end
                        if not self.line.Visible then self.line.Visible = true end
                        local guidingMissile = (Env.__YUI_WT_LIVE_REFS_V36 and Env.__YUI_WT_LIVE_REFS_V36.missileGuiding == true)
                        local stateTag = guidingMissile and "MISSILE" or (Env.sneeky_wallbang and "WALLBANG" or true)
                        cSet(stateTag)
                        return
                    end
                end
                if self.line.Visible then self.line.Visible = false end
                cSet(false)
            end
        else
            if self.fov and self.fov.Visible then self.fov.Visible = false end
            if self.line and self.line.Visible then self.line.Visible = false end
            cSet(false)
        end
    end)

    return self
end

function DrawLib:set(sFOV)
    self.size = tonumber(sFOV) or 140
end

function DrawLib:start()
    self.lastGreen = nil
    self.lastToX = -1
    self.on = true
end

function DrawLib:stop()
    self.on = false
end

function DrawLib:terminate()
    self.on = nil
    if self.connection then
        pcall(function() self.connection:Disconnect() end)
        self.connection = nil
    end
    if self.p then
        pcall(function() self.p:Destroy() end)
        self.p = nil
        self.fov = nil
        self.fovStroke = nil
        self.line = nil
    end
end

local ActiveHomingCasts = {}
local MissileTracker = {
    activeList = {},
    launched   = {}, -- GUID Label -> {part, char, veh, mode, rocketName, born}
    lastTime   = -100,
    lastOrigin = Vector3.zero,
    lastLabel  = nil,
    lastName   = nil,
    simActive  = false, -- Dead-reckoned virtual missile when workspace visual isn't found!
    simPos     = Vector3.zero,
    simVel     = Vector3.zero,
    simSpd     = 550,
    simGrav    = Vector3.zero,
    simTurn    = 360,
    simBorn    = -100,
    simMaxTime = 7.5,
    simLastT   = 0,
}

local VehicleAimState = {
    active = false,
    inVehicle = false,
    aimPos = Vector3.zero,
    exactInterceptPos = Vector3.zero,
    wireGuidePos = Vector3.zero,
    smoothedWirePos = nil,
    smoothedAimPos = nil,
    smoothedVel = Vector3.zero,
    smoothedAccel = Vector3.zero,
    lastTargetPlr = nil,
    lastTargetKey = nil,
    lockedTargetPart = nil,
    lockedTargetEntry = nil,
    lockedTargetChar = nil,
    lockedTargetPlr = nil,
    lockedTargetMode = nil,
    lockedTargetVeh = nil,
    lastLockSeenTime = -100,
    targetPart = nil,
    targetEntry = nil,
    targetMode = nil,
    targetVeh = nil,
    origin = Vector3.zero,
    myVeh = nil,
    mySeat = nil,
    vehClass = nil,
    liveCastSpeed = nil,
    liveCastAccel = nil,
    liveCastVeh = nil,
    liveCastTime = -100,
    missileGuiding = false,
}

local function resolveMissileImpactPart(cPart, cChar, cVeh, entry)
    -- Guided missiles deal 200-1000 vehicle/splash damage: ALWAYS aim dead-center at enemy Jet/Heli/Tank hull!
    local veh = (cVeh and cVeh.Parent) and cVeh or (cChar and getEnemyVehicleModel(cChar, entry)) or nil
    if veh and veh.Parent then
        local pp = veh.PrimaryPart
        if pp and pp.Parent then return pp end
        local bestV = getBestVehicleTargetPart(veh, "Vehicle")
        if bestV and bestV.Parent then return bestV end
    end
    if cChar and cChar.Parent then
        local root = cChar:FindFirstChild("HumanoidRootPart") or cChar:FindFirstChild("UpperTorso") or cChar:FindFirstChild("Torso")
        if root and root.Parent then return root end
    end
    return cPart
end

local tryRegisterLaunchedMissile

local function notifyLocalRocketLaunched(originHint, labelStr, rocketNameStr, refs, dirHint, podNameHint)
    local now = M.clock()
    MissileTracker.lastTime = now
    local startPos = (typeof(originHint) == "Vector3" and originHint.Magnitude > 5) and originHint
        or (VehicleAimState.origin and VehicleAimState.origin.Magnitude > 5 and VehicleAimState.origin)
        or (refs and refs.camPos) or Vector3.zero
    MissileTracker.lastOrigin = startPos

    -- Initialize exact dead-reckoned in-flight missile simulation (tracks 0 -> 4000 studs even if workspace part isn't matched!)
    local rSpd = (refs and tonumber(refs.activeRocketSpd)) or 550
    local rGrav = (refs and typeof(refs.activeRocketGrav) == "Vector3") and refs.activeRocketGrav or Vector3.zero
    local rMaxRng = (refs and tonumber(refs.activeRocketRange)) or 3800
    local rTurn = (refs and tonumber(refs.activeRocketTurn)) or 360
    local launchDir = (typeof(dirHint) == "Vector3" and dirHint.Magnitude > 0.01) and dirHint.Unit
        or (refs and typeof(refs.rocketAimDir) == "Vector3" and refs.rocketAimDir.Magnitude > 0.01 and refs.rocketAimDir.Unit)
        or Vector3.new(0, 0, -1)
    MissileTracker.simActive = true
    MissileTracker.simPos = startPos
    MissileTracker.simVel = launchDir * rSpd
    MissileTracker.simSpd = rSpd
    MissileTracker.simGrav = rGrav
    MissileTracker.simTurn = rTurn
    MissileTracker.simBorn = now
    MissileTracker.simLastT = now
    MissileTracker.simMaxTime = M.clamp(rMaxRng / M.max(rSpd, 200), 6.0, 9.5)
    MissileTracker.lastPodHint = podNameHint

    if type(labelStr) == "string" and labelStr ~= "" then
        MissileTracker.lastLabel = labelStr
        local tPart = (refs and refs.missileTargetPart) or (refs and refs.targetPart) or VehicleAimState.lockedTargetPart
        MissileTracker.launched[labelStr] = {
            part = tPart,
            char = (refs and refs.targetChar) or VehicleAimState.lockedTargetChar,
            veh = (refs and refs.targetVeh) or VehicleAimState.lockedTargetVeh,
            mode = (refs and refs.targetMode) or VehicleAimState.lockedTargetMode,
            rocketName = rocketNameStr,
            born = now,
        }
    end
    if type(rocketNameStr) == "string" and rocketNameStr ~= "" then
        MissileTracker.lastName = rocketNameStr
    end

    -- Deferred scan for rockets spawned 1 frame before FireRocket:FireServer in VisualRockets / LocalPartStorage
    task.defer(function()
        for _, folderName in ipairs({"VisualRockets", "LocalPartStorage", "Rockets", "Projectiles"}) do
            local f = workspace:FindFirstChild(folderName)
            if f then
                for _, ch in ipairs(f:GetChildren()) do
                    tryRegisterLaunchedMissile(ch)
                end
            end
        end
    end)
end

local function getMissilePartPos(inst)
    if not (inst and inst.Parent) then return nil, nil, nil end
    if inst:IsA("BasePart") then
        return inst.Position, inst.AssemblyLinearVelocity, inst
    elseif inst:IsA("Model") then
        local pp = inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart")
        if pp then
            return pp.Position, pp.AssemblyLinearVelocity, pp
        end
        local okP, cf = pcall(inst.GetPivot, inst)
        if okP and cf then return cf.Position, Vector3.zero, nil end
    end
    return nil, nil, nil
end

tryRegisterLaunchedMissile = function(inst)
    if not (Config.Active and inst and inst.Parent) then return end
    local now = M.clock()
    if (now - MissileTracker.lastTime) > 0.90 then return end
    if not (inst:IsA("BasePart") or inst:IsA("Model")) then return end

    local myVeh = getLocalVehicleAndSeat()
    if myVeh and inst:IsDescendantOf(myVeh) then return end
    if Player.Character and inst:IsDescendantOf(Player.Character) then return end

    local iName = inst.Name
    local nl = iName:lower()
    -- Match War Tycoon's real rocket names: exact GUID Label, RocketName ("Ground", "BMPT Terminator", etc.),
    -- OR rocket/missile keywords, OR any fast unanchored object spawning inside VisualRockets / near launcher!
    local matched = false
    if MissileTracker.lastLabel and (iName == MissileTracker.lastLabel or MissileTracker.launched[iName] ~= nil) then
        matched = true
    elseif MissileTracker.lastName and MissileTracker.lastName ~= "" and (iName == MissileTracker.lastName or nl:find(MissileTracker.lastName:lower(), 1, true)) then
        matched = true
    elseif nl:find("rocket", 1, true) or nl:find("missile", 1, true) or nl:find("tow", 1, true)
        or nl:find("atgm", 1, true) or nl:find("torpedo", 1, true) or nl:find("wire", 1, true)
        or nl:find("projectile", 1, true) or nl:find("warhead", 1, true) then
        matched = true
    else
        local pName = (inst.Parent and inst.Parent.Name or ""):lower()
        if pName:find("rocket", 1, true) or pName:find("missile", 1, true) or pName:find("projectile", 1, true) then
            matched = true
        end
    end
    if not matched then return end

    local mPos, mVel, mainPart = getMissilePartPos(inst)
    if not mPos then return end
    local refPos = (MissileTracker.lastOrigin.Magnitude > 5) and MissileTracker.lastOrigin
        or (VehicleAimState.origin.Magnitude > 5 and VehicleAimState.origin)
        or (workspace.CurrentCamera and workspace.CurrentCamera.CFrame.Position)
    if refPos and (mPos - refPos).Magnitude <= 165 then
        local list = MissileTracker.activeList
        for i = 1, #list do
            if list[i].inst == inst then return end
        end
        list[#list + 1] = {
            inst = inst,
            part = mainPart,
            label = (MissileTracker.launched[iName] and iName) or MissileTracker.lastLabel,
            born = now,
            lastPos = mPos,
            vel = (mVel and mVel.Magnitude > 10) and mVel or Vector3.zero,
            lastT = now,
        }
    end
end

local function getActiveGuidedMissileState(now)
    local best = nil
    local list = MissileTracker.activeList
    for i = #list, 1, -1 do
        local rec = list[i]
        local inst = rec and rec.inst
        if not (inst and inst.Parent) or (now - rec.born) > 9.5 then
            table.remove(list, i)
        else
            local pos, asmVel, mainPart = getMissilePartPos(inst)
            if not pos then
                table.remove(list, i)
            else
                rec.part = mainPart or rec.part
                local dtM = now - rec.lastT
                if dtM > 0.002 and dtM < 0.25 then
                    local obsV = (pos - rec.lastPos) / dtM
                    if obsV.Magnitude > 15 and obsV.Magnitude < 4500 then
                        rec.vel = (rec.vel.Magnitude > 15) and rec.vel:Lerp(obsV, 0.65) or obsV
                    elseif asmVel and asmVel.Magnitude > 15 then
                        rec.vel = asmVel
                    end
                    rec.lastPos = pos
                    rec.lastT = now
                end
                best = rec
            end
        end
    end
    return best
end

-- Curved-Arc + Full-Velocity Target Extrapolator (accurately predicts banking Jets & Helicopters up to 4000 studs!)
local function predictCurvedTargetPos(targetPos, tVel, tAccel, dtPred)
    local speed = tVel.Magnitude
    if speed < 1.0 or dtPred <= 0.001 then
        return targetPos + tVel * dtPred
    end
    if speed >= 35 and tAccel.Magnitude >= 8 then
        local vHat = tVel / speed
        local aPar = vHat * tAccel:Dot(vHat)
        local aPerp = tAccel - aPar
        local aPerpMag = aPerp.Magnitude
        if aPerpMag >= 8 then
            -- Centripetal circular-arc integration: omega = a_perp / v (stays on Jet's real turning circle!)
            local omega = M.clamp(aPerpMag / speed, 0, 1.55)
            local theta = M.clamp(omega * dtPred, 0, 1.85)
            local r = speed / omega
            local nHat = aPerp / aPerpMag
            local arcDisp = vHat * (r * M.sin(theta)) + nHat * (r * (1 - M.cos(theta)))
            -- Gentle tangential speed change (clamped so dive/afterburner doesn't explode at long tGo)
            local parBoost = aPar * (0.5 * M.min(dtPred, 1.4) * M.min(dtPred, 1.4) * 0.35)
            return targetPos + arcDisp + parBoost
        end
    end
    local accelW = (speed > 45) and 0.30 or ((speed > 12) and 0.15 or 0.0)
    local accTerm = tAccel * (0.5 * dtPred * dtPred * accelW)
    if accTerm.Magnitude > 65 then accTerm = accTerm.Unit * 65 end
    return targetPos + tVel * dtPred + accTerm
end

-- 100% Accurate Long-Range Guided Missile Solver (0 -> 4000 studs, Jets / Helicopters / Tanks / Drones):
--   1) Uses 100% real target velocity (fixed 94%-loss bug!) + curved-arc turn prediction for banking Jets & Helis
--   2) Tracks live workspace missile OR dead-reckoned in-flight missile so tGo shrinks accurately to 0 at impact!
--   3) Smooth terminal blend (< 90 studs -> dead-center impact lock) + Proportional Navigation lateral lead
local function computeAdvancedMissileGuidance(mPos, mVel, targetPart, entry, cMode, rocketSpd, rocketGrav, turnSpeed, myVehVel, smoothedVel, smoothedAccel, targetChar, targetVeh, myVeh)
    if not (targetPart and targetPart.Parent) then
        return mPos + Vector3.new(0, 0, -200), 0
    end

    local targetPos = targetPart.Position
    local livePhysVel = getPartVelocity(targetPart, entry)
    local tVel
    if livePhysVel.Magnitude > 22 then
        -- Fast Jets & Helicopters: use instantaneous physics velocity (zero smoothing lag!)
        tVel = livePhysVel
    elseif typeof(smoothedVel) == "Vector3" and smoothedVel.Magnitude > 0.5 then
        tVel = smoothedVel
    else
        tVel = livePhysVel
    end
    local tAccel = (typeof(smoothedAccel) == "Vector3") and smoothedAccel or ((entry and entry.obsAccel) or Vector3.zero)

    local spd = M.max(tonumber(rocketSpd) or 560, 180)
    local grav = (typeof(rocketGrav) == "Vector3") and rocketGrav or Vector3.zero
    local pingSec = M.clamp((Telemetry and Telemetry.livePing or 0) * 0.0005, 0, 0.085)

    local rel0 = targetPos - mPos
    local dist0 = rel0.Magnitude
    if dist0 < 1.0 then
        return targetPos, 0
    end

    -- Exact iterative intercept up to 8.5s flight (covers 2000-4000+ studs!)
    local tGo = M.clamp(dist0 / spd, 0.003, 8.5)
    for _ = 1, 14 do
        local tTot = tGo + pingSec
        local predP = predictCurvedTargetPos(targetPos, tVel, tAccel, tTot) - grav * (0.5 * tGo * tGo)
        local nextT = M.clamp((predP - mPos).Magnitude / spd, 0.003, 8.5)
        if M.abs(nextT - tGo) < 0.0004 then
            tGo = nextT
            break
        end
        tGo = nextT
    end

    local tTot = tGo + pingSec
    local interceptPos = predictCurvedTargetPos(targetPos, tVel, tAccel, tTot) - grav * (0.5 * tGo * tGo)

    -- Terminal Phase (< 90 studs): smoothly blend from full intercept into tight dead-center kill point
    if dist0 <= 45 then
        local tTerm = M.clamp(dist0 / spd, 0.002, 0.12)
        return targetPos + tVel * (tTerm * 0.85), tTerm
    elseif dist0 <= 90 then
        local tTerm = M.clamp(dist0 / spd, 0.003, 0.22)
        local termPos = targetPos + tVel * (tTerm * 0.90)
        local blend = (dist0 - 45) / 45
        return termPos:Lerp(interceptPos, blend), tGo
    end

    -- Augmented Proportional Navigation (APN) lateral lead correction while missile is in flight (> 90 studs)
    local missileFlying = (typeof(mVel) == "Vector3" and mVel.Magnitude > 40)
    if missileFlying then
        local rHat = rel0 / dist0
        local vRel = tVel - mVel
        local vLat = vRel - rHat * vRel:Dot(rHat)
        local pnGain = (tVel.Magnitude > 60) and 0.24 or 0.16
        local pnLead = vLat * M.clamp(tGo * pnGain, 0, 0.42)
        if pnLead.Magnitude > 45 then
            pnLead = pnLead.Unit * 45
        end
        interceptPos = interceptPos + pnLead
    end

    return interceptPos, tGo
end
local cachedMuzzleVeh, cachedMuzzleSeat, cachedMuzzlePart, cachedMuzzleT = nil, nil, nil, -100

-- Seat-aware muzzle resolver: finds the exact muzzle/barrel/firepoint belonging to the player's current seat
-- (essential for large Ships, Submarines, AC-130 Gunships, Helis, Planes & Multi-Turret Tanks!)
local function resolveVehicleMuzzlePos(myVeh, mySeat, camPos)
    if not (myVeh and myVeh.Parent) then
        return camPos
    end
    local now = M.clock()
    if cachedMuzzleVeh ~= myVeh or cachedMuzzleSeat ~= mySeat or (now - cachedMuzzleT) >= 0.5 then
        cachedMuzzleVeh = myVeh
        cachedMuzzleSeat = mySeat
        cachedMuzzleT = now
        cachedMuzzlePart = nil

        local refPos = (mySeat and mySeat:IsA("BasePart") and mySeat.Position) or camPos
        local seatParent = mySeat and mySeat.Parent or nil
        local bestPart, bestRank = nil, -1e9

        local function scoreMuzzlePart(d, inSeatSubtree)
            local ln = d.Name:lower()
            local tier = 0
            if ln:find("muzzle", 1, true) or ln:find("firepoint", 1, true) or ln:find("smokepart", 1, true) or ln:find("shootpart", 1, true) then
                tier = 3000
            elseif ln:find("barrel", 1, true) or ln:find("cannon", 1, true) or ln:find("gunpart", 1, true) or ln:find("minigun", 1, true) then
                tier = 2000
            elseif ln:find("turret", 1, true) or ln:find("launcher", 1, true) or ln:find("torpedo", 1, true) then
                tier = 1000
            end
            if tier == 0 then return end
            local dist = (d.Position - refPos).Magnitude
            local rank = tier + (inSeatSubtree and 5000 or 0) - dist * 4
            if rank > bestRank then
                bestRank = rank
                bestPart = d
            end
        end

        if seatParent and seatParent ~= myVeh and seatParent ~= workspace then
            for _, d in ipairs(seatParent:GetDescendants()) do
                if d:IsA("BasePart") then
                    scoreMuzzlePart(d, true)
                end
            end
        end
        if not bestPart then
            for _, d in ipairs(myVeh:GetDescendants()) do
                if d:IsA("BasePart") then
                    scoreMuzzlePart(d, false)
                end
            end
        end
        cachedMuzzlePart = bestPart or myVeh.PrimaryPart
    end
    if cachedMuzzlePart and cachedMuzzlePart.Parent then
        return cachedMuzzlePart.Position
    end
    return camPos
end

-- Unified 100% Accurate AI Ballistic Intercept Solver (shared by AI Auto-Aim & Silent Aim!)
-- Solves exact time-of-flight t from origin -> moving/accelerating target with real bullet speed,
-- actual gravity/drop vector, own-vehicle flight latency, and ping compensation.
local function computeExactBallisticIntercept(origin, targetPart, entry, cMode, projSpeed, accelVec, myVehVel, smoothedVelOverride)
    if not (targetPart and targetPart.Parent) then
        return origin + Vector3.new(0, 0, -100), 0
    end
    local targetPos = targetPart.Position
    local targetVel
    if typeof(smoothedVelOverride) == "Vector3" then
        targetVel = smoothedVelOverride
    else
        targetVel = getPartVelocity(targetPart, entry)
    end

    local targetSpeed = targetVel.Magnitude
    local targetAccel = (entry and entry.obsAccel) or Vector3.zero
    -- Adaptive acceleration weight: high for smoothly turning jets/helis/tanks, gentle for snappy infantry strafes
    local accelWeight = (targetSpeed > 45) and 0.50 or ((targetSpeed > 15) and 0.28 or 0.06)
    local speed = M.max(tonumber(projSpeed) or 2200, 150)
    local grav = (typeof(accelVec) == "Vector3") and accelVec or Vector3.zero
    local pingSec = M.clamp((Telemetry and Telemetry.livePing or 0) * 0.00045, 0, 0.065)

    -- Compensate for our own vehicle moving during the tiny frame/ping delay before spawn (crucial for fast jets/helis!)
    local effOrigin = origin + (typeof(myVehVel) == "Vector3" and myVehVel * M.clamp(lastCombatDt, 0, 0.03) or Vector3.zero)

    local rel0 = targetPos - effOrigin
    local dist0 = rel0.Magnitude
    if dist0 < 0.05 then
        return targetPos, 0
    end

    local t = M.clamp(dist0 / speed, 0.001, 4.0)
    for _ = 1, 10 do
        local tTotal = t + pingSec
        local accTerm = targetAccel * (0.5 * tTotal * tTotal * accelWeight)
        if accTerm.Magnitude > 35 then
            accTerm = accTerm.Unit * 35
        end
        local futurePos = targetPos + targetVel * tTotal + accTerm - grav * (0.5 * t * t)
        local nextT = M.clamp((futurePos - effOrigin).Magnitude / speed, 0.001, 4.0)
        if M.abs(nextT - t) < 0.0005 then
            t = nextT
            break
        end
        t = nextT
    end

    local tTotal = t + pingSec
    local accTerm = targetAccel * (0.5 * tTotal * tTotal * accelWeight)
    if accTerm.Magnitude > 35 then
        accTerm = accTerm.Unit * 35
    end
    local interceptPos = targetPos + targetVel * tTotal + accTerm - grav * (0.5 * t * t)
    return interceptPos, t
end

local LiveHookRefs = Env.__YUI_WT_LIVE_REFS
if type(LiveHookRefs) ~= "table" then
    LiveHookRefs = {
        active = false,
        silentAim = false,
        wallbang = false,
        autoTurret = false,
        noFallDamage = true,
        vehActive = false,
        silentActive = false,
        silentAimPos = Vector3.zero,
        silentTargetPart = nil,
        silentTargetChar = nil,
        wallbangParams = nil,
        wallbangLastPart = nil,
        localHeadPos = Vector3.zero,
        localRootPos = Vector3.zero,
        localPosValid = false,
        localRayRedirs = 0,
        isBloxFruits = false,
        bfSkillPredict = true,
        bfToolRemotes = {},
        bfGunRemotes = {},
        bfRegisterHitRemote = nil,
        bfTargetDist = 9999,
        localChar = nil,
        lastBfScan = -100,
        hasRocketTarget = false,
        isGuided = false,
        cam = nil,
        camPos = Vector3.zero,
        aimPos = Vector3.zero,
        exactAimPos = Vector3.zero,
        targetPart = nil,
        targetChar = nil,
        targetVeh = nil,
        targetMode = nil,
        targetHitSet = {},
        lastHitSetKey = nil,
        rocketOrigin = Vector3.zero,
        rocketAimDir = Vector3.new(0, 0, -1),
        rocketAimPt = Vector3.zero,
        wireGuidePt = Vector3.zero,
        missileGuiding = false,
        localMouse = nil,
        fireRocketRemote = nil,
        wirePosRemote = nil,
        rocketRemotes = {},
        overHub = false,
        textBoxFocused = false,
        scX = 0, scY = 0,
        vpX = 0, vpY = 0,
        mrX = 0, mrY = 0,
        miX = 0, miY = 0,
        lastRefRefresh = -100,
    }
end
Env.__YUI_WT_LIVE_REFS = LiveHookRefs

local function updateVehicleAimState(dt)
    local now = M.clock()
    if (now - (LiveHookRefs.lastRefRefresh or -100)) >= 1.5 then
        LiveHookRefs.lastRefRefresh = now
        local rs = ReplicatedStorage:FindFirstChild("RocketSystem")
        local ev = rs and rs:FindFirstChild("Events")
        if ev then
            LiveHookRefs.fireRocketRemote = ev:FindFirstChild("FireRocket") or LiveHookRefs.fireRocketRemote
            LiveHookRefs.wirePosRemote = ev:FindFirstChild("WirePos") or LiveHookRefs.wirePosRemote
        end
        -- Strictly separate FireRocket vs RocketBulletHit vs WirePos remotes (prevents RocketBulletHit/ReloadRocket collision!)
        local rFireMap = {}
        local rHitMap = {}
        local rWireMap = {}
        local aimMap = {}
        if rs then
            for _, d in ipairs(rs:GetDescendants()) do
                if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
                    local nl = d.Name:lower()
                    if nl:find("wire", 1, true) then
                        rWireMap[d] = nl
                    elseif nl:find("hit", 1, true) or nl:find("explod", 1, true) or nl:find("impact", 1, true) or nl:find("detonat", 1, true) then
                        rHitMap[d] = nl
                    elseif not (nl:find("reload", 1, true) or nl:find("cancel", 1, true) or nl:find("destroy", 1, true) or nl:find("lock", 1, true))
                        and (nl:find("fire", 1, true) or nl:find("launch", 1, true) or nl:find("shoot", 1, true)) then
                        rFireMap[d] = nl
                    end
                end
            end
        end
        local ts = ReplicatedStorage:FindFirstChild("TurretSystem") or ReplicatedStorage:FindFirstChild("Remotes")
        if ts then
            for _, d in ipairs(ts:GetDescendants()) do
                if d:IsA("RemoteEvent") then
                    local nl = d.Name:lower()
                    if nl:find("turretaim", 1, true) or nl == "aimturret" or nl:find("wirepos", 1, true) then
                        aimMap[d] = nl
                    end
                end
            end
        end
        LiveHookRefs.rocketRemotes = rFireMap
        LiveHookRefs.rocketHitRemotes = rHitMap
        LiveHookRefs.wirePosRemotes = rWireMap
        LiveHookRefs.turretAimRemotes = aimMap
        if not LiveHookRefs.localMouse then
            pcall(function() LiveHookRefs.localMouse = Player:GetMouse() end)
        end
    end

    local cam = workspace.CurrentCamera
    local mouseLoc = UIS:GetMouseLocation()
    local inset = Vector2.zero
    pcall(function()
        if GuiService then
            inset = GuiService:GetGuiInset()
        end
    end)

    LiveHookRefs.active = (Config.Active == true)
    LiveHookRefs.silentAim = (Env.sneeky_silent_aim == true)
    LiveHookRefs.wallbang = (Env.sneeky_wallbang == true)
    LiveHookRefs.autoTurret = (Env.sneeky_legacy_mm == true)
    LiveHookRefs.noFallDamage = (Config.NoFallDamage == true)
    LiveHookRefs.cam = cam
    LiveHookRefs.camPos = (cam and cam.CFrame.Position) or Vector3.zero
    LiveHookRefs.mrX = mouseLoc.X
    LiveHookRefs.mrY = mouseLoc.Y
    LiveHookRefs.miX = mouseLoc.X - inset.X
    LiveHookRefs.miY = mouseLoc.Y - inset.Y
    LiveHookRefs.overHub = isPointOverHubWindow(mouseLoc.X, mouseLoc.Y)
    LiveHookRefs.textBoxFocused = (UIS:GetFocusedTextBox() ~= nil)
    if (now - (LiveHookRefs.lastPromptCheck or -100)) >= 0.45 then
        LiveHookRefs.lastPromptCheck = now
        local openNow = false
        pcall(function()
            if GuiService and GuiService.MenuIsOpen then
                openNow = true
                return
            end
            local cg = SafeService("CoreGui")
            local pp = cg and (cg:FindFirstChild("PurchasePrompt") or cg:FindFirstChild("PurchasePromptApp"))
            if pp then
                if pp:IsA("ScreenGui") and not pp.Enabled then return end
                for _, d in ipairs(pp:GetDescendants()) do
                    if (d:IsA("TextButton") or d:IsA("ImageButton")) and d.Visible then
                        local sz = d.AbsoluteSize
                        if sz.X > 10 and sz.Y > 10 then
                            openNow = true
                            return
                        end
                    end
                end
            end
        end)
        LiveHookRefs.purchaseOpen = openNow
    end
    if cam then
        local vp = cam.ViewportSize
        local sc = getAimScreenCenter(cam)
        LiveHookRefs.vpX = vp.X * 0.5
        LiveHookRefs.vpY = vp.Y * 0.5
        LiveHookRefs.scX = sc.X
        LiveHookRefs.scY = sc.Y
    end

    local function resetTurretAimState()
        VehicleAimState.active = false
        VehicleAimState.missileGuiding = false
        VehicleAimState.smoothedAimPos = nil
        VehicleAimState.smoothedWirePos = nil
        VehicleAimState.smoothedVel = Vector3.zero
        VehicleAimState.smoothedAccel = Vector3.zero
        VehicleAimState.lastTargetPlr = nil
        VehicleAimState.lastTargetKey = nil
        VehicleAimState.lockedTargetPart = nil
        VehicleAimState.lockedTargetEntry = nil
        VehicleAimState.lockedTargetChar = nil
        VehicleAimState.lockedTargetPlr = nil
        VehicleAimState.lockedTargetMode = nil
        VehicleAimState.lockedTargetVeh = nil
        VehicleAimState.targetPart = nil
        VehicleAimState.targetMode = nil
        VehicleAimState.targetVeh = nil
        LiveHookRefs.vehActive = false
        LiveHookRefs.allowMouseAim = false
        LiveHookRefs.hasRocketTarget = false
        LiveHookRefs.missileGuiding = false
        LiveHookRefs.targetPart = nil
        LiveHookRefs.missileTargetPart = nil
        LiveHookRefs.targetChar = nil
        LiveHookRefs.targetVeh = nil
        LiveHookRefs.targetMode = nil
        LiveHookRefs.targetHitSet = {}
        LiveHookRefs.lastHitSetKey = nil
    end

    -- Cache local character positions (pure-Lua data for universal & Blox Fruits __namecall redirects)
    local myEntryNow = PlayerCache[Player]
    local myCharNow = Player.Character
    LiveHookRefs.localChar = myCharNow
    local myHeadNow = (myEntryNow and myEntryNow.head and myEntryNow.head.Parent == myCharNow and myEntryNow.head) or (myCharNow and myCharNow:FindFirstChild("Head"))
    local myRootNow = (myEntryNow and myEntryNow.root and myEntryNow.root.Parent == myCharNow and myEntryNow.root) or (myCharNow and myCharNow:FindFirstChild("HumanoidRootPart"))
    if myHeadNow and myHeadNow.Parent then
        LiveHookRefs.localHeadPos = myHeadNow.Position
        LiveHookRefs.localRootPos = (myRootNow and myRootNow.Parent) and myRootNow.Position or myHeadNow.Position
        LiveHookRefs.localPosValid = true
    elseif myRootNow and myRootNow.Parent then
        LiveHookRefs.localHeadPos = myRootNow.Position + Vector3.new(0, 1.5, 0)
        LiveHookRefs.localRootPos = myRootNow.Position
        LiveHookRefs.localPosValid = true
    else
        LiveHookRefs.localPosValid = false
    end

    -- Blox Fruits Tool & Combat Remote Pre-Cache (runs outside __namecall so hook stays 100% pure Lua O(1)!)
    local isBFNow = Core.isBloxFruits()
    LiveHookRefs.isBloxFruits = isBFNow
    LiveHookRefs.bfSkillPredict = (Env.sneeky_bf_skill_predict ~= false)
    if isBFNow and (now - (LiveHookRefs.lastBfScan or -100)) >= 0.35 then
        LiveHookRefs.lastBfScan = now
        local tMap = {}
        local function scanToolBox(box)
            if not box then return end
            for _, item in ipairs(box:GetChildren()) do
                if item:IsA("Tool") then
                    for _, ch in ipairs(item:GetChildren()) do
                        if ch:IsA("RemoteEvent") or ch:IsA("RemoteFunction") then
                            local cLow = ch.Name:lower()
                            if cLow == "leftclickremote" or cLow:find("leftclick", 1, true) then
                                tMap[ch] = "leftclick"
                            elseif cLow == "remoteevent" or cLow == "remotefunction" or cLow:find("skill", 1, true) or cLow:find("shoot", 1, true) or cLow:find("fire", 1, true) or cLow:find("attack", 1, true) then
                                tMap[ch] = "skill"
                            end
                        end
                    end
                end
            end
        end
        scanToolBox(myCharNow)
        scanToolBox(Player:FindFirstChildOfClass("Backpack"))
        LiveHookRefs.bfToolRemotes = tMap

        local gMap = {}
        local mods = ReplicatedStorage:FindFirstChild("Modules")
        local netDir = mods and mods:FindFirstChild("Net")
        if netDir then
            for _, ch in ipairs(netDir:GetChildren()) do
                if ch:IsA("RemoteEvent") or ch:IsA("RemoteFunction") then
                    local nl = ch.Name:lower()
                    if nl:find("shootgun", 1, true) or nl:find("gunshoot", 1, true) or nl:find("firegun", 1, true) then
                        gMap[ch] = true
                    elseif nl == "re/registerhit" or nl:find("registerhit", 1, true) then
                        LiveHookRefs.bfRegisterHitRemote = ch
                    end
                end
            end
        end
        LiveHookRefs.bfGunRemotes = gMap
    end

    -- Universal & Blox Fruits Silent Aim Target Feed (powers Tool RemoteEvent, LeftClickRemote, ShootGunEvent, RegisterHit, Raycast, Camera & Mouse!)
    local wantAutoAim = (Env.sneeky_legacy_mm == true)
    local wantSilent = (Env.sneeky_silent_aim == true)
    local myVeh, mySeat = getLocalVehicleAndSeat()

    if Config.Active and wantSilent and cam then
        local getterU = Env.__YUI_SILENT_GET_TARGET
        if getterU then
            local sOrigin = (myVeh and resolveVehicleMuzzlePos(myVeh, mySeat, cam.CFrame.Position)) or cam.CFrame.Position
            local prefPart = isBFNow and (Env.sneeky_aimbot_part or "HumanoidRootPart") or "Head"
            local sPart, _, sChar, sPlr, sMode, sVeh = getterU(sOrigin, myVeh ~= nil, false, prefPart)
            if sPart and sPart.Parent then
                local sEntry = (sPlr and PlayerCache[sPlr]) or (sVeh and VehicleTargetCache[sVeh]) or (sChar and Runtime.BloxFruits.npcCache[sChar]) or nil
                local sVel = getPartVelocity(sPart, sEntry)
                local distFromMe = LiveHookRefs.localPosValid and (sPart.Position - LiveHookRefs.localRootPos).Magnitude or (sPart.Position - cam.CFrame.Position).Magnitude
                local leadSec
                if isBFNow then
                    if Env.sneeky_bf_skill_predict ~= false then
                        -- Blox Fruits skill & gun projectile lead (scales smoothly with distance + ping, capped so skills never overshoot!)
                        local pingSec = M.clamp((Telemetry and Telemetry.livePing or 0) * 0.00055, 0, 0.09)
                        local travelSec = M.clamp(distFromMe / 480, 0, 0.24)
                        leadSec = M.clamp(pingSec + travelSec, 0, 0.28)
                    else
                        leadSec = 0
                    end
                else
                    leadSec = M.clamp((Telemetry and Telemetry.livePing or 0) * 0.00035 + M.clamp(dt or 0.016, 0.004, 0.04) * 0.5, 0, 0.065)
                end
                local predPos = sPart.Position + sVel * leadSec
                LiveHookRefs.silentActive = true
                LiveHookRefs.silentAimPos = predPos
                LiveHookRefs.silentTargetPart = sPart
                LiveHookRefs.silentTargetChar = sChar
                LiveHookRefs.bfTargetDist = distFromMe
                if Env.sneeky_wallbang and LiveHookRefs.wallbangLastPart ~= sPart then
                    LiveHookRefs.wallbangLastPart = sPart
                    local wbp = RaycastParams.new()
                    wbp.FilterType = Enum.RaycastFilterType.Include
                    wbp.FilterDescendantsInstances = {sPart}
                    wbp.IgnoreWater = true
                    wbp.RespectCanCollide = false
                    LiveHookRefs.wallbangParams = wbp
                end
            else
                LiveHookRefs.silentActive = false
                LiveHookRefs.silentTargetPart = nil
                LiveHookRefs.silentTargetChar = nil
                LiveHookRefs.bfTargetDist = 9999
            end
        end
    else
        LiveHookRefs.silentActive = false
        LiveHookRefs.silentTargetPart = nil
        LiveHookRefs.silentTargetChar = nil
        LiveHookRefs.bfTargetDist = 9999
    end

    -- Runs whenever AI Auto-Aim OR Silent Aim is enabled while inside ANY vehicle/heli/plane/ship/sub/turret
    if not (Config.Active and (wantAutoAim or wantSilent) and cam) then
        resetTurretAimState()
        return
    end

    if not myVeh then
        resetTurretAimState()
        return
    end
    -- Always precache stock turret stats outside __namecall so RegisterTurretHit sanitization is instant & pure Lua!
    if GunMods.precacheVehicleStock then
        pcall(GunMods.precacheVehicleStock, myVeh)
    end
    if GunMods.boostGuidedMissileTurnSpeed then
        pcall(GunMods.boostGuidedMissileTurnSpeed, myVeh, wantAutoAim)
    end

    local vehClass, isGunnerSeat = getLocalVehicleClass(myVeh, mySeat)
    local camPos = cam.CFrame.Position
    local originPos = resolveVehicleMuzzlePos(myVeh, mySeat, camPos)
    local getter = Env.__YUI_SILENT_GET_TARGET
    if not getter then
        resetTurretAimState()
        return
    end

    -- Check live rocket/wire-guided missile state for THIS vehicle (dynamic range/speed flight window for 2000-4000 studs!)
    local rocketSpd, rocketGrav, isWireGuided, rocketMaxRange, rocketTurnSpd = 560, Vector3.zero, false, 4000, 80
    if GunMods.getVehicleRocketProfile then
        rocketSpd, rocketGrav, isWireGuided, rocketMaxRange, rocketTurnSpd = GunMods.getVehicleRocketProfile(myVeh, true, MissileTracker.lastPodHint)
    end
    local liveMissile = getActiveGuidedMissileState(now)
    local maxFlightSec = M.clamp((tonumber(rocketMaxRange) or 3800) / M.max(tonumber(rocketSpd) or 500, 200), 6.0, 9.5)
    for lbl, rec in pairs(MissileTracker.launched) do
        if (now - (rec.born or 0)) > (maxFlightSec + 0.5) then
            MissileTracker.launched[lbl] = nil
        end
    end
    if MissileTracker.simActive and (now - MissileTracker.simBorn) > MissileTracker.simMaxTime then
        MissileTracker.simActive = false
    end
    local recentWireLaunch = isWireGuided and (MissileTracker.simActive or (now - MissileTracker.lastTime) <= maxFlightSec)
    local isGuidingMissile = (liveMissile ~= nil) or recentWireLaunch

    -- Anti-Flicker Target Lock Hysteresis:
    -- While a manual/wire-guided missile is in flight, NEVER let a passing enemy hijack lock mid-flight!
    local cPart, cChar, cPlr, cMode, cVeh = nil, nil, nil, nil, nil
    if isGuidingMissile and VehicleAimState.lockedTargetPart and VehicleAimState.lockedTargetPart.Parent then
        local lockAlive = true
        if VehicleAimState.lockedTargetPlr then
            local le = PlayerCache[VehicleAimState.lockedTargetPlr]
            if not (le and le.char and le.char.Parent) or (le.hum and le.hum.Health <= 0) or le.ff then
                lockAlive = false
            end
        elseif VehicleAimState.lockedTargetVeh then
            lockAlive = isTargetVehicleAlive(VehicleAimState.lockedTargetVeh)
        end
        if lockAlive then
            cPart = VehicleAimState.lockedTargetPart
            cChar = VehicleAimState.lockedTargetChar
            cPlr = VehicleAimState.lockedTargetPlr
            cMode = VehicleAimState.lockedTargetMode
            cVeh = VehicleAimState.lockedTargetVeh
            VehicleAimState.lastLockSeenTime = now
        end
    end

    if not (cPart and cPart.Parent) then
        local gPart, _, gChar, gPlr, gMode, gVeh = getter(originPos, true, wantAutoAim)
        if gPart and gPart.Parent then
            cPart, cChar, cPlr, cMode, cVeh = gPart, gChar, gPlr, gMode, gVeh
            VehicleAimState.lastLockSeenTime = now
        elseif (now - VehicleAimState.lastLockSeenTime) <= 0.35 and VehicleAimState.lockedTargetPart and VehicleAimState.lockedTargetPart.Parent then
            -- Brief 0.35s occlusion memory so moving behind a tree/pole doesn't jerk the turret away
            local lockAlive = true
            if VehicleAimState.lockedTargetPlr then
                local le = PlayerCache[VehicleAimState.lockedTargetPlr]
                if not (le and le.char and le.char.Parent) or (le.hum and le.hum.Health <= 0) or le.ff then
                    lockAlive = false
                end
            elseif VehicleAimState.lockedTargetVeh then
                lockAlive = isTargetVehicleAlive(VehicleAimState.lockedTargetVeh)
            end
            if lockAlive then
                cPart = VehicleAimState.lockedTargetPart
                cChar = VehicleAimState.lockedTargetChar
                cPlr = VehicleAimState.lockedTargetPlr
                cMode = VehicleAimState.lockedTargetMode
                cVeh = VehicleAimState.lockedTargetVeh
            end
        end
    end

    if not (cPart and cPart.Parent) then
        resetTurretAimState()
        return
    end

    -- If Wallbang is ON and we have a locked enemy player, force direct HEAD lock immediately!
    if Env.sneeky_wallbang and cPlr then
        local pe = PlayerCache[cPlr]
        local headP = (pe and pe.head and pe.head.Parent) and pe.head or (cChar and cChar:FindFirstChild("Head"))
        if headP and headP.Parent then
            if not headP.CanQuery then pcall(function() headP.CanQuery = true end) end
            cPart = headP
            cMode = "HEAD"
            cVeh = nil
        end
    end

    VehicleAimState.lockedTargetPart = cPart
    VehicleAimState.lockedTargetChar = cChar
    VehicleAimState.lockedTargetPlr = cPlr
    VehicleAimState.lockedTargetMode = cMode
    VehicleAimState.lockedTargetVeh = cVeh

    local entry = (cPlr and PlayerCache[cPlr]) or (cVeh and VehicleTargetCache[cVeh]) or nil
    VehicleAimState.lockedTargetEntry = entry
    local frameDt = M.clamp(tonumber(dt) or lastCombatDt or (1 / 60), 0.001, 0.1)

    -- Dual-EMA Velocity + Acceleration Filter using 100% real target velocity (Jets, Helis, Tanks, Drones, Infantry!)
    local rawVel = getPartVelocity(cPart, entry)
    local missileAimPart = resolveMissileImpactPart(cPart, cChar, cVeh, entry) or cPart
    if missileAimPart ~= cPart then
        local mv = getPartVelocity(missileAimPart, entry)
        if mv.Magnitude > rawVel.Magnitude then
            rawVel = mv
        end
    end

    local targetKey = cPlr or cVeh
    local sameTarget = (targetKey ~= nil and VehicleAimState.lastTargetKey == targetKey)
    if not sameTarget then
        VehicleAimState.smoothedVel = rawVel
        VehicleAimState.smoothedAccel = (entry and entry.obsAccel) or Vector3.zero
        VehicleAimState.lastTargetPlr = cPlr
        VehicleAimState.lastTargetKey = targetKey
    else
        local prevV = VehicleAimState.smoothedVel
        local velAlpha = 1 - math.exp(-18.0 * frameDt)
        local newV = prevV:Lerp(rawVel, velAlpha)
        local instAcc = (newV - prevV) / M.max(frameDt, 0.004)
        if instAcc.Magnitude < 450 then
            local accAlpha = 1 - math.exp(-10.0 * frameDt)
            VehicleAimState.smoothedAccel = VehicleAimState.smoothedAccel:Lerp(instAcc, accAlpha)
        else
            VehicleAimState.smoothedAccel = VehicleAimState.smoothedAccel * 0.7
        end
        VehicleAimState.smoothedVel = newV
    end

    -- Real projectile speed & gravity/drop calibration for guns/cannons
    local projSpeed, shellDrop = 2200, 0.025
    local accelVec = nil
    if VehicleAimState.liveCastVeh == myVeh and (now - (VehicleAimState.liveCastTime or -100)) <= 6.0 and VehicleAimState.liveCastSpeed then
        projSpeed = VehicleAimState.liveCastSpeed
        if typeof(VehicleAimState.liveCastAccel) == "Vector3" then
            accelVec = VehicleAimState.liveCastAccel
        end
    else
        if GunMods.getVehicleBaseSpeed then
            projSpeed, shellDrop = GunMods.getVehicleBaseSpeed(myVeh, mySeat)
        end
    end
    if not accelVec then
        accelVec = Vector3.new(0, -workspace.Gravity * (shellDrop or 0.025), 0)
    end

    local myVehVel = (mySeat and mySeat:IsA("BasePart")) and mySeat.AssemblyLinearVelocity or Vector3.zero
    local exactIntercept = computeExactBallisticIntercept(
        originPos, cPart, entry, cMode, projSpeed, accelVec, myVehVel, VehicleAimState.smoothedVel
    )

    if not VehicleAimState.smoothedAimPos then
        VehicleAimState.smoothedAimPos = exactIntercept
    end
    local smoothRate = sameTarget and 28.0 or 18.0
    local posAlpha = 1 - math.exp(-smoothRate * frameDt)
    local smoothedAim = VehicleAimState.smoothedAimPos:Lerp(exactIntercept, posAlpha)
    VehicleAimState.smoothedAimPos = smoothedAim

    -- Match exact Air vs Ground rocket pod if vehicle has multiple pods (e.g. Stryker Air 750 vs Ground 550)
    local targetIsAir = (missileAimPart.Position.Y - originPos.Y) > 45 or rawVel.Magnitude > 95
    if GunMods.getVehicleRocketProfile and not MissileTracker.simActive then
        local prefWire = not targetIsAir
        local pSpd, pGrav, pWire, pRng, pTurn = GunMods.getVehicleRocketProfile(myVeh, prefWire, nil)
        if pSpd and pSpd > 100 then
            rocketSpd, rocketGrav, rocketMaxRange, rocketTurnSpd = pSpd, pGrav, pRng, pTurn
            if pWire then isWireGuided = true end
        end
    end

    -- 100% Accurate Guided Missile Guidance (0-4000 studs, Curved-Arc Jet/Heli Intercept + Dead-Reckoning In-Flight Sim!)
    local launchIntercept = computeAdvancedMissileGuidance(
        originPos, nil, missileAimPart, entry, cMode, rocketSpd, rocketGrav, rocketTurnSpd,
        myVehVel, VehicleAimState.smoothedVel, VehicleAimState.smoothedAccel, cChar, cVeh, myVeh
    )
    local wireGuideRaw = launchIntercept
    local curMissilePos = nil
    if liveMissile then
        curMissilePos = liveMissile.lastPos
        MissileTracker.simPos = liveMissile.lastPos
        if liveMissile.vel.Magnitude > 40 then MissileTracker.simVel = liveMissile.vel end
        wireGuideRaw = computeAdvancedMissileGuidance(
            liveMissile.lastPos, liveMissile.vel, missileAimPart, entry, cMode, rocketSpd, rocketGrav, rocketTurnSpd,
            myVehVel, VehicleAimState.smoothedVel, VehicleAimState.smoothedAccel, cChar, cVeh, myVeh
        )
        -- Actively steer client-simulated unanchored missile smoothly onto exact intercept point!
        if wantAutoAim and liveMissile.part and liveMissile.part.Parent and not liveMissile.part.Anchored then
            local mPart = liveMissile.part
            local toTarget = wireGuideRaw - mPart.Position
            local distM = toTarget.Magnitude
            if distM > 1.5 and distM < 4500 then
                local curSpd = M.max(mPart.AssemblyLinearVelocity.Magnitude, rocketSpd)
                if curSpd > 60 then
                    pcall(function()
                        mPart.AssemblyLinearVelocity = toTarget.Unit * curSpd
                    end)
                end
            end
        end
    elseif MissileTracker.simActive then
        -- Dead-reckoning step: keeps tGo shrinking accurately from 2000 studs down to 0 at impact!
        local simDt = M.clamp(now - (MissileTracker.simLastT or now), 0.001, 0.08)
        MissileTracker.simLastT = now
        local sSpd = M.max(MissileTracker.simSpd or rocketSpd, 180)
        wireGuideRaw = computeAdvancedMissileGuidance(
            MissileTracker.simPos, MissileTracker.simVel, missileAimPart, entry, cMode, sSpd, MissileTracker.simGrav or rocketGrav, rocketTurnSpd,
            myVehVel, VehicleAimState.smoothedVel, VehicleAimState.smoothedAccel, cChar, cVeh, myVeh
        )
        local desiredDir = (wireGuideRaw - MissileTracker.simPos)
        if desiredDir.Magnitude > 0.5 then
            local curDir = (MissileTracker.simVel.Magnitude > 1) and MissileTracker.simVel.Unit or desiredDir.Unit
            local turnBlend = M.clamp(simDt * 12.0, 0.05, 1.0)
            local nextDir = curDir:Lerp(desiredDir.Unit, turnBlend)
            if nextDir.Magnitude > 0.001 then
                MissileTracker.simVel = nextDir.Unit * sSpd
            end
        end
        MissileTracker.simPos = MissileTracker.simPos + MissileTracker.simVel * simDt
        curMissilePos = MissileTracker.simPos
        if (MissileTracker.simPos - missileAimPart.Position).Magnitude <= 14 then
            -- Reached target proximity: stay dead-center until RocketBulletHit fires
            wireGuideRaw = missileAimPart.Position
        end
    end

    if not VehicleAimState.smoothedWirePos or not sameTarget or (curMissilePos and (curMissilePos - missileAimPart.Position).Magnitude <= 110) then
        VehicleAimState.smoothedWirePos = wireGuideRaw
    else
        local wireAlpha = 1 - math.exp(-42.0 * frameDt)
        VehicleAimState.smoothedWirePos = VehicleAimState.smoothedWirePos:Lerp(wireGuideRaw, wireAlpha)
    end
    local wireGuidePt = VehicleAimState.smoothedWirePos

    local rocketDelta = launchIntercept - originPos
    local rocketAimDir = rocketDelta.Magnitude > 0.001 and rocketDelta.Unit or Vector3.new(0, 0, -1)
    local activeAimPos = isGuidingMissile and wireGuidePt or smoothedAim

    VehicleAimState.active = true
    VehicleAimState.inVehicle = true
    VehicleAimState.missileGuiding = isGuidingMissile
    VehicleAimState.aimPos = activeAimPos
    VehicleAimState.exactInterceptPos = exactIntercept
    VehicleAimState.wireGuidePos = wireGuidePt
    VehicleAimState.targetPart = cPart
    VehicleAimState.targetEntry = entry
    VehicleAimState.targetMode = cMode
    VehicleAimState.targetVeh = cVeh
    VehicleAimState.origin = originPos
    VehicleAimState.myVeh = myVeh
    VehicleAimState.mySeat = mySeat
    VehicleAimState.vehClass = vehClass

    LiveHookRefs.isGuided = false
    LiveHookRefs.hasRocketTarget = true
    LiveHookRefs.missileGuiding = isGuidingMissile
    LiveHookRefs.rocketOrigin = originPos
    LiveHookRefs.rocketAimDir = rocketAimDir
    LiveHookRefs.rocketAimPt = launchIntercept
    LiveHookRefs.wireGuidePt = wireGuidePt
    LiveHookRefs.activeRocketSpd = rocketSpd
    LiveHookRefs.activeRocketGrav = rocketGrav
    LiveHookRefs.activeRocketRange = rocketMaxRange
    LiveHookRefs.activeRocketTurn = rocketTurnSpd
    LiveHookRefs.myVeh = myVeh
    LiveHookRefs.targetPart = cPart
    LiveHookRefs.missileTargetPart = missileAimPart
    LiveHookRefs.targetChar = cChar
    LiveHookRefs.targetVeh = cVeh
    LiveHookRefs.targetMode = cMode
    local hitOwner = (cMode == "VEHICLE" and cVeh) or cChar or cPart
    if LiveHookRefs.lastHitSetKey ~= hitOwner then
        LiveHookRefs.lastHitSetKey = hitOwner
        local hs = {[cPart] = true}
        if hitOwner and hitOwner ~= cPart and hitOwner.Parent then
            for _, d in ipairs(hitOwner:GetDescendants()) do
                if d:IsA("BasePart") then
                    hs[d] = true
                end
            end
        end
        LiveHookRefs.targetHitSet = hs
    else
        LiveHookRefs.targetHitSet[cPart] = true
    end
    LiveHookRefs.vehActive = true
    -- Physically steer turrets, wire-guided missiles, helis, planes, ships & subs when AI Auto-Aim is ON
    LiveHookRefs.allowMouseAim = wantAutoAim
    LiveHookRefs.aimPos = activeAimPos
    LiveHookRefs.exactAimPos = exactIntercept
end

local function disconnectPostConns(item)
    if item.postHbConn then
        pcall(function() item.postHbConn:Disconnect() end)
        item.postHbConn = nil
    end
    if item.postRsConn then
        pcall(function() item.postRsConn:Disconnect() end)
        item.postRsConn = nil
    end
end

local function removeHomingItem(targetItem)
    for i = #ActiveHomingCasts, 1, -1 do
        if ActiveHomingCasts[i] == targetItem then
            table.remove(ActiveHomingCasts, i)
        end
    end
    disconnectPostConns(targetItem)
end

local function clearActiveHomingCasts()
    VehicleAimState.active = false
    for i = #ActiveHomingCasts, 1, -1 do
        disconnectPostConns(ActiveHomingCasts[i])
        ActiveHomingCasts[i] = nil
    end
end

local function reaimCastEntry(item, dt)
    if not (Config.Active and Env.sneeky_silent_aim) then
        return false
    end
    local c = item.target
    if not (c and c.Parent) or (M.clock() - item.born) > 4.5 then
        return false
    end
    local entry = item.entry
    if item.mode == "VEHICLE" then
        if item.veh and not isTargetVehicleAlive(item.veh) then
            return false
        end
    elseif entry and entry.hum and entry.hum.Health <= 0 then
        return false
    end

    local okRun, keepAlive = pcall(function()
        local cast = item.cast
        local st = type(cast) == "table" and cast.StateInfo
        local ri = type(cast) == "table" and cast.RayInfo
        if type(st) ~= "table" or type(ri) ~= "table" then
            return false
        end
        if not c.CanQuery then
            c.CanQuery = true
        end
        ri.MaxDistance = 9e9
        if item.useWhitelist then
            ri.Parameters = item.params
            ri.CanPierceCallback = item.pierce
        end

        local safeDt = M.clamp(tonumber(dt) or lastCombatDt, 0.004, 0.065)
        local totalRuntime = tonumber(st.TotalRuntime) or 0
        local trajs = st.Trajectories

        -- Live predicted Head/Target position with velocity + acceleration lead
        local basePos = c.Position
        local tVel = getPartVelocity(c, entry)
        local tAcc = (entry and entry.obsAccel) or Vector3.zero
        local curPos = nil
        if totalRuntime == 0 then
            local t1 = type(trajs) == "table" and trajs[1]
            curPos = (type(t1) == "table" and typeof(t1.Origin) == "Vector3") and t1.Origin or item.origin
        else
            local okP, pVal = pcall(cast.GetPosition, cast)
            if okP and typeof(pVal) == "Vector3" then
                curPos = pVal
            else
                local lastT = type(trajs) == "table" and trajs[#trajs]
                if type(lastT) == "table" and typeof(lastT.Origin) == "Vector3" then
                    local segElapsed = M.max(0, totalRuntime - (tonumber(lastT.StartTime) or 0))
                    local iv = typeof(lastT.InitialVelocity) == "Vector3" and lastT.InitialVelocity or Vector3.zero
                    local acc = typeof(lastT.Acceleration) == "Vector3" and lastT.Acceleration or Vector3.zero
                    curPos = lastT.Origin + iv * segElapsed + acc * (0.5 * segElapsed * segElapsed)
                end
            end
        end
        if typeof(curPos) ~= "Vector3" then
            return false
        end

        local desiredAcc = item.zeroGrav and Vector3.zero or (item.accel or Vector3.zero)
        local newVel = nil

        if item.fixedSpeed then
            -- Vehicle / Turret / C-RAM Homing at exact server-valid speed (zero gravity when Wallbang ON!)
            local fSpd = item.fixedSpeed
            local interceptPos = computeExactBallisticIntercept(curPos, c, entry, item.mode, fSpd, desiredAcc, Vector3.zero, tVel)
            local vec = interceptPos - curPos
            local d = vec.Magnitude
            if d > 0.001 then
                newVel = (vec / d) * fSpd
            end
        else
            -- Infantry Gun 1-Frame Precision Snap Homing (leads moving targets so even 300-stud/s jet riders get Headshotted!)
            local leadT = M.clamp(safeDt * 0.85, 0.004, 0.04)
            local livePos = basePos + tVel * leadT + tAcc * (0.5 * leadT * leadT * 0.25)
            local vec = livePos - curPos
            local d = vec.Magnitude
            if d > 0.001 then
                local pad = M.clamp(d * 0.20, 22, 145)
                local stepDist = (d <= 13800) and M.clamp(d + pad, 120, 14200) or 13800
                newVel = (vec / d) * (stepDist / safeDt)
            end
        end

        if newVel then
            if totalRuntime == 0 then
                local t1 = type(trajs) == "table" and trajs[1]
                if type(t1) == "table" then
                    t1.InitialVelocity = newVel
                    t1.Acceleration = desiredAcc
                else
                    pcall(cast.SetAcceleration, cast, desiredAcc)
                    pcall(cast.SetVelocity, cast, newVel)
                end
            else
                pcall(cast.SetAcceleration, cast, desiredAcc)
                pcall(cast.SetVelocity, cast, newVel)
            end
        end
        return true
    end)

    return okRun and keepAlive
end

local function stepAllHomingCasts(dt)
    local n = #ActiveHomingCasts
    if n == 0 then return end
    for i = n, 1, -1 do
        local item = ActiveHomingCasts[i]
        if not item or not reaimCastEntry(item, dt) then
            if item then
                disconnectPostConns(item)
            end
            table.remove(ActiveHomingCasts, i)
        end
    end
end

local function startHomingAndVelocityLoops()
    clearActiveHomingCasts()
    MissileTracker.activeList = {}
    MissileTracker.launched = {}
    Core.trackCombat(workspace.DescendantAdded:Connect(function(inst)
        if Config.Active and (M.clock() - MissileTracker.lastTime) <= 0.90 then
            tryRegisterLaunchedMissile(inst)
        end
    end))
    Core.trackCombat(RunService.RenderStepped:Connect(function(dt)
        updateVehicleAimState(dt)
        stepAllHomingCasts(dt)
    end))
    Core.trackCombat(RunService.Stepped:Connect(function(_, stepDt)
        stepAllHomingCasts(stepDt)
    end))
    Core.trackCombat(RunService.Heartbeat:Connect(function(dt)
        if not Config.Active then return end
        lastCombatDt = M.clamp(dt or (1 / 60), 0.001, 0.1)
        for plr, entry in pairs(PlayerCache) do
            if plr ~= Player and entry.char and entry.char.Parent then
                local trackPart = (entry.head and entry.head.Parent) and entry.head or (entry.root and entry.root.Parent and entry.root)
                if trackPart then
                    local posNow = trackPart.Position
                    local prev = entry.lastTrackPos
                    if prev and dt and dt > 0.0001 and dt < 0.25 then
                        local rawVel = (posNow - prev) / dt
                        if rawVel.Magnitude < 2500 then
                            local prevVel = entry.obsVel
                            if prevVel then
                                local newVel = prevVel:Lerp(rawVel, 0.65)
                                local rawAcc = (newVel - prevVel) / dt
                                if rawAcc.Magnitude < 600 then
                                    entry.obsAccel = entry.obsAccel and entry.obsAccel:Lerp(rawAcc, 0.35) or rawAcc
                                else
                                    entry.obsAccel = Vector3.zero
                                end
                                entry.obsVel = newVel
                            else
                                entry.obsVel = rawVel
                                entry.obsAccel = Vector3.zero
                            end
                        else
                            entry.obsVel = nil
                            entry.obsAccel = nil
                        end
                    end
                    entry.lastTrackPos = posNow
                else
                    entry.lastTrackPos = nil
                    entry.obsVel = nil
                end
            end
        end
        -- Track live velocity for Blox Fruits NPCs, Bosses & Sea Beasts (for Skill Prediction & Aimbot lead)
        if Core.isBloxFruits() and (Env.sneeky_silent_aim or Env.sneeky_aimbot) and Env.sneeky_bf_target_type ~= "Players" then
            local npcCache = Runtime.BloxFruits.npcCache
            local curTargetNpc = (LiveHookRefs.silentTargetChar and not Players:GetPlayerFromCharacter(LiveHookRefs.silentTargetChar) and LiveHookRefs.silentTargetChar)
                or (Runtime.Aimbot and Runtime.Aimbot.currentNpc)
            if curTargetNpc and curTargetNpc.Parent then
                local nPart = curTargetNpc:FindFirstChild("HumanoidRootPart") or curTargetNpc:FindFirstChild("Head") or curTargetNpc.PrimaryPart
                if nPart then
                    local rec = npcCache[curTargetNpc]
                    if not rec then rec = {}; npcCache[curTargetNpc] = rec end
                    local posNow = nPart.Position
                    if rec.lastTrackPos and dt and dt > 0.0001 and dt < 0.25 then
                        local rawVel = (posNow - rec.lastTrackPos) / dt
                        if rawVel.Magnitude < 1800 then
                            rec.obsVel = rec.obsVel and rec.obsVel:Lerp(rawVel, 0.55) or rawVel
                        else
                            rec.obsVel = nil
                        end
                    end
                    rec.lastTrackPos = posNow
                end
            end
        end
        -- Track observed velocity & centripetal acceleration for Drones/UAVs, AC-130 Gunships & Submarines
        if Env.sneeky_lock_submarines or Env.sneeky_lock_ac130 or Env.sneeky_lock_drones then
            local vehList = TrackedSubAndAC130
            for i = 1, #vehList do
                local rec = vehList[i]
                local vModel = rec and rec.model
                if vModel and vModel.Parent and isTargetVehicleAlive(vModel) then
                    local vEntry = VehicleTargetCache[vModel]
                    if not vEntry then
                        vEntry = {cat = rec.cat}
                        VehicleTargetCache[vModel] = vEntry
                    end
                    local trackPart = (vEntry.aimPart and vEntry.aimPart.Parent) and vEntry.aimPart or vModel.PrimaryPart
                    local posNow = nil
                    if trackPart then
                        posNow = trackPart.Position
                    else
                        local okP, cf = pcall(vModel.GetPivot, vModel)
                        if okP and cf then posNow = cf.Position end
                    end
                    if posNow then
                        local prev = vEntry.lastTrackPos
                        if prev and dt and dt > 0.0001 and dt < 0.25 then
                            local rawVel = (posNow - prev) / dt
                            if rawVel.Magnitude < 2500 then
                                local prevVel = vEntry.obsVel
                                if prevVel then
                                    local newVel = prevVel:Lerp(rawVel, 0.65)
                                    local rawAcc = (newVel - prevVel) / dt
                                    if rawAcc.Magnitude < 600 then
                                        vEntry.obsAccel = vEntry.obsAccel and vEntry.obsAccel:Lerp(rawAcc, 0.35) or rawAcc
                                    else
                                        vEntry.obsAccel = Vector3.zero
                                    end
                                    vEntry.obsVel = newVel
                                else
                                    vEntry.obsVel = rawVel
                                    vEntry.obsAccel = Vector3.zero
                                end
                            else
                                vEntry.obsVel = nil
                                vEntry.obsAccel = nil
                            end
                        end
                        vEntry.lastTrackPos = posNow
                    end
                end
            end
        end
        stepAllHomingCasts(dt)
    end))
end

local function isLocalShotOrigin(origin)
    if typeof(origin) ~= "Vector3" then return false end
    local myEntry = PlayerCache[Player]
    local myRoot = myEntry and (myEntry.root or myEntry.head)
    local myHead = myEntry and myEntry.head
    local cam = workspace.CurrentCamera
    local camPos = cam and cam.CFrame.Position
    local myVeh = getLocalVehicleAndSeat()

    local charVelPad = (myRoot and myRoot.Parent) and M.clamp(myRoot.AssemblyLinearVelocity.Magnitude * 0.30, 0, 90) or 0
    local nearLocal = false
    if myRoot and myRoot.Parent and (origin - myRoot.Position).Magnitude <= (32 + charVelPad) then
        nearLocal = true
    elseif myHead and myHead.Parent and (origin - myHead.Position).Magnitude <= (32 + charVelPad) then
        nearLocal = true
    elseif camPos and (origin - camPos).Magnitude <= 85 then
        nearLocal = true
    elseif myVeh and myVeh.Parent then
        local _, mySeat = getLocalVehicleAndSeat()
        local velPad = (mySeat and mySeat:IsA("BasePart")) and (mySeat.AssemblyLinearVelocity.Magnitude * 0.55) or 0
        local okBB, bbCF, bbSz = pcall(myVeh.GetBoundingBox, myVeh)
        if okBB and bbCF and bbSz then
            local rel = bbCF:PointToObjectSpace(origin)
            local pad = 220 + velPad
            if M.abs(rel.X) <= (bbSz.X * 0.5 + pad)
                and M.abs(rel.Y) <= (bbSz.Y * 0.5 + pad)
                and M.abs(rel.Z) <= (bbSz.Z * 0.5 + pad) then
                nearLocal = true
            end
        end
        if not nearLocal then
            local okP, vCF = pcall(myVeh.GetPivot, myVeh)
            if okP and vCF and (origin - vCF.Position).Magnitude <= (750 + velPad) then
                nearLocal = true
            end
        end
    end
    if not nearLocal then
        for _, tm in ipairs(getLocalTycoonTurrets(false)) do
            if tm and tm.Parent then
                local okP, tCF = pcall(tm.GetPivot, tm)
                if okP and tCF and (origin - tCF.Position).Magnitude <= 180 then
                    nearLocal = true
                    break
                end
            end
        end
    end
    if not nearLocal then
        return false
    end

    local localRef = (myHead and myHead.Position) or (myRoot and myRoot.Position) or camPos
    if localRef and not myVeh then
        local myDist = (origin - localRef).Magnitude
        for plr, entry in pairs(PlayerCache) do
            if plr ~= Player then
                local ePart = (entry.root and entry.root.Parent and entry.root) or (entry.head and entry.head.Parent and entry.head)
                if ePart then
                    local eDist = (origin - ePart.Position).Magnitude
                    if eDist <= 8 and eDist < myDist then
                        return false
                    end
                end
            end
        end
    end
    return true
end

local function restoreRocketUpvalueProxies()
    local backups = Env.__YUI_ROCKET_UPVAL_BACKUPS
    if type(backups) == "table" and setUpvalueFn then
        for i = #backups, 1, -1 do
            local rec = backups[i]
            if rec and rec.fn and rec.idx and rec.orig ~= nil then
                pcall(setUpvalueFn, rec.fn, rec.idx, rec.orig)
            end
            backups[i] = nil
        end
    end
    local tblBackups = Env.__YUI_ROCKET_TBL_BACKUPS
    if type(tblBackups) == "table" then
        for i = #tblBackups, 1, -1 do
            local rec = tblBackups[i]
            if rec and type(rec.tbl) == "table" and rec.key ~= nil then
                pcall(function() rec.tbl[rec.key] = rec.orig end)
            end
            tblBackups[i] = nil
        end
    end
end

local function enableLegacyRocketMetamethodHook()
    -- Immediately neutralize any older v15/v35 metamethod hook left in the same server
    Env.__YUI_WT_LIVE_REFS_V15 = nil
    Env.__YUI_WT_LIVE_REFS_V36 = LiveHookRefs

    local function rewriteRocketTablePure(tbl, aimPt, fallbackOrig, depth)
        if type(tbl) ~= "table" or depth > 2 then return tbl, false end
        local orig = fallbackOrig
        for k, v in pairs(tbl) do
            local kl = type(k) == "string" and k:lower() or ""
            if typeof(v) == "Vector3" and v.Magnitude > 5 then
                if kl:find("orig", 1, true) or kl:find("start", 1, true) or kl:find("spawn", 1, true) or kl:find("muzzle", 1, true) or kl == "pos" or kl == "position" then
                    orig = v
                    break
                end
            elseif typeof(v) == "CFrame" then
                if kl:find("orig", 1, true) or kl:find("start", 1, true) or kl:find("launch", 1, true) or kl:find("muzzle", 1, true) or kl == "cf" or kl == "cframe" then
                    orig = v.Position
                    break
                end
            end
        end
        local d = aimPt - orig
        local dm = d.Magnitude
        if dm <= 0.001 then return tbl, false end
        local unitD = d / dm
        local clone, changed = nil, false
        local function ensureClone()
            if not clone then
                clone = {}
                for k2, v2 in pairs(tbl) do clone[k2] = v2 end
            end
        end
        for k, v in pairs(tbl) do
            local kl = type(k) == "string" and k:lower() or ""
            local tv = typeof(v)
            if tv == "Vector3" then
                local vm = v.Magnitude
                if kl:find("dir", 1, true) or kl:find("look", 1, true) or (vm > 0.01 and vm <= 2.5 and not kl:find("grav", 1, true) and not kl:find("rot", 1, true) and not kl:find("pos", 1, true)) then
                    ensureClone()
                    clone[k] = unitD * ((vm > 0.01 and vm <= 2.5) and vm or 1)
                    changed = true
                elseif kl:find("vel", 1, true) and vm > 5 then
                    ensureClone()
                    clone[k] = unitD * vm
                    changed = true
                elseif (kl:find("target", 1, true) or kl:find("hit", 1, true) or kl:find("aim", 1, true) or kl:find("end", 1, true) or kl:find("wire", 1, true) or kl:find("mouse", 1, true) or kl:find("goal", 1, true)) and vm > 5 then
                    ensureClone()
                    clone[k] = aimPt
                    changed = true
                end
            elseif tv == "CFrame" then
                if kl:find("cf", 1, true) or kl:find("orig", 1, true) or kl:find("start", 1, true) or kl:find("launch", 1, true) or kl:find("aim", 1, true) or kl:find("dir", 1, true) or kl == "" then
                    ensureClone()
                    clone[k] = CFrame.lookAt(v.Position, aimPt)
                    changed = true
                end
            elseif tv == "table" and depth < 1 then
                local subRep, subCh = rewriteRocketTablePure(v, aimPt, orig, depth + 1)
                if subCh then
                    ensureClone()
                    clone[k] = subRep
                    changed = true
                end
            end
        end
        return changed and clone or tbl, changed
    end

    -- 100% Pure-Lua __namecall handler: ZERO Roblox :Method() calls, ZERO require(), ZERO Raycast()!
    Env.__YUI_WT_NC_HANDLER_V36 = function(oldNc, self, method, ...)
        local refs = Env.__YUI_WT_LIVE_REFS_V36
        if not refs or not refs.active or refs.purchaseOpen then
            if setnamecallmethod then setnamecallmethod(method) end
            return oldNc(self, ...)
        end

        if method == "FireServer" or method == "InvokeServer" then
            local nArgs = select("#", ...)
            local args = (nArgs > 0 and nArgs <= 12) and {...} or nil
            local modified = false
            local blockCall = false

            pcall(function()
                local rName = getSafeInstName(self)
                local rl = rName and rName:lower() or ""

                -- 1. No Fall Damage remote guard
                if refs.noFallDamage and rl ~= "" then
                    if rl:find("fall", 1, true) and (rl:find("dmg", 1, true) or rl:find("damage", 1, true) or rl:find("hurt", 1, true)) then
                        blockCall = true
                        return
                    end
                end

                if not args then
                    return
                end

                -- 2. Pure-Lua stock-stats sanitizer (keeps server stats valid on RegisterTurretHit arg5!)
                if GunMods.sanitizeRemoteArgs and GunMods.sanitizeRemoteArgs(args, nArgs, rName) then
                    modified = true
                end

                local allowRocketRedir = (refs.autoTurret or refs.silentAim)
                local rFireTag = refs.rocketRemotes and refs.rocketRemotes[self] or nil
                local rHitTag = refs.rocketHitRemotes and refs.rocketHitRemotes[self] or nil
                local rWireTag = refs.wirePosRemotes and refs.wirePosRemotes[self] or nil
                local isTurretAim = (refs.turretAimRemotes and refs.turretAimRemotes[self] ~= nil) or (rl == "turretaim" or rl == "aimturret" or rl:find("turretaim", 1, true) ~= nil)
                local isRegisterTurretHit = (rl == "registerturrethit" or rl == "turrethit" or rl:find("registerturrethit", 1, true) ~= nil)
                local isRocketHit = (rHitTag ~= nil) or (rl == "rocketbullethit" or rl == "rockethit" or rl == "hitrocket" or rl == "exploderocket" or rl == "missilehit")
                local isWire = (refs.wirePosRemote and rawequal(self, refs.wirePosRemote)) or (rWireTag ~= nil) or (rl:find("wirepos", 1, true) ~= nil)
                local isFireRocket = (not isRocketHit) and (not isWire) and ((refs.fireRocketRemote and rawequal(self, refs.fireRocketRemote)) or (rFireTag ~= nil) or (rl == "firerocket"))

                if isFireRocket then
                    local rTbl1 = (typeof(args[1]) == "table") and args[1] or nil
                    local origHint = (rTbl1 and typeof(rawget(rTbl1, "Origin")) == "Vector3") and rawget(rTbl1, "Origin") or refs.rocketOrigin
                    local dirHint = (rTbl1 and typeof(rawget(rTbl1, "Direction")) == "Vector3") and rawget(rTbl1, "Direction") or refs.rocketAimDir
                    local lblHint = rTbl1 and rawget(rTbl1, "Label") or nil
                    local rNameHint = rTbl1 and rawget(rTbl1, "RocketName") or nil
                    local podHint = rTbl1 and rawget(rTbl1, "WeaponName") or nil
                    notifyLocalRocketLaunched(origHint, lblHint, rNameHint, refs, dirHint, podHint)
                end

                -- 2b. BLOX FRUITS NATIVE SILENT AIM (Tool Skills Z/X/C/V/F · LeftClickRemote M1 · ShootGunEvent · RegisterHit)
                local bfToolKind = refs.isBloxFruits and refs.bfToolRemotes and refs.bfToolRemotes[self] or nil
                local bfIsGun = refs.isBloxFruits and refs.bfGunRemotes and refs.bfGunRemotes[self] == true
                local bfIsRegHit = refs.isBloxFruits and refs.bfRegisterHitRemote ~= nil and rawequal(self, refs.bfRegisterHitRemote)

                if bfToolKind and refs.silentAim and refs.silentActive and nArgs >= 1 then
                    local aimPt = refs.silentAimPos
                    local tPart = refs.silentTargetPart
                    local origPos = refs.localPosValid and refs.localRootPos or refs.camPos
                    local delta = aimPt - origPos
                    local unitD = delta.Magnitude > 0.001 and delta.Unit or Vector3.new(0, 0, -1)

                    if bfToolKind == "leftclick" then
                        -- Blox Fruits Fruit/Gun/Sword M1 LeftClickRemote(directionVec, combo, ...)
                        for i = 1, M.min(nArgs, 3) do
                            local v = args[i]
                            if typeof(v) == "Vector3" then
                                local vm = v.Magnitude
                                args[i] = (vm > 0.01 and vm <= 2.5) and (unitD * vm) or aimPt
                                Runtime.BloxFruits.m1Redirs += 1
                                modified = true
                                break
                            elseif typeof(v) == "CFrame" then
                                args[i] = CFrame.lookAt(v.Position, aimPt)
                                Runtime.BloxFruits.m1Redirs += 1
                                modified = true
                                break
                            end
                        end
                    else
                        -- Blox Fruits Tool Skill RemoteEvent (Z/X/C/V/F skills, guns, fruits, swords, melee)
                        local skillChanged = false
                        for i = 1, M.min(nArgs, 5) do
                            local v = args[i]
                            local tv = typeof(v)
                            if tv == "Vector3" then
                                local vm = v.Magnitude
                                if vm > 0.01 and vm <= 2.5 then
                                    args[i] = unitD * vm
                                    skillChanged = true
                                elseif vm > 2.5 then
                                    args[i] = aimPt
                                    skillChanged = true
                                end
                            elseif tv == "CFrame" then
                                args[i] = CFrame.lookAt(v.Position, aimPt)
                                skillChanged = true
                            elseif tv == "Instance" and tPart and tPart.Parent and v ~= Player and v ~= refs.localChar then
                                args[i] = tPart
                                skillChanged = true
                            end
                        end
                        if skillChanged then
                            Runtime.BloxFruits.skillRedirs += 1
                            modified = true
                        end
                    end
                elseif bfIsGun and refs.silentAim and refs.silentActive and nArgs >= 1 then
                    -- Blox Fruits Gun Remote (RE/ShootGunEvent: position Vector3 + optional hit parts table)
                    local aimPt = refs.silentAimPos
                    local tPart = refs.silentTargetPart
                    local gunChanged = false
                    for i = 1, M.min(nArgs, 4) do
                        local v = args[i]
                        local tv = typeof(v)
                        if tv == "Vector3" and v.Magnitude > 2.5 then
                            args[i] = aimPt
                            gunChanged = true
                        elseif tv == "CFrame" then
                            args[i] = CFrame.lookAt(v.Position, aimPt)
                            gunChanged = true
                        elseif tv == "table" and tPart and tPart.Parent then
                            args[i] = {tPart}
                            gunChanged = true
                        end
                    end
                    if gunChanged then
                        Runtime.BloxFruits.gunRedirs += 1
                        modified = true
                    end
                elseif bfIsRegHit and refs.silentAim and refs.silentActive and nArgs >= 2 then
                    -- Blox Fruits Melee / Sword / Fruit M1 RegisterHit(primaryPart, {{enemyModel, part}, ...}, ...)
                    local tPart = refs.silentTargetPart
                    local tChar = refs.silentTargetChar
                    local maxMeleeRange = refs.wallbang and 180 or 75
                    if tPart and tPart.Parent and tChar and tChar.Parent and (refs.bfTargetDist or 9999) <= maxMeleeRange then
                        args[1] = tPart
                        if type(args[2]) == "table" then
                            local newList = {}
                            local already = false
                            for idx, item in ipairs(args[2]) do
                                newList[idx] = item
                                if type(item) == "table" and item[1] == tChar then
                                    already = true
                                end
                            end
                            if not already then
                                newList[#newList + 1] = {tChar, tPart}
                            end
                            args[2] = newList
                        end
                        Runtime.BloxFruits.hitRedirs += 1
                        modified = true
                    end
                -- 3. Direct TurretAim Guidance (physical turret + wire missile tracking on ALL vehicles)
                elseif isTurretAim and refs.autoTurret and refs.vehActive and refs.allowMouseAim and nArgs >= 1 then
                    local guidePt = refs.missileGuiding and refs.wireGuidePt or refs.aimPos
                    if typeof(args[1]) == "Vector3" and guidePt and guidePt.Magnitude > 1 then
                        args[1] = guidePt
                        RocketProxyStats.turretAimRedirs += 1
                        modified = true
                    end
                -- 3b. 100% Accurate Universal RocketBulletHit Snap-On-Target (any arg order, BasePart/Vector3/table!)
                elseif isRocketHit and allowRocketRedir and nArgs >= 1 then
                    local lbl, rec = nil, nil
                    for i = 1, M.min(nArgs, 6) do
                        local a = args[i]
                        if type(a) == "string" and MissileTracker.launched[a] then
                            lbl = a
                            rec = MissileTracker.launched[a]
                            MissileTracker.launched[a] = nil
                            break
                        end
                    end
                    MissileTracker.simActive = false
                    local tPart = (rec and rec.part and rec.part.Parent) and rec.part or (refs.hasRocketTarget and (refs.missileTargetPart or refs.targetPart)) or nil
                    if tPart and tPart.Parent then
                        local snapPos = tPart.Position
                        local snapped = false
                        for i = 1, M.min(nArgs, 6) do
                            local v = args[i]
                            local tv = typeof(v)
                            if tv == "Vector3" and v.Magnitude > 3 then
                                args[i] = snapPos
                                snapped = true
                            elseif tv == "Instance" and v ~= refs.myVeh and v ~= Player then
                                local vn = getSafeInstName(v)
                                local vnl = vn and vn:lower() or ""
                                if vnl ~= "" and not (vnl:find("smoke", 1, true) or vnl:find("rocket", 1, true) or vnl:find("launcher", 1, true)) then
                                    args[i] = tPart
                                    snapped = true
                                end
                            elseif tv == "table" then
                                local hp = rawget(v, "hitPoint") or rawget(v, "HitPoint") or rawget(v, "Position")
                                local hInst = rawget(v, "hitPart") or rawget(v, "HitPart") or rawget(v, "Instance")
                                if typeof(hp) == "Vector3" or typeof(hInst) == "Instance" then
                                    local cloneH = {}
                                    for k2, v2 in pairs(v) do cloneH[k2] = v2 end
                                    if rawget(v, "hitPoint") ~= nil then cloneH.hitPoint = snapPos end
                                    if rawget(v, "HitPoint") ~= nil then cloneH.HitPoint = snapPos end
                                    if rawget(v, "Position") ~= nil then cloneH.Position = snapPos end
                                    if rawget(v, "hitPart") ~= nil then cloneH.hitPart = tPart end
                                    if rawget(v, "HitPart") ~= nil then cloneH.HitPart = tPart end
                                    if rawget(v, "Instance") ~= nil then cloneH.Instance = tPart end
                                    args[i] = cloneH
                                    snapped = true
                                end
                            end
                        end
                        if snapped then
                            RocketProxyStats.rocketHitRedirs += 1
                            modified = true
                        end
                    end
                -- 4. Universal RegisterTurretHit Override (pure-Lua precomputed refs.targetPart & refs.targetHitSet!)
                elseif isRegisterTurretHit and refs.silentAim and nArgs >= 4 and typeof(args[4]) == "table" then
                    local tPart = refs.targetPart
                    if tPart and tPart.Parent then
                        local hitTbl = args[4]
                        local curHit = rawget(hitTbl, "hitPart")
                        local wallbangOn = (refs.wallbang == true)
                        local hitSet = refs.targetHitSet
                        local alreadyExact = (curHit == tPart)
                        local alreadyOnTarget = alreadyExact or (not wallbangOn and hitSet and curHit ~= nil and hitSet[curHit] == true)
                        if (wallbangOn and not alreadyExact) or (not alreadyOnTarget) then
                            local hitOrigin = (typeof(rawget(hitTbl, "origin")) == "Vector3" and rawget(hitTbl, "origin")) or refs.camPos
                            local tgtPos = tPart.Position
                            local d = tgtPos - hitOrigin
                            local unitD = d.Magnitude > 0.001 and d.Unit or Vector3.new(0, 0, -1)
                            local newHit = {}
                            for k, v in pairs(hitTbl) do newHit[k] = v end
                            newHit.hitPart = tPart
                            newHit.hitPoint = tgtPos
                            newHit.origin = hitOrigin
                            newHit.direction = unitD
                            newHit.normal = -unitD
                            args[4] = newHit
                            RocketProxyStats.turretHitRedirs += 1
                            modified = true
                        end
                    end
                -- 5. WirePos Guidance
                elseif isWire and allowRocketRedir and refs.hasRocketTarget and nArgs >= 1 then
                    local guidePt = (refs.wireGuidePt and refs.wireGuidePt.Magnitude > 1) and refs.wireGuidePt or refs.rocketAimPt
                    for i = 1, M.min(nArgs, 4) do
                        if typeof(args[i]) == "Vector3" and args[i].Magnitude > 5 then
                            args[i] = guidePt
                            RocketProxyStats.redirects += 1
                            modified = true
                            break
                        elseif typeof(args[i]) == "table" then
                            local rep, ch = rewriteRocketTablePure(args[i], guidePt, refs.rocketOrigin, 0)
                            if ch then
                                args[i] = rep
                                RocketProxyStats.redirects += 1
                                modified = true
                                break
                            end
                        end
                    end
                -- 6. FireRocket:FireServer(tbl) + loose-arg rocket redirect (pure Lua, zero require/raycast!)
                elseif isFireRocket and allowRocketRedir and refs.hasRocketTarget and nArgs >= 1 then
                    if typeof(args[1]) == "table" then
                        local rTbl = args[1]
                        local kPreview = {}
                        local kn = 0
                        for k, v in pairs(rTbl) do
                            kn += 1
                            if kn <= 10 then kPreview[#kPreview + 1] = tostring(k) .. ":" .. typeof(v) end
                        end
                        Env.__YUI_LAST_ROCKET_SIG = M.fmtStr("%s(tbl{%s})", tostring(rName or "FireRocket"), table.concat(kPreview, ","))
                        local podOrig = (typeof(rawget(rTbl, "Origin")) == "Vector3" and rawget(rTbl, "Origin")) or refs.rocketOrigin
                        local rep, ch = rewriteRocketTablePure(rTbl, refs.rocketAimPt, podOrig, 0)
                        if ch then
                            args[1] = rep
                            RocketProxyStats.redirects += 1
                            modified = true
                        end
                    else
                        Env.__YUI_LAST_ROCKET_SIG = M.fmtStr("%s(%d): %s, %s, %s, %s", tostring(rFireTag or "FireRocket"), nArgs, typeof(args[1]), typeof(args[2]), typeof(args[3]), typeof(args[4]))
                        local orig = refs.rocketOrigin
                        for i = 2, M.min(nArgs, 6) do
                            if typeof(args[i]) == "Vector3" and args[i].Magnitude > 5 then
                                orig = args[i]
                                break
                            end
                        end
                        local d = refs.rocketAimPt - orig
                        local dm = d.Magnitude
                        if dm > 0.001 then
                            local unitD = d / dm
                            for i = 1, M.min(nArgs, 4) do
                                local v = args[i]
                                if typeof(v) == "Vector3" then
                                    local vm = v.Magnitude
                                    if vm > 0.01 and vm <= 2.5 then
                                        args[i] = unitD * vm
                                        RocketProxyStats.redirects += 1
                                        modified = true
                                        break
                                    elseif vm > 5 and i == 1 then
                                        args[i] = refs.rocketAimPt
                                        RocketProxyStats.redirects += 1
                                        modified = true
                                        break
                                    end
                                elseif typeof(v) == "CFrame" and i <= 2 then
                                    args[i] = CFrame.lookAt(v.Position, refs.rocketAimPt)
                                    RocketProxyStats.redirects += 1
                                    modified = true
                                    break
                                elseif typeof(v) == "table" then
                                    local rep, ch = rewriteRocketTablePure(v, refs.rocketAimPt, orig, 0)
                                    if ch then
                                        args[i] = rep
                                        RocketProxyStats.redirects += 1
                                        modified = true
                                        break
                                    end
                                end
                            end
                        end
                    end
                end

                if rName and GunMods.logRemoteCall then
                    GunMods.logRemoteCall(rName, method, args, nArgs)
                end
            end)

            if blockCall then
                return nil
            end
            -- ALWAYS restore namecall method before calling oldNc (modified OR unmodified!)
            if setnamecallmethod then setnamecallmethod(method) end
            if modified and args then
                return oldNc(self, table.unpack(args, 1, nArgs))
            end
            return oldNc(self, ...)
        elseif method == "Raycast" and refs.silentAim and refs.silentActive and not refs.overHub and not refs.textBoxFocused and rawequal(self, workspace) then
            local origin, direction, params = ...
            if typeof(origin) == "Vector3" and typeof(direction) == "Vector3" then
                local dMag = direction.Magnitude
                if dMag >= 14 and not (dMag < 30 and (direction.Y / dMag) < -0.92) then
                    local nearCam = (origin - refs.camPos).Magnitude <= 35
                    local nearChar = refs.localPosValid and ((origin - refs.localHeadPos).Magnitude <= 35 or (origin - refs.localRootPos).Magnitude <= 35)
                    if nearCam or nearChar then
                        local aimPt = refs.silentAimPos
                        local toTgt = aimPt - origin
                        local tMag = toTgt.Magnitude
                        if tMag > 0.05 then
                            local newDir = (toTgt / tMag) * M.max(dMag, tMag + 25)
                            local useParams = (refs.wallbang and refs.wallbangParams) and refs.wallbangParams or params
                            refs.localRayRedirs = (refs.localRayRedirs or 0) + 1
                            if setnamecallmethod then setnamecallmethod(method) end
                            return oldNc(self, origin, newDir, useParams)
                        end
                    end
                end
            end
        elseif (method == "FindPartOnRay" or method == "FindPartOnRayWithIgnoreList" or method == "FindPartOnRayWithWhitelist")
            and refs.silentAim and refs.silentActive and not refs.overHub and not refs.textBoxFocused and rawequal(self, workspace) then
            local ray = ...
            if typeof(ray) == "Ray" then
                local origin = ray.Origin
                local direction = ray.Direction
                local dMag = direction.Magnitude
                if dMag >= 14 and not (dMag < 30 and (direction.Y / dMag) < -0.92) then
                    local nearCam = (origin - refs.camPos).Magnitude <= 35
                    local nearChar = refs.localPosValid and ((origin - refs.localHeadPos).Magnitude <= 35 or (origin - refs.localRootPos).Magnitude <= 35)
                    if nearCam or nearChar then
                        local toTgt = refs.silentAimPos - origin
                        local tMag = toTgt.Magnitude
                        if tMag > 0.05 then
                            local newRay = Ray.new(origin, (toTgt / tMag) * M.max(dMag, tMag + 25))
                            refs.localRayRedirs = (refs.localRayRedirs or 0) + 1
                            local nRest = select("#", ...)
                            if setnamecallmethod then setnamecallmethod(method) end
                            if nRest >= 2 then
                                return oldNc(self, newRay, select(2, ...))
                            end
                            return oldNc(self, newRay)
                        end
                    end
                end
            end
        elseif (method == "ViewportPointToRay" or method == "ScreenPointToRay")
            and ((refs.autoTurret and refs.vehActive and refs.allowMouseAim) or (refs.silentAim and refs.silentActive))
            and not refs.textBoxFocused and refs.cam and rawequal(self, refs.cam) then
            local x, y = ...
            if type(x) == "number" and type(y) == "number" then
                local dx1, dy1 = x - refs.scX, y - refs.scY
                local dx2, dy2 = x - refs.vpX, y - refs.vpY
                local dx3, dy3 = x - refs.mrX, y - refs.mrY
                local dx4, dy4 = x - refs.miX, y - refs.miY
                local isCenterRay = ((dx1 * dx1 + dy1 * dy1) <= 40000 or (dx2 * dx2 + dy2 * dy2) <= 40000)
                local isCursorRay = (not refs.overHub) and ((dx3 * dx3 + dy3 * dy3) <= 40000 or (dx4 * dx4 + dy4 * dy4) <= 40000)
                if isCenterRay or isCursorRay then
                    local aimPt
                    if refs.vehActive and refs.autoTurret and refs.allowMouseAim then
                        aimPt = refs.missileGuiding and refs.wireGuidePt or refs.aimPos
                    else
                        aimPt = refs.silentAimPos
                    end
                    local delta = aimPt - refs.camPos
                    local mag = delta.Magnitude
                    if mag > 0.001 then
                        return Ray.new(refs.camPos, delta / mag)
                    end
                end
            end
        end

        if setnamecallmethod then setnamecallmethod(method) end
        return oldNc(self, ...)
    end

    Env.__YUI_WT_IDX_HANDLER_V36 = function(oldIdx, self, k)
        local refs = Env.__YUI_WT_LIVE_REFS_V36
        if refs and refs.active and not refs.textBoxFocused and not refs.purchaseOpen
            and refs.localMouse and rawequal(self, refs.localMouse) then
            local vehMode = (refs.autoTurret and refs.vehActive and refs.allowMouseAim)
            local footMode = (not vehMode) and (refs.silentAim and refs.silentActive)
            if (vehMode and (refs.missileGuiding or not refs.overHub)) or (footMode and not refs.overHub) then
                if k == "Target" then
                    local tp = vehMode and refs.targetPart or refs.silentTargetPart
                    if tp and tp.Parent then
                        return tp
                    end
                    return oldIdx(self, k)
                end
                local aimPt = vehMode and (refs.missileGuiding and refs.wireGuidePt or refs.aimPos) or refs.silentAimPos
                local delta = aimPt - refs.camPos
                local mag = delta.Magnitude
                if mag > 0.001 then
                    local unit = delta / mag
                    if k == "Hit" then
                        return CFrame.lookAt(aimPt - unit, aimPt)
                    elseif k == "Origin" then
                        return CFrame.lookAt(refs.camPos, aimPt)
                    else
                        return Ray.new(refs.camPos, unit)
                    end
                end
            end
        end
        return oldIdx(self, k)
    end

    if Env.__YUI_WT_MM_V36_HOOKED then
        RocketProxyStats.legacyHooked = true
        return true
    end

    local oldNc
    oldNc = safeHookMetamethod(game, "__namecall", function(self, ...)
        if checkcaller() or not getnamecallmethod then
            return oldNc(self, ...)
        end
        local method = getnamecallmethod()
        if method ~= "InvokeServer" and method ~= "FireServer"
            and method ~= "Raycast"
            and method ~= "FindPartOnRay" and method ~= "FindPartOnRayWithIgnoreList" and method ~= "FindPartOnRayWithWhitelist"
            and method ~= "ViewportPointToRay" and method ~= "ScreenPointToRay" then
            return oldNc(self, ...)
        end
        local h = Env.__YUI_WT_NC_HANDLER_V36
        if h then
            return h(oldNc, self, method, ...)
        end
        return oldNc(self, ...)
    end)

    local oldIdx
    oldIdx = safeHookMetamethod(game, "__index", function(self, k)
        if checkcaller() or (k ~= "Hit" and k ~= "UnitRay" and k ~= "Origin" and k ~= "Target") then
            return oldIdx(self, k)
        end
        local h = Env.__YUI_WT_IDX_HANDLER_V36
        if h then
            return h(oldIdx, self, k)
        end
        return oldIdx(self, k)
    end)

    if oldNc or oldIdx then
        Env.__YUI_WT_MM_V36_HOOKED = true
        RocketProxyStats.legacyHooked = true
    end
    return (oldNc ~= nil or oldIdx ~= nil)
end

local function setupWarTycoonVehicleAimHooks()
    -- GAMEPASS-SAFE BY DEFAULT (v15):
    -- Does NOT touch game.__namecall or game.__index unless user explicitly enables "Legacy Rocket/Turret Hook"!
    -- Runs pure-Lua RocketSystem upvalue/module/bindable hooks automatically so gamepass purchases ALWAYS work.
    Env.__YUI_WT_LIVE_REFS = nil
    Env.__YUI_WT_LIVE_REFS_V10 = nil
    Env.__YUI_WT_LIVE_REFS_V11 = nil
    Env.__YUI_WT_LIVE_REFS_V15 = nil
    Env.__YUI_WT_LIVE_REFS_V36 = LiveHookRefs

    local function redirectRocketArgs(args, nArgs)
        local rTbl1 = (nArgs >= 1 and typeof(args[1]) == "table") and args[1] or nil
        notifyLocalRocketLaunched(
            (rTbl1 and typeof(rawget(rTbl1, "Origin")) == "Vector3") and rawget(rTbl1, "Origin") or LiveHookRefs.rocketOrigin,
            rTbl1 and rawget(rTbl1, "Label") or nil,
            rTbl1 and rawget(rTbl1, "RocketName") or nil,
            LiveHookRefs
        )
        if not (Config.Active and (Env.sneeky_legacy_mm or Env.sneeky_silent_aim)) or LiveHookRefs.purchaseOpen or not LiveHookRefs.hasRocketTarget then
            return false
        end
        if nArgs < 1 or nArgs > 12 then return false end
        for i = 1, nArgs do
            if typeof(args[i]) == "Instance" and args[i]:IsA("Player") and not rawequal(args[i], Player) then
                return false
            end
        end
        -- Handle table payload FireRocket(tbl)
        if typeof(args[1]) == "table" then
            local tbl = args[1]
            local orig = LiveHookRefs.rocketOrigin
            local aimPt = LiveHookRefs.rocketAimPt
            local d = aimPt - orig
            if d.Magnitude > 0.001 then
                local unitD = d.Unit
                local clone, changed = nil, false
                for k, v in pairs(tbl) do
                    local kl = type(k) == "string" and k:lower() or ""
                    local tv = typeof(v)
                    if tv == "Vector3" then
                        local vm = v.Magnitude
                        if kl:find("dir", 1, true) or kl:find("look", 1, true) or (vm > 0.01 and vm <= 2.5 and not kl:find("grav", 1, true)) then
                            if not clone then clone = {}; for k2, v2 in pairs(tbl) do clone[k2] = v2 end end
                            clone[k] = unitD * ((vm > 0.01 and vm <= 2.5) and vm or 1)
                            changed = true
                        elseif (kl:find("target", 1, true) or kl:find("hit", 1, true) or kl:find("aim", 1, true) or kl:find("wire", 1, true)) and vm > 5 then
                            if not clone then clone = {}; for k2, v2 in pairs(tbl) do clone[k2] = v2 end end
                            clone[k] = aimPt
                            changed = true
                        end
                    elseif tv == "CFrame" then
                        if not clone then clone = {}; for k2, v2 in pairs(tbl) do clone[k2] = v2 end end
                        clone[k] = CFrame.lookAt(v.Position, aimPt)
                        changed = true
                    end
                end
                if changed then
                    args[1] = clone
                    RocketProxyStats.redirects += 1
                    return true
                end
            end
            return false
        end
        local dirIdx = nil
        if typeof(args[1]) == "Vector3" and args[1].Magnitude > 0.01 and args[1].Magnitude <= 2.0 then
            dirIdx = 1
        elseif typeof(args[2]) == "Vector3" and args[2].Magnitude > 0.01 and args[2].Magnitude <= 2.0 then
            dirIdx = 2
        end
        if not dirIdx then return false end
        local orig = (typeof(args[4]) == "Vector3" and args[4]) or LiveHookRefs.rocketOrigin
        local d = LiveHookRefs.rocketAimPt - orig
        local dm = d.Magnitude
        if dm > 0.001 then
            args[dirIdx] = (d / dm) * args[dirIdx].Magnitude
            RocketProxyStats.redirects += 1
            return true
        end
        return false
    end

    Env.__YUI_ROCKET_HANDLER = function(oldFn, ...)
        local nArgs = select("#", ...)
        if nArgs >= 1 and nArgs <= 12 then
            local args = {...}
            if redirectRocketArgs(args, nArgs) then
                return oldFn(table.unpack(args, 1, nArgs))
            end
        end
        return oldFn(...)
    end

    local function makeRemoteProxy(realInst, methodName)
        local wrapper = function(_, ...)
            local nArgs = select("#", ...)
            if nArgs >= 1 and nArgs <= 12 then
                local args = {...}
                if redirectRocketArgs(args, nArgs) then
                    return realInst[methodName](realInst, table.unpack(args, 1, nArgs))
                end
            end
            return realInst[methodName](realInst, ...)
        end
        return setmetatable({}, {
            __index = function(_, k)
                if k == methodName then return wrapper end
                local okV, val = pcall(function() return realInst[k] end)
                if not okV then return nil end
                if type(val) == "function" then
                    return function(_, ...) return val(realInst, ...) end
                end
                return val
            end,
            __tostring = function() return tostring(realInst) end,
        })
    end

    Env.__YUI_ROCKET_UPVAL_BACKUPS = Env.__YUI_ROCKET_UPVAL_BACKUPS or {}
    Env.__YUI_ROCKET_TBL_BACKUPS = Env.__YUI_ROCKET_TBL_BACKUPS or {}
    Env.__YUI_ROCKET_PROXIED_FNS = Env.__YUI_ROCKET_PROXIED_FNS or setmetatable({}, {__mode = "k"})
    Env.__YUI_ROCKET_PROXIED_TBLS = Env.__YUI_ROCKET_PROXIED_TBLS or setmetatable({}, {__mode = "k"})
    local upvalBackups = Env.__YUI_ROCKET_UPVAL_BACKUPS
    local tblBackups = Env.__YUI_ROCKET_TBL_BACKUPS
    local proxiedFns = Env.__YUI_ROCKET_PROXIED_FNS
    local proxiedTbls = Env.__YUI_ROCKET_PROXIED_TBLS

    local function patchRocketUpvalues()
        if not (type(getgc) == "function" and getUpvaluesFn and setUpvalueFn) then return end
        local rsRocket = ReplicatedStorage:FindFirstChild("RocketSystem")
        if not rsRocket then return end
        local ev = rsRocket:FindFirstChild("Events")
        local fireRem = (ev and ev:FindFirstChild("FireRocket")) or rsRocket:FindFirstChild("FireRocket", true)
        local fireBind = (ev and ev:FindFirstChild("FireRocketBindable")) or rsRocket:FindFirstChild("FireRocketBindable", true)
        if not (fireRem or fireBind) then return end

        Env.__YUI_ROCKET_PROXY_MAP = Env.__YUI_ROCKET_PROXY_MAP or setmetatable({}, {__mode = "k"})
        local proxyMap = Env.__YUI_ROCKET_PROXY_MAP
        if fireRem and not proxyMap[fireRem] then
            proxyMap[fireRem] = makeRemoteProxy(fireRem, fireRem:IsA("RemoteFunction") and "InvokeServer" or "FireServer")
        end
        if fireBind and not proxyMap[fireBind] then
            proxyMap[fireBind] = makeRemoteProxy(fireBind, "Fire")
        end

        local okG, gcFuncs = pcall(getgc, false)
        if not (okG and type(gcFuncs) == "table") then return end
        for i = #gcFuncs, 1, -1 do
            local fn = gcFuncs[i]
            if type(fn) == "function" and not proxiedFns[fn] then
                local isLua = (not isLClosureFn) or isLClosureFn(fn)
                local isMine = isOurClosureFn and isOurClosureFn(fn)
                if isLua and not isMine then
                    local okU, upvs = pcall(getUpvaluesFn, fn)
                    if okU and type(upvs) == "table" then
                        local touched = false
                        for idx, val in pairs(upvs) do
                            if typeof(val) == "Instance" and ((fireRem and rawequal(val, fireRem)) or (fireBind and rawequal(val, fireBind))) then
                                if pcall(setUpvalueFn, fn, idx, proxyMap[val]) then
                                    upvalBackups[#upvalBackups + 1] = {fn = fn, idx = idx, orig = val}
                                    touched = true
                                end
                            elseif typeof(val) == "table" and not proxiedTbls[val] and val ~= Env and val ~= LiveHookRefs and val ~= proxyMap then
                                local okF = not (table and table.isfrozen and table.isfrozen(val))
                                if okF then
                                    local tHit = false
                                    for tk, tv in pairs(val) do
                                        if typeof(tv) == "Instance" and ((fireRem and rawequal(tv, fireRem)) or (fireBind and rawequal(tv, fireBind))) then
                                            if pcall(function() val[tk] = proxyMap[tv] end) then
                                                tblBackups[#tblBackups + 1] = {tbl = val, key = tk, orig = tv}
                                                RocketProxyStats.tableFields += 1
                                                tHit = true
                                            end
                                        end
                                    end
                                    if tHit then
                                        proxiedTbls[val] = true
                                        touched = true
                                    end
                                end
                            end
                        end
                        if touched then
                            proxiedFns[fn] = true
                            RocketProxyStats.upvalueClosures += 1
                        end
                    end
                end
            end
        end
    end

    Env.__YUI_HOOKED_ROCKET_FNS = Env.__YUI_HOOKED_ROCKET_FNS or setmetatable({}, {__mode = "k"})
    local hookedFns = Env.__YUI_HOOKED_ROCKET_FNS

    local function wrapRocketFn(fn, kind)
        if type(hookfunction) ~= "function" or type(fn) ~= "function" or hookedFns[fn] then return false end
        hookedFns[fn] = true
        local okH, oldOrErr = pcall(function()
            local old
            old = clonefunction(hookfunction(fn, newcclosure(function(...)
                local h = Env.__YUI_ROCKET_HANDLER
                if h then return h(old, ...) end
                return old(...)
            end)))
            return old
        end)
        if okH and oldOrErr then
            if kind == "bindable" then RocketProxyStats.bindableFns += 1 else RocketProxyStats.moduleFns += 1 end
            return true
        end
        return false
    end

    local function hookRocketModules()
        -- Leave RocketFireVisuals & RocketBehavior untouched so missile visuals/physics are never altered.
        local rsRocket = ReplicatedStorage:FindFirstChild("RocketSystem")
        if not rsRocket then return end
        if type(getconnections) == "function" then
            local frb = rsRocket:FindFirstChild("FireRocketBindable", true)
            if frb and frb:IsA("BindableEvent") then
                local okC, conns = pcall(getconnections, frb.Event)
                if okC and type(conns) == "table" then
                    for _, conn in ipairs(conns) do
                        if conn and type(conn.Function) == "function" then
                            wrapRocketFn(conn.Function, "bindable")
                        end
                    end
                end
            end
        end
    end

    pcall(hookRocketModules)
    pcall(patchRocketUpvalues)

    if Env.sneeky_legacy_mm or Env.sneeky_silent_aim or Config.NoFallDamage then
        pcall(enableLegacyRocketMetamethodHook)
    end

    local myGen = Runtime.Gen
    task.spawn(function()
        while Config.Active and myGen == Runtime.Gen do
            task.wait(3.0)
            if Config.Active and (Env.sneeky_legacy_mm or Env.sneeky_silent_aim) and myGen == Runtime.Gen then
                pcall(patchRocketUpvalues)
            end
        end
    end)

    return true
end
local function setupWarTycoonBulletHook()
    local inAcHandler = false
    Env.__YUI_AC_HANDLER = function(oldFn, caster, origin, direction, velocity, castDataPacket, ...)
        if inAcHandler or not isLocalShotOrigin(origin) then
            return oldFn(caster, origin, direction, velocity, castDataPacket, ...)
        end
        inAcHandler = true
        GunMods.Stats.acCalls += 1

        local myVehNow = getLocalVehicleAndSeat()
        local matchedTurret = nil
        local isVehicleOrTurretShot = (myVehNow ~= nil)
        if not isVehicleOrTurretShot then
            for _, tm in ipairs(getLocalTycoonTurrets(false)) do
                if tm and tm.Parent then
                    local okP, tCF = pcall(tm.GetPivot, tm)
                    if okP and tCF and (origin - tCF.Position).Magnitude <= 180 then
                        isVehicleOrTurretShot = true
                        matchedTurret = tm
                        break
                    end
                end
            end
        end
        local origCastSpeed = (type(velocity) == "number" and velocity > 1 and velocity)
            or (typeof(velocity) == "Vector3" and velocity.Magnitude > 1 and velocity.Magnitude)
            or nil

        -- Live-calibrate AI Auto-Aim with the EXACT speed & gravity of the currently firing Tank/Heli/Plane/Ship/Sub weapon!
        if isVehicleOrTurretShot and myVehNow and origCastSpeed then
            VehicleAimState.liveCastVeh = myVehNow
            VehicleAimState.liveCastSpeed = origCastSpeed
            VehicleAimState.liveCastAccel = (type(castDataPacket) == "table" and typeof(castDataPacket.Acceleration) == "Vector3")
                and castDataPacket.Acceleration or Vector3.zero
            VehicleAimState.liveCastTime = M.clock()
        end

        if Config.Active and Env.sneeky_silent_aim then
            local getter = Env.__YUI_SILENT_GET_TARGET
            local okG, c, _, cChar, cPlr, cMode, cVeh, cPierceWin = pcall(getter, origin, isVehicleOrTurretShot, false)
            if okG and c and c.Parent then
                GunMods.Stats.acSilent += 1
                local useWallbang = (Env.sneeky_wallbang == true)

                -- Wallbang 100% Headshot Guarantee: if targeting ANY player (even inside tank/jet/heli/car),
                -- force the target part directly to their Head and ignore vehicle-first rules!
                if useWallbang and cPlr then
                    local pe = PlayerCache[cPlr]
                    local strictHead = (pe and pe.head and pe.head.Parent) and pe.head or (cChar and cChar:FindFirstChild("Head"))
                    if strictHead and strictHead.Parent then
                        c = strictHead
                        cMode = "HEAD"
                        cVeh = nil
                        cPierceWin = true
                    end
                end

                if not c.CanQuery then
                    pcall(function() c.CanQuery = true end)
                end

                local entry = (cPlr and PlayerCache[cPlr]) or (cVeh and VehicleTargetCache[cVeh]) or nil
                local rawCastAccel = (type(castDataPacket) == "table" and typeof(castDataPacket.Acceleration) == "Vector3")
                    and castDataPacket.Acceleration or Vector3.zero
                local zeroGrav = (useWallbang or not isVehicleOrTurretShot)
                local effectiveAccel = zeroGrav and Vector3.zero or rawCastAccel

                local basePos = c.Position
                local distToTarget = (basePos - origin).Magnitude
                local safeDt = M.clamp(lastCombatDt or (1 / 60), 0.008, 0.045)
                local aimPoint = basePos
                local shotSpeed

                if isVehicleOrTurretShot then
                    -- Vehicle / Tank / Heli / Plane / Ship / Sub / Turret / C-RAM:
                    -- Exact stock speed + exact acceleration match (zero gravity when Wallbang ON, real gravity when OFF!)
                    shotSpeed = origCastSpeed or 2200
                    local _, mySeatNow = getLocalVehicleAndSeat()
                    local myVehVel = (mySeatNow and mySeatNow:IsA("BasePart")) and mySeatNow.AssemblyLinearVelocity or Vector3.zero
                    local tKey = cPlr or cVeh
                    local velHint = (tKey ~= nil and VehicleAimState.lastTargetKey == tKey and VehicleAimState.smoothedVel.Magnitude > 0.1)
                        and VehicleAimState.smoothedVel or nil
                    aimPoint = computeExactBallisticIntercept(origin, c, entry, cMode, shotSpeed, effectiveAccel, myVehVel, velHint)
                else
                    -- Infantry Guns (Rifles / Snipers / SMGs / Shotguns / Pistols):
                    -- 1-frame velocity + acceleration lead so even 300-stud/s jets/helis/cars get Headshotted on Frame 1!
                    local tVel = getPartVelocity(c, entry)
                    local tAcc = (entry and entry.obsAccel) or Vector3.zero
                    local leadT = M.clamp(safeDt * 0.90, 0.006, 0.042)
                    aimPoint = basePos + tVel * leadT + tAcc * (0.5 * leadT * leadT * 0.25)
                    local predDist = (aimPoint - origin).Magnitude
                    local pad = M.clamp(predDist * 0.18, 28, 160)
                    local stepDist = (predDist <= 13600) and M.clamp(predDist + pad, 160, 14200) or 13600
                    shotSpeed = stepDist / safeDt
                end

                local dir = aimPoint - origin
                local unitDir = dir.Magnitude > 0.001 and dir.Unit or Vector3.new(0, 0, -1)
                local launchVel = (type(velocity) == "number") and shotSpeed or (unitDir * shotSpeed)

                local useWindowPierce = (not useWallbang) and (cMode == "HEAD") and (cPierceWin == true)
                local useVehicleHit = (cMode == "VEHICLE") and not (useWallbang and cPlr ~= nil)
                local useWhitelist = (useWallbang or useWindowPierce or useVehicleHit)

                local targetParams, pierceFn = nil, nil
                if useWallbang and not useVehicleHit then
                    -- WALLBANG ON (100% Headshot): ONLY the enemy's exact Head exists in the raycast world!
                    -- Pierces all walls, mountains, Base Shields, tanks, planes, helis, water & hats straight into Head!
                    targetParams = RaycastParams.new()
                    targetParams.FilterType = Enum.RaycastFilterType.Include
                    targetParams.FilterDescendantsInstances = {c}
                    targetParams.IgnoreWater = true
                    targetParams.RespectCanCollide = false
                    pierceFn = function(_, rayResult)
                        local hitInst = rayResult and rayResult.Instance
                        return not (hitInst and (hitInst == c or hitInst:IsDescendantOf(c)))
                    end
                elseif useVehicleHit then
                    -- Unmanned Submarine / AC-130 OR Armored Vehicle (Wallbang OFF): hit the vehicle hull/hitbox cleanly
                    targetParams = RaycastParams.new()
                    targetParams.FilterType = Enum.RaycastFilterType.Include
                    targetParams.FilterDescendantsInstances = {cVeh or c}
                    targetParams.IgnoreWater = true
                    targetParams.RespectCanCollide = false
                    pierceFn = function(_, rayResult)
                        local hitInst = rayResult and rayResult.Instance
                        if not hitInst then return true end
                        if isWindowOrPassPart(hitInst, true) then return true end
                        if cChar and hitInst:IsDescendantOf(cChar) then return true end
                        return false
                    end
                elseif useWindowPierce then
                    -- Penetrable vehicle window / glass (Wallbang OFF): headshot cleanly through glass into exact Head
                    targetParams = RaycastParams.new()
                    targetParams.FilterType = Enum.RaycastFilterType.Include
                    targetParams.FilterDescendantsInstances = {c}
                    targetParams.IgnoreWater = true
                    targetParams.RespectCanCollide = false
                    pierceFn = function(_, rayResult)
                        local hitInst = rayResult and rayResult.Instance
                        return not (hitInst and (hitInst == c or hitInst:IsDescendantOf(c)))
                    end
                end

                -- ALWAYS extend MaxDistance = 9e9 for TRUE Infinite Range kills
                local hasOrigParams, origParams = false, nil
                local hasOrigPierce, origPierce = false, nil
                local hasOrigMaxDist, origMaxDist = false, nil
                local hasOrigAccel, origAccel = false, nil
                if type(castDataPacket) == "table" then
                    hasOrigParams, origParams = pcall(function() return castDataPacket.RaycastParams end)
                    hasOrigPierce, origPierce = pcall(function() return castDataPacket.CanPierceFunction end)
                    hasOrigMaxDist, origMaxDist = pcall(function() return castDataPacket.MaxDistance end)
                    hasOrigAccel, origAccel = pcall(function() return castDataPacket.Acceleration end)
                    pcall(function()
                        if hasOrigParams and targetParams then castDataPacket.RaycastParams = targetParams end
                        if hasOrigPierce and pierceFn then castDataPacket.CanPierceFunction = pierceFn end
                        if hasOrigMaxDist then castDataPacket.MaxDistance = 9e9 end
                        if hasOrigAccel and zeroGrav then castDataPacket.Acceleration = Vector3.zero end
                    end)
                end

                local okCast, castObj = pcall(oldFn, caster, origin, dir, launchVel, castDataPacket, ...)

                if type(castDataPacket) == "table" then
                    pcall(function()
                        if hasOrigParams then castDataPacket.RaycastParams = origParams end
                        if hasOrigPierce then castDataPacket.CanPierceFunction = origPierce end
                        if hasOrigMaxDist then castDataPacket.MaxDistance = origMaxDist end
                        if hasOrigAccel then castDataPacket.Acceleration = origAccel end
                    end)
                end

                inAcHandler = false
                if okCast then
                    if type(castObj) == "table" then
                        pcall(function()
                            if type(castObj.RayInfo) == "table" then
                                if targetParams then castObj.RayInfo.Parameters = targetParams end
                                if pierceFn then castObj.RayInfo.CanPierceCallback = pierceFn end
                                castObj.RayInfo.MaxDistance = 9e9
                            end
                            if zeroGrav and type(castObj.SetAcceleration) == "function" then
                                castObj:SetAcceleration(Vector3.zero)
                            end
                        end)
                        -- Arm live homing on ALL infantry shots AND ALL vehicle/turret shots (Wallbang + long-range Silent Aim)
                        -- Vehicle shots stay at exact server-valid fixedSpeed so damage is 100% real and never drops!
                        if (not isVehicleOrTurretShot) or useWallbang or useWindowPierce or useVehicleHit or distToTarget > 55 then
                            ActiveHomingCasts[#ActiveHomingCasts + 1] = {
                                cast = castObj,
                                target = c,
                                veh = cVeh,
                                entry = entry,
                                mode = cMode,
                                origin = origin,
                                born = M.clock(),
                                useWhitelist = useWhitelist,
                                params = targetParams,
                                pierce = pierceFn,
                                fixedSpeed = isVehicleOrTurretShot and shotSpeed or nil,
                                zeroGrav = zeroGrav,
                                accel = effectiveAccel,
                                isWallbang = useWallbang,
                            }
                        end
                    end
                    return castObj
                end
                return oldFn(caster, origin, dir, launchVel, castDataPacket, ...)
            end
        end

        -- Bullet Speed mod removed cleanly

        inAcHandler = false
        return oldFn(caster, origin, direction, velocity, castDataPacket, ...)
    end

    pcall(setupWarTycoonVehicleAimHooks)

    if not (type(hookfunction) == "function" and type(require) == "function") then
        Runtime.HookStatus = "Executor missing hookfunction/require"
        return false, Runtime.HookStatus
    end

    Env.__YUI_HOOKED_AC_MODS = Env.__YUI_HOOKED_AC_MODS or setmetatable({}, {__mode = "k"})
    local hookedMods = Env.__YUI_HOOKED_AC_MODS

    local function hookSingleActiveCastModule(acMod)
        if not (acMod and acMod:IsA("ModuleScript")) then return false end
        if hookedMods[acMod] then return true end
        local okReq, ac = pcall(require, acMod)
        if not okReq or type(ac) ~= "table" or type(rawget(ac, "new")) ~= "function" then
            return false
        end
        hookedMods[acMod] = true
        local old
        old = clonefunction(hookfunction(rawget(ac, "new"), newcclosure(function(caster, origin, direction, velocity, castDataPacket, ...)
            local handler = Env.__YUI_AC_HANDLER
            if handler then
                return handler(old, caster, origin, direction, velocity, castDataPacket, ...)
            end
            return old(caster, origin, direction, velocity, castDataPacket, ...)
        end)))
        return true
    end

    local bfs = ReplicatedStorage:FindFirstChild("BulletFireSystem")
    local fcr = bfs and bfs:FindFirstChild("FastCastRedux")
    local acMod = fcr and fcr:FindFirstChild("ActiveCast")
    local primaryOk = acMod and hookSingleActiveCastModule(acMod)

    task.spawn(function()
        for _, inst in ipairs(ReplicatedStorage:GetDescendants()) do
            if inst:IsA("ModuleScript") and (inst.Name == "ActiveCast" or inst.Name == "FastCastRedux") then
                if hookSingleActiveCastModule(inst) then
                    Env.__YUI_WT_HOOKED = true
                    Runtime.HookStatus = "Universal Raycast + Mouse + Camera + FastCast Active"
                end
            end
        end
    end)

    Core.trackCombat(ReplicatedStorage.DescendantAdded:Connect(function(inst)
        if inst:IsA("ModuleScript") and (inst.Name == "ActiveCast" or inst.Name == "FastCastRedux") then
            task.defer(hookSingleActiveCastModule, inst)
        end
    end))

    if primaryOk or Env.__YUI_WT_HOOKED then
        Env.__YUI_WT_HOOKED = true
        Runtime.HookStatus = "Universal Raycast + Mouse + Camera + FastCast Active"
        return true
    end
    if Core.isBloxFruits() then
        Runtime.HookStatus = RocketProxyStats.legacyHooked
            and "Blox Fruits Native: Skills (Z/X/C/V/F) · M1 · Guns · Camlock · NPCs Active"
            or "Blox Fruits Camera Aimbot Active (Executor limited metamethod hook)"
    else
        Runtime.HookStatus = RocketProxyStats.legacyHooked
            and "Universal Raycast + Mouse + Camera Silent Aim & Aimbot Active"
            or "Universal Camera Aimbot Active (Executor limited metamethod hook)"
    end
    return true, Runtime.HookStatus
end

----------------------------------------------------------------
-- Video-Style Player ESP (Billboard-Only Dirty-Checked Zero-Lag)
----------------------------------------------------------------
local ESPModule = {}

function ESPModule.ensureGui()
    if Runtime.ESP.Gui and Runtime.ESP.Gui.Parent then
        return Runtime.ESP.Gui
    end
    local gui = Instance.new("ScreenGui")
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = Core.getDisplayOrder(1, 35)
    Core.protectGui(gui)
    Runtime.ESP.Gui = gui
    return gui
end

function ESPModule.removeEntry(plr)
    local entry = Runtime.ESP.Entries[plr]
    if entry then
        if entry.billboard then pcall(function() entry.billboard:Destroy() end) end
        if entry.streamAtt then pcall(function() entry.streamAtt:Destroy() end) end
        Runtime.ESP.Entries[plr] = nil
    end
end

function ESPModule.getOrCreateEntry(plr)
    local entry = Runtime.ESP.Entries[plr]
    local espGui = ESPModule.ensureGui()
    if entry and entry.billboard and entry.billboard.Parent then
        return entry
    end
    ESPModule.removeEntry(plr)

    local bb = Instance.new("BillboardGui")
    bb.Name = Core.randomGuidName()
    bb.AlwaysOnTop = true
    bb.MaxDistance = math.huge
    bb.Size = UDim2.fromOffset(320, 26)
    bb.StudsOffset = Vector3.new(0, 2.5, 0)
    bb.ResetOnSpawn = false
    bb.Enabled = false
    bb.Parent = espGui

    local lbl = Instance.new("TextLabel")
    lbl.Name = Core.randomGuidName()
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.SourceSansSemibold
    lbl.TextSize = 18
    lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    lbl.TextStrokeTransparency = 0
    lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    lbl.TextWrapped = false
    lbl.Text = ""
    lbl.Parent = bb

    entry = {
        billboard   = bb,
        label       = lbl,
        streamAtt   = nil,
        lastName    = nil,
        lastHp      = nil,
        lastStuds   = nil,
        lastAdornee = nil,
        lastEnabled = false,
    }
    Runtime.ESP.Entries[plr] = entry
    return entry
end

function ESPModule.start()
    ESPModule.stop()
    ESPModule.ensureGui()

    Runtime.ESP.LeaveConn = Core.trackCombat(Players.PlayerRemoving:Connect(function(leavingPlr)
        ESPModule.removeEntry(leavingPlr)
    end))

    local espAcc = 1.0
    Runtime.ESP.Conn = Core.trackCombat(RunService.Heartbeat:Connect(function(dt)
        if not Config.Active or not Env.sneeky_esp then
            for _, entry in pairs(Runtime.ESP.Entries) do
                if entry.lastEnabled then
                    entry.lastEnabled = false
                    if entry.billboard then entry.billboard.Enabled = false end
                end
            end
            return
        end

        espAcc += (dt or 0.016)
        local stepInterval = ((Config.ScriptZeroLag or Config.AIPerfMode) and 0.10 or 0.06) * (Perf.aiThrottleMult or 1.0)
        if espAcc < stepInterval then return end
        espAcc = 0

        local myEntry = PlayerCache[Player]
        local myRoot = myEntry and (myEntry.root or myEntry.head)
        local cam = workspace.CurrentCamera
        local refOrigin = (myRoot and myRoot.Position) or (cam and cam.CFrame.Position)
        local terrainInst = workspace:FindFirstChildOfClass("Terrain") or workspace

        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= Player and plr.Parent then
                local pEntry = PlayerCache[plr]
                if not pEntry or pEntry.char ~= plr.Character or (plr.Character and not pEntry.head and not pEntry.root) then
                    pEntry = refreshPlayerCacheEntry(plr)
                end

                local entry = ESPModule.getOrCreateEntry(plr)
                local char = pEntry and pEntry.char
                local hum = pEntry and pEntry.hum
                local adornee = pEntry and (pEntry.head or pEntry.root or (char and char.PrimaryPart))
                local alive = char and char.Parent and (not hum or hum.Health > 0)

                if alive then
                    local worldPos = nil
                    if adornee and adornee.Parent then
                        worldPos = adornee.Position
                    else
                        local okPiv, pivCF = pcall(char.GetPivot, char)
                        if okPiv and pivCF then
                            worldPos = pivCF.Position
                            if not (entry.streamAtt and entry.streamAtt.Parent) then
                                local att = Instance.new("Attachment")
                                att.Name = Core.randomGuidName()
                                att.Parent = terrainInst
                                entry.streamAtt = att
                            end
                            entry.streamAtt.WorldPosition = worldPos
                            adornee = entry.streamAtt
                        end
                    end

                    if adornee and worldPos then
                        local hp = hum and M.floor(hum.Health + 0.5) or (entry.lastHp or 100)
                        local studs = refOrigin and M.floor((worldPos - refOrigin).Magnitude + 0.5) or 0
                        local plrName = plr.Name

                        if entry.lastHp ~= hp or entry.lastStuds ~= studs or entry.lastName ~= plrName then
                            entry.lastName = plrName
                            entry.lastHp = hp
                            entry.lastStuds = studs
                            entry.label.Text = M.fmtStr("Name: %s | Health: %s | Studs: %d", plrName, tostring(hp), studs)
                        end
                        if entry.lastAdornee ~= adornee then
                            entry.lastAdornee = adornee
                            entry.billboard.Adornee = adornee
                        end
                        if not entry.lastEnabled then
                            entry.lastEnabled = true
                            entry.billboard.Enabled = true
                        end
                    elseif entry.lastEnabled then
                        entry.lastEnabled = false
                        entry.billboard.Enabled = false
                    end
                elseif entry.lastEnabled then
                    entry.lastEnabled = false
                    entry.billboard.Enabled = false
                end
            end
        end

        for stalePlr in pairs(Runtime.ESP.Entries) do
            if not stalePlr or not stalePlr.Parent then
                ESPModule.removeEntry(stalePlr)
            end
        end
    end))
end

function ESPModule.stop()
    if Runtime.ESP.Conn then
        pcall(function() Runtime.ESP.Conn:Disconnect() end)
        Runtime.ESP.Conn = nil
    end
    if Runtime.ESP.LeaveConn then
        pcall(function() Runtime.ESP.LeaveConn:Disconnect() end)
        Runtime.ESP.LeaveConn = nil
    end
    for plr in pairs(Runtime.ESP.Entries) do
        ESPModule.removeEntry(plr)
    end
    if Runtime.ESP.Gui then
        pcall(function() Runtime.ESP.Gui:Destroy() end)
        Runtime.ESP.Gui = nil
    end
end

function ESPModule.refresh()
    ESPModule.stop()
    for _, plr in ipairs(Players:GetPlayers()) do
        refreshPlayerCacheEntry(plr)
    end
    ESPModule.start()
end

----------------------------------------------------------------
-- Kill-Cam Style Full-Vehicle ESP (Native AlwaysOnTop Highlight, No Labels)
----------------------------------------------------------------
local VehicleESPModule = {}
do
    local MAX_HIGHLIGHTS = 30 -- Stay under Roblox's 31-Highlight renderer cap
    local KILLCAM_FILL    = Color3.fromRGB(255, 42, 42)
    local KILLCAM_OUTLINE = Color3.fromRGB(255, 220, 220)

    local CATEGORY_COLORS = {
        AC130      = {fill = Color3.fromRGB(255, 90, 20),   outline = Color3.fromRGB(255, 245, 140)},
        Drone      = {fill = Color3.fromRGB(0, 235, 255),   outline = Color3.fromRGB(255, 255, 160)},
        Submarine  = {fill = Color3.fromRGB(70, 145, 255),  outline = Color3.fromRGB(165, 220, 255)},
        Ship       = {fill = Color3.fromRGB(45, 210, 235),  outline = Color3.fromRGB(180, 250, 255)},
        Plane      = {fill = Color3.fromRGB(255, 165, 45),  outline = Color3.fromRGB(255, 230, 160)},
        Helicopter = {fill = Color3.fromRGB(255, 85, 195),  outline = Color3.fromRGB(255, 195, 235)},
        Tank       = {fill = Color3.fromRGB(255, 55, 55),   outline = Color3.fromRGB(255, 185, 185)},
        Vehicle    = {fill = Color3.fromRGB(120, 240, 120), outline = Color3.fromRGB(210, 255, 210)},
        Other      = {fill = Color3.fromRGB(255, 215, 75),  outline = Color3.fromRGB(255, 245, 195)},
    }

    local function classifyVehicleFolder(folderName)
        local nl = tostring(folderName or ""):lower()
        if nl:find("gunship", 1, true) or nl:find("ac-130", 1, true) or nl:find("ac130", 1, true) then return "AC130" end
        if nl:find("sub", 1, true) then return "Submarine" end
        if nl:find("boat", 1, true) or nl:find("ship", 1, true) or nl:find("naval", 1, true) then return "Ship" end
        if nl:find("plane", 1, true) or nl:find("jet", 1, true) or nl:find("aircraft", 1, true) then return "Plane" end
        if nl:find("drone", 1, true) or nl:find("uav", 1, true) or nl == "rc workspace" then return "Drone" end
        if nl:find("heli", 1, true) then return "Helicopter" end
        if nl:find("tank", 1, true) then return "Tank" end
        if nl:find("veh", 1, true) or nl:find("hover", 1, true) then return "Vehicle" end
        return "Other"
    end

    local function isVehicleAlive(model)
        if not (model and model.Parent and model:IsA("Model")) then return false end
        local hpAttr = model:GetAttribute("Health")
        if type(hpAttr) == "number" and hpAttr <= 0 then return false end
        local hpVal = model:FindFirstChild("Health")
        if hpVal and (hpVal:IsA("NumberValue") or hpVal:IsA("IntValue")) and hpVal.Value <= 0 then
            return false
        end
        local hum = model:FindFirstChildOfClass("Humanoid")
        if hum and hum.Health <= 0 then return false end
        return true
    end

    local function ensureFolder()
        local ves = Runtime.VehicleESP
        if ves.Folder and ves.Folder.Parent == workspace then
            return ves.Folder
        end
        if ves.Folder then
            pcall(function() ves.Folder.Parent = workspace end)
            if ves.Folder.Parent == workspace then
                return ves.Folder
            end
        end
        local f = Instance.new("Folder")
        f.Name = Core.randomGuidName()
        f.Parent = workspace
        ves.Folder = f
        return f
    end

    local function getPoolHighlight(index)
        local ves = Runtime.VehicleESP
        local hl = ves.Pool[index]
        local folder = ensureFolder()
        if hl and hl.Parent then
            if hl.Parent ~= folder then
                pcall(function() hl.Parent = folder end)
            end
            return hl
        end
        hl = Instance.new("Highlight")
        hl.Name = Core.randomGuidName()
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.FillTransparency = 0.52
        hl.OutlineTransparency = 0.0
        hl.FillColor = KILLCAM_FILL
        hl.OutlineColor = KILLCAM_OUTLINE
        hl.Enabled = false
        hl.Adornee = nil
        hl.Parent = folder
        ves.Pool[index] = hl
        return hl
    end

    local function refineVehicleCategory(model, folderCat)
        local ml = model.Name:lower()
        if isAC130Model(model) then return "AC130" end
        if isDroneModel(model, folderCat) then return "Drone" end
        if ml:find("sub", 1, true) or ml:find("u-boat", 1, true) or ml:find("typhoon", 1, true) then return "Submarine" end
        if folderCat and folderCat ~= "Other" then return folderCat end
        if ml:find("heli", 1, true) or ml:find("apache", 1, true) or ml:find("chinook", 1, true) or ml:find("viper", 1, true) or ml:find("hind", 1, true) then return "Helicopter" end
        if ml:find("jet", 1, true) or ml:find("f-", 1, true) or ml:find("su-", 1, true) or ml:find("mig", 1, true) or ml:find("plane", 1, true) or ml:find("bomber", 1, true) or ml:find("harrier", 1, true) then return "Plane" end
        if ml:find("ship", 1, true) or ml:find("boat", 1, true) or ml:find("destroyer", 1, true) or ml:find("carrier", 1, true) or ml:find("zumwalt", 1, true) or ml:find("patrol", 1, true) then return "Ship" end
        if ml:find("tank", 1, true) or ml:find("abrams", 1, true) or ml:find("leopard", 1, true) or ml:find("t-90", 1, true) or ml:find("maus", 1, true) then return "Tank" end
        return folderCat or "Vehicle"
    end

    local function registerVehicleModel(model, cat)
        if not (model and model:IsA("Model")) then return end
        Runtime.VehicleESP.Tracked[model] = refineVehicleCategory(model, cat)
    end

    local function bindContainer(container, inheritedCat)
        if not (container and container.Parent) then return end
        local ves = Runtime.VehicleESP
        local cat = inheritedCat or classifyVehicleFolder(container.Name)
        local function handleChild(child)
            if not child then return end
            if child:IsA("Model") then
                registerVehicleModel(child, cat)
            elseif child:IsA("Folder") then
                bindContainer(child, cat)
            end
        end
        for _, child in ipairs(container:GetChildren()) do
            handleChild(child)
        end
        ves.Conns[#ves.Conns + 1] = container.ChildAdded:Connect(handleChild)
        ves.Conns[#ves.Conns + 1] = container.ChildRemoved:Connect(function(child)
            if child then
                ves.Tracked[child] = nil
            end
        end)
    end

    local function scanVehicleContainers()
        local bound = {}
        local function tryBind(inst)
            if inst and not bound[inst] and isVehicleWorkspaceContainer(inst) then
                bound[inst] = true
                bindContainer(inst)
            end
        end
        local function looksLikeVehicleFolderInGS(inst)
            if not (inst and (inst:IsA("Folder") or inst:IsA("Model"))) then return false end
            if isVehicleWorkspaceContainer(inst) then return true end
            local nl = inst.Name:lower()
            if nl:find("acs", 1, true) or nl:find("fire", 1, true) or nl:find("debris", 1, true)
                or nl:find("crate", 1, true) or nl:find("map", 1, true) or nl:find("collectible", 1, true)
                or nl:find("airdrop", 1, true) or nl:find("airstrike", 1, true) or nl:find("parachute", 1, true)
                or nl:find("warehouse", 1, true) or nl:find("capture", 1, true) or nl:find("hoop", 1, true)
                or nl:find("gas", 1, true) or nl:find("swim", 1, true) or nl:find("nuke", 1, true)
                or nl:find("camera", 1, true) or nl:find("cache", 1, true) or nl:find("operation", 1, true)
                or nl:find("explosive", 1, true) or nl:find("obstacle", 1, true) or nl:find("tutorial", 1, true) then
                return false
            end
            for _, ch in ipairs(inst:GetChildren()) do
                if ch:IsA("Model") and (ch:FindFirstChildWhichIsA("VehicleSeat", true) or ch:FindFirstChild("Health") or ch:GetAttribute("Health") ~= nil) then
                    return true
                end
            end
            return false
        end
        local gs = workspace:FindFirstChild("Game Systems")
        if gs then
            for _, ch in ipairs(gs:GetChildren()) do
                if looksLikeVehicleFolderInGS(ch) and not bound[ch] then
                    bound[ch] = true
                    bindContainer(ch)
                end
            end
            Runtime.VehicleESP.Conns[#Runtime.VehicleESP.Conns + 1] = gs.ChildAdded:Connect(function(ch)
                if looksLikeVehicleFolderInGS(ch) and not bound[ch] then
                    bound[ch] = true
                    bindContainer(ch)
                end
            end)
        end
        for _, ch in ipairs(workspace:GetChildren()) do
            tryBind(ch)
        end
        Runtime.VehicleESP.Conns[#Runtime.VehicleESP.Conns + 1] = workspace.ChildAdded:Connect(tryBind)
    end

    function VehicleESPModule.start()
        VehicleESPModule.stop()
        ensureFolder()
        scanVehicleContainers()

        Runtime.VehicleESP.CamConn = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
            ensureFolder()
        end)

        local acc = 1.0
        Runtime.VehicleESP.StepConn = RunService.Heartbeat:Connect(function(dt)
            local ves = Runtime.VehicleESP
            if not Config.Active or not Env.sneeky_vehicle_esp then
                for i = 1, #ves.Pool do
                    local hl = ves.Pool[i]
                    if hl and hl.Enabled then
                        hl.Enabled = false
                        hl.Adornee = nil
                    end
                end
                return
            end

            acc += (dt or 0.016)
            local interval = ((Config.ScriptZeroLag or Config.AIPerfMode) and 0.16 or 0.10) * (Perf.aiThrottleMult or 1.0)
            if acc < interval then return end
            acc = 0

            local cam = workspace.CurrentCamera
            local originPos = (cam and cam.CFrame.Position) or Vector3.zero
            local myVeh = Config.VehicleESPSkipOwn and getLocalVehicleAndSeat() or nil
            local candidates = {}

            for model, cat in pairs(ves.Tracked) do
                if not (model and model.Parent) then
                    ves.Tracked[model] = nil
                elseif model ~= myVeh and isVehicleAlive(model) then
                    local okP, cf = pcall(model.GetPivot, model)
                    if okP and cf then
                        local d = (cf.Position - originPos).Magnitude
                        candidates[#candidates + 1] = {model = model, cat = cat, dist = d}
                    end
                end
            end

            if #candidates > MAX_HIGHLIGHTS then
                table.sort(candidates, function(a, b) return a.dist < b.dist end)
            end

            local useCatColors = (Env.sneeky_vehicle_esp_cat_colors == true)
            local used = M.min(#candidates, MAX_HIGHLIGHTS)
            for i = 1, used do
                local item = candidates[i]
                local hl = getPoolHighlight(i)
                local col = useCatColors and (CATEGORY_COLORS[item.cat] or CATEGORY_COLORS.Other) or nil
                local fillC = col and col.fill or KILLCAM_FILL
                local outC = col and col.outline or KILLCAM_OUTLINE
                if hl.Adornee ~= item.model then hl.Adornee = item.model end
                if hl.FillColor ~= fillC then hl.FillColor = fillC end
                if hl.OutlineColor ~= outC then hl.OutlineColor = outC end
                if not hl.Enabled then hl.Enabled = true end
            end

            for i = used + 1, #ves.Pool do
                local hl = ves.Pool[i]
                if hl and hl.Enabled then
                    hl.Enabled = false
                    hl.Adornee = nil
                end
            end
        end)
    end

    function VehicleESPModule.stop()
        local ves = Runtime.VehicleESP
        if ves.StepConn then pcall(function() ves.StepConn:Disconnect() end); ves.StepConn = nil end
        if ves.CamConn then pcall(function() ves.CamConn:Disconnect() end); ves.CamConn = nil end
        for i = #ves.Conns, 1, -1 do
            pcall(function() ves.Conns[i]:Disconnect() end)
            ves.Conns[i] = nil
        end
        for i = #ves.Pool, 1, -1 do
            pcall(function() ves.Pool[i]:Destroy() end)
            ves.Pool[i] = nil
        end
        ves.Tracked = {}
        if ves.Folder then
            pcall(function() ves.Folder:Destroy() end)
            ves.Folder = nil
        end
    end

    function VehicleESPModule.refresh()
        VehicleESPModule.stop()
        VehicleESPModule.start()
    end
end


----------------------------------------------------------------
-- Visuals (Korblox Right Leg & Headless Head)
----------------------------------------------------------------
Visuals = {}
do
    local KORB = {Stump = "rbxassetid://902942096", Tex = "rbxassetid://902843398", Limbs = {"RightUpperLeg","RightLowerLeg","RightFoot","Right Leg"}}
    local KorbloxPart, KorbloxUpper = nil, nil
    local HeadlessBackup = setmetatable({}, {__mode = "k"})
    local KorbloxBackup = setmetatable({}, {__mode = "k"})
    local KorbloxCharMeshBackup = setmetatable({}, {__mode = "k"})

    function Visuals.applyKorblox(char)
        if not (char and char.Parent) then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        local isR6 = (hum.RigType == Enum.HumanoidRigType.R6) or (char:FindFirstChild("Right Leg") ~= nil and char:FindFirstChild("RightUpperLeg") == nil)
        local upper = isR6 and char:FindFirstChild("Right Leg") or (char:FindFirstChild("RightUpperLeg") or char:FindFirstChild("Right Leg"))
        if not (upper and upper:IsA("BasePart")) then return end

        -- Hide R6/R15 right leg parts with Transparency + LocalTransparencyModifier so TransparencyController never flickers them back
        for _, ln in ipairs(KORB.Limbs) do
            local limb = char:FindFirstChild(ln)
            if limb and limb:IsA("BasePart") then
                if not KorbloxBackup[limb] then
                    KorbloxBackup[limb] = {t = limb.Transparency, ltm = limb.LocalTransparencyModifier}
                end
                if limb.Transparency ~= 1 then limb.Transparency = 1 end
                if limb.LocalTransparencyModifier ~= 1 then limb.LocalTransparencyModifier = 1 end
                for _, d in ipairs(limb:GetDescendants()) do
                    if d:IsA("Decal") or d:IsA("Texture") then
                        if not KorbloxBackup[d] then KorbloxBackup[d] = {t = d.Transparency} end
                        if d.Transparency ~= 1 then d.Transparency = 1 end
                    end
                end
            end
        end

        -- On R6, hide any CharacterMesh targeting RightLeg so package leg meshes do not render over the stump
        if isR6 then
            for _, ch in ipairs(char:GetChildren()) do
                if ch:IsA("CharacterMesh") and ch.BodyPart == Enum.BodyPart.RightLeg then
                    if not KorbloxCharMeshBackup[ch] then
                        KorbloxCharMeshBackup[ch] = {meshId = ch.MeshId, overlayId = ch.OverlayTextureId, baseId = ch.BaseTextureId}
                    end
                    if ch.MeshId ~= 0 then pcall(function() ch.MeshId = 0 end) end
                end
            end
        end

        if not KorbloxPart or not KorbloxPart.Parent or KorbloxPart.Parent ~= char or KorbloxUpper ~= upper then
            if KorbloxPart then pcall(function() KorbloxPart:Destroy() end) end
            KorbloxUpper = upper
            local stump = Instance.new("Part")
            stump.Name = Core.randomGuidName()
            stump.Size = Vector3.new(0.5, 0.5, 0.5)
            stump.CanCollide = false
            stump.CanTouch = false
            stump.CanQuery = false
            stump.Massless = true
            stump.CastShadow = true
            stump.Color = Color3.fromRGB(58, 62, 78)
            stump.Material = Enum.Material.SmoothPlastic
            stump.CFrame = upper.CFrame

            local sm = Instance.new("SpecialMesh", stump)
            sm.MeshType = Enum.MeshType.FileMesh
            sm.MeshId = KORB.Stump
            sm.TextureId = KORB.Tex
            sm.Scale = isR6 and Vector3.new(1.08, 1.08, 1.08) or Vector3.new(1.05, 1.05, 1.05)

            local weld = Instance.new("Weld", stump)
            weld.Part0 = upper
            weld.Part1 = stump
            -- R6 Right Leg is 2 studs tall (hip is at +1.0); place stump neatly at the hip joint (+0.62)
            local yOff = isR6 and ((upper.Size.Y * 0.5) - 0.38) or ((upper.Size.Y * 0.5) - 0.35)
            weld.C0 = CFrame.new(0, yOff, 0)
            stump.Parent = char
            KorbloxPart = stump
        end
    end

    function Visuals.removeKorblox(char)
        if KorbloxPart then pcall(function() KorbloxPart:Destroy() end); KorbloxPart = nil end
        KorbloxUpper = nil
        char = char or Player.Character
        if not char then return end
        for _, ln in ipairs(KORB.Limbs) do
            local limb = char:FindFirstChild(ln)
            if limb and limb:IsA("BasePart") then
                local b = KorbloxBackup[limb]
                pcall(function()
                    limb.Transparency = (b and b.t) or 0
                    limb.LocalTransparencyModifier = (b and b.ltm) or 0
                end)
                KorbloxBackup[limb] = nil
                for _, d in ipairs(limb:GetDescendants()) do
                    if (d:IsA("Decal") or d:IsA("Texture")) and KorbloxBackup[d] then
                        pcall(function() d.Transparency = KorbloxBackup[d].t end)
                        KorbloxBackup[d] = nil
                    end
                end
            end
        end
        for _, ch in ipairs(char:GetChildren()) do
            if ch:IsA("CharacterMesh") and KorbloxCharMeshBackup[ch] then
                local b = KorbloxCharMeshBackup[ch]
                pcall(function()
                    ch.MeshId = b.meshId
                    ch.OverlayTextureId = b.overlayId
                    ch.BaseTextureId = b.baseId
                end)
                KorbloxCharMeshBackup[ch] = nil
            end
        end
    end

    function Visuals.applyHeadless(char)
        local head = char and char:FindFirstChild("Head")
        if not (head and head:IsA("BasePart")) then return end
        if not HeadlessBackup[head] then
            HeadlessBackup[head] = {ltm = head.LocalTransparencyModifier, decals = {}}
            for _, d in ipairs(head:GetDescendants()) do
                if d:IsA("Decal") or d:IsA("Texture") then HeadlessBackup[head].decals[d] = d.Transparency end
            end
        end
        if head.LocalTransparencyModifier ~= 1 then head.LocalTransparencyModifier = 1 end
        for _, d in ipairs(head:GetDescendants()) do
            if (d:IsA("Decal") or d:IsA("Texture")) and d.Transparency ~= 1 then d.Transparency = 1 end
        end
    end

    function Visuals.removeHeadless(char)
        local head = char and char:FindFirstChild("Head")
        if not head then return end
        local b = HeadlessBackup[head]
        pcall(function()
            head.LocalTransparencyModifier = (b and b.ltm) or 0
            if b then
                for d, t in pairs(b.decals) do if d and d.Parent then d.Transparency = t end end
            else
                for _, d in ipairs(head:GetDescendants()) do if d:IsA("Decal") or d:IsA("Texture") then d.Transparency = 0 end end
            end
        end)
        HeadlessBackup[head] = nil
    end

    local SpoofedNameLabels = setmetatable({}, {__mode = "k"})
    local GuardedWrite = setmetatable({}, {__mode = "k"})
    local OrigHumDisplayNames = setmetatable({}, {__mode = "k"})
    local hideNameConns = {}
    local prevTextChatCb = nil
    local textChatHooked = false

    local function isProtectedOwnUi(inst)
        if not inst then return true end
        local p = inst
        for _ = 1, 8 do
            if not p then break end
            if p:GetAttribute("YuiKeepRealName") == true then return true end
            if Runtime.ESP and Runtime.ESP.Gui and p == Runtime.ESP.Gui then return true end
            p = p.Parent
        end
        return false
    end

    local function writeGuarded(lbl, txt)
        if not (lbl and lbl.Parent) or lbl.Text == txt then return end
        GuardedWrite[lbl] = true
        pcall(function() lbl.Text = txt end)
        GuardedWrite[lbl] = nil
    end

    function Visuals.replaceNameOnly(txt, alias)
        if type(txt) ~= "string" or txt == "" then return nil end
        local uName, dName = Player.Name, Player.DisplayName
        local updated, changed = txt, false
        if uName and uName ~= "" then
            local atPat = "@" .. uName:gsub("(%W)", "%%%1")
            if updated:find(atPat) then
                updated = updated:gsub(atPat, "@" .. alias)
                changed = true
            end
        end
        if dName and dName ~= "" and dName ~= uName and updated:find(dName, 1, true) then
            updated = updated:gsub(dName:gsub("(%W)", "%%%1"), alias)
            changed = true
        end
        if uName and uName ~= "" and updated:find(uName, 1, true) then
            updated = updated:gsub(uName:gsub("(%W)", "%%%1"), alias)
            changed = true
        end
        local otherAlias = (alias == "ANONYMOUS") and "アノニマス" or "ANONYMOUS"
        if updated:find(otherAlias, 1, true) then
            updated = updated:gsub(otherAlias:gsub("(%W)", "%%%1"), alias)
            changed = true
        end
        return changed and updated or nil
    end

    function Visuals.bindHideName(lbl)
        if not Config.HideNameEnabled or not (lbl and (lbl:IsA("TextLabel") or lbl:IsA("TextButton"))) or isProtectedOwnUi(lbl) then
            return
        end
        local curTxt = lbl.Text or ""
        if curTxt == "" or curTxt:match("^%s*%[.-%]%s*$") then return end
        local alias = Config.HideNameAlias or "ANONYMOUS"
        local entry = SpoofedNameLabels[lbl]
        if not entry then
            local patched = Visuals.replaceNameOnly(curTxt, alias)
            if not patched then return end
            entry = {origText = curTxt, conn = nil}
            SpoofedNameLabels[lbl] = entry
            writeGuarded(lbl, patched)
            entry.conn = lbl:GetPropertyChangedSignal("Text"):Connect(function()
                if GuardedWrite[lbl] or not Config.HideNameEnabled then return end
                local latest = lbl.Text or ""
                entry.origText = latest
                local rep = Visuals.replaceNameOnly(latest, Config.HideNameAlias or "ANONYMOUS")
                if rep then writeGuarded(lbl, rep) end
            end)
        else
            local patched = Visuals.replaceNameOnly(entry.origText, alias)
            if patched then writeGuarded(lbl, patched) end
        end
    end

    local function applyHumHideName(char)
        if not (Config.HideNameEnabled and char and char.Parent) then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            if OrigHumDisplayNames[hum] == nil then
                OrigHumDisplayNames[hum] = hum.DisplayName
            end
            local alias = Config.HideNameAlias or "ANONYMOUS"
            if hum.DisplayName ~= alias then
                pcall(function() hum.DisplayName = alias end)
            end
        end
    end

    local function ensureHideNameWatchers()
        if not textChatHooked then
            pcall(function()
                if TextChatService then
                    textChatHooked = true
                    prevTextChatCb = TextChatService.OnIncomingMessage
                    TextChatService.OnIncomingMessage = function(message)
                        local props = Instance.new("TextChatMessageProperties")
                        if prevTextChatCb then
                            local okC, res = pcall(prevTextChatCb, message)
                            if okC and res then props = res end
                        end
                        if Config.Active and Config.HideNameEnabled and message then
                            local alias = Config.HideNameAlias or "ANONYMOUS"
                            local isSelf = (message.TextSource and message.TextSource.UserId == Player.UserId)
                            local curPrefix = (props.PrefixText ~= "" and props.PrefixText) or message.PrefixText or ""
                            if isSelf or Visuals.replaceNameOnly(curPrefix, alias) then
                                local maskedP = Visuals.replaceNameOnly(curPrefix, alias)
                                if maskedP then props.PrefixText = maskedP end
                            end
                            local curText = (props.Text ~= "" and props.Text) or message.Text or ""
                            local maskedT = Visuals.replaceNameOnly(curText, alias)
                            if maskedT then props.Text = maskedT end
                        end
                        return props
                    end
                end
            end)
        end
        if #hideNameConns == 0 then
            local function trackHideConn(c)
                if c then hideNameConns[#hideNameConns + 1] = c end
            end
            local pGui = Player:FindFirstChildOfClass("PlayerGui")
            if pGui then
                trackHideConn(pGui.DescendantAdded:Connect(function(d)
                    if Config.Active and Config.HideNameEnabled and (d:IsA("TextLabel") or d:IsA("TextButton")) then
                        Visuals.bindHideName(d)
                    end
                end))
            end
            pcall(function()
                local cg = SafeService("CoreGui")
                for _, sub in ipairs({"PlayerList", "ExperienceChat", "TopBarApp", "RobloxGui"}) do
                    local f = cg and cg:FindFirstChild(sub)
                    if f then
                        trackHideConn(f.DescendantAdded:Connect(function(d)
                            if Config.Active and Config.HideNameEnabled and (d:IsA("TextLabel") or d:IsA("TextButton")) then
                                Visuals.bindHideName(d)
                            end
                        end))
                    end
                end
            end)
            trackHideConn(workspace.DescendantAdded:Connect(function(d)
                if Config.Active and Config.HideNameEnabled and (d:IsA("TextLabel") or d:IsA("TextButton")) then
                    if d:FindFirstAncestorOfClass("BillboardGui") or d:FindFirstAncestorOfClass("SurfaceGui") then
                        Visuals.bindHideName(d)
                    end
                end
            end))
        end
    end

    function Visuals.refreshHideNames()
        if not Config.HideNameEnabled then return end
        ensureHideNameWatchers()
        applyHumHideName(Player.Character)
        for lbl, entry in pairs(SpoofedNameLabels) do
            if lbl and lbl.Parent then
                local patched = Visuals.replaceNameOnly(entry.origText, Config.HideNameAlias or "ANONYMOUS")
                if patched then writeGuarded(lbl, patched) end
            else
                if entry.conn then pcall(function() entry.conn:Disconnect() end) end
                SpoofedNameLabels[lbl] = nil
            end
        end
        for _, root in ipairs({Player:FindFirstChildOfClass("PlayerGui"), Player.Character, Runtime.UI and Runtime.UI.GUI}) do
            if root then
                for _, d in ipairs(root:GetDescendants()) do
                    if d:IsA("TextLabel") or d:IsA("TextButton") then
                        Visuals.bindHideName(d)
                    end
                end
            end
        end
        pcall(function()
            local cg = SafeService("CoreGui")
            for _, sub in ipairs({"PlayerList", "ExperienceChat", "TopBarApp", "RobloxGui"}) do
                local f = cg and cg:FindFirstChild(sub)
                if f then
                    for _, d in ipairs(f:GetDescendants()) do
                        if d:IsA("TextLabel") or d:IsA("TextButton") then
                            Visuals.bindHideName(d)
                        end
                    end
                end
            end
        end)
        task.spawn(function()
            for _, containerName in ipairs({"Tycoon", "Tycoons", "Leaderboards"}) do
                local container = workspace:FindFirstChild(containerName)
                if container then
                    local wsDesc = container:GetDescendants()
                    for idx, d in ipairs(wsDesc) do
                        if not (Config.Active and Config.HideNameEnabled) then return end
                        if (d:IsA("TextLabel") or d:IsA("TextButton")) and (d:FindFirstAncestorOfClass("BillboardGui") or d:FindFirstAncestorOfClass("SurfaceGui")) then
                            Visuals.bindHideName(d)
                        end
                        if idx % 800 == 0 then
                            task.wait()
                        end
                    end
                end
            end
        end)
    end

    function Visuals.restoreHiddenNames()
        for i = #hideNameConns, 1, -1 do
            pcall(function() hideNameConns[i]:Disconnect() end)
            hideNameConns[i] = nil
        end
        for hum, origDisp in pairs(OrigHumDisplayNames) do
            pcall(function()
                if hum and hum.Parent then
                    hum.DisplayName = origDisp
                end
            end)
            OrigHumDisplayNames[hum] = nil
        end
        for lbl, entry in pairs(SpoofedNameLabels) do
            if entry.conn then pcall(function() entry.conn:Disconnect() end) end
            pcall(function()
                if lbl and lbl.Parent then
                    writeGuarded(lbl, entry.origText)
                end
            end)
            SpoofedNameLabels[lbl] = nil
        end
    end
end

----------------------------------------------------------------
-- Misc Character Physics (Fly, Walk Speed & Walk on Water)
----------------------------------------------------------------
local CharPhysics = {
    bodyVel = nil, bodyGyro = nil, flyAtt = nil, flyLinVel = nil, flyAlign = nil,
    noclipBackup = {}, isNoclipping = false,
    waterPlatform = nil, waterPartsBackup = {},
    waterPartConn = nil, lastVoxelCheck = 0, walkSpeedConns = {}, trackedHum = nil,
    fallRayParams = RaycastParams.new(),
}
CharPhysics.fallRayParams.FilterType = Enum.RaycastFilterType.Exclude
CharPhysics.fallRayParams.IgnoreWater = false

do
    function CharPhysics.applyFlyNoclip(char)
        if not (char and char.Parent) then return end
        CharPhysics.isNoclipping = true
        for _, inst in ipairs(char:GetDescendants()) do
            if inst:IsA("BasePart") then
                if CharPhysics.noclipBackup[inst] == nil then
                    CharPhysics.noclipBackup[inst] = inst.CanCollide
                end
                if inst.CanCollide then
                    inst.CanCollide = false
                end
            end
        end
    end

    function CharPhysics.restoreFlyNoclip()
        if not CharPhysics.isNoclipping then return end
        CharPhysics.isNoclipping = false
        for part, origCol in pairs(CharPhysics.noclipBackup) do
            pcall(function()
                if part and part.Parent then
                    part.CanCollide = origCol
                end
            end)
            CharPhysics.noclipBackup[part] = nil
        end
    end

    function CharPhysics.destroyFly()
        if CharPhysics.flyLinVel then pcall(function() CharPhysics.flyLinVel:Destroy() end); CharPhysics.flyLinVel = nil end
        if CharPhysics.flyAlign then pcall(function() CharPhysics.flyAlign:Destroy() end); CharPhysics.flyAlign = nil end
        if CharPhysics.flyAtt then pcall(function() CharPhysics.flyAtt:Destroy() end); CharPhysics.flyAtt = nil end
        if CharPhysics.bodyVel then pcall(function() CharPhysics.bodyVel:Destroy() end); CharPhysics.bodyVel = nil end
        if CharPhysics.bodyGyro then pcall(function() CharPhysics.bodyGyro:Destroy() end); CharPhysics.bodyGyro = nil end
        CharPhysics.restoreFlyNoclip()
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if root then
            pcall(function()
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
            end)
        end
        if hum then
            pcall(function()
                hum.PlatformStand = false
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
            end)
        end
    end

    function CharPhysics.stepFlyNoclip()
        if Config.Active and Config.FlyEnabled then
            local char = Player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if char and hum and hum.Health > 0 and not hum.SeatPart then
                CharPhysics.applyFlyNoclip(char)
                return
            end
        end
        if CharPhysics.isNoclipping then
            CharPhysics.restoreFlyNoclip()
        end
    end

    function CharPhysics.stepFly()
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (Config.Active and Config.FlyEnabled and root and hum and hum.Health > 0) then
            if CharPhysics.flyLinVel or CharPhysics.flyAlign or CharPhysics.bodyVel or CharPhysics.bodyGyro or CharPhysics.isNoclipping then
                CharPhysics.destroyFly()
            end
            return
        end
        if hum.SeatPart then
            if CharPhysics.flyLinVel or CharPhysics.bodyVel then CharPhysics.destroyFly() end
            return
        end

        hum.PlatformStand = true
        CharPhysics.applyFlyNoclip(char)
        pcall(function() root.AssemblyAngularVelocity = Vector3.zero end)

        local cam = workspace.CurrentCamera
        local camCF = cam and cam.CFrame or root.CFrame
        local targetCF = CFrame.new(root.Position, root.Position + camCF.LookVector)

        -- Modern LinearVelocity + AlignOrientation flight (zero-fling) with BodyVelocity fallback
        local useModern = true
        if not (CharPhysics.flyAtt and CharPhysics.flyAtt.Parent == root) then
            if CharPhysics.flyLinVel then pcall(function() CharPhysics.flyLinVel:Destroy() end); CharPhysics.flyLinVel = nil end
            if CharPhysics.flyAlign then pcall(function() CharPhysics.flyAlign:Destroy() end); CharPhysics.flyAlign = nil end
            if CharPhysics.flyAtt then pcall(function() CharPhysics.flyAtt:Destroy() end); CharPhysics.flyAtt = nil end
            local okM = pcall(function()
                local att = Instance.new("Attachment")
                att.Name = Core.randomGuidName()
                att.Parent = root

                local lv = Instance.new("LinearVelocity")
                lv.Name = Core.randomGuidName()
                lv.Attachment0 = att
                lv.RelativeTo = Enum.ActuatorRelativeTo.World
                lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
                lv.MaxForce = math.huge
                lv.VectorVelocity = Vector3.zero
                lv.Parent = root

                local ao = Instance.new("AlignOrientation")
                ao.Name = Core.randomGuidName()
                ao.Attachment0 = att
                ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
                ao.RigidityEnabled = true
                ao.CFrame = targetCF
                ao.Parent = root

                CharPhysics.flyAtt = att
                CharPhysics.flyLinVel = lv
                CharPhysics.flyAlign = ao
            end)
            if not okM then useModern = false end
        end

        local rawSpd = tonumber(Config.FlySpeed) or 80
        local speed = (rawSpd == M.huge) and 2500 or M.max(0, rawSpd)

        -- Dual input: direct PC WASD/Space/Shift/Ctrl/E/Q + Mobile thumbstick & Jump
        local wishVec = Vector3.zero
        local typing = (UIS:GetFocusedTextBox() ~= nil)
        if not typing then
            if UIS:IsKeyDown(Enum.KeyCode.W) then wishVec += camCF.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then wishVec -= camCF.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then wishVec += camCF.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then wishVec -= camCF.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) or UIS:IsKeyDown(Enum.KeyCode.E) then wishVec += Vector3.new(0, 1, 0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftShift) or UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.Q) then wishVec -= Vector3.new(0, 1, 0) end
        end

        if wishVec.Magnitude < 0.01 then
            local moveDir = hum.MoveDirection
            if moveDir.Magnitude > 0.01 then
                local flatLook = Vector3.new(camCF.LookVector.X, 0, camCF.LookVector.Z)
                local flatRight = Vector3.new(camCF.RightVector.X, 0, camCF.RightVector.Z)
                if flatLook.Magnitude > 0.01 and flatRight.Magnitude > 0.01 then
                    wishVec += (camCF.LookVector * moveDir:Dot(flatLook.Unit)) + (camCF.RightVector * moveDir:Dot(flatRight.Unit))
                else
                    wishVec += moveDir
                end
            end
            if hum.Jump then wishVec += Vector3.new(0, 1, 0) end
        end

        local finalVel = (wishVec.Magnitude > 0.01) and (wishVec.Unit * speed) or Vector3.zero

        if useModern and CharPhysics.flyLinVel and CharPhysics.flyLinVel.Parent == root then
            CharPhysics.flyLinVel.VectorVelocity = finalVel
            if CharPhysics.flyAlign and CharPhysics.flyAlign.Parent == root then
                CharPhysics.flyAlign.CFrame = targetCF
            end
        else
            local bv = CharPhysics.bodyVel
            if not (bv and bv.Parent == root) then
                if bv then pcall(function() bv:Destroy() end) end
                bv = Instance.new("BodyVelocity"); bv.Name = Core.randomGuidName()
                bv.MaxForce = Vector3.new(9e9, 9e9, 9e9); bv.P = 12500; bv.Velocity = Vector3.zero; bv.Parent = root
                CharPhysics.bodyVel = bv
            end
            local bg = CharPhysics.bodyGyro
            if not (bg and bg.Parent == root) then
                if bg then pcall(function() bg:Destroy() end) end
                bg = Instance.new("BodyGyro"); bg.Name = Core.randomGuidName()
                bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9); bg.P = 25000; bg.D = 500; bg.CFrame = targetCF; bg.Parent = root
                CharPhysics.bodyGyro = bg
            end
            bg.CFrame = targetCF
            bv.Velocity = finalVel
        end
    end

    function CharPhysics.stepNoFallDamage()
        if not (Config.Active and Config.NoFallDamage) or Config.FlyEnabled then return end
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (root and hum and hum.Health > 0) or hum.SeatPart then return end

        local state = hum:GetState()
        if state == Enum.HumanoidStateType.FallingDown or state == Enum.HumanoidStateType.Ragdoll then
            pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
        end

        local vel = root.AssemblyLinearVelocity
        if vel.Y < -44 then
            CharPhysics.fallRayParams.FilterDescendantsInstances = {char}
            local hit = workspace:Raycast(root.Position, Vector3.new(0, -14, 0), CharPhysics.fallRayParams)
            if hit then
                -- Cushion landing impact right before touching ground so physics-based fall damage triggers 0 dmg
                root.AssemblyLinearVelocity = Vector3.new(vel.X, -24, vel.Z)
                if state == Enum.HumanoidStateType.Freefall then
                    pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
                end
            elseif vel.Y < -110 then
                -- Cap terminal fall velocity so sudden stream-in floor hits never trigger lethal delta
                root.AssemblyLinearVelocity = Vector3.new(vel.X, -110, vel.Z)
            end
        end
    end

    local function isWaterPart(inst)
        if not inst:IsA("BasePart") then return false end
        local n = inst.Name:lower()
        return n:find("water") or n:find("ocean") or n:find("sea") or n:find("lake") or n:find("river")
    end

    function CharPhysics.setWalkOnWater(on)
        if CharPhysics.waterPartConn then CharPhysics.waterPartConn:Disconnect(); CharPhysics.waterPartConn = nil end
        if on then
            for _, inst in ipairs(workspace:GetDescendants()) do
                if isWaterPart(inst) then
                    if CharPhysics.waterPartsBackup[inst] == nil then CharPhysics.waterPartsBackup[inst] = inst.CanCollide end
                    inst.CanCollide = true
                end
            end
            CharPhysics.waterPartConn = workspace.DescendantAdded:Connect(function(inst)
                if Config.WalkOnWater and isWaterPart(inst) then
                    if CharPhysics.waterPartsBackup[inst] == nil then CharPhysics.waterPartsBackup[inst] = inst.CanCollide end
                    inst.CanCollide = true
                end
            end)
        else
            if CharPhysics.waterPlatform then pcall(function() CharPhysics.waterPlatform:Destroy() end); CharPhysics.waterPlatform = nil end
            for part, origCollide in pairs(CharPhysics.waterPartsBackup) do
                pcall(function() if part and part.Parent then part.CanCollide = origCollide end end)
                CharPhysics.waterPartsBackup[part] = nil
            end
        end
    end

    function CharPhysics.stepWalkOnWater()
        if not (Config.Active and Config.WalkOnWater) then return end
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (root and hum) then return end
        local now = M.clock()
        if now - CharPhysics.lastVoxelCheck < 0.06 then return end
        CharPhysics.lastVoxelCheck = now
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if not terrain then return end
        local hipOffset = (hum.HipHeight > 0 and hum.HipHeight or 2.0) + (root.Size.Y * 0.5)
        local feetY = root.Position.Y - hipOffset
        local samplePos = Vector3.new(root.Position.X, feetY - 1.5, root.Position.Z)
        local ok, materials = pcall(function()
            local minV = Vector3.new(M.floor((samplePos.X - 4) / 4) * 4, M.floor((samplePos.Y - 4) / 4) * 4, M.floor((samplePos.Z - 4) / 4) * 4)
            return terrain:ReadVoxels(Region3.new(minV, minV + Vector3.new(8, 12, 8)), 4)
        end)
        local foundWaterY = nil
        if ok and materials then
            local sz = materials.Size
            local baseY = M.floor((samplePos.Y - 4) / 4) * 4
            for x = 1, sz.X do for y = sz.Y, 1, -1 do for z = 1, sz.Z do
                if materials[x][y][z] == Enum.Material.Water then
                    local topY = baseY + (y * 4)
                    if not foundWaterY or topY > foundWaterY then foundWaterY = topY end
                end
            end end end
        end
        if foundWaterY then
            local plat = CharPhysics.waterPlatform
            if not (plat and plat.Parent) then
                plat = Instance.new("Part"); plat.Name = Core.randomGuidName()
                plat.Size = Vector3.new(18, 1, 18); plat.Anchored = true; plat.CanCollide = true; plat.Transparency = 1
                plat.Parent = workspace; CharPhysics.waterPlatform = plat
            end
            plat.CFrame = CFrame.new(root.Position.X, foundWaterY - 0.5, root.Position.Z)
            if feetY < foundWaterY - 0.3 then
                root.CFrame = CFrame.new(root.Position.X, foundWaterY + hipOffset + 0.15, root.Position.Z) * (root.CFrame - root.Position)
            end
        elseif CharPhysics.waterPlatform then
            CharPhysics.waterPlatform.CFrame = CFrame.new(0, -99999, 0)
        end
    end

    CharPhysics.cachedTargetSpd = 100

    function CharPhysics.getTargetWalkSpeed()
        local raw = tonumber(Config.WalkSpeedValue)
        local spd
        if raw == nil or raw ~= raw then
            spd = 100
        elseif raw == M.huge or raw >= 10000 then
            spd = 2500
        else
            spd = M.max(0, raw)
        end
        CharPhysics.cachedTargetSpd = spd
        return spd
    end

    function CharPhysics.clearWalkSpeedWatchers()
        for i = #CharPhysics.walkSpeedConns, 1, -1 do
            pcall(function() CharPhysics.walkSpeedConns[i]:Disconnect() end)
            CharPhysics.walkSpeedConns[i] = nil
        end
        CharPhysics.trackedHum = nil
    end

    function CharPhysics.applyWalkSpeed()
        local myEntry = PlayerCache and PlayerCache[Player]
        local char = Player.Character
        local hum = (myEntry and myEntry.hum) or (char and char:FindFirstChildOfClass("Humanoid"))
        if not hum then return end
        if not (Config.Active and Config.WalkSpeedEnabled) then
            CharPhysics.clearWalkSpeedWatchers()
            pcall(function() hum.WalkSpeed = OriginalState.WalkSpeed or 16 end)
            return
        end
        local targetSpd = CharPhysics.getTargetWalkSpeed()
        if CharPhysics.trackedHum ~= hum then
            CharPhysics.clearWalkSpeedWatchers()
            CharPhysics.trackedHum = hum
            local function enforceNow()
                if Config.Active and Config.WalkSpeedEnabled and hum and hum.Parent then
                    local spd = CharPhysics.cachedTargetSpd
                    if hum.WalkSpeed ~= spd then
                        hum.WalkSpeed = spd
                    end
                end
            end
            CharPhysics.walkSpeedConns[#CharPhysics.walkSpeedConns + 1] = hum:GetPropertyChangedSignal("WalkSpeed"):Connect(enforceNow)
            CharPhysics.walkSpeedConns[#CharPhysics.walkSpeedConns + 1] = hum.StateChanged:Connect(function()
                enforceNow()
                task.defer(enforceNow)
            end)
            CharPhysics.walkSpeedConns[#CharPhysics.walkSpeedConns + 1] = hum.Jumping:Connect(function()
                enforceNow()
                task.defer(enforceNow)
            end)
        end
        if hum.WalkSpeed ~= targetSpd then
            hum.WalkSpeed = targetSpd
        end
    end

    function CharPhysics.stepWalkSpeed()
        if not (Config.Active and Config.WalkSpeedEnabled) then return end
        local hum = CharPhysics.trackedHum
        if hum and hum.Parent then
            local spd = CharPhysics.cachedTargetSpd
            if hum.WalkSpeed ~= spd then
                hum.WalkSpeed = spd
            end
            return
        end
        CharPhysics.applyWalkSpeed()
    end

end
----------------------------------------------------------------
-- Performance Telemetry & Optimizer Engine (from Perf Stats)
----------------------------------------------------------------
Telemetry = {
    liveRawFPS = 60, smoothFPS = 60, livePing = 0, smoothPing = 0, baselinePing = 65,
    liveFrameMs = 16.6, smoothFrameMs = 16.6, frameJitterMs = 0,
}

Perf = {
    aiGcSteppedKb = 0,
    aiSchedulerMode = "Zero-Freeze",
    realCyclesThisSec = 0,
    actualCyclesPerSec = 0,
    lastCycleMeasureTime = M.clock(),
    lastLuaWorkMs = 0,
    activeWorkers = 2,
    frameBudgetSec = 0.0016,
    baselineFPS = 60,
    low1PctFps = 60,
    low01PctFps = 60,
    peakFps = 60,
    frameStabilityPct = 100,
    heapVelKbps = 0,
    frameDropCount = 0,
    pingJitterMs = 0,
    lastRawPing = 0,
    netRecvKbps = 0,
    netSendKbps = 0,
    physRecvKbps = 0,
    cpuMs = 0,
    gpuMs = 0,
    hbMs = 0,
    physMs = 0,
    instanceCount = 0,
    contactsCount = 0,
    totalMemMb = 0,
    luaHeapMb = 0,
    frameProtectActive = false,
    aiThrottleMult = 1.0,
    emaFrameMs = 16.6,
    potatoGen = 0,
    frameRing = {},
    frameRingIdx = 0,
    frameRingCount = 0,
    overlayGui = nil,
    overlayLabel = nil,
}

do
    local fogConn, potatoConn, pingBoostConn, aiPerfConn = nil, nil, nil, nil
    local potatoBackup = {}
    local potatoVault = nil
    local lastAppliedFFlagCap = nil
    local blackRenderGui = nil

    local function ensurePotatoVault()
        if potatoVault and potatoVault.Parent then
            return potatoVault
        end
        local vault = Instance.new("Folder")
        vault.Name = Core.randomGuidName()
        vault.Parent = Core.StealthRoot
        potatoVault = vault
        return vault
    end

    function Perf.setPerfOverlay(on)
        local wantOn = (on == true) and Config.Active
        if wantOn then
            if not (Perf.overlayGui and Perf.overlayGui.Parent) then
                local gui = UILib.new("ScreenGui", {
                    ResetOnSpawn = false,
                    DisplayOrder = Core.getDisplayOrder(6, 58),
                    IgnoreGuiInset = true,
                })
                Core.protectGui(gui)
                local pill = UILib.new("Frame", {
                    Size = UDim2.fromOffset(338, 22),
                    Position = UDim2.new(0.5, -169, 0, 8),
                    BackgroundColor3 = Color3.fromRGB(11, 9, 18),
                    BackgroundTransparency = 0.18,
                    BorderSizePixel = 0,
                    Active = true,
                }, gui)
                UILib.corner(pill, UDim.new(0, 7))
                UILib.stroke(pill, Theme.CyberCyan, 1.2, 0.25)
                Core.makeWindowDraggable(pill, {pill}, Core.track)
                local lbl = UILib.new("TextLabel", {
                    Size = UDim2.new(1, -12, 1, 0),
                    Position = UDim2.fromOffset(6, 0),
                    BackgroundTransparency = 1,
                    Text = "FPS: 60 (1%: 60) | Ping: 0ms | Mem: --MB | AI: Zero-Freeze",
                    TextColor3 = Theme.CyberCyan,
                    Font = Enum.Font.GothamBold,
                    TextSize = 9,
                    TextXAlignment = Enum.TextXAlignment.Center,
                }, pill)
                Perf.overlayGui = gui
                Perf.overlayLabel = lbl
            else
                Perf.overlayGui.Enabled = true
            end
        else
            if Perf.overlayGui then
                pcall(function() Perf.overlayGui:Destroy() end)
                Perf.overlayGui = nil
                Perf.overlayLabel = nil
            end
        end
    end

    function Perf.setDisable3DRender(on)
        local wantOff = (on == true) and Config.Active
        if wantOff then
            if not (blackRenderGui and blackRenderGui.Parent) then
                blackRenderGui = UILib.new("ScreenGui", {
                    ResetOnSpawn = false,
                    DisplayOrder = Core.getDisplayOrder(2, 40),
                    IgnoreGuiInset = true,
                    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                })
                Core.protectGui(blackRenderGui)
                UILib.new("Frame", {
                    Size = UDim2.new(1, 0, 1, 0),
                    Position = UDim2.new(0, 0, 0, 0),
                    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    Active = false,
                    ZIndex = 1,
                }, blackRenderGui)
            else
                blackRenderGui.Enabled = true
            end
        else
            if blackRenderGui then
                pcall(function() blackRenderGui:Destroy() end)
                blackRenderGui = nil
            end
        end
        pcall(function()
            if RunService.Set3dRenderingEnabled then
                RunService:Set3dRenderingEnabled(not wantOff)
            end
        end)
    end

    function Perf.setScriptZeroLag(on)
        Perf.aiSchedulerMode = Config.AIPerfMode and Perf.aiSchedulerMode or (on and "Zero-Freeze" or "Standard")
        pcall(function()
            if on then
                workspace.InterpolationThrottling = Enum.InterpolationThrottlingMode.Enabled
            elseif not Config.AIPerfMode and OriginalState.InterpolationThrottling ~= nil then
                workspace.InterpolationThrottling = OriginalState.InterpolationThrottling
            end
        end)
    end

    -- Real Luau-native Memory Purge (prunes dead caches, stale trackers & temporary buffers; Luau has no collectgarbage("step"))
    function Perf.purgeMemory()
        local beforeKb = collectgarbage("count")
        local now = M.clock()
        local cleared = 0
        pcall(function()
            for k, rec in pairs(ThreatScanner.playerCache) do
                if not rec or (now - (rec.t or 0)) > 10 then
                    ThreatScanner.playerCache[k] = nil
                    cleared += 1
                end
            end
            for i = #ActiveHomingCasts, 1, -1 do
                local it = ActiveHomingCasts[i]
                if not it or (now - (it.born or 0)) > 2.5 then
                    table.remove(ActiveHomingCasts, i)
                    cleared += 1
                end
            end
            for i = #ActiveGuidedMissiles, 1, -1 do
                local rec = ActiveGuidedMissiles[i]
                if not (rec and rec.inst and rec.inst.Parent) or (now - (rec.born or 0)) > 8.0 then
                    table.remove(ActiveGuidedMissiles, i)
                    cleared += 1
                end
            end
            if #GunMods.RecentRemotes > 4 then
                while #GunMods.RecentRemotes > 4 do
                    table.remove(GunMods.RecentRemotes, 1)
                    cleared += 1
                end
            end
            local ves = Runtime.VehicleESP and Runtime.VehicleESP.Tracked
            if type(ves) == "table" then
                for m in pairs(ves) do
                    if not (m and m.Parent) then
                        ves[m] = nil
                        cleared += 1
                    end
                end
            end
        end)
        task.defer(function()
            local afterKb = collectgarbage("count")
            local freed = M.max(0, M.floor(beforeKb - afterKb + 0.5))
            Perf.aiGcSteppedKb += M.max(freed, cleared)
            Perf.luaHeapMb = afterKb / 1024
        end)
        return cleared
    end

    function Perf.resetBaseline()
        Perf.baselineFPS = M.max(15, Telemetry.liveRawFPS)
        Perf.low1PctFps = Telemetry.liveRawFPS
        Perf.low01PctFps = Telemetry.liveRawFPS
        Perf.peakFps = Telemetry.liveRawFPS
        Perf.frameStabilityPct = 100
        Perf.heapVelKbps = 0
        Perf.frameDropCount = 0
        Perf.pingJitterMs = 0
        Telemetry.frameJitterMs = 0
        Perf.aiGcSteppedKb = 0
        Perf.frameRing = {}
        Perf.frameRingIdx = 0
        Perf.frameRingCount = 0
        if Telemetry.livePing > 0 then
            Telemetry.baselinePing = Telemetry.livePing
        end
    end

    function Perf.applyFPSCap(val, isRestore)
        local cap = tonumber(val)
        if cap == nil then cap = 120 end
        local restoreMode = (isRestore == true)
        local unlockMode = (cap <= 0)
        local execCap = unlockMode and (restoreMode and 0 or 999) or M.clamp(M.floor(cap), 1, 1000)

        if restoreMode then
            lastAppliedFFlagCap = nil
            if setfflag then
                for flagName, rec in pairs(OriginalState.ModifiedFFlags) do
                    if rec.known and rec.orig ~= nil and rec.orig ~= "" then
                        pcall(setfflag, flagName, rec.orig)
                    elseif flagName:sub(1, 5) == "FFlag" then
                        pcall(setfflag, flagName, "True")
                    elseif flagName:find("TargetFps") then
                        pcall(setfflag, flagName, tostring(execCap))
                    end
                end
            end
            if setfpscap then pcall(setfpscap, execCap) end
            if set_fps_cap then pcall(set_fps_cap, execCap) end
            if setfps then pcall(setfps, execCap) end
            if unlockfps and unlockMode then pcall(unlockfps) end
            pcall(function()
                local ugs = UserSettings():GetService("UserGameSettings")
                pcall(function() ugs.FramerateCap = execCap end)
                pcall(function() ugs.VSync = OriginalState.VSync end)
            end)
            return
        end

        local fflagTarget = tostring(execCap)
        if setfflag and lastAppliedFFlagCap ~= fflagTarget then
            lastAppliedFFlagCap = fflagTarget
            OriginalState.saveFFlag("FFlagTaskSchedulerLimitTargetFpsTo2402")
            OriginalState.saveFFlag("TaskSchedulerTargetFps")
            OriginalState.saveFFlag("DFIntTaskSchedulerTargetFps")
            pcall(setfflag, "FFlagTaskSchedulerLimitTargetFpsTo2402", "False")
            pcall(setfflag, "TaskSchedulerTargetFps", fflagTarget)
            pcall(setfflag, "DFIntTaskSchedulerTargetFps", fflagTarget)
        end
        if setfpscap then pcall(setfpscap, execCap) end
        if set_fps_cap then pcall(set_fps_cap, execCap) end
        if setfps then pcall(setfps, execCap) end
        if unlockfps and unlockMode then pcall(unlockfps) end
        pcall(function()
            local ugs = UserSettings():GetService("UserGameSettings")
            pcall(function() ugs.FramerateCap = execCap end)
            if unlockMode or execCap > 60 then pcall(function() ugs.VSync = false end) end
        end)
    end

    function Perf.setRemoveFog(on)
        if fogConn then fogConn:Disconnect(); fogConn = nil end
        if on then
            pcall(function()
                Lighting.FogStart = 9e9; Lighting.FogEnd = 9e9
                for _, ch in ipairs(Lighting:GetChildren()) do
                    if ch:IsA("Atmosphere") then
                        if not OriginalState.Atmospheres[ch] then
                            OriginalState.Atmospheres[ch] = {Density = ch.Density, Haze = ch.Haze, Offset = ch.Offset, Glare = ch.Glare}
                        end
                        ch.Density = 0; ch.Haze = 0
                    end
                end
            end)
            fogConn = Lighting.Changed:Connect(function(prop)
                if Config.RemoveFog and (prop == "FogEnd" or prop == "FogStart") then
                    pcall(function() Lighting.FogStart = 9e9; Lighting.FogEnd = 9e9 end)
                end
            end)
        elseif not Config.FPSBoost then
            pcall(function()
                Lighting.FogStart = OriginalState.FogStart; Lighting.FogEnd = OriginalState.FogEnd
                for atmo, d in pairs(OriginalState.Atmospheres) do
                    if atmo and atmo.Parent then atmo.Density = d.Density; atmo.Haze = d.Haze; atmo.Offset = d.Offset; atmo.Glare = d.Glare end
                end
            end)
        end
    end

    local function isCharacterDescendant(inst)
        local model = inst:FindFirstAncestorOfClass("Model")
        if model and model:FindFirstChildOfClass("Humanoid") then
            return true
        end
        return false
    end

    local function makePotato(inst)
        if not (inst and inst.Parent) then return end
        if inst:IsA("SurfaceAppearance") then
            if isCharacterDescendant(inst) then return end
            if not potatoBackup[inst] then
                potatoBackup[inst] = {kind = "parent", parent = inst.Parent}
            end
            inst.Parent = ensurePotatoVault()
            return
        end

        if inst:IsA("BasePart") then
            if isCharacterDescendant(inst) then return end
            if not potatoBackup[inst] then
                local rec = {
                    kind = "part",
                    m = inst.Material,
                    r = inst.Reflectance,
                    s = inst.CastShadow,
                }
                pcall(function() rec.mv = inst.MaterialVariant end)
                if inst:IsA("MeshPart") then
                    rec.texId = inst.TextureID
                end
                potatoBackup[inst] = rec
            end
            if inst.Material ~= Enum.Material.SmoothPlastic then inst.Material = Enum.Material.SmoothPlastic end
            pcall(function() if inst.MaterialVariant ~= "" then inst.MaterialVariant = "" end end)
            if inst.Reflectance ~= 0 then inst.Reflectance = 0 end
            if inst.CastShadow then inst.CastShadow = false end
            if inst:IsA("MeshPart") and inst.TextureID ~= "" then
                inst.TextureID = ""
            end
            return
        end

        if inst:IsA("SpecialMesh") then
            if isCharacterDescendant(inst) then return end
            if not potatoBackup[inst] then
                potatoBackup[inst] = {kind = "smesh", texId = inst.TextureId}
            end
            if inst.TextureId ~= "" then inst.TextureId = "" end
            return
        end

        if inst:IsA("Decal") or inst:IsA("Texture") then
            if isCharacterDescendant(inst) then return end
            if not potatoBackup[inst] then
                potatoBackup[inst] = {kind = "tex", t = inst.Transparency}
            end
            if inst.Transparency ~= 1 then inst.Transparency = 1 end
            return
        end

        if inst:IsA("ParticleEmitter") or inst:IsA("Trail") or inst:IsA("Smoke") or inst:IsA("Fire")
            or inst:IsA("Sparkles") or inst:IsA("Beam") or inst:IsA("PostEffect")
            or inst:IsA("PointLight") or inst:IsA("SpotLight") or inst:IsA("SurfaceLight")
            or inst:IsA("Clouds") then
            if isCharacterDescendant(inst) then return end
            if not potatoBackup[inst] then
                potatoBackup[inst] = {kind = "enabled", e = inst.Enabled}
            end
            if inst.Enabled then inst.Enabled = false end
        end
    end

    function Perf.setFPSBoost(on)
        Perf.potatoGen += 1
        local myPGen = Perf.potatoGen
        if on then
            OriginalState.captureOnce()
            pcall(function()
                pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
                pcall(function() UserSettings():GetService("UserGameSettings").SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1 end)
                Lighting.GlobalShadows = false; Lighting.FogStart = 9e9; Lighting.FogEnd = 9e9
                Lighting.EnvironmentDiffuseScale = 0; Lighting.EnvironmentSpecularScale = 0
                for _, ch in ipairs(Lighting:GetChildren()) do
                    if ch:IsA("Atmosphere") then
                        if not OriginalState.Atmospheres[ch] then
                            OriginalState.Atmospheres[ch] = {Density = ch.Density, Haze = ch.Haze, Offset = ch.Offset, Glare = ch.Glare}
                        end
                        ch.Density = 0; ch.Haze = 0
                    end
                end
                local terrain = workspace:FindFirstChildOfClass("Terrain")
                if terrain then
                    terrain.WaterWaveSize = 0; terrain.WaterWaveSpeed = 0; terrain.WaterReflectance = 0; terrain.WaterTransparency = 0
                    pcall(function() terrain.Decoration = false end)
                end
            end)
            if potatoConn then potatoConn:Disconnect() end
            potatoConn = workspace.DescendantAdded:Connect(function(i)
                if Config.FPSBoost then
                    pcall(makePotato, i)
                end
            end)
            task.spawn(function()
                local sliceT0 = M.clock()
                local desc = workspace:GetDescendants()
                for idx = 1, #desc do
                    if not Config.FPSBoost or myPGen ~= Perf.potatoGen then return end
                    pcall(makePotato, desc[idx])
                    if (idx % 24 == 0) and (M.clock() - sliceT0 >= 0.0014) then
                        task.wait()
                        sliceT0 = M.clock()
                    end
                end
                for _, i in ipairs(Lighting:GetDescendants()) do
                    if not Config.FPSBoost or myPGen ~= Perf.potatoGen then return end
                    pcall(makePotato, i)
                end
                local cam = workspace.CurrentCamera
                if cam then
                    for _, i in ipairs(cam:GetDescendants()) do
                        if not Config.FPSBoost or myPGen ~= Perf.potatoGen then return end
                        pcall(makePotato, i)
                    end
                end
            end)
        else
            if potatoConn then potatoConn:Disconnect(); potatoConn = nil end
            pcall(function()
                pcall(function() settings().Rendering.QualityLevel = OriginalState.QualityLevel end)
                pcall(function() UserSettings():GetService("UserGameSettings").SavedQualityLevel = OriginalState.SavedQualityLevel end)
                Lighting.GlobalShadows = OriginalState.GlobalShadows; Lighting.Brightness = OriginalState.Brightness
                Lighting.OutdoorAmbient = OriginalState.OutdoorAmbient; Lighting.Ambient = OriginalState.Ambient
                Lighting.EnvironmentDiffuseScale = OriginalState.EnvironmentDiffuseScale
                Lighting.EnvironmentSpecularScale = OriginalState.EnvironmentSpecularScale
                if not Config.RemoveFog then
                    Lighting.FogStart = OriginalState.FogStart; Lighting.FogEnd = OriginalState.FogEnd
                    for atmo, d in pairs(OriginalState.Atmospheres) do
                        if atmo and atmo.Parent then atmo.Density = d.Density; atmo.Haze = d.Haze; atmo.Offset = d.Offset; atmo.Glare = d.Glare end
                    end
                end
                local terrain = workspace:FindFirstChildOfClass("Terrain")
                if terrain then
                    terrain.WaterWaveSize = OriginalState.WaterWaveSize; terrain.WaterWaveSpeed = OriginalState.WaterWaveSpeed
                    terrain.WaterReflectance = OriginalState.WaterReflectance; terrain.WaterTransparency = OriginalState.WaterTransparency
                    pcall(function() terrain.Decoration = OriginalState.Decoration end)
                end
            end)
            task.spawn(function()
                local sliceT0, n = M.clock(), 0
                for inst, orig in pairs(potatoBackup) do
                    if myPGen ~= Perf.potatoGen then return end
                    pcall(function()
                        if inst then
                            if orig.kind == "parent" then
                                if orig.parent and orig.parent.Parent then
                                    inst.Parent = orig.parent
                                end
                            elseif inst.Parent then
                                if orig.kind == "part" or orig.m ~= nil then
                                    inst.Material = orig.m
                                    pcall(function() if orig.mv ~= nil then inst.MaterialVariant = orig.mv end end)
                                    inst.Reflectance = orig.r
                                    inst.CastShadow = orig.s
                                    if orig.texId ~= nil and inst:IsA("MeshPart") then
                                        inst.TextureID = orig.texId
                                    end
                                elseif orig.kind == "smesh" then
                                    if inst:IsA("SpecialMesh") and orig.texId ~= nil then
                                        inst.TextureId = orig.texId
                                    end
                                elseif orig.kind == "tex" or orig.t ~= nil then
                                    inst.Transparency = orig.t
                                elseif orig.kind == "enabled" or orig.e ~= nil then
                                    inst.Enabled = orig.e
                                end
                            end
                        end
                    end)
                    potatoBackup[inst] = nil
                    n += 1
                    if (n % 24 == 0) and (M.clock() - sliceT0 >= 0.0014) then
                        task.wait()
                        sliceT0 = M.clock()
                    end
                end
            end)
        end
    end

    function Perf.setPingBoost(on)
        if pingBoostConn then pingBoostConn:Disconnect(); pingBoostConn = nil end
        if on then
            pcall(function()
                settings().Network.IncomingReplicationLag = 0
                settings().Physics.AllowSleep = false
                local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                if root then Player.ReplicationFocus = root end
            end)
            local lastPingTick = M.clock()
            pingBoostConn = RunService.Heartbeat:Connect(function()
                if not Config.Active or not Config.PingBoost then return end
                local now = M.clock()
                if now - lastPingTick < 0.25 then return end
                lastPingTick = now
                pcall(function()
                    local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                    if root then Player.ReplicationFocus = root end
                    settings().Network.IncomingReplicationLag = 0
                end)
            end)
        else
            pcall(function()
                if not Config.AIPerfMode then
                    Player.ReplicationFocus = nil
                    settings().Network.IncomingReplicationLag = OriginalState.IncomingReplicationLag
                end
                settings().Physics.AllowSleep = Config.AIPerfMode and true or OriginalState.AllowSleep
            end)
        end
    end

    -- AI Performance Mode v4: Real Luau-Native 6-Stage Adaptive Neural Governor (Zero-GFX, Zero Invalid GC Calls)
    function Perf.setAIPerfMode(on)
        if aiPerfConn then aiPerfConn:Disconnect(); aiPerfConn = nil end
        if on then
            Perf.aiSchedulerMode = "TURBO-MAX"
            Perf.aiThrottleMult = 1.0
            Perf.emaFrameMs = Telemetry.liveFrameMs or 16.6
            Perf.applyCycleSettings()
            pcall(function()
                settings().Physics.AllowSleep = true
                settings().Network.IncomingReplicationLag = 0
                pcall(function() settings().Rendering.EagerBulkExecution = false end)
                pcall(function() settings().Physics.PhysicsEnvironmentalThrottle = Enum.EnviromentalPhysicsThrottle.DefaultAuto end)
                pcall(function() workspace.InterpolationThrottling = Enum.InterpolationThrottlingMode.Enabled end)
                local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                if root then Player.ReplicationFocus = root end
            end)
            local lastHeapKb = collectgarbage("count")
            local lastAudit = M.clock()
            local lastTrim = lastAudit
            local lastFocusRoot = nil
            local recoveryHold = 0
            aiPerfConn = RunService.Heartbeat:Connect(function(dt)
                if not Config.Active or not Config.AIPerfMode then return end
                local dtMs = (dt or 0.016) * 1000
                Perf.emaFrameMs = Perf.emaFrameMs * 0.82 + dtMs * 0.18

                local now = M.clock()
                local elapsed = now - lastAudit
                if elapsed < 0.25 then return end
                lastAudit = now

                local curHeapKb = collectgarbage("count")
                local heapDelta = curHeapKb - lastHeapKb
                Perf.heapVelKbps = M.floor((heapDelta / M.max(0.05, elapsed)) + 0.5)
                lastHeapKb = curHeapKb
                Perf.luaHeapMb = curHeapKb / 1024

                if dtMs > 24 or Perf.emaFrameMs > 21 or Perf.low1PctFps < 32 then
                    Perf.frameProtectActive = true
                    Perf.aiThrottleMult = 2.2
                    Perf.frameBudgetSec = 0.0008
                    Perf.aiSchedulerMode = "FRAME-GUARD"
                    recoveryHold = 3
                elseif recoveryHold > 0 then
                    recoveryHold -= 1
                    Perf.frameProtectActive = true
                    Perf.aiThrottleMult = 1.5
                    Perf.frameBudgetSec = 0.0012
                    Perf.aiSchedulerMode = "RECOVERY"
                elseif (curHeapKb > 38000 or heapDelta > 280) and dtMs < 16.0 and (now - lastTrim) >= 6.0 then
                    lastTrim = now
                    Perf.frameProtectActive = false
                    Perf.aiThrottleMult = 1.15
                    Perf.purgeMemory()
                    Perf.aiSchedulerMode = "CACHE-TRIM"
                elseif Perf.pingJitterMs > 24 and not Config.PingBoost then
                    Perf.frameProtectActive = false
                    Perf.aiThrottleMult = 1.15
                    pcall(function() settings().Network.IncomingReplicationLag = 0 end)
                    Perf.aiSchedulerMode = "NET-FOCUS"
                else
                    Perf.frameProtectActive = false
                    Perf.aiThrottleMult = (Perf.emaFrameMs < 11.5) and 0.88 or 1.0
                    Perf.frameBudgetSec = (Perf.emaFrameMs < 11.5) and 0.0020 or 0.0016
                    Perf.aiSchedulerMode = (Perf.emaFrameMs < 11.5) and "TURBO-MAX" or "LOCKED-MAX"
                end

                local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                if root and root ~= lastFocusRoot then
                    lastFocusRoot = root
                    pcall(function() Player.ReplicationFocus = root end)
                end
            end)
        else
            Perf.frameProtectActive = false
            Perf.aiThrottleMult = 1.0
            Perf.heapVelKbps = 0
            Perf.aiSchedulerMode = Config.ScriptZeroLag and "Zero-Freeze" or "Standard"
            pcall(function()
                if not Config.PingBoost then
                    Player.ReplicationFocus = nil
                    settings().Network.IncomingReplicationLag = OriginalState.IncomingReplicationLag
                end
                if OriginalState.EagerBulkExecution ~= nil then
                    pcall(function() settings().Rendering.EagerBulkExecution = OriginalState.EagerBulkExecution end)
                end
                settings().Physics.AllowSleep = Config.PingBoost and false or OriginalState.AllowSleep
            end)
            Perf.applyCycleSettings()
        end
    end

    function Perf.applyCycleSettings()
        local jump = M.clamp(M.floor(tonumber(Config.CycleJump) or 1), 1, 100)
        local cRate = M.clamp(M.floor(tonumber(Config.CycleRate) or 100), 50, 1000)
        local rateRatio = cRate / 100
        Perf.frameBudgetSec = M.clamp(0.0016 * rateRatio, 0.0007, 0.0085)
        Perf.activeWorkers = M.clamp(M.floor(rateRatio * 1.5 + 0.5), 1, 12)
        if jump > 1 or Config.AIPerfMode then
            local baseCap = tonumber(Config.FPSCap)
            local targetCap = (Config.AIPerfMode or (baseCap ~= nil and baseCap <= 0)) and 999 or M.min(999, 60 * jump)
            local fflagTarget = tostring(targetCap)
            if setfflag and lastAppliedFFlagCap ~= fflagTarget then
                lastAppliedFFlagCap = fflagTarget
                OriginalState.saveFFlag("FFlagTaskSchedulerLimitTargetFpsTo2402")
                OriginalState.saveFFlag("TaskSchedulerTargetFps")
                OriginalState.saveFFlag("DFIntTaskSchedulerTargetFps")
                pcall(setfflag, "FFlagTaskSchedulerLimitTargetFpsTo2402", "False")
                pcall(setfflag, "TaskSchedulerTargetFps", fflagTarget)
                pcall(setfflag, "DFIntTaskSchedulerTargetFps", fflagTarget)
            end
            if setfpscap then pcall(setfpscap, targetCap) end
            if set_fps_cap then pcall(set_fps_cap, targetCap) end
            if setfps then pcall(setfps, targetCap) end
            if unlockfps and targetCap >= 240 then pcall(unlockfps) end
            pcall(function()
                local ugs = UserSettings():GetService("UserGameSettings")
                pcall(function() ugs.FramerateCap = targetCap end)
                pcall(function() ugs.VSync = false end)
                if not Config.PingBoost then pcall(function() settings().Physics.AllowSleep = true end) end
                pcall(function() workspace.InterpolationThrottling = Enum.InterpolationThrottlingMode.Enabled end)
            end)
        else
            Perf.applyFPSCap(Config.FPSCap, false)
        end
    end
end

local function startPerfAndCharLoops()
    local myGen = Runtime.Gen
    local pingStatItem = nil
    pcall(function() pingStatItem = Stats.Network.ServerStatsItem["Data Ping"] end)
    local lastSampleHeapKb = collectgarbage("count")
    local lastSampleT = M.clock()

    local function sampleLivePerfTelemetry()
        local now = M.clock()
        local rawP = nil
        if pingStatItem then
            local okP, vP = pcall(pingStatItem.GetValue, pingStatItem)
            if okP and type(vP) == "number" and vP > 0 then rawP = vP end
        end
        if not rawP then
            local okN, np = pcall(Player.GetNetworkPing, Player)
            if okN and type(np) == "number" and np > 0 then rawP = np * 1000 end
        end
        if rawP then
            if Perf.lastRawPing > 0 then
                local diff = M.abs(rawP - Perf.lastRawPing)
                Perf.pingJitterMs = M.floor(Perf.pingJitterMs * 0.6 + diff * 0.4 + 0.5)
            end
            Perf.lastRawPing = rawP
            Telemetry.smoothPing += (rawP - Telemetry.smoothPing) * 0.35
            Telemetry.livePing = M.max(0, M.floor(Telemetry.smoothPing + 0.5))
            Telemetry.baselinePing += (Telemetry.livePing - Telemetry.baselinePing) * 0.15
        end

        local okR, recv = pcall(function() return Stats.DataReceiveKbps end)
        if okR and type(recv) == "number" then Perf.netRecvKbps = recv end
        local okS, sent = pcall(function() return Stats.DataSendKbps end)
        if okS and type(sent) == "number" then Perf.netSendKbps = sent end
        local okPr, precv = pcall(function() return Stats.PhysicsReceiveKbps end)
        if okPr and type(precv) == "number" then Perf.physRecvKbps = precv end
        local okM, mem = pcall(Stats.GetTotalMemoryUsageMb, Stats)
        if okM and type(mem) == "number" then Perf.totalMemMb = M.floor(mem + 0.5) end
        local okI, instC = pcall(function() return Stats.InstanceCount end)
        if okI and type(instC) == "number" then Perf.instanceCount = instC end
        local okCt, ctC = pcall(function() return Stats.ContactsCount end)
        if okCt and type(ctC) == "number" then Perf.contactsCount = ctC end
        local okCpu, cpuT = pcall(function() return Stats.RenderCPUFrameTime end)
        if okCpu and type(cpuT) == "number" then Perf.cpuMs = (cpuT < 1) and (cpuT * 1000) or cpuT end
        local okGpu, gpuT = pcall(function() return Stats.RenderGPUFrameTime end)
        if okGpu and type(gpuT) == "number" then Perf.gpuMs = (gpuT < 1) and (gpuT * 1000) or gpuT end
        local okHb, hbT = pcall(function() return Stats.HeartbeatTimeMs end)
        if okHb and type(hbT) == "number" then Perf.hbMs = hbT end
        local okPh, phT = pcall(function() return Stats.PhysicsStepTimeMs end)
        if okPh and type(phT) == "number" then Perf.physMs = phT end

        local curKb = collectgarbage("count")
        local dtS = M.max(0.1, now - lastSampleT)
        if not Config.AIPerfMode then
            Perf.heapVelKbps = M.floor(((curKb - lastSampleHeapKb) / dtS) + 0.5)
        end
        lastSampleHeapKb = curKb
        lastSampleT = now
        Perf.luaHeapMb = curKb / 1024

        -- Recompute true 1% Low, 0.1% Low & Stability from 180-frame ring buffer
        local cnt = Perf.frameRingCount
        if cnt >= 15 then
            local sorted = table.create(cnt)
            for i = 1, cnt do sorted[i] = Perf.frameRing[i] end
            table.sort(sorted) -- ascending dtMs; worst frames are at the end
            local idx1 = M.clamp(M.ceil(cnt * 0.99), 1, cnt)
            local idx01 = cnt
            local sum1, n1 = 0, 0
            for i = idx1, cnt do sum1 += sorted[i]; n1 += 1 end
            local ms1 = (n1 > 0) and (sum1 / n1) or sorted[idx1]
            local ms01 = sorted[idx01]
            Perf.low1PctFps = M.max(1, M.floor(1000 / M.max(1, ms1) + 0.5))
            Perf.low01PctFps = M.max(1, M.floor(1000 / M.max(1, ms01) + 0.5))
            Perf.frameStabilityPct = M.clamp(M.floor((Perf.low1PctFps / M.max(1, Telemetry.liveRawFPS)) * 100 + 0.5), 1, 100)
        end
    end

    task.spawn(function()
        while myGen == Runtime.Gen and Config.Active do
            local UI = Runtime.UI
            local hudVisible = (UI and UI.Main and UI.Main.Visible and not Config.Minimized and Runtime.activeTabName == "Performance")
            local ovVisible = (Config.PerfOverlay == true and Perf.overlayLabel ~= nil)
            if hudVisible or ovVisible or Config.AIPerfMode then
                sampleLivePerfTelemetry()
                task.wait(0.50)
            else
                task.wait(1.0)
            end
        end
    end)

    local lastHudRefresh, lastFpsEnforce, prevFrameMs = 0, 0, 16.6
    Core.trackCombat(RunService.RenderStepped:Connect(function(renderDt)
        if myGen ~= Runtime.Gen or not Config.Active then return end
        local workT0 = M.clock()
        local now = workT0
        Perf.realCyclesThisSec += 1

        local jumpActive = (tonumber(Config.CycleJump) or 1) > 1 or Config.AIPerfMode
        if jumpActive and type(getfpscap) == "function" and (now - lastFpsEnforce >= 10.0) then
            lastFpsEnforce = now
            local okCap, curCap = pcall(getfpscap)
            if okCap and type(curCap) == "number" and curCap > 0 and curCap < 120 then
                task.spawn(Perf.applyCycleSettings)
            end
        end

        if Config.FlyEnabled or CharPhysics.flyLinVel or CharPhysics.bodyVel or CharPhysics.isNoclipping then CharPhysics.stepFly() end
        if Config.NoFallDamage then CharPhysics.stepNoFallDamage() end
        if Config.WalkSpeedEnabled then CharPhysics.stepWalkSpeed() end

        if renderDt > 0 and renderDt < 0.5 then
            local instFPS, instMs = 1 / renderDt, renderDt * 1000
            local alpha = M.clamp(renderDt * 8, 0.06, 0.35)
            Telemetry.smoothFPS += (instFPS - Telemetry.smoothFPS) * alpha
            Telemetry.smoothFrameMs += (instMs - Telemetry.smoothFrameMs) * alpha
            Telemetry.frameJitterMs += (M.abs(instMs - prevFrameMs) - Telemetry.frameJitterMs) * 0.12
            prevFrameMs = instMs
            Telemetry.liveRawFPS = M.max(1, M.floor(Telemetry.smoothFPS + 0.5))
            Telemetry.liveFrameMs = Telemetry.smoothFrameMs

            -- Push into 180-frame ring buffer for exact 1% / 0.1% lows
            Perf.frameRingIdx = (Perf.frameRingIdx % 180) + 1
            Perf.frameRing[Perf.frameRingIdx] = instMs
            if Perf.frameRingCount < 180 then Perf.frameRingCount += 1 end

            if Telemetry.liveRawFPS > Perf.peakFps then Perf.peakFps = Telemetry.liveRawFPS end
            if instMs > 34 then Perf.frameDropCount += 1 end
            if not jumpActive then
                Perf.baselineFPS += (Telemetry.liveRawFPS - Perf.baselineFPS) * 0.05
            end
        end

        if now - Perf.lastCycleMeasureTime >= 1.0 then
            local el = now - Perf.lastCycleMeasureTime
            Perf.actualCyclesPerSec = M.floor((Perf.realCyclesThisSec / el) + 0.5)
            Perf.realCyclesThisSec = 0; Perf.lastCycleMeasureTime = now
        end

        local UI = Runtime.UI
        local hudInterval = (Config.ScriptZeroLag or jumpActive) and 0.34 or 0.24
        local perfTabOpen = (UI.Main and UI.Main.Visible and not Config.Minimized and Runtime.activeTabName == "Performance")
        local ovOpen = (Config.PerfOverlay == true and Perf.overlayLabel and Perf.overlayLabel.Parent)
        if (perfTabOpen or ovOpen) and (now - lastHudRefresh >= hudInterval) then
            lastHudRefresh = now
            local activeJump = M.clamp(M.floor(tonumber(Config.CycleJump) or 1), 1, 100)
            local capVal = tonumber(Config.FPSCap) or 120
            local cRate = M.clamp(M.floor(tonumber(Config.CycleRate) or 100), 50, 1000)
            local fpsJumpDelta = M.max(0, M.floor((Telemetry.liveRawFPS - Perf.baselineFPS) + 0.5))
            local capStr = (capVal <= 0 or activeJump > 1 or Config.AIPerfMode) and "UNCAP" or tostring(capVal)
            local aiState = Config.AIPerfMode and Perf.aiSchedulerMode or (Config.ScriptZeroLag and "Zero-Freeze" or "OFF")

            if ovOpen then
                Perf.overlayLabel.Text = M.fmtStr("FPS:%d (1%%:%d) | %.1fms | Ping:%dms | Mem:%dMB | AI:%s",
                    Telemetry.liveRawFPS, Perf.low1PctFps, Telemetry.liveFrameMs, Telemetry.livePing, Perf.totalMemMb, aiState)
                Perf.overlayLabel.TextColor3 = (Telemetry.liveRawFPS >= 50) and Theme.Green or ((Telemetry.liveRawFPS >= 30) and Theme.Yellow or Theme.Red)
            end

            if perfTabOpen then
                if UI.miscFpsLine then
                    UI.miscFpsLine.Text = M.fmtStr("FPS: %d (1%%: %d · 0.1%%: %d · Peak: %d) | Stab: %d%% | %.1fms (±%.1f)",
                        Telemetry.liveRawFPS, Perf.low1PctFps, Perf.low01PctFps, Perf.peakFps, Perf.frameStabilityPct, Telemetry.liveFrameMs, Telemetry.frameJitterMs)
                    UI.miscFpsLine.TextColor3 = (Telemetry.liveRawFPS >= 50) and Theme.Green or ((Telemetry.liveRawFPS >= 30) and Theme.Yellow or Theme.Red)
                end
                if UI.miscPingLine then
                    local netState = (Telemetry.livePing > 180) and "HIGH" or ((Perf.pingJitterMs > 30) and "JITTER" or "OPTIMAL")
                    UI.miscPingLine.Text = M.fmtStr("Ping: %dms (±%dms)%s | ↓%.1f ↑%.1f KB/s | Phys:%.1f | %s",
                        Telemetry.livePing, Perf.pingJitterMs, Config.PingBoost and "[BOOST]" or "", Perf.netRecvKbps, Perf.netSendKbps, Perf.physRecvKbps, netState)
                    UI.miscPingLine.TextColor3 = (netState == "OPTIMAL") and Theme.CyberCyan or Theme.Yellow
                end
                if UI.miscNetLine then
                    UI.miscNetLine.Text = M.fmtStr("Engine: CPU %.1fms · GPU %.1fms · HB %.1fms · Phys %.1fms | Drops: %d",
                        Perf.cpuMs, Perf.gpuMs, Perf.hbMs, Perf.physMs, Perf.frameDropCount)
                    UI.miscNetLine.TextColor3 = (Perf.frameDropCount == 0) and Theme.Text or Theme.Yellow
                end
                if UI.miscMemLine then
                    UI.miscMemLine.Text = M.fmtStr("Mem: %d MB | Heap: %.2f MB (%+d KB/s) | Inst: %s | Contacts: %d",
                        Perf.totalMemMb, Perf.luaHeapMb, Perf.heapVelKbps, Core.fmtCompact(Perf.instanceCount), Perf.contactsCount)
                end
                if UI.miscHwLine then
                    UI.miscHwLine.Text = M.fmtStr("Slice: %.2f/%.1fms | %d%%(%dW) | Cap:%s (+%d) | AI:%s | Cleaned:%s",
                        Perf.lastLuaWorkMs, Perf.frameBudgetSec * 1000, cRate, Perf.activeWorkers, capStr, fpsJumpDelta, aiState, Core.fmtCompact(Perf.aiGcSteppedKb))
                end
            end
        end
        Perf.lastLuaWorkMs = (M.clock() - workT0) * 1000
    end))

    local visAcc, hideSweepAcc = 0, 0
    Core.trackCombat(RunService.Stepped:Connect(function()
        if myGen ~= Runtime.Gen or not Config.Active then return end
        if Config.FlyEnabled or CharPhysics.isNoclipping then CharPhysics.stepFlyNoclip() end
        if Config.NoFallDamage then CharPhysics.stepNoFallDamage() end
        if Config.WalkSpeedEnabled then CharPhysics.stepWalkSpeed() end
    end))

    local function onMoveKeyEvent(input)
        if myGen ~= Runtime.Gen or not (Config.Active and Config.WalkSpeedEnabled) then return end
        local kc = input.KeyCode
        if kc == Enum.KeyCode.LeftShift or kc == Enum.KeyCode.RightShift or kc == Enum.KeyCode.LeftControl or kc == Enum.KeyCode.Space then
            CharPhysics.stepWalkSpeed()
            task.defer(CharPhysics.stepWalkSpeed)
        end
    end
    Core.trackCombat(UIS.InputBegan:Connect(onMoveKeyEvent))
    Core.trackCombat(UIS.InputEnded:Connect(onMoveKeyEvent))

    Core.trackCombat(RunService.Heartbeat:Connect(function(dt)
        if myGen ~= Runtime.Gen or not Config.Active then return end
        Perf.realCyclesThisSec += 1
        local activeJump = M.clamp(M.floor(tonumber(Config.CycleJump) or 1), 1, 100)
        if activeJump > 1 then
            Perf.realCyclesThisSec += M.min(activeJump - 1, 20)
        end

        if Config.NoFallDamage then
            CharPhysics.stepNoFallDamage()
        end
        if Config.WalkOnWater then
            CharPhysics.stepWalkOnWater()
        end
        if Config.WalkSpeedEnabled then
            CharPhysics.stepWalkSpeed()
        end

        if Config.KorbloxRight or Config.Headless then
            visAcc += dt
            if visAcc >= 0.55 then
                visAcc = 0
                local ch = Player.Character
                if ch then
                    if Config.KorbloxRight then Visuals.applyKorblox(ch) end
                    if Config.Headless then Visuals.applyHeadless(ch) end
                end
            end
        elseif visAcc ~= 0 then
            visAcc = 0
        end

        if Config.HideNameEnabled then
            hideSweepAcc += dt
            if hideSweepAcc >= 10.0 then
                hideSweepAcc = 0
                task.spawn(Visuals.refreshHideNames)
            end
        elseif hideSweepAcc ~= 0 then
            hideSweepAcc = 0
        end
    end))

    Core.trackCombat(Player.CharacterAdded:Connect(function(newChar)
        CharPhysics.flyAtt = nil
        CharPhysics.flyLinVel = nil
        CharPhysics.flyAlign = nil
        CharPhysics.bodyVel = nil
        CharPhysics.bodyGyro = nil
        CharPhysics.noclipBackup = {}
        CharPhysics.isNoclipping = false
        CharPhysics.trackedHum = nil
        if myGen ~= Runtime.Gen or not Config.Active then return end
        task.defer(function()
            if Config.Active and myGen == Runtime.Gen then
                if Config.WalkSpeedEnabled then CharPhysics.applyWalkSpeed() end
                if Config.KorbloxRight then Visuals.applyKorblox(newChar) end
                if Config.Headless then Visuals.applyHeadless(newChar) end
                if Config.HideNameEnabled then Visuals.refreshHideNames() end
            end
        end)
        if newChar then
            Core.trackCombat(newChar.ChildAdded:Connect(function(child)
                if myGen == Runtime.Gen and Config.Active and Config.WalkSpeedEnabled and child and child:IsA("Humanoid") then
                    task.defer(CharPhysics.applyWalkSpeed)
                end
            end))
        end
    end))
end

----------------------------------------------------------------
-- War Tycoon Auto Farm Module v4
--   • Buys ALL Cash & Rebirth (1–10) Upgrades when Cash is Enough OR Button is GREEN (Zero Left Behind!)
--   • Strictly Blocks Invite Friends, Spin/Wheel, Gamepass/Robux, Tasks/Operations/Missions, Medals & Social Pads
--   • Rebirth 1–10 Tier Matching (Clicks Rebirth 1..10 Buttons Matching Player Rebirths; 10+ = Buy Everything!)
--   • Automatic Base Cash Claim When Cash Isn't Enough for Next Upgrade (Main Base Only — NEVER Bunker!)
--   • Auto-Stops Upgrade Base at 100% Completion + $500K Auto Rebirth
----------------------------------------------------------------
local FarmModule = {
    statusText       = "Idle — Enable Auto Upgrade, Auto Collect or Auto Rebirth",
    lastAction       = "None",
    collectedCnt     = 0,
    boughtCnt        = 0,
    rebirthCnt       = 0,
    cachedCash       = 0,
    cachedReb        = 0,
    cachedUncol      = 0,
    cachedAvail      = 0,
    cachedRemaining  = 0,
    cachedNextPrice  = nil,
    cachedCompletion = 0,
    isBaseComplete   = false,
    tycoonName       = "Searching...",
    running          = false,
    onAutoBuyStopped = nil,
}

do
    local REBIRTH_COST = 500000
    local INTERNAL_EMPTY_COLLECT_WAIT = 2.5 -- Internal anti-spam pause only if collector gave $0
    local STANDALONE_COLLECT_WAIT = 5.0     -- Interval when ONLY Auto Collect is ON (Auto Upgrade OFF)
    local farmGen = 0
    local failedButtons = setmetatable({}, {__mode = "k"})
    local cachedCollectorPart = nil
    local cachedCollectorTycoon = nil
    local cachedRebirthRemote = nil
    local lastCollectTime = -1000
    local lastCollectGotCash = true
    local lastRebirthAttempt = -1000
    local lastGuiCompCheck = -100
    local cachedGuiComplete = false
    local cachedGuiPercent = nil

    local function getFireTouchFn()
        return (type(firetouchinterest) == "function" and firetouchinterest)
            or (type(Env) == "table" and type(Env.firetouchinterest) == "function" and Env.firetouchinterest)
            or (type(getfenv) == "function" and type(getfenv().firetouchinterest) == "function" and getfenv().firetouchinterest)
            or nil
    end

    local function getFireClickFn()
        return (type(fireclickdetector) == "function" and fireclickdetector)
            or (type(Env) == "table" and type(Env.fireclickdetector) == "function" and Env.fireclickdetector)
            or nil
    end

    local function getFirePromptFn()
        return (type(fireproximityprompt) == "function" and fireproximityprompt)
            or (type(Env) == "table" and type(Env.fireproximityprompt) == "function" and Env.fireproximityprompt)
            or nil
    end

    local function stripRichText(s)
        if type(s) ~= "string" then return "" end
        return s:gsub("<[^>]+>", " ")
    end

    local function parseCurrencyNumber(raw)
        if type(raw) == "number" then
            return (raw == raw and raw >= 0) and raw or nil
        end
        if type(raw) ~= "string" then return nil end
        local cleaned = stripRichText(raw):gsub("[%$,]", ""):gsub("^%s+", ""):gsub("%s+$", "")
        if cleaned == "" then return nil end
        local p = Core.parseSmartInput(cleaned)
        if p and not p.invalid and not p.isNaN and not p.isInf then
            return p.num
        end
        return tonumber(cleaned)
    end

    function FarmModule.getMyTycoon()
        local tyc = getLocalTycoonModel()
        if tyc and tyc.Parent then
            FarmModule.tycoonName = tyc.Name
            return tyc
        end
        local tycRoot = workspace:FindFirstChild("Tycoon")
        local tycoons = (tycRoot and tycRoot:FindFirstChild("Tycoons")) or workspace:FindFirstChild("Tycoons")
        if tycoons then
            for _, t in ipairs(tycoons:GetChildren()) do
                local attrOwn = t:GetAttribute("Owner") or t:GetAttribute("OwnerName")
                if attrOwn == Player.Name or attrOwn == Player.DisplayName or attrOwn == Player.UserId then
                    FarmModule.tycoonName = t.Name
                    return t
                end
            end
        end
        FarmModule.tycoonName = "No Base Claimed"
        return nil
    end

    function FarmModule.getPlayerStats(tycoon)
        local cash, rebirths, uncollected = 0, 0, 0

        local function scanContainerForStats(box)
            if not box then return end
            for _, ch in ipairs(box:GetChildren()) do
                if ch:IsA("ValueBase") then
                    local nl = ch.Name:lower()
                    if nl == "cash" or nl == "money" or nl == "currency" or nl == "dollars" then
                        local v = parseCurrencyNumber(ch.Value)
                        if v and v > cash then cash = v end
                    elseif nl == "rebirths" or nl == "rebirth" then
                        local v = tonumber(ch.Value)
                        if v and v > rebirths then rebirths = M.floor(v) end
                    end
                end
            end
        end

        scanContainerForStats(Player:FindFirstChild("leaderstats"))
        scanContainerForStats(Player:FindFirstChild("Data"))
        scanContainerForStats(Player:FindFirstChild("Stats"))
        scanContainerForStats(Player)

        pcall(function()
            local ac = parseCurrencyNumber(Player:GetAttribute("Cash") or Player:GetAttribute("Money"))
            if ac and ac > cash then cash = ac end
            local ar = tonumber(Player:GetAttribute("Rebirths") or Player:GetAttribute("Rebirth"))
            if ar and ar > rebirths then rebirths = M.floor(ar) end
        end)

        if tycoon and tycoon.Parent then
            local function checkUncolIn(box)
                if not box then return end
                for _, name in ipairs({"CurrencyToCollect", "CashToCollect", "MoneyToCollect", "UncollectedCash", "Cash"}) do
                    local obj = box:FindFirstChild(name)
                    if obj and obj:IsA("ValueBase") then
                        local v = parseCurrencyNumber(obj.Value)
                        if v and v > uncollected then uncollected = v end
                    end
                end
                local attrU = parseCurrencyNumber(box:GetAttribute("CurrencyToCollect") or box:GetAttribute("CashToCollect"))
                if attrU and attrU > uncollected then uncollected = attrU end
            end
            checkUncolIn(tycoon)
            checkUncolIn(tycoon:FindFirstChild("Essentials"))
        end

        FarmModule.cachedCash = cash
        FarmModule.cachedReb = rebirths
        FarmModule.cachedUncol = uncollected
        return cash, rebirths, uncollected
    end

    local function isInsideBunker(inst, tycoon)
        local cur = inst
        while cur and cur ~= tycoon and cur ~= workspace do
            local nl = cur.Name:lower()
            if nl:find("bunker", 1, true) or nl:find("underground", 1, true)
                or nl:find("vault", 1, true) or nl:find("basement", 1, true)
                or nl:find("tunnel", 1, true) or nl:find("silo", 1, true) then
                return true
            end
            cur = cur.Parent
        end
        return false
    end

    -- Locates the MAIN base cash collector inside Tycoon.Essentials (NEVER inside the Bunker!)
    function FarmModule.findBaseCashCollector(tycoon)
        if not (tycoon and tycoon.Parent) then return nil end
        if cachedCollectorTycoon == tycoon and cachedCollectorPart and cachedCollectorPart.Parent and cachedCollectorPart:IsDescendantOf(tycoon) then
            return cachedCollectorPart
        end

        local ess = tycoon:FindFirstChild("Essentials")
        local bestPart, bestScore = nil, -1e9

        local function evaluateCandidate(inst, inEssentials)
            if not (inst and inst:IsA("BasePart")) then return end
            if isInsideBunker(inst, tycoon) then return end

            local nl = inst.Name:lower()
            local pl = (inst.Parent and inst.Parent.Name or ""):lower()
            local hasTouch = (inst:FindFirstChildOfClass("TouchTransmitter") ~= nil) or (inst:FindFirstChild("TouchInterest") ~= nil)

            local isCollectorName = nl:find("givercollect", 1, true) or nl:find("cashcollect", 1, true)
                or nl == "collector" or nl == "giver" or nl == "cashgiver"
                or pl:find("givercollect", 1, true) or pl:find("cashcollect", 1, true)
                or pl == "collector" or pl == "giver" or pl == "cashgiver"
                or (nl:find("collect", 1, true) and not nl:find("oil", 1, true) and not nl:find("crate", 1, true))
                or (pl:find("collect", 1, true) and not pl:find("oil", 1, true) and not pl:find("crate", 1, true))

            if not isCollectorName then return end
            if nl:find("display", 1, true) or nl:find("screen", 1, true) or nl:find("sign", 1, true) or nl:find("text", 1, true) then
                return
            end

            local score = 0
            if inEssentials then score += 5000 end
            if hasTouch then score += 3000 end
            if nl:find("givercollect", 1, true) or pl:find("givercollect", 1, true) then score += 2500 end
            if nl == "giver" or nl == "collector" or nl == "cashcollector" then score += 1500 end
            score += M.clamp(inst.Position.Y * 4, -400, 600)
            if score > bestScore then
                bestScore = score
                bestPart = inst
            end
        end

        if ess then
            for _, d in ipairs(ess:GetDescendants()) do
                if d:IsA("BasePart") then
                    evaluateCandidate(d, true)
                end
            end
        end

        if not bestPart then
            for _, ch in ipairs(tycoon:GetChildren()) do
                if ch.Name ~= "UnpurchasedButtons" and ch.Name ~= "Buttons" and not isInsideBunker(ch, tycoon) then
                    if ch:IsA("BasePart") then
                        evaluateCandidate(ch, false)
                    else
                        for _, d in ipairs(ch:GetDescendants()) do
                            if d:IsA("BasePart") then
                                evaluateCandidate(d, false)
                            end
                        end
                    end
                end
            end
        end

        cachedCollectorTycoon = tycoon
        cachedCollectorPart = bestPart
        return bestPart
    end

    local function collectTouchPartsIn(rootInst, fallbackPad)
        local parts, seen = {}, {}
        local function addP(p)
            if p and p:IsA("BasePart") and p.Parent and not seen[p] then
                seen[p] = true
                parts[#parts + 1] = p
            end
        end
        if rootInst and rootInst.Parent then
            if rootInst:IsA("BasePart") and (rootInst:FindFirstChildOfClass("TouchTransmitter") or rootInst:FindFirstChild("TouchInterest")) then
                addP(rootInst)
            end
            for _, d in ipairs(rootInst:GetDescendants()) do
                if d:IsA("BasePart") and (d:FindFirstChildOfClass("TouchTransmitter") or d:FindFirstChild("TouchInterest")) then
                    addP(d)
                end
            end
        end
        if #parts == 0 and fallbackPad then
            addP(fallbackPad)
        end
        return parts
    end

    local function pulseTouchInterest(char, hrp, touchParts)
        local fti = getFireTouchFn()
        if not fti then return end
        local touchers = {hrp}
        for _, limbName in ipairs({"RightFoot", "LeftFoot", "LowerTorso", "Torso", "Right Leg", "Left Leg"}) do
            local limb = char and char:FindFirstChild(limbName)
            if limb and limb:IsA("BasePart") then
                touchers[#touchers + 1] = limb
                if #touchers >= 4 then break end
            end
        end
        for _, tp in ipairs(touchParts) do
            if tp and tp.Parent then
                for _, limb in ipairs(touchers) do
                    if limb and limb.Parent then
                        pcall(fti, limb, tp, 0)
                    end
                end
            end
        end
        task.wait(0.035)
        for _, tp in ipairs(touchParts) do
            if tp and tp.Parent then
                for _, limb in ipairs(touchers) do
                    if limb and limb.Parent then
                        pcall(fti, limb, tp, 1)
                    end
                end
            end
        end
    end

    -- Reliable Physical Teleport + Deep Overlap Dwell + Wiggle + Confirm Loop
    -- Ensures EVERY green/affordable Cash & Rebirth button actually gets clicked by the server!
    local function reliableTeleportAndPress(hrp, pad, rootModel, returnAfter, confirmFn, maxDwellSec)
        if not (hrp and hrp.Parent and pad and pad.Parent) then
            return false, "NoPart"
        end
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum and hum.SeatPart then
            return false, "InVehicle"
        end
        if hum and hum.Sit then
            pcall(function() hum.Sit = false end)
        end

        local touchParts = collectTouchPartsIn(rootModel or pad, pad)
        local primaryPad = touchParts[1] or pad
        local prevCF = hrp.CFrame
        local padTopY = primaryPad.Position.Y + (primaryPad.Size.Y * 0.5)

        local function snapTo(pos, downVel)
            if not (hrp and hrp.Parent) then return end
            pcall(function()
                hrp.CFrame = CFrame.new(pos)
                hrp.AssemblyLinearVelocity = Vector3.new(0, downVel or -10, 0)
                hrp.AssemblyAngularVelocity = Vector3.zero
            end)
        end

        -- Land right onto the pad surface so legs/HRP directly intersect the TouchTransmitter
        snapTo(Vector3.new(primaryPad.Position.X, padTopY + 1.55, primaryPad.Position.Z), -12)
        pulseTouchInterest(char, hrp, touchParts)

        if rootModel and rootModel.Parent then
            local fcd = getFireClickFn()
            local fpp = getFirePromptFn()
            if fcd or fpp then
                for _, d in ipairs(rootModel:GetDescendants()) do
                    if fcd and d:IsA("ClickDetector") then pcall(fcd, d)
                    elseif fpp and d:IsA("ProximityPrompt") then pcall(fpp, d) end
                end
            end
        end

        local confirmed = false
        local t0 = M.clock()
        local cap = maxDwellSec or 0.68
        local stepStage = 0

        while (M.clock() - t0) < cap do
            if not (Config.Active and hrp and hrp.Parent) then break end
            if confirmFn and confirmFn() then
                confirmed = true
                break
            end
            local elapsed = M.clock() - t0
            if stepStage == 0 and elapsed >= 0.14 and primaryPad.Parent then
                stepStage = 1
                -- Step deeper onto exact pad center
                snapTo(Vector3.new(primaryPad.Position.X, padTopY + 0.95, primaryPad.Position.Z), -15)
                pulseTouchInterest(char, hrp, touchParts)
            elseif stepStage == 1 and elapsed >= 0.30 and primaryPad.Parent then
                stepStage = 2
                snapTo(Vector3.new(primaryPad.Position.X + 0.45, padTopY + 1.35, primaryPad.Position.Z - 0.45), -14)
                pulseTouchInterest(char, hrp, touchParts)
            elseif stepStage == 2 and elapsed >= 0.48 and primaryPad.Parent then
                stepStage = 3
                snapTo(Vector3.new(primaryPad.Position.X - 0.45, padTopY + 1.25, primaryPad.Position.Z + 0.45), -14)
                pulseTouchInterest(char, hrp, touchParts)
            end
            task.wait(0.045)
        end

        if not confirmed and confirmFn and confirmFn() then
            confirmed = true
        end

        if returnAfter and Config.AutoBuyReturnPos and hrp and hrp.Parent then
            pcall(function()
                hrp.AssemblyLinearVelocity = Vector3.zero
                hrp.CFrame = prevCF
            end)
        end
        return confirmed, "Teleport"
    end

    function FarmModule.collectMoneyOnce(returnAfterOverride)
        local tycoon = FarmModule.getMyTycoon()
        if not tycoon then
            FarmModule.statusText = "No Tycoon base claimed yet"
            return false
        end
        local char = Player.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp then return false end

        local pad = FarmModule.findBaseCashCollector(tycoon)
        if not pad then
            FarmModule.statusText = "Base money collector not found"
            return false
        end

        local beforeCash, _, beforeUncol = FarmModule.getPlayerStats(tycoon)
        local doReturn = (returnAfterOverride ~= nil) and returnAfterOverride or (Config.AutoBuyReturnPos == true)
        local collectorRoot = (pad.Parent and pad.Parent:IsA("Model")) and pad.Parent or pad

        local okClaim, reason = reliableTeleportAndPress(hrp, pad, collectorRoot, doReturn, function()
            local cNow, _, uNow = FarmModule.getPlayerStats(tycoon)
            return (cNow > beforeCash) or (beforeUncol > 0 and uNow < beforeUncol)
        end, 0.70)

        if reason == "InVehicle" then
            FarmModule.statusText = "Exit vehicle so Auto Collect can teleport to collector"
            return false
        end

        lastCollectTime = M.clock()
        local afterCash, _, afterUncol = FarmModule.getPlayerStats(tycoon)
        local gained = M.max(0, afterCash - beforeCash)
        if okClaim or gained > 0 or (beforeUncol > 0 and afterUncol < beforeUncol) then
            lastCollectGotCash = true
            FarmModule.collectedCnt += 1
            FarmModule.lastAction = M.fmtStr("Claimed +$%s (Base TP)", Core.fmtCompact(gained > 0 and gained or beforeUncol))
            return true
        else
            lastCollectGotCash = false
            FarmModule.lastAction = "Checked Base Collector (Empty)"
            return false
        end
    end

    local function findButtonTouchPad(btnModel)
        if btnModel:IsA("BasePart") then return btnModel end
        for _, pref in ipairs({"Head", "Touch", "TouchPart", "Hitbox", "Neon", "Gradient", "Button", "Pad"}) do
            local ch = btnModel:FindFirstChild(pref)
            if ch and ch:IsA("BasePart") and (ch:FindFirstChildOfClass("TouchTransmitter") or ch:FindFirstChild("TouchInterest")) then
                return ch
            end
        end
        for _, d in ipairs(btnModel:GetDescendants()) do
            if d:IsA("BasePart") and (d:FindFirstChildOfClass("TouchTransmitter") or d:FindFirstChild("TouchInterest")) then
                return d
            end
        end
        for _, pref in ipairs({"Neon", "Gradient", "Head", "Button", "Pad"}) do
            local ch = btnModel:FindFirstChild(pref)
            if ch and ch:IsA("BasePart") then
                return ch
            end
        end
        return btnModel.PrimaryPart or btnModel:FindFirstChildWhichIsA("BasePart")
    end

    -- Surgical Non-Cash Denylist:
    --   Blocks ONLY Invite Friends, Spin/Prize Wheel, Gamepass/Robux, Tasks/Operations/Missions, Medals & Social pads!
    --   Checked ONLY on explicit attributes/ValueBases and Button Name + GUI Text (NEVER random descendant part names like Wheel/Spin!).
    local FORBIDDEN_BTN_ATTRS = {
        "Gamepass", "GamePass", "GamepassId", "GamePassId", "ProductId", "DevProduct", "Robux",
        "Mission", "Missions", "Operation", "Operations", "Task", "Tasks", "Quest", "Challenge",
        "Medals", "Medal", "DailySpin", "LuckySpin", "PrizeWheel", "SpinWheel",
        "Invite", "Invites", "InviteFriends", "FriendInvite", "Referral",
        "GroupOnly", "GroupId", "BadgeId", "DailyReward", "PlaytimeReward",
    }

    local FORBIDDEN_BTN_PHRASES = {
        "robux", "r$", "gamepass", "game pass", "devproduct", "buy with robux",
        "operation:", "mission:", "task:", "quest:", "challenge:", "complete operation",
        "complete mission", "complete task", "unlock via operation", "unlock by",
        "medals", "medal", "daily reward", "daily spin", "lucky spin", "prize wheel",
        "spin wheel", "spin the wheel", "free spin", "roulette", "gacha",
        "invite friend", "invite friends", "invite 1", "invite 2", "invite 3", "invite 4", "invite 5",
        "friends invited", "refer a friend", "referral", "play with friend", "bring a friend",
        "join group", "group member", "like the game", "favorite the game", "favourite",
        "subscribe", "follow us", "discord", "youtube", "tiktok", "twitter",
        "verify", "claim free", "promo code", "redeem code", "starter pack",
        "reset base", "rebirth now", "playtime", "login streak",
    }

    local FORBIDDEN_BTN_WORDS = {
        "gamepass", "robux", "vip", "mission", "operation", "quest", "challenge",
        "medal", "medals", "spin", "spins", "invite", "invites", "friend", "friends",
        "referral", "badge", "promo", "daily",
    }

    local function containsWholeWord(str, word)
        return str:find("%f[%w]" .. word .. "%f[%W]") ~= nil
    end

    -- Checks ANY visible neon/glow/head/pad part inside the button for War Tycoon's GREEN affordable glow!
    local function isButtonVisiblyGreen(btnModel, pad)
        local function isPartGreen(p)
            if not (p and p:IsA("BasePart") and p.Transparency < 0.92) then return false end
            local c = p.Color
            local r, g, b = c.R, c.G, c.B
            return g >= 0.40 and g >= (r * 1.22) and g >= (b * 1.18)
        end
        for _, pref in ipairs({"Neon", "Gradient", "Glow", "Ring", "Border", "Top", "Head", "Button"}) do
            if isPartGreen(btnModel:FindFirstChild(pref)) then return true end
        end
        if isPartGreen(pad) then return true end
        for _, d in ipairs(btnModel:GetDescendants()) do
            if d:IsA("BasePart") and (d.Material == Enum.Material.Neon or d.Name:lower():find("neon", 1, true) or d.Name:lower():find("glow", 1, true)) then
                if isPartGreen(d) then return true end
            end
        end
        return false
    end

    -- Only checks the button's Neon/Gradient glow strip (NEVER decorative base parts) for Gamepass Blue or Operation/Spin Yellow!
    -- NEVER rejects a button that is Green, Rebirth 1–10, or has an explicit '$' Cash price!
    local function isDisallowedNeonGlow(btnModel)
        for _, pref in ipairs({"Neon", "Gradient", "Glow"}) do
            local p = btnModel:FindFirstChild(pref)
            if p and p:IsA("BasePart") and p.Transparency < 0.92 then
                local c = p.Color
                local r, g, b = c.R, c.G, c.B
                -- Pure Gamepass Blue / Cyan (excludes Purple where r >= 0.40 and Green where g > b*1.15)
                if b >= 0.62 and b > (r + 0.28) and r < 0.34 and g < 0.78 then
                    return true
                end
                -- Pure Operation / Task / Spin Yellow-Gold-Orange (excludes Green where g > r*1.10)
                if r >= 0.72 and g >= 0.46 and b <= 0.24 and r >= (g * 0.92) then
                    return true
                end
            end
        end
        return false
    end

    -- Detects exact Rebirth tier (1, 2, 3, 4, 5, 6, 7, 8, 9, 10) from attributes, ValueBases (number OR string!), name & GUI text!
    local function detectRebirthTier(btnModel, textParts)
        local reqReb = 0
        local function acceptTier(n)
            n = tonumber(n)
            if n and n >= 1 and n <= 10 and n > reqReb then
                reqReb = M.floor(n)
            end
        end
        local function checkAttrOrChild(inst)
            for _, rk in ipairs({
                "Rebirth", "Rebirths", "RequiredRebirth", "RebirthReq",
                "RebirthsRequired", "MinRebirth", "UnlockRebirth",
                "RebirthRequirement", "ReqRebirth", "RebirthLevel"
            }) do
                local av = inst:GetAttribute(rk)
                if type(av) == "number" then
                    acceptTier(av)
                elseif type(av) == "string" then
                    acceptTier(av:match("(%d+)"))
                end
                local cv = inst:FindFirstChild(rk)
                if cv and cv:IsA("ValueBase") then
                    if type(cv.Value) == "number" then
                        acceptTier(cv.Value)
                    elseif type(cv.Value) == "string" then
                        acceptTier(cv.Value:match("(%d+)"))
                    end
                end
            end
        end
        checkAttrOrChild(btnModel)
        for _, ch in ipairs(btnModel:GetChildren()) do
            if ch:IsA("Folder") or ch:IsA("Configuration") or ch:IsA("BasePart") then
                checkAttrOrChild(ch)
            end
        end

        local sources = {btnModel.Name}
        for i = 1, #textParts do sources[#sources + 1] = textParts[i] end
        for _, rawTxt in ipairs(sources) do
            local tl = tostring(rawTxt):lower()
            if tl:find("rebirth", 1, true) then
                local n = tonumber(tl:match("rebirths?%s*[:%-#]?%s*(%d+)"))
                    or tonumber(tl:match("(%d+)%s*%+?%s*rebirths?"))
                    or tonumber(tl:match("rebirths?%s+%a+%s*[:%-#]?%s*(%d+)"))
                    or tonumber(tl:match("requires?%s*(%d+)%s*%+?%s*rebirth"))
                    or tonumber(tl:match("(%d+)[a-z]*%s+rebirth"))
                acceptTier(n)
            end
        end
        return reqReb
    end

    -- STRICT Cash & Rebirth (1..10) Upgrade Filter (ZERO Missed Real Upgrades!)
    local function extractCashOrRebirthButton(btnModel, playerRebirths)
        local pad = findButtonTouchPad(btnModel)
        if not (pad and pad.Parent) then return nil end
        if pad.Position.Y < -500 then return nil end

        local hasVisibleGui = false
        local hasVisiblePart = false
        local textParts = {}
        for _, d in ipairs(btnModel:GetDescendants()) do
            if d:IsA("BasePart") and d.Transparency < 0.92 then
                hasVisiblePart = true
            elseif (d:IsA("BillboardGui") or d:IsA("SurfaceGui")) and d.Enabled then
                hasVisibleGui = true
            elseif (d:IsA("TextLabel") or d:IsA("TextButton")) and d.Text and d.Text ~= "" then
                textParts[#textParts + 1] = stripRichText(d.Text)
            end
        end
        if btnModel:IsA("BasePart") and btnModel.Transparency < 0.92 then
            hasVisiblePart = true
        end
        -- Skip completely hidden/unspawned tech-tree buttons (not active yet!)
        if not hasVisiblePart and not hasVisibleGui then
            return nil
        end

        -- 1. Reject by explicit forbidden attributes / ValueBases (ONLY ValueBases/attributes — never decorative parts!)
        local function hasForbiddenAttrOrVal(inst)
            for _, badField in ipairs(FORBIDDEN_BTN_ATTRS) do
                local av = inst:GetAttribute(badField)
                if av ~= nil and av ~= false and av ~= 0 and av ~= "" then
                    return true
                end
                local cv = inst:FindFirstChild(badField)
                if cv and cv:IsA("ValueBase") then
                    local val = cv.Value
                    if val ~= nil and val ~= false and val ~= 0 and val ~= "" then
                        return true
                    end
                end
            end
            return false
        end
        if hasForbiddenAttrOrVal(btnModel) then
            return nil
        end
        for _, ch in ipairs(btnModel:GetChildren()) do
            if ch:IsA("Folder") or ch:IsA("Configuration") then
                if hasForbiddenAttrOrVal(ch) then
                    return nil
                end
            end
        end

        -- 2. Reject Invite Friends, Spin/Wheel, Gamepass/Robux, Tasks/Operations/Missions, Medals using ONLY button Name + GUI Text!
        local bnLow = btnModel.Name:lower():gsub("^%s+", ""):gsub("%s+$", "")
        if bnLow == "rebirth" or bnLow == "rebirthbutton" or bnLow == "rebirthpad" then
            return nil
        end
        local labelText = (btnModel.Name .. " " .. table.concat(textParts, " ")):lower()
        for _, phrase in ipairs(FORBIDDEN_BTN_PHRASES) do
            if labelText:find(phrase, 1, true) then
                return nil
            end
        end
        for _, word in ipairs(FORBIDDEN_BTN_WORDS) do
            if containsWholeWord(labelText, word) then
                return nil
            end
        end
        for _, txt in ipairs(textParts) do
            -- Progress counters like "0/3" (Invite 0/3 Friends) or "0/10" (Operation 0/10) are NEVER Cash/Rebirth upgrades!
            if txt:match("%d+%s*/%s*%d+") then
                return nil
            end
        end

        -- 3. Detect Rebirth Tier (1..10) & Green affordable glow
        local reqRebirth = detectRebirthTier(btnModel, textParts)
        local isRebirthBtn = (reqRebirth >= 1 and reqRebirth <= 10)
        local isGreen = isButtonVisiblyGreen(btnModel, pad)

        -- 4. Extract Cash Price (checks btnModel, child Folders/Configs/Parts, attributes, ValueBases AND GUI text!)
        local price = nil
        local hasExplicitCash = false
        local function readPriceFrom(inst)
            for _, pk in ipairs({"Price", "Cost", "Cash", "Money", "Amount", "CashCost", "BuyCost"}) do
                local av = inst:GetAttribute(pk)
                if av ~= nil then
                    local p = parseCurrencyNumber(av)
                    if p ~= nil then return p, true end
                end
                local cv = inst:FindFirstChild(pk)
                if cv and cv:IsA("ValueBase") then
                    local p = parseCurrencyNumber(cv.Value)
                    if p ~= nil then return p, true end
                end
            end
            return nil, false
        end

        price, hasExplicitCash = readPriceFrom(btnModel)
        if price == nil then
            for _, ch in ipairs(btnModel:GetChildren()) do
                if ch:IsA("Folder") or ch:IsA("Configuration") or ch:IsA("BasePart") then
                    price, hasExplicitCash = readPriceFrom(ch)
                    if price ~= nil then break end
                end
            end
        end
        if price == nil then
            for _, txt in ipairs(textParts) do
                if not txt:lower():find("r$", 1, true) then
                    local mPrice = txt:match("%$%s*([%d,%.]+[kKmMbBtT]?)")
                    if mPrice then
                        price = parseCurrencyNumber(mPrice)
                        if price ~= nil then
                            hasExplicitCash = true
                            break
                        end
                    end
                end
            end
        end

        -- 5. Color safety guard ONLY when button has NO explicit Cash price, is NOT Rebirth 1..10, and is NOT Green!
        --    (Guarantees real Cash/Rebirth/Green upgrades are NEVER falsely dropped by color!)
        if not isGreen and not isRebirthBtn and not hasExplicitCash and isDisallowedNeonGlow(btnModel) then
            return nil
        end

        if price == nil then
            if isRebirthBtn or isGreen then
                price = 0
            else
                return nil
            end
        end
        if price < 0 then
            return nil
        end

        local effectiveReqRebirth = (playerRebirths >= 10) and 0 or reqRebirth

        return {
            model = btnModel,
            pad = pad,
            name = btnModel.Name,
            price = price,
            reqRebirth = effectiveReqRebirth,
            rawRebirthTier = reqRebirth,
            isRebirthBtn = isRebirthBtn,
            isGreen = isGreen,
        }
    end

    local function isButtonStillUnpurchased(btnModel, pad)
        if not (btnModel and btnModel.Parent) then return false end
        local cur = btnModel.Parent
        local inUnpurch = false
        while cur and cur ~= workspace do
            local nl = cur.Name:lower()
            if nl == "unpurchasedbuttons" or nl == "buttons" or nl:find("unpurchased", 1, true) then
                inUnpurch = true
                break
            end
            cur = cur.Parent
        end
        if not inUnpurch then return false end
        if btnModel:IsA("BasePart") and btnModel.Transparency < 0.92 then return true end
        for _, d in ipairs(btnModel:GetDescendants()) do
            if d:IsA("BasePart") and d.Transparency < 0.92 then return true end
            if (d:IsA("BillboardGui") or d:IsA("SurfaceGui")) and d.Enabled then return true end
        end
        return false
    end

    -- Recursively collects ALL button containers inside the player's Tycoon (Main Base, Floors, Bunker, Oil Rig, etc.)
    local function collectAllButtonFolders(tycoon)
        local folders, seen = {}, {}
        local function addF(f)
            if f and f.Parent and not seen[f] then
                seen[f] = true
                folders[#folders + 1] = f
            end
        end
        addF(tycoon:FindFirstChild("UnpurchasedButtons"))
        addF(tycoon:FindFirstChild("Buttons"))
        for _, d in ipairs(tycoon:GetDescendants()) do
            if d:IsA("Folder") or d:IsA("Model") then
                local nl = d.Name:lower()
                if nl == "unpurchasedbuttons" or nl == "buttons" then
                    addF(d)
                end
            end
        end
        return folders
    end

    -- Scans ALL eligible Cash & Rebirth (1..10) buttons across ALL tycoon button folders (any nesting depth!):
    --   Marks a button buyable if (cash >= price) OR (button is visibly GREEN)!
    function FarmModule.scanUpgradeButtons(tycoon, cash, rebirths)
        if not (tycoon and tycoon.Parent) then
            FarmModule.cachedAvail = 0
            FarmModule.cachedRemaining = 0
            FarmModule.cachedNextPrice = nil
            return {}, 0, nil
        end
        local btnFolders = collectAllButtonFolders(tycoon)
        if #btnFolders == 0 then
            FarmModule.cachedAvail = 0
            FarmModule.cachedRemaining = 0
            FarmModule.cachedNextPrice = nil
            return {}, 0, nil
        end

        local skipRebirthCheck = (rebirths >= 10)
        local now = M.clock()
        local buyable = {}
        local seenBtns = {}
        local totalEligible = 0
        local cheapestNext = nil

        local function walkContainer(container, depth)
            if depth > 4 then return end
            for _, child in ipairs(container:GetChildren()) do
                if child:IsA("Folder") then
                    walkContainer(child, depth + 1)
                elseif (child:IsA("Model") or child:IsA("BasePart")) and not seenBtns[child] then
                    seenBtns[child] = true
                    local info = extractCashOrRebirthButton(child, rebirths)
                    if info and (skipRebirthCheck or info.reqRebirth <= rebirths) then
                        totalEligible += 1
                        local failRec = failedButtons[child]
                        if not (failRec and now < failRec.retryAfter) then
                            if info.price <= cash or info.isGreen then
                                buyable[#buyable + 1] = info
                            else
                                if cheapestNext == nil or info.price < cheapestNext then
                                    cheapestNext = info.price
                                end
                            end
                        end
                    end
                end
            end
        end

        for _, f in ipairs(btnFolders) do
            walkContainer(f, 0)
        end

        table.sort(buyable, function(a, b)
            if a.isGreen ~= b.isGreen then return a.isGreen end
            if a.price ~= b.price then return a.price < b.price end
            return a.rawRebirthTier < b.rawRebirthTier
        end)

        FarmModule.cachedAvail = #buyable
        FarmModule.cachedRemaining = totalEligible
        FarmModule.cachedNextPrice = cheapestNext
        return buyable, totalEligible, cheapestNext
    end

    local function readGuiBaseProgress()
        local now = M.clock()
        if (now - lastGuiCompCheck) < 1.0 then
            return cachedGuiComplete, cachedGuiPercent
        end
        lastGuiCompCheck = now
        cachedGuiComplete = false
        cachedGuiPercent = nil

        local pGui = Player:FindFirstChildOfClass("PlayerGui")
        if not pGui then return false, nil end

        pcall(function()
            for _, gui in ipairs(pGui:GetChildren()) do
                if gui:IsA("ScreenGui") and gui.Enabled then
                    local gl = gui.Name:lower()
                    if gl:find("rebirth", 1, true) or gl:find("tycoon", 1, true)
                        or gl:find("base", 1, true) or gl:find("progress", 1, true)
                        or gl:find("hud", 1, true) or gl:find("main", 1, true) then
                        for _, d in ipairs(gui:GetDescendants()) do
                            if d:IsA("TextLabel") and d.Visible and d.Text and #d.Text <= 48 then
                                local txt = stripRichText(d.Text)
                                local tl = txt:lower()
                                local pctStr = txt:match("(%d+%.?%d*)%s*%%")
                                if pctStr then
                                    local anc = (d.Parent and d.Parent.Name or ""):lower()
                                    if gl:find("rebirth", 1, true) or gl:find("tycoon", 1, true)
                                        or anc:find("rebirth", 1, true) or anc:find("base", 1, true)
                                        or anc:find("progress", 1, true) or anc:find("complete", 1, true)
                                        or tl:find("base", 1, true) or tl:find("tycoon", 1, true)
                                        or tl:find("rebirth", 1, true) or tl:find("complete", 1, true) then
                                        local pVal = tonumber(pctStr)
                                        if pVal and pVal >= 0 and pVal <= 100 then
                                            cachedGuiPercent = M.floor(pVal + 0.5)
                                            if pVal >= 100 then
                                                cachedGuiComplete = true
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
        return cachedGuiComplete, cachedGuiPercent
    end

    -- Detects 100% Base Completion via Tycoon values, PlayerGui progress, and 0 remaining Cash/Rebirth buttons!
    function FarmModule.checkBaseCompletion(tycoon, remainingEligible)
        if not (tycoon and tycoon.Parent) then
            FarmModule.cachedCompletion = 0
            FarmModule.isBaseComplete = false
            return false, 0
        end

        local complete = false
        local pct = nil

        for _, k in ipairs({"Completion", "BaseCompletion", "Percent", "Progress", "Complete", "IsComplete", "BaseComplete", "RebirthReady", "CanRebirth"}) do
            local av = tycoon:GetAttribute(k)
            if av == true then
                complete = true; pct = 100
            elseif type(av) == "number" then
                local norm = (av > 0 and av <= 1.001) and (av * 100) or av
                if norm >= 100 then complete = true; pct = 100 else pct = M.clamp(M.floor(norm + 0.5), 0, 99) end
            end
            local cv = tycoon:FindFirstChild(k)
            if cv and cv:IsA("ValueBase") then
                if cv.Value == true then
                    complete = true; pct = 100
                elseif type(cv.Value) == "number" then
                    local norm = (cv.Value > 0 and cv.Value <= 1.001) and (cv.Value * 100) or cv.Value
                    if norm >= 100 then complete = true; pct = 100 else pct = M.clamp(M.floor(norm + 0.5), 0, 99) end
                end
            end
        end

        local guiDone, guiPct = readGuiBaseProgress()
        if guiDone then
            complete = true; pct = 100
        elseif pct == nil and guiPct ~= nil then
            pct = guiPct
        end

        local po = tycoon:FindFirstChild("PurchasedObjects")
        local purchasedCount = po and #po:GetChildren() or 0
        if remainingEligible == 0 and purchasedCount >= 12 then
            complete = true
            pct = 100
        elseif pct == nil then
            local denom = purchasedCount + (remainingEligible or 0)
            pct = (denom > 0) and M.clamp(M.floor((purchasedCount / denom) * 100 + 0.5), 0, 99) or 0
        end

        FarmModule.cachedCompletion = complete and 100 or (pct or 0)
        FarmModule.isBaseComplete = complete
        return complete, FarmModule.cachedCompletion
    end

    local function findRebirthRemote()
        if cachedRebirthRemote and cachedRebirthRemote.Parent then
            return cachedRebirthRemote
        end
        local direct = ReplicatedStorage:FindFirstChild("RebirthEVT")
            or ReplicatedStorage:FindFirstChild("RebirthEvent")
            or ReplicatedStorage:FindFirstChild("RebirthRemote")
        if direct and (direct:IsA("RemoteEvent") or direct:IsA("RemoteFunction")) then
            cachedRebirthRemote = direct
            return direct
        end
        for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
            if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
                local nl = d.Name:lower()
                if nl == "rebirthevt" or nl == "rebirthevent" or nl == "confirmrebirth" or nl == "dorebirth"
                    or (nl:find("rebirth", 1, true) and not nl:find("show", 1, true) and not nl:find("open", 1, true)
                        and not nl:find("close", 1, true) and not nl:find("cancel", 1, true) and not nl:find("ui", 1, true)) then
                    cachedRebirthRemote = d
                    return d
                end
            end
        end
        return nil
    end

    function FarmModule.tryRebirth(forceManual)
        local tycoon = FarmModule.getMyTycoon()
        local cash, prevReb = FarmModule.getPlayerStats(tycoon)
        if cash < REBIRTH_COST then
            FarmModule.statusText = M.fmtStr("Need $%s more cash to Rebirth ($500K)", Core.fmtCompact(REBIRTH_COST - cash))
            return false
        end

        local now = M.clock()
        if not forceManual and (now - lastRebirthAttempt) < 5.0 then
            return false
        end
        lastRebirthAttempt = now

        local firedAny = false
        local rem = findRebirthRemote()
        if rem then
            if rem:IsA("RemoteEvent") then
                pcall(rem.FireServer, rem)
                firedAny = true
            elseif rem:IsA("RemoteFunction") then
                task.spawn(pcall, rem.InvokeServer, rem)
                firedAny = true
            end
        end

        if not firedAny and type(getconnections) == "function" then
            local pGui = Player:FindFirstChildOfClass("PlayerGui")
            if pGui then
                pcall(function()
                    for _, gui in ipairs(pGui:GetChildren()) do
                        if gui:IsA("ScreenGui") and gui.Name:lower():find("rebirth", 1, true) then
                            for _, d in ipairs(gui:GetDescendants()) do
                                if d:IsA("TextButton") or d:IsA("ImageButton") then
                                    local nl = (d.Name .. " " .. (d:IsA("TextButton") and d.Text or "")):lower()
                                    if (nl:find("confirm", 1, true) or nl:find("rebirth", 1, true) or nl:find("yes", 1, true))
                                        and not nl:find("cancel", 1, true) and not nl:find("close", 1, true) and not nl:find("no", 1, true) then
                                        for _, conn in ipairs(getconnections(d.MouseButton1Click)) do
                                            pcall(conn.Fire, conn)
                                            firedAny = true
                                        end
                                    end
                                end
                            end
                        end
                    end
                end)
            end
        end

        if not firedAny then
            FarmModule.statusText = "Rebirth remote not found in this server"
            return false
        end

        FarmModule.lastAction = "Triggered Rebirth ($500K)..."
        task.wait(1.2)
        local _, newReb = FarmModule.getPlayerStats(FarmModule.getMyTycoon())
        if newReb > prevReb then
            FarmModule.rebirthCnt += 1
            cachedCollectorPart = nil
            cachedCollectorTycoon = nil
            failedButtons = setmetatable({}, {__mode = "k"})
            FarmModule.isBaseComplete = false
            FarmModule.cachedCompletion = 0
            FarmModule.lastAction = M.fmtStr("Rebirthed! Now Rebirth %d", newReb)
            FarmModule.statusText = M.fmtStr("Rebirth %d complete!", newReb)
            return true
        end
        return firedAny
    end

    function FarmModule.start()
        if FarmModule.running then return end
        FarmModule.running = true
        farmGen += 1
        local myFarmGen = farmGen

        task.spawn(function()
            while Config.Active and FarmModule.running and myFarmGen == farmGen do
                local wantCollect = (Config.AutoCollectCash == true)
                local wantBuy = (Config.AutoBuyUpgrades == true)
                local wantRebirth = (Config.AutoRebirth == true)

                if not (wantCollect or wantBuy or wantRebirth) then
                    FarmModule.statusText = "Idle — Enable Auto Upgrade, Auto Collect or Auto Rebirth"
                    task.wait(0.60)
                else
                    local tycoon = FarmModule.getMyTycoon()
                    if not tycoon then
                        FarmModule.statusText = "Claim a Tycoon base to start Auto Farm"
                        task.wait(1.0)
                    else
                        local cash, rebirths, uncol = FarmModule.getPlayerStats(tycoon)
                        local buyable, remainingEligible, cheapestNext = FarmModule.scanUpgradeButtons(tycoon, cash, rebirths)
                        local isComplete, compPct = FarmModule.checkBaseCompletion(tycoon, remainingEligible)
                        local now = M.clock()

                        -- 1. Handle 100% Base Completion
                        if isComplete then
                            if wantBuy and not wantRebirth then
                                Config.AutoBuyUpgrades = false
                                wantBuy = false
                                FarmModule.lastAction = "Base 100% Complete — Stopped Auto Upgrade"
                                FarmModule.statusText = "Base 100% Complete! Auto Upgrade Stopped."
                                if type(FarmModule.onAutoBuyStopped) == "function" then
                                    pcall(FarmModule.onAutoBuyStopped)
                                end
                            end

                            if wantRebirth then
                                if cash >= REBIRTH_COST then
                                    FarmModule.statusText = "Base 100% & $500K Ready — Rebirthing..."
                                    FarmModule.tryRebirth(false)
                                elseif wantCollect then
                                    local minWait = lastCollectGotCash and 1.2 or INTERNAL_EMPTY_COLLECT_WAIT
                                    if (now - lastCollectTime) >= minWait then
                                        FarmModule.statusText = "Base 100% · Auto Claiming Cash for $500K Rebirth..."
                                        FarmModule.collectMoneyOnce(true)
                                    else
                                        FarmModule.statusText = M.fmtStr("Base 100%% · Need $%s for $500K Rebirth", Core.fmtCompact(REBIRTH_COST - cash))
                                    end
                                else
                                    FarmModule.statusText = M.fmtStr("Base 100%% · Need $%s more cash to Rebirth ($500K)", Core.fmtCompact(REBIRTH_COST - cash))
                                end
                            elseif wantCollect then
                                if (now - lastCollectTime) >= STANDALONE_COLLECT_WAIT then
                                    FarmModule.collectMoneyOnce(true)
                                end
                                FarmModule.statusText = "Base 100% Complete · Auto Collecting"
                            end

                        -- 2. Base < 100%: Buy ALL Green / Affordable Cash & Rebirth (1–10) Upgrades, Auto-Claim When Cash Isn't Enough!
                        else
                            if wantBuy then
                                -- Automatically claim base money whenever cash is NOT enough to buy any upgrade (no typed cooldown!)
                                if #buyable == 0 and wantCollect then
                                    local minWait = (uncol > 0 or lastCollectGotCash) and 1.2 or INTERNAL_EMPTY_COLLECT_WAIT
                                    if (now - lastCollectTime) >= minWait then
                                        FarmModule.statusText = M.fmtStr("Need $%s · Auto Claiming Base Money...", Core.fmtCompact(cheapestNext or 0))
                                        FarmModule.collectMoneyOnce(false)
                                        cash, rebirths, uncol = FarmModule.getPlayerStats(tycoon)
                                        buyable, remainingEligible, cheapestNext = FarmModule.scanUpgradeButtons(tycoon, cash, rebirths)
                                    end
                                end

                                if #buyable > 0 then
                                    local char = Player.Character
                                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                                    if hrp then
                                        local savedStartCF = hrp.CFrame
                                        local boughtThisCycle = 0
                                        local didTP = false

                                        -- Buy ALL currently buyable / green buttons so NO single upgrade is left behind!
                                        for i = 1, M.min(#buyable, 24) do
                                            if not (Config.Active and Config.AutoBuyUpgrades and FarmModule.running and myFarmGen == farmGen) then
                                                break
                                            end
                                            local item = buyable[i]
                                            if item.model and isButtonStillUnpurchased(item.model, item.pad) and item.pad and item.pad.Parent then
                                                local curCash, curReb = FarmModule.getPlayerStats(tycoon)
                                                local stillGreen = isButtonVisiblyGreen(item.model, item.pad)
                                                local rebAllowed = (curReb >= 10) or (item.reqRebirth <= curReb)
                                                if rebAllowed and (curCash >= item.price or stillGreen) then
                                                    local cashBefore = curCash
                                                    didTP = true
                                                    local boughtOk, reason = reliableTeleportAndPress(hrp, item.pad, item.model, false, function()
                                                        if not isButtonStillUnpurchased(item.model, item.pad) then
                                                            return true
                                                        end
                                                        if item.price > 0 then
                                                            local cNow = FarmModule.getPlayerStats(tycoon)
                                                            if cNow < cashBefore then return true end
                                                        end
                                                        return false
                                                    end, 0.68)

                                                    if reason == "InVehicle" then
                                                        FarmModule.statusText = "Exit vehicle for Auto Upgrade teleport"
                                                        break
                                                    end

                                                    if boughtOk or not isButtonStillUnpurchased(item.model, item.pad) then
                                                        FarmModule.boughtCnt += 1
                                                        boughtThisCycle += 1
                                                        failedButtons[item.model] = nil
                                                        local tierStr = item.isRebirthBtn and (" [R" .. tostring(item.rawRebirthTier) .. "]") or ""
                                                        FarmModule.lastAction = M.fmtStr("Bought %s%s ($%s)", item.name:sub(1, 18), tierStr, Core.fmtCompact(item.price))
                                                    else
                                                        local f = failedButtons[item.model] or {fails = 0, retryAfter = 0}
                                                        f.fails += 1
                                                        if f.fails >= 3 then
                                                            f.retryAfter = M.clock() + 4.0
                                                            f.fails = 0
                                                        end
                                                        failedButtons[item.model] = f
                                                    end
                                                else
                                                    -- Out of cash mid-sweep! Automatically claim base cash immediately if Auto Collect is ON!
                                                    if wantCollect and (M.clock() - lastCollectTime) >= 1.2 then
                                                        FarmModule.collectMoneyOnce(false)
                                                    end
                                                    break
                                                end
                                            end
                                        end

                                        if didTP and Config.AutoBuyReturnPos and hrp and hrp.Parent then
                                            pcall(function()
                                                hrp.AssemblyLinearVelocity = Vector3.zero
                                                hrp.CFrame = savedStartCF
                                            end)
                                        end
                                        FarmModule.statusText = M.fmtStr("Base %d%% · Bought %d · Left: %d", compPct, boughtThisCycle, FarmModule.cachedRemaining)
                                    end
                                else
                                    if wantCollect then
                                        FarmModule.statusText = M.fmtStr("Base %d%% · Waiting for $%s (Auto Claiming...)", compPct, Core.fmtCompact(cheapestNext or 0))
                                    else
                                        FarmModule.statusText = M.fmtStr("Base %d%% · Need $%s (Enable Auto Collect)", compPct, Core.fmtCompact(cheapestNext or 0))
                                    end
                                end
                            elseif wantCollect then
                                -- Standalone Auto Collect (when Auto Upgrade Base is OFF)
                                if (now - lastCollectTime) >= STANDALONE_COLLECT_WAIT then
                                    FarmModule.collectMoneyOnce(true)
                                end
                                FarmModule.statusText = M.fmtStr("Auto Collecting Base Cash · Uncol: $%s", Core.fmtCompact(uncol))
                            elseif wantRebirth then
                                FarmModule.statusText = M.fmtStr("Auto Rebirth Waiting · Base %d%%/100%% · Cash: $%s/$500K", compPct, Core.fmtCompact(cash))
                            end
                        end

                        task.wait(0.35)
                    end
                end
            end
        end)
    end

    function FarmModule.stop()
        FarmModule.running = false
        farmGen += 1
        cachedCollectorPart = nil
        cachedCollectorTycoon = nil
        cachedRebirthRemote = nil
    end
end

----------------------------------------------------------------
-- Universal Gun / Weapon Aimbot (PC + Mobile, 0-100 Stickiness, Easy Target Switch)
----------------------------------------------------------------
do
    local AB = Runtime.Aimbot
    local RENDER_STEP_NAME = "YuiUniversalGunAimbot"
    local PART_CYCLE = {"Head", "Torso", "HumanoidRootPart", "Closest"}
    local MODE_CYCLE = {"Always", "Hold RMB", "While Firing"}

    local function stickinessToAlpha(stickiness, dt)
        local s = M.clamp(tonumber(stickiness) or 65, 0, 100) / 100
        if s <= 0 then return 0 end
        if s >= 0.995 then return 1 end
        local rate60 = M.clamp((s ^ 2.15) * 0.92 + s * 0.06, 0.005, 0.98)
        return 1 - (1 - rate60) ^ (M.clamp(dt or (1 / 60), 0.001, 0.1) * 60)
    end

    function AB.getCandidates()
        local cam = workspace.CurrentCamera
        if not cam then return {} end
        local origin = cam.CFrame.Position
        local screenRef = getAimScreenCenter(cam)
        local fovSize = tonumber(Env.sneeky_fov_size) or 140
        local isInfFov = (fovSize == math.huge or fovSize >= 1e9)
        local maxFovDist = isInfFov and math.huge or fovSize
        local prefPart = Env.sneeky_aimbot_part or "Head"
        local isBF = Core.isBloxFruits()
        local bfMode = isBF and tostring(Env.sneeky_bf_target_type or "Both") or "Players"
        local wantPlrs = (not isBF) or (bfMode == "Players" or bfMode == "Both")
        local wantNpcs = isBF and (bfMode == "NPCs" or bfMode == "Both")
        local out = {}

        if wantPlrs then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= Player and plr.Parent and not Core.isTeammatePlayer(plr) then
                    local entry = PlayerCache[plr] or refreshPlayerCacheEntry(plr)
                    local char = (entry and entry.char and entry.char.Parent) and entry.char or plr.Character
                    if char and char.Parent then
                        local hum = (entry and entry.hum and entry.hum.Parent == char) and entry.hum or char:FindFirstChildOfClass("Humanoid")
                        if (not hum or hum.Health > 0) and not ((entry and entry.ff) or isPlayerShielded(plr, char, hum)) then
                            local part = Core.pickPlayerAimPart(char, entry, prefPart, cam, screenRef)
                            if part and part.Parent then
                                local vp = cam:WorldToViewportPoint(part.Position)
                                local sd = (vp.Z > 0) and (Vector2.new(vp.X, vp.Y) - screenRef).Magnitude or (10000 + (part.Position - origin).Magnitude)
                                if isInfFov or (vp.Z > 0 and sd <= maxFovDist * 1.25) then
                                    local okHit, hitPart = resolveTargetHitMode(origin, part, char, entry)
                                    if okHit and hitPart and hitPart.Parent then
                                        out[#out + 1] = {plr = plr, npc = nil, char = char, part = hitPart, entry = entry, name = (plr.DisplayName ~= "" and plr.DisplayName) or plr.Name, score = isInfFov and (hitPart.Position - origin).Magnitude or sd}
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        if wantNpcs then
            local bossPri = (Env.sneeky_bf_lock_bosses ~= false)
            for _, folder in ipairs(Core.getBloxFruitsNpcFolders()) do
                if folder and folder.Parent then
                    for _, npc in ipairs(folder:GetChildren()) do
                        if npc:IsA("Model") and npc ~= Player.Character then
                            local hum = npc:FindFirstChildOfClass("Humanoid")
                            if not hum or hum.Health > 0 then
                                local part = Core.pickNpcAimPart(npc, prefPart, cam, screenRef)
                                if part and part.Parent then
                                    local vp = cam:WorldToViewportPoint(part.Position)
                                    local sd = (vp.Z > 0) and (Vector2.new(vp.X, vp.Y) - screenRef).Magnitude or (10000 + (part.Position - origin).Magnitude)
                                    if isInfFov or (vp.Z > 0 and sd <= maxFovDist * 1.25) then
                                        local okHit, hitPart = resolveTargetHitMode(origin, part, npc, nil)
                                        if okHit and hitPart and hitPart.Parent then
                                            local sc = isInfFov and (hitPart.Position - origin).Magnitude or sd
                                            if bossPri and Core.isBloxFruitsBossModel(npc, hum) then sc = sc * 0.72 end
                                            out[#out + 1] = {plr = nil, npc = npc, char = npc, part = hitPart, entry = nil, name = npc.Name, score = sc}
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end

        table.sort(out, function(a, b) return a.score < b.score end)
        return out
    end

    function AB.updateFloatingLabel()
        if AB.floatTitle and AB.floatTitle.Parent then
            local lockTag = ((AB.manualPlr or AB.manualNpc) and "🔒 ") or "🎯 "
            AB.floatTitle.Text = M.fmtStr("%s%s (%s)", lockTag, tostring(AB.currentName or "Auto"), tostring(Env.sneeky_aimbot_part or "Head"))
        end
    end

    function AB.cycleTarget()
        local list = AB.getCandidates()
        if #list == 0 then
            local cam = workspace.CurrentCamera
            local origin = (cam and cam.CFrame.Position) or Vector3.zero
            local isBF = Core.isBloxFruits()
            local bfMode = isBF and tostring(Env.sneeky_bf_target_type or "Both") or "Players"
            if (not isBF) or bfMode == "Players" or bfMode == "Both" then
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= Player and plr.Parent and not Core.isTeammatePlayer(plr) then
                        local entry = PlayerCache[plr] or refreshPlayerCacheEntry(plr)
                        local char = (entry and entry.char and entry.char.Parent) and entry.char or plr.Character
                        local hum = char and char:FindFirstChildOfClass("Humanoid")
                        if char and char.Parent and (not hum or hum.Health > 0) and not isPlayerShielded(plr, char, hum) then
                            local part = Core.pickPlayerAimPart(char, entry, Env.sneeky_aimbot_part or "Head", cam, cam and getAimScreenCenter(cam) or nil)
                            if part and part.Parent then
                                list[#list + 1] = {plr = plr, npc = nil, char = char, part = part, entry = entry, name = (plr.DisplayName ~= "" and plr.DisplayName) or plr.Name, score = (part.Position - origin).Magnitude}
                            end
                        end
                    end
                end
            end
            if isBF and (bfMode == "NPCs" or bfMode == "Both") then
                for _, folder in ipairs(Core.getBloxFruitsNpcFolders()) do
                    if folder and folder.Parent then
                        for _, npc in ipairs(folder:GetChildren()) do
                            if npc:IsA("Model") and npc ~= Player.Character then
                                local hum = npc:FindFirstChildOfClass("Humanoid")
                                if not hum or hum.Health > 0 then
                                    local part = Core.pickNpcAimPart(npc, Env.sneeky_aimbot_part or "Head", cam, cam and getAimScreenCenter(cam) or nil)
                                    if part and part.Parent then
                                        list[#list + 1] = {plr = nil, npc = npc, char = npc, part = part, entry = nil, name = npc.Name, score = (part.Position - origin).Magnitude}
                                    end
                                end
                            end
                        end
                    end
                end
            end
            table.sort(list, function(a, b) return a.score < b.score end)
        end

        if #list == 0 then
            AB.manualPlr = nil
            AB.manualNpc = nil
            AB.currentPlr = nil
            AB.currentNpc = nil
            AB.currentPart = nil
            AB.currentName = "No Enemy"
            AB.updateFloatingLabel()
            if AB.onTargetChanged then pcall(AB.onTargetChanged) end
            return nil
        end

        local curKey = AB.manualPlr or AB.manualNpc or AB.currentPlr or AB.currentNpc
        local nextIdx = 1
        if curKey then
            for i = 1, #list do
                if (list[i].plr or list[i].npc) == curKey then
                    nextIdx = (i % #list) + 1
                    break
                end
            end
        end

        local pick = list[nextIdx]
        AB.manualPlr = pick.plr
        AB.manualNpc = pick.npc
        AB.currentPlr = pick.plr
        AB.currentNpc = pick.npc
        AB.currentPart = pick.part
        AB.currentName = pick.name
        AB.lastSwitchT = M.clock()
        Core.playMeowSFX()
        AB.updateFloatingLabel()
        if AB.onTargetChanged then pcall(AB.onTargetChanged) end
        return pick.plr or pick.npc
    end

    function AB.clearTarget()
        AB.manualPlr = nil
        AB.manualNpc = nil
        AB.manualVeh = nil
        AB.currentNpc = nil
        AB.currentName = "Auto"
        AB.lastSwitchT = 0
        AB.updateFloatingLabel()
        if AB.onTargetChanged then pcall(AB.onTargetChanged) end
    end

    function AB.cyclePart()
        local cur = Env.sneeky_aimbot_part or "Head"
        local idx = 1
        for i, p in ipairs(PART_CYCLE) do
            if p == cur then idx = (i % #PART_CYCLE) + 1; break end
        end
        Env.sneeky_aimbot_part = PART_CYCLE[idx]
        AB.updateFloatingLabel()
        if AB.onTargetChanged then pcall(AB.onTargetChanged) end
        return Env.sneeky_aimbot_part
    end

    function AB.cycleMode()
        local cur = Env.sneeky_aimbot_mode or "Always"
        local idx = 1
        for i, m in ipairs(MODE_CYCLE) do
            if m == cur then idx = (i % #MODE_CYCLE) + 1; break end
        end
        Env.sneeky_aimbot_mode = MODE_CYCLE[idx]
        if AB.onTargetChanged then pcall(AB.onTargetChanged) end
        return Env.sneeky_aimbot_mode
    end

    function AB.toggleLockMode()
        Env.sneeky_aimbot_lock_mode = (Env.sneeky_aimbot_lock_mode == "Locked") and "Dynamic" or "Locked"
        if Env.sneeky_aimbot_lock_mode == "Dynamic" then
            AB.manualPlr = nil
            AB.manualNpc = nil
        end
        AB.updateFloatingLabel()
        if AB.onTargetChanged then pcall(AB.onTargetChanged) end
        return Env.sneeky_aimbot_lock_mode
    end

    function AB.destroyFloatingSwitcher()
        if AB.floatGui then
            pcall(function() AB.floatGui:Destroy() end)
            AB.floatGui = nil
            AB.floatTitle = nil
        end
    end

    function AB.setFloatingSwitcher(on)
        Env.sneeky_aimbot_floating_switch = (on == true)
        AB.destroyFloatingSwitcher()
        if not (on and Config.Active) then return end

        local fg = UILib.new("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = Core.getDisplayOrder(6, 56),
            IgnoreGuiInset = true,
        })
        Core.protectGui(fg)
        AB.floatGui = fg

        local pill = UILib.new("Frame", {
            Size = UDim2.fromOffset(224, 34),
            Position = UDim2.new(0.5, -112, 0, 14),
            BackgroundColor3 = Theme.BgGlass,
            BackgroundTransparency = 0.08,
            BorderSizePixel = 0,
            Active = true,
        }, fg)
        UILib.corner(pill, UDim.new(1, 0))
        UILib.stroke(pill, Theme.CyberCyan, 1.5, 0.20)

        local title = UILib.new("TextLabel", {
            Size = UDim2.new(1, -92, 1, 0),
            Position = UDim2.fromOffset(12, 0),
            BackgroundTransparency = 1,
            Text = "🎯 Auto (" .. tostring(Env.sneeky_aimbot_part or "Head") .. ")",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }, pill)
        AB.floatTitle = title

        local swBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(48, 24),
            Position = UDim2.new(1, -78, 0.5, -12),
            BackgroundColor3 = Theme.TabPill,
            Text = "⇄ Next",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 9,
        }, pill)
        UILib.corner(swBtn, UDim.new(1, 0))
        UILib.attachPressSpring(swBtn)
        swBtn.MouseButton1Click:Connect(function() AB.cycleTarget() end)

        local clrBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(22, 24),
            Position = UDim2.new(1, -26, 0.5, -12),
            BackgroundColor3 = Color3.fromRGB(54, 30, 68),
            Text = "✖",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 9,
        }, pill)
        UILib.corner(clrBtn, UDim.new(1, 0))
        UILib.attachPressSpring(clrBtn)
        clrBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            AB.clearTarget()
        end)

        Core.makeWindowDraggable(pill, {pill}, Core.trackCombat)
        AB.updateFloatingLabel()
    end

    function AB.start()
        AB.stop()
        local myGen = Runtime.Gen

        AB.conns[#AB.conns + 1] = Core.trackCombat(UIS.InputBegan:Connect(function(input, gp)
            if not Config.Active or myGen ~= Runtime.Gen then return end
            if input.UserInputType == Enum.UserInputType.MouseButton2 then
                AB.rmbDown = true
            elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
                if not gp and not LiveHookRefs.overHub then
                    AB.lmbDown = true
                end
            elseif input.KeyCode == Enum.KeyCode.T and not gp and UIS:GetFocusedTextBox() == nil then
                if Env.sneeky_aimbot or Env.sneeky_silent_aim then
                    AB.cycleTarget()
                end
            end
        end))

        AB.conns[#AB.conns + 1] = Core.trackCombat(UIS.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton2 then
                AB.rmbDown = false
            elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
                AB.lmbDown = false
            end
        end))

        AB.bound = true
        pcall(RunService.UnbindFromRenderStep, RunService, RENDER_STEP_NAME)
        RunService:BindToRenderStep(RENDER_STEP_NAME, Enum.RenderPriority.Camera.Value + 1, function(dt)
            if not (Config.Active and Env.sneeky_aimbot) or myGen ~= Runtime.Gen then
                AB.active = false
                return
            end
            if AB.sliderDragging or LiveHookRefs.overHub or LiveHookRefs.textBoxFocused or LiveHookRefs.purchaseOpen then
                AB.active = false
                return
            end
            if GuiService and GuiService.MenuIsOpen then
                AB.active = false
                return
            end

            local mode = Env.sneeky_aimbot_mode or "Always"
            if mode == "Hold RMB" and not AB.rmbDown then
                AB.active = false
                return
            elseif mode == "While Firing" and not AB.lmbDown then
                AB.active = false
                return
            end

            local stick = tonumber(Env.sneeky_aimbot_stickiness)
            if stick == nil or stick ~= stick then stick = 65 end
            if stick <= 0 then
                AB.active = false
                return
            end

            local cam = workspace.CurrentCamera
            if not cam then return end
            local camCF = cam.CFrame
            local camPos = camCF.Position
            local inVeh = (getLocalVehicleAndSeat() ~= nil)
            local partPref = Env.sneeky_aimbot_part or "Head"
            local tPart, _, tChar, tPlr, _, tVeh = getTarget(camPos, inVeh, true, partPref)

            if not (tPart and tPart.Parent) then
                AB.active = false
                AB.currentPlr = nil
                AB.currentNpc = nil
                AB.currentPart = nil
                if AB.currentName ~= "Auto" and not (AB.manualPlr or AB.manualNpc) then
                    AB.currentName = "Auto"
                    AB.updateFloatingLabel()
                end
                return
            end

            local isNpcTgt = (tPlr == nil and tVeh == nil and tChar ~= nil)
            local newName = (tPlr and ((tPlr.DisplayName ~= "" and tPlr.DisplayName) or tPlr.Name))
                or (tVeh and tVeh.Name) or (tChar and tChar.Name) or "Target"
            if AB.currentPlr ~= tPlr or AB.currentNpc ~= (isNpcTgt and tChar or nil) or AB.currentName ~= newName then
                AB.currentPlr = tPlr
                AB.currentNpc = isNpcTgt and tChar or nil
                AB.currentVeh = tVeh
                AB.currentName = newName
                AB.updateFloatingLabel()
                if AB.onTargetChanged then pcall(AB.onTargetChanged) end
            end
            AB.currentPart = tPart
            AB.active = true

            local entry = (tPlr and PlayerCache[tPlr]) or (tVeh and VehicleTargetCache[tVeh]) or (isNpcTgt and Runtime.BloxFruits.npcCache[tChar]) or nil
            local vel = getPartVelocity(tPart, entry)
            local leadScale = (Core.isBloxFruits() and Env.sneeky_bf_skill_predict == false) and 0 or 1
            local pingSec = M.clamp((Telemetry and Telemetry.livePing or 0) * 0.0004, 0, 0.06)
            local aimPoint = tPart.Position + vel * (M.clamp((dt or 0.016) * 1.1 + pingSec, 0, 0.085) * leadScale)
            local toTarget = aimPoint - camPos
            if toTarget.Magnitude < 0.05 then return end

            local desiredCF = CFrame.lookAt(camPos, aimPoint)
            local alpha = stickinessToAlpha(stick, dt)
            if alpha >= 0.995 then
                cam.CFrame = desiredCF
            elseif alpha > 0 then
                cam.CFrame = camCF:Lerp(desiredCF, alpha)
            end
        end)

        if Env.sneeky_aimbot_floating_switch then
            AB.setFloatingSwitcher(true)
        end
    end

    function AB.stop()
        AB.active = false
        AB.rmbDown = false
        AB.lmbDown = false
        AB.sliderDragging = false
        if AB.bound then
            pcall(RunService.UnbindFromRenderStep, RunService, RENDER_STEP_NAME)
            AB.bound = false
        end
        for i = #AB.conns, 1, -1 do
            pcall(function() AB.conns[i]:Disconnect() end)
            AB.conns[i] = nil
        end
        AB.destroyFloatingSwitcher()
    end
end

local function startCombatAndVisualSystems()
    initPlayerCache()
    startHomingAndVelocityLoops()
    Runtime.Aimbot.start()
    GunMods.initWatchers()
    if GunMods.hasAnyMod() then
        task.defer(GunMods.applyAll)
    end
    if Config.HideNameEnabled then
        task.defer(Visuals.refreshHideNames)
    end
    if not Runtime.FovDraw then
        Runtime.FovDraw = DrawLib.new(tonumber(Env.sneeky_fov_size) or 140, getTarget, true)
    else
        Runtime.FovDraw:set(tonumber(Env.sneeky_fov_size) or 140)
    end
    if Env.sneeky_fov_toggle then
        Runtime.FovDraw:start()
    else
        Runtime.FovDraw:stop()
    end

    ESPModule.start()
    VehicleESPModule.start()
    FarmModule.start()
    startPerfAndCharLoops()
    task.spawn(setupWarTycoonBulletHook)
end

local function stopCombatAndVisualSystems()
    playerCacheLoopStarted = false
    if Runtime.Aimbot and Runtime.Aimbot.stop then pcall(Runtime.Aimbot.stop) end
    GunMods.clearWatchers()
    clearActiveHomingCasts()
    for _, c in ipairs(Runtime.combatConns) do
        pcall(function() c:Disconnect() end)
    end
    Runtime.combatConns = {}
    if Runtime.FovDraw then
        pcall(function() Runtime.FovDraw:terminate() end)
        Runtime.FovDraw = nil
    end
    ESPModule.stop()
    VehicleESPModule.stop()
    FarmModule.stop()
end

local function resetAllFeaturesToNormal()
    for k, v in pairs(DefaultConfig) do Config[k] = v end
    Perf.frameBudgetSec = 0.0016
    Perf.activeWorkers = 2
    Perf.aiSchedulerMode = "Standard"
    pcall(FarmModule.stop)
    pcall(restoreRocketUpvalueProxies)
    pcall(GunMods.restoreAll)
    pcall(Visuals.restoreHiddenNames)
    pcall(CharPhysics.destroyFly)
    pcall(CharPhysics.setWalkOnWater, false)
    pcall(CharPhysics.applyWalkSpeed)
    pcall(Perf.setPerfOverlay, false)
    pcall(Perf.setDisable3DRender, false)
    pcall(Perf.setFPSBoost, false)
    pcall(Perf.setRemoveFog, false)
    pcall(Perf.setPingBoost, false)
    pcall(Perf.setAIPerfMode, false)
    Perf.frameProtectActive = false
    pcall(Visuals.removeKorblox, Player.Character)
    pcall(function() if Player.Character then Visuals.removeHeadless(Player.Character) end end)

    pcall(function()
        Lighting.GlobalShadows = OriginalState.GlobalShadows; Lighting.FogStart = OriginalState.FogStart
        Lighting.FogEnd = OriginalState.FogEnd; Lighting.Brightness = OriginalState.Brightness
        Lighting.ClockTime = OriginalState.ClockTime; Lighting.OutdoorAmbient = OriginalState.OutdoorAmbient
        Lighting.Ambient = OriginalState.Ambient; Lighting.EnvironmentDiffuseScale = OriginalState.EnvironmentDiffuseScale
        Lighting.EnvironmentSpecularScale = OriginalState.EnvironmentSpecularScale
        for atmo, d in pairs(OriginalState.Atmospheres) do
            if atmo and atmo.Parent then atmo.Density = d.Density; atmo.Haze = d.Haze; atmo.Offset = d.Offset; atmo.Glare = d.Glare end
        end
        settings().Rendering.QualityLevel = OriginalState.QualityLevel
        if OriginalState.EagerBulkExecution ~= nil then
            pcall(function() settings().Rendering.EagerBulkExecution = OriginalState.EagerBulkExecution end)
        end
        local ugs = UserSettings():GetService("UserGameSettings")
        ugs.SavedQualityLevel = OriginalState.SavedQualityLevel
        ugs.FramerateCap = OriginalState.FramerateCap
        pcall(function() ugs.VSync = OriginalState.VSync end)
        settings().Network.IncomingReplicationLag = OriginalState.IncomingReplicationLag
        settings().Physics.AllowSleep = OriginalState.AllowSleep
        if OriginalState.PhysicsEnvironmentalThrottle ~= nil then
            pcall(function() settings().Physics.PhysicsEnvironmentalThrottle = OriginalState.PhysicsEnvironmentalThrottle end)
        end
        if OriginalState.InterpolationThrottling ~= nil then
            pcall(function() workspace.InterpolationThrottling = OriginalState.InterpolationThrottling end)
        end
    end)
    pcall(Perf.applyFPSCap, OriginalState.FramerateCap, true)
end

----------------------------------------------------------------
-- Yui Hub UI (Main, Esp, Visual, Performance, Misc, Settings)
----------------------------------------------------------------
local function buildPlainHubUI(onRefresh, onKill)
    Runtime.UI = {}
    Runtime.Pages = {}
    Runtime.TabButtons = {}
    Runtime.RGBLightningItems = {}

    local UI = Runtime.UI
    local Pages = Runtime.Pages
    local TabButtons = Runtime.TabButtons
    local myGen = Runtime.Gen

    local TabNames = {"Main", "Farm", "Esp", "Vehicles", "Visual", "Performance", "Misc", "Settings"}
    local ActiveTabPill, TabBtnHolder = UILib.createMainChrome(UI, myGen, 508, 344, 34, #TabNames)
    local switchTab = UILib.createTabPages(UI, Pages, TabButtons, TabNames, TabBtnHolder, ActiveTabPill)
    switchTab("Main")

    local syncHooks = {}
    local function notifySync(key)
        local list = syncHooks[key]
        if list then
            for _, fn in ipairs(list) do
                pcall(fn)
            end
        end
    end
    local function registerSync(key, fn)
        syncHooks[key] = syncHooks[key] or {}
        table.insert(syncHooks[key], fn)
    end

    local orderCounter = 0
    local function nextOrder()
        orderCounter += 1
        return orderCounter
    end

    local function createStatusLabel(parent, text, color, isHeader, fontSize)
        return UILib.new("TextLabel", {
            Size = UDim2.new(1, -4, 0, 15),
            BackgroundTransparency = 1,
            Text = text,
            TextColor3 = color or Theme.Text,
            Font = isHeader and Enum.Font.GothamBold or Enum.Font.GothamMedium,
            TextSize = fontSize or 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            TextWrapped = true,
            AutomaticSize = Enum.AutomaticSize.Y,
            ClipsDescendants = true,
            LayoutOrder = nextOrder(),
            ZIndex = 4,
        }, parent)
    end

    local function createPerfToggle(parent, pageTag, labelText, key, onToggle, descText)
        local ord = nextOrder()
        local hasDesc = (descText ~= nil and descText ~= "")
        local rowH = hasDesc and 36 or 26
        local row = UILib.new("TextButton", {
            Size = UDim2.new(1, -6, 0, rowH),
            BackgroundColor3 = Theme.Card,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            LayoutOrder = ord,
            ZIndex = 4,
        }, parent)
        UILib.corner(row, UDim.new(0, 6))
        local rowRgb = UILib.attachRGBLightning(row, 1.35, 0.36, 0.04, ord * 37, pageTag)
        rowRgb.isActive = (Config[key] == true)

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -54, 0, hasDesc and 17 or rowH),
            Position = UDim2.fromOffset(9, hasDesc and 3 or 0),
            BackgroundTransparency = 1,
            Text = labelText,
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamSemibold,
            TextSize = 9,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 5,
        }, row)
        if hasDesc then
            UILib.new("TextLabel", {
                Size = UDim2.new(1, -54, 0, 13),
                Position = UDim2.fromOffset(9, 19),
                BackgroundTransparency = 1,
                Text = descText,
                TextColor3 = Theme.Muted,
                Font = Enum.Font.GothamMedium,
                TextSize = 8,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 5,
            }, row)
        end

        local pill = UILib.new("Frame", {
            Size = UDim2.fromOffset(34, 16),
            Position = UDim2.new(1, -41, 0.5, -8),
            BackgroundColor3 = Config[key] and Theme.SwitchOn or Theme.SwitchOff,
            BorderSizePixel = 0,
            ZIndex = 5,
        }, row)
        UILib.corner(pill, UDim.new(1, 0))
        local pillRgb = UILib.attachRGBLightning(pill, 1.15, 0.42, 0.0, ord * 53, pageTag)
        pillRgb.isActive = (Config[key] == true)
        local knob = UILib.new("Frame", {
            Size = UDim2.fromOffset(12, 12),
            Position = Config[key] and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2),
            BackgroundColor3 = Theme.Text,
            BorderSizePixel = 0,
            ZIndex = 6,
        }, pill)
        UILib.corner(knob, UDim.new(1, 0))

        local function set(state)
            Config[key] = state
            rowRgb.isActive = state
            pillRgb.isActive = state
            TweenService:Create(pill, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                BackgroundColor3 = state and Theme.SwitchOn or Theme.SwitchOff
            }):Play()
            TweenService:Create(knob, TweenInfo.new(0.20, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Position = state and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2)
            }):Play()
            if onToggle then onToggle(state) end
        end
        row.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            set(not Config[key])
        end)
    end

    local function createPerfNumberInput(parent, labelText, key, minV, maxV, allowInf, onChange)
        local row = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 26),
            BackgroundColor3 = Theme.Card,
            BorderSizePixel = 0,
            LayoutOrder = nextOrder(),
            ZIndex = 4,
        }, parent)
        UILib.corner(row, UDim.new(0, 6))
        UILib.stroke(row, Theme.Stroke, 1, 0.55)
        UILib.new("TextLabel", {
            Size = UDim2.new(1, -104, 1, 0),
            Position = UDim2.fromOffset(9, 0),
            BackgroundTransparency = 1,
            Text = labelText,
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamSemibold,
            TextSize = 9,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 5,
        }, row)
        local initDisp = (Config[key] == M.huge) and "Inf" or tostring(Config[key])
        local input = UILib.new("TextBox", {
            Size = UDim2.fromOffset(90, 18),
            Position = UDim2.new(1, -96, 0.5, -9),
            BackgroundColor3 = Theme.Bg,
            Text = initDisp,
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 9,
            ClearTextOnFocus = false,
            ZIndex = 5,
        }, row)
        UILib.corner(input, UDim.new(0, 5))
        local inStroke = UILib.stroke(input, Theme.Stroke, 1)
        input.Focused:Connect(function()
            TweenService:Create(inStroke, TweenInfo.new(0.15), {Color = Theme.CyberCyan}):Play()
        end)
        input.FocusLost:Connect(function()
            TweenService:Create(inStroke, TweenInfo.new(0.15), {Color = Theme.Stroke}):Play()
            Core.playMeowSFX()
            local parsed = Core.parseSmartInput(input.Text)
            if allowInf and parsed.isInf then
                Config[key] = M.huge
                input.Text = "Inf"
            else
                local n = parsed.num
                if minV ~= nil then n = M.max(minV, n) end
                if maxV ~= nil and not allowInf then n = M.min(maxV, n) end
                Config[key] = n
                if n >= 10000000 then
                    input.Text = Core.fmt(n)
                elseif n % 1 == 0 then
                    input.Text = tostring(M.floor(n))
                else
                    input.Text = M.fmtStr("%.2f", n):gsub("0+$", ""):gsub("%.$", "")
                end
            end
            if onChange then task.spawn(onChange, Config[key], parsed) end
        end)
        return input
    end

    local function addStatusCard(parent, order, title, subtitle, accentCol)
        local card = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 42),
            BackgroundColor3 = Theme.Card,
            BorderSizePixel = 0,
            LayoutOrder = order,
            ZIndex = 4,
        }, parent)
        UILib.corner(card, UDim.new(0, 7))
        UILib.stroke(card, accentCol or Theme.Stroke, 1, 0.4)

        local titleLbl = UILib.new("TextLabel", {
            Size = UDim2.new(1, -18, 0, 17),
            Position = UDim2.fromOffset(9, 4),
            BackgroundTransparency = 1,
            Text = title,
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 5,
        }, card)

        local subLbl = UILib.new("TextLabel", {
            Size = UDim2.new(1, -18, 0, 15),
            Position = UDim2.fromOffset(9, 22),
            BackgroundTransparency = 1,
            Text = subtitle,
            TextColor3 = accentCol or Theme.Muted,
            Font = Enum.Font.GothamMedium,
            TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 5,
        }, card)

        return card, titleLbl, subLbl
    end

    local function addToggleCard(parent, order, title, subtitle, syncKey, getVal, setVal, pageTag, phaseOffset)
        local card = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 44),
            BackgroundColor3 = Theme.Card,
            BorderSizePixel = 0,
            LayoutOrder = order,
            ZIndex = 4,
        }, parent)
        UILib.corner(card, UDim.new(0, 7))
        local rgbItem = UILib.attachRGBLightning(card, 1.35, 0.55, 0.05, phaseOffset or (order * 45), pageTag)

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -90, 0, 16),
            Position = UDim2.fromOffset(9, 5),
            BackgroundTransparency = 1,
            Text = title,
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 5,
        }, card)

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -90, 0, 16),
            Position = UDim2.fromOffset(9, 23),
            BackgroundTransparency = 1,
            Text = subtitle,
            TextColor3 = Theme.Muted,
            Font = Enum.Font.GothamMedium,
            TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 5,
        }, card)

        local pillBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(66, 24),
            Position = UDim2.new(1, -74, 0.5, -12),
            BackgroundColor3 = Theme.SwitchOff,
            Text = "OFF",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 9,
            ZIndex = 6,
        }, card)
        UILib.corner(pillBtn, UDim.new(1, 0))
        UILib.attachPressSpring(pillBtn)

        local function refreshVisual()
            local state = getVal() and true or false
            rgbItem.isActive = state
            pillBtn.Text = state and "ON" or "OFF"
            TweenService:Create(pillBtn, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundColor3 = state and Theme.SwitchOn or Theme.SwitchOff
            }):Play()
        end

        refreshVisual()
        if syncKey then
            registerSync(syncKey, refreshVisual)
        end

        pillBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            setVal(not getVal())
            if syncKey then
                notifySync(syncKey)
            else
                refreshVisual()
            end
        end)

        return card, refreshVisual
    end

    local function addInputCard(parent, order, title, subtitle, syncKey, getText, placeholder, onApply, pageTag, phaseOffset)
        local card = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 44),
            BackgroundColor3 = Theme.Card,
            BorderSizePixel = 0,
            LayoutOrder = order,
            ZIndex = 4,
        }, parent)
        UILib.corner(card, UDim.new(0, 7))
        local rgbItem = UILib.attachRGBLightning(card, 1.35, 0.45, 0.08, phaseOffset or (order * 45), pageTag)
        rgbItem.isActive = true

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -110, 0, 16),
            Position = UDim2.fromOffset(9, 5),
            BackgroundTransparency = 1,
            Text = title,
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 5,
        }, card)

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -110, 0, 16),
            Position = UDim2.fromOffset(9, 23),
            BackgroundTransparency = 1,
            Text = subtitle,
            TextColor3 = Theme.Muted,
            Font = Enum.Font.GothamMedium,
            TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 5,
        }, card)

        local box = UILib.new("TextBox", {
            Size = UDim2.fromOffset(86, 24),
            Position = UDim2.new(1, -94, 0.5, -12),
            BackgroundColor3 = Color3.fromRGB(16, 12, 26),
            Text = getText(),
            PlaceholderText = placeholder or "0 - inf",
            PlaceholderColor3 = Theme.Muted,
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            ClearTextOnFocus = false,
            ZIndex = 6,
        }, card)
        UILib.corner(box, UDim.new(0, 6))
        UILib.stroke(box, Theme.CyberCyan, 1, 0.45)

        local function refreshBox()
            box.Text = getText()
        end
        if syncKey then
            registerSync(syncKey, refreshBox)
        end

        box.FocusLost:Connect(function()
            local okApplied = onApply(box.Text)
            if okApplied then
                Core.playMeowSFX()
                if syncKey then
                    notifySync(syncKey)
                else
                    refreshBox()
                end
            else
                refreshBox()
            end
        end)

        return card, box
    end

    -- Mobile Touch + PC Drag + PC Mouse-Wheel Scroll Slider (0 - 100)
    local function addSliderCard(parent, order, title, subtitle, minVal, maxVal, getVal, setVal, pageTag, phaseOffset)
        local card = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 62),
            BackgroundColor3 = Theme.Card,
            BorderSizePixel = 0,
            LayoutOrder = order,
            Active = true,
            ZIndex = 4,
        }, parent)
        UILib.corner(card, UDim.new(0, 7))
        local rgbItem = UILib.attachRGBLightning(card, 1.35, 0.45, 0.08, phaseOffset or (order * 45), pageTag)
        rgbItem.isActive = true

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -134, 0, 15),
            Position = UDim2.fromOffset(9, 4),
            BackgroundTransparency = 1,
            Text = title,
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 5,
        }, card)

        local valLbl = UILib.new("TextLabel", {
            Size = UDim2.fromOffset(118, 15),
            Position = UDim2.new(1, -126, 0, 4),
            BackgroundTransparency = 1,
            Text = "65% · STICKY",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 9,
            TextXAlignment = Enum.TextXAlignment.Right,
            ZIndex = 5,
        }, card)

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -18, 0, 12),
            Position = UDim2.fromOffset(9, 19),
            BackgroundTransparency = 1,
            Text = subtitle,
            TextColor3 = Theme.Muted,
            Font = Enum.Font.GothamMedium,
            TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 5,
        }, card)

        local minusBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(22, 20),
            Position = UDim2.new(0, 9, 0, 36),
            BackgroundColor3 = Color3.fromRGB(34, 22, 50),
            Text = "-",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 12,
            ZIndex = 6,
        }, card)
        UILib.corner(minusBtn, UDim.new(0, 5))
        UILib.stroke(minusBtn, Theme.Stroke, 1, 0.4)
        UILib.attachPressSpring(minusBtn)

        local plusBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(22, 20),
            Position = UDim2.new(1, -31, 0, 36),
            BackgroundColor3 = Color3.fromRGB(34, 22, 50),
            Text = "+",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 11,
            ZIndex = 6,
        }, card)
        UILib.corner(plusBtn, UDim.new(0, 5))
        UILib.stroke(plusBtn, Theme.Stroke, 1, 0.4)
        UILib.attachPressSpring(plusBtn)

        local hitZone = UILib.new("Frame", {
            Size = UDim2.new(1, -74, 0, 22),
            Position = UDim2.new(0, 37, 0, 35),
            BackgroundTransparency = 1,
            Active = true,
            ZIndex = 6,
        }, card)

        local track = UILib.new("Frame", {
            Size = UDim2.new(1, 0, 0, 8),
            Position = UDim2.new(0, 0, 0.5, -4),
            BackgroundColor3 = Color3.fromRGB(34, 24, 52),
            BorderSizePixel = 0,
            ZIndex = 6,
        }, hitZone)
        UILib.corner(track, UDim.new(1, 0))
        UILib.stroke(track, Theme.Stroke, 1, 0.45)

        local fill = UILib.new("Frame", {
            Size = UDim2.new(0.65, 0, 1, 0),
            BackgroundColor3 = Theme.CyberCyan,
            BorderSizePixel = 0,
            ZIndex = 7,
        }, track)
        UILib.corner(fill, UDim.new(1, 0))
        UILib.gradient(fill, Theme.SakuraPink, Theme.CyberCyan, 0)

        local knob = UILib.new("Frame", {
            Size = UDim2.fromOffset(18, 18),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.65, 0, 0.5, 0),
            BackgroundColor3 = Theme.Text,
            BorderSizePixel = 0,
            ZIndex = 8,
        }, track)
        UILib.corner(knob, UDim.new(1, 0))
        UILib.stroke(knob, Theme.CyberCyan, 1.8, 0.05)

        local function stickTag(v)
            if v <= 0 then return "OFF"
            elseif v < 30 then return "SOFT"
            elseif v < 60 then return "MEDIUM"
            elseif v < 90 then return "STICKY"
            elseif v < 100 then return "VERY STICKY"
            else return "HARD LOCK" end
        end

        local function applySliderVal(v)
            local clamped = M.clamp(M.floor((tonumber(v) or 0) + 0.5), minVal, maxVal)
            setVal(clamped)
            local frac = (clamped - minVal) / M.max(1, maxVal - minVal)
            fill.Size = UDim2.new(frac, 0, 1, 0)
            knob.Position = UDim2.new(frac, 0, 0.5, 0)
            valLbl.Text = M.fmtStr("%d%% · %s", clamped, stickTag(clamped))
            valLbl.TextColor3 = (clamped == 0) and Theme.Muted or ((clamped >= 90) and Theme.SakuraPink or Theme.CyberCyan)
        end

        local function setFromScreenX(screenX)
            local absPos = track.AbsolutePosition.X
            local absW = M.max(1, track.AbsoluteSize.X)
            local frac = M.clamp((screenX - absPos) / absW, 0, 1)
            applySliderVal(minVal + frac * (maxVal - minVal))
        end

        applySliderVal(getVal())

        local dragging = false
        local dragInput = nil
        local function endDrag()
            if not dragging then return end
            dragging = false
            dragInput = nil
            Runtime.Aimbot.sliderDragging = false
            if parent and parent:IsA("ScrollingFrame") then
                parent.ScrollingEnabled = true
            end
        end

        hitZone.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragInput = input
                Runtime.Aimbot.sliderDragging = true
                if parent and parent:IsA("ScrollingFrame") then
                    parent.ScrollingEnabled = false
                end
                setFromScreenX(input.Position.X)
            end
        end)

        card.InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseWheel then
                local delta = (input.Position.Z > 0) and 2 or -2
                applySliderVal((tonumber(getVal()) or 65) + delta)
            end
        end)

        Core.track(UIS.InputChanged:Connect(function(input)
            if not dragging or not card.Parent then return end
            if input == dragInput or input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                setFromScreenX(input.Position.X)
            end
        end))

        Core.track(UIS.InputEnded:Connect(function(input)
            if dragging and (input == dragInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                endDrag()
            end
        end))

        minusBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            applySliderVal((tonumber(getVal()) or 65) - 5)
        end)
        plusBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            applySliderVal((tonumber(getVal()) or 65) + 5)
        end)

        return card, applySliderVal
    end

    -- Main Tab (Blox Fruits Native + Universal Silent Aim, Weapon/Skill Aimbot, 0-100 Stickiness, Easy Target Switcher, FOV, Wallcheck, Wallbang)
    local isBFMain = Core.isBloxFruits()
    local _, _, hookSubLbl = addStatusCard(
        Pages["Main"],
        1,
        isBFMain and "🏴‍☠️ Blox Fruits Native Combat, Silent Aim & Aimbot" or "🎯 Universal Combat, Silent Aim & Aimbot Suite",
        Runtime.HookStatus,
        Theme.CyberCyan
    )
    task.spawn(function()
        task.wait(0.35)
        if hookSubLbl and hookSubLbl.Parent then
            hookSubLbl.Text = Runtime.HookStatus
        end
    end)

    addToggleCard(
        Pages["Main"],
        2,
        isBFMain and "🎯 Silent Aim (Skills Z/X/C/V/F · M1 · Guns · Fruits)" or "🎯 Silent Aim (Universal Raycast · Mouse · FastCast)",
        isBFMain and "Auto-aims Blox Fruits Skills, Fruit/Sword M1, Guns & Mouse.Hit (Press ']' for UI)" or "Works universally on Raycast, Mouse.Hit, Camera Ray & FastCast guns (Press ']' for UI)",
        "sneeky_silent_aim",
        function() return Env.sneeky_silent_aim end,
        function(v)
            Env.sneeky_silent_aim = v
            if v then pcall(enableLegacyRocketMetamethodHook) end
        end,
        "Main",
        25
    )

    -- Universal Gun / Weapon / Fruit / Skill Aimbot directly under Silent Aim
    addToggleCard(
        Pages["Main"],
        3,
        isBFMain and "🔫 Weapon / Skill Aimbot (Blox Fruits Camera Lock)" or "🔫 Gun / Weapon Aimbot (Universal Camera Lock)",
        isBFMain and "Tracks Players, Bosses, NPCs & Sea Beasts for Fruits, Swords & Guns • [T] switches" or "Smooth camera tracking for any gun/weapon on Mobile & PC • Press [T] to switch target",
        "sneeky_aimbot",
        function() return Env.sneeky_aimbot end,
        function(v) Env.sneeky_aimbot = v end,
        "Main",
        55
    )

    addSliderCard(
        Pages["Main"],
        4,
        "🎚️ Aimbot Stickiness (0 - 100)",
        "Drag slider on Mobile/PC or scroll mouse wheel here • 0 = Free, 100 = Hard Lock",
        0,
        100,
        function() return tonumber(Env.sneeky_aimbot_stickiness) or 65 end,
        function(v) Env.sneeky_aimbot_stickiness = v end,
        "Main",
        85
    )

    -- Compact Easy Target Switcher, Aim Part, Activation Mode & Lock Mode Control Card
    do
        local ab = Runtime.Aimbot
        local ctrlCard = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 62),
            BackgroundColor3 = Theme.Card,
            BorderSizePixel = 0,
            LayoutOrder = 5,
            ZIndex = 4,
        }, Pages["Main"])
        UILib.corner(ctrlCard, UDim.new(0, 7))
        UILib.attachRGBLightning(ctrlCard, 1.35, 0.45, 0.08, 115, "Main").isActive = true

        local tgtInfoLbl = UILib.new("TextLabel", {
            Size = UDim2.new(1, -18, 0, 15),
            Position = UDim2.fromOffset(9, 4),
            BackgroundTransparency = 1,
            Text = "🎯 Target: Auto  |  Aim Part: Head  |  Mode: Always",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 9,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 5,
        }, ctrlCard)

        local btnRow = UILib.new("Frame", {
            Size = UDim2.new(1, -16, 0, 26),
            Position = UDim2.fromOffset(8, 28),
            BackgroundTransparency = 1,
            ZIndex = 5,
        }, ctrlCard)
        UILib.new("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 5),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }, btnRow)

        local function makeQuickBtn(ord, wScale, bgCol, txt, onClick)
            local b = UILib.new("TextButton", {
                Size = UDim2.new(wScale, -4, 1, 0),
                BackgroundColor3 = bgCol,
                Text = txt,
                TextColor3 = Theme.Text,
                Font = Enum.Font.GothamBold,
                TextSize = 8,
                LayoutOrder = ord,
                ZIndex = 6,
            }, btnRow)
            UILib.corner(b, UDim.new(0, 6))
            UILib.stroke(b, Theme.Stroke, 1, 0.35)
            UILib.attachPressSpring(b)
            b.MouseButton1Click:Connect(onClick)
            return b
        end

        local swBtn, partBtn, modeBtn, lockBtn
        local function refreshAimbotControls()
            if not (ctrlCard and ctrlCard.Parent) then return end
            local tName = (ab.manualPlr or ab.manualNpc) and ("🔒 " .. tostring(ab.currentName or "Locked")) or tostring(ab.currentName or "Auto")
            local pName = tostring(Env.sneeky_aimbot_part or "Head")
            local mName = tostring(Env.sneeky_aimbot_mode or "Always")
            local lName = tostring(Env.sneeky_aimbot_lock_mode or "Dynamic")
            tgtInfoLbl.Text = M.fmtStr("🎯 Target: %s  |  Part: %s  |  %s (%s)", tName, pName, mName, lName)
            if partBtn then partBtn.Text = "Part: " .. (pName == "HumanoidRootPart" and "Root" or pName) end
            if modeBtn then modeBtn.Text = "Act: " .. mName end
            if lockBtn then
                lockBtn.Text = (lName == "Locked") and "🔒 Locked" or "⚡ Auto"
                lockBtn.BackgroundColor3 = (lName == "Locked") and Theme.SwitchOn or Color3.fromRGB(38, 26, 56)
            end
        end

        swBtn = makeQuickBtn(1, 0.27, Theme.TabPill, "⇄ Switch [T]", function()
            ab.cycleTarget()
            refreshAimbotControls()
        end)
        partBtn = makeQuickBtn(2, 0.25, Color3.fromRGB(38, 26, 56), "Part: Head", function()
            Core.playMeowSFX()
            ab.cyclePart()
            refreshAimbotControls()
        end)
        modeBtn = makeQuickBtn(3, 0.26, Color3.fromRGB(38, 26, 56), "Act: Always", function()
            Core.playMeowSFX()
            ab.cycleMode()
            refreshAimbotControls()
        end)
        lockBtn = makeQuickBtn(4, 0.22, Color3.fromRGB(38, 26, 56), "⚡ Auto", function()
            Core.playMeowSFX()
            ab.toggleLockMode()
            refreshAimbotControls()
        end)

        ab.onTargetChanged = refreshAimbotControls
        refreshAimbotControls()
    end

    addToggleCard(
        Pages["Main"],
        6,
        "📱 Floating Target Switch Button (Mobile / PC)",
        "On-screen draggable pill to swap or unlock targets in 1 tap mid-fight",
        "sneeky_aimbot_floating_switch",
        function() return Env.sneeky_aimbot_floating_switch end,
        function(v) Runtime.Aimbot.setFloatingSwitcher(v) end,
        "Main",
        140
    )

    addToggleCard(
        Pages["Main"],
        7,
        isBFMain and "👥 Marine & Ally Check (Smart Blox Fruits)" or "👥 Team Check (Skip Teammates)",
        isBFMain and "Skips fellow Marines & Allies (Pirates can still PvP non-ally Pirates!)" or "Enable in team shooters (Arsenal/Counter Blox/etc.) • Keep OFF for FFA / War Tycoon",
        "sneeky_teamcheck",
        function() return Env.sneeky_teamcheck end,
        function(v) Env.sneeky_teamcheck = v end,
        "Main",
        165
    )

    addToggleCard(
        Pages["Main"],
        8,
        "⭕ FOV Circle & Tracer (Red / Green)",
        "Green when enemy in FOV (Inf range) • Red when no enemy",
        "sneeky_fov_toggle",
        function() return Env.sneeky_fov_toggle end,
        function(v)
            Env.sneeky_fov_toggle = v
            if Runtime.FovDraw then
                if v then Runtime.FovDraw:start() else Runtime.FovDraw:stop() end
            end
        end,
        "Main",
        190
    )

    addInputCard(
        Pages["Main"],
        9,
        "📏 FOV Radius (0 - inf)",
        "Default 140 — type 0..inf (inf = 360° full-screen targeting)",
        "sneeky_fov_size",
        function() return formatFovValue(Env.sneeky_fov_size) end,
        "140 or inf",
        function(raw)
            local parsed = parseFovInput(raw)
            if parsed ~= nil then
                Env.sneeky_fov_size = parsed
                if Runtime.FovDraw then
                    Runtime.FovDraw:set(parsed)
                end
                return true
            end
            return false
        end,
        "Main",
        215
    )

    addToggleCard(
        Pages["Main"],
        10,
        "🧱 Wallcheck (Cover Detection)",
        "ON: Ignores enemies behind walls (Inf range) • OFF: Locks through walls",
        "sneeky_wallcheck",
        function() return Env.sneeky_wallcheck end,
        function(v) Env.sneeky_wallcheck = v end,
        "Main",
        240
    )

    addToggleCard(
        Pages["Main"],
        11,
        "💥 Wallbang (100% Headshot Anywhere · Ignores Cover)",
        "100% direct Headshot through walls, vehicles, shields & cover",
        "sneeky_wallbang",
        function() return Env.sneeky_wallbang end,
        function(v) Env.sneeky_wallbang = v end,
        "Main",
        265
    )

    if isBFMain then
        -- Blox Fruits Native Main Tab Controls (100% working in Sea 1 / Sea 2 / Sea 3!)
        do
            local BF_TARGET_CYCLE = {"Both", "Players", "NPCs"}
            local filterCard = UILib.new("Frame", {
                Size = UDim2.new(1, -6, 0, 44),
                BackgroundColor3 = Theme.Card,
                BorderSizePixel = 0,
                LayoutOrder = 12,
                ZIndex = 4,
            }, Pages["Main"])
            UILib.corner(filterCard, UDim.new(0, 7))
            UILib.attachRGBLightning(filterCard, 1.35, 0.45, 0.08, 290, "Main").isActive = true

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -116, 0, 16),
                Position = UDim2.fromOffset(9, 5),
                BackgroundTransparency = 1,
                Text = "⚔️ Target Filter (Players / NPCs / Both)",
                TextColor3 = Theme.Text,
                Font = Enum.Font.GothamBold,
                TextSize = 10,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 5,
            }, filterCard)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -116, 0, 16),
                Position = UDim2.fromOffset(9, 23),
                BackgroundTransparency = 1,
                Text = "Switch between PvP Players, Grinding/Boss NPCs, or Both",
                TextColor3 = Theme.Muted,
                Font = Enum.Font.GothamMedium,
                TextSize = 8,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                ZIndex = 5,
            }, filterCard)

            local fBtn = UILib.new("TextButton", {
                Size = UDim2.fromOffset(96, 24),
                Position = UDim2.new(1, -104, 0.5, -12),
                BackgroundColor3 = Theme.TabPill,
                Text = tostring(Env.sneeky_bf_target_type or "Both"),
                TextColor3 = Theme.Text,
                Font = Enum.Font.GothamBold,
                TextSize = 9,
                ZIndex = 6,
            }, filterCard)
            UILib.corner(fBtn, UDim.new(1, 0))
            UILib.attachPressSpring(fBtn)
            fBtn.MouseButton1Click:Connect(function()
                Core.playMeowSFX()
                local cur = tostring(Env.sneeky_bf_target_type or "Both")
                local nxt = 1
                for i, v in ipairs(BF_TARGET_CYCLE) do
                    if v == cur then nxt = (i % #BF_TARGET_CYCLE) + 1; break end
                end
                Env.sneeky_bf_target_type = BF_TARGET_CYCLE[nxt]
                fBtn.Text = Env.sneeky_bf_target_type
                Runtime.Aimbot.clearTarget()
            end)
        end

        addToggleCard(
            Pages["Main"],
            13,
            "🤖 AI Skill Prediction (Z/X/C/V/F + Air/Dash Lead)",
            "Leads moving PvP players, Flash Step, Air Jump, Bosses & Sea Beasts",
            "sneeky_bf_skill_predict",
            function() return Env.sneeky_bf_skill_predict ~= false end,
            function(v) Env.sneeky_bf_skill_predict = v end,
            "Main",
            315
        )

        addToggleCard(
            Pages["Main"],
            14,
            "👑 Priority Lock Bosses & Sea Beasts",
            "Prioritizes Raid Bosses, Sea Beasts, Terror Sharks & Leviathan in FOV",
            "sneeky_bf_lock_bosses",
            function() return Env.sneeky_bf_lock_bosses ~= false end,
            function(v) Env.sneeky_bf_lock_bosses = v end,
            "Main",
            340
        )

        addToggleCard(
            Pages["Main"],
            15,
            "🛡️ Skip Safe Zone & PvP-Disabled Players",
            "Ignores unkillable players in Safe Zones or with PvP OFF",
            "sneeky_bf_safezone_skip",
            function() return Env.sneeky_bf_safezone_skip ~= false end,
            function(v) Env.sneeky_bf_safezone_skip = v end,
            "Main",
            25
        )
    else
        addToggleCard(
            Pages["Main"],
            12,
            "🤖 AI Auto-Aim (100% Guided Missiles + All Turrets)",
            "360° TurnSpeed Boost · Terminal Homing · RocketBulletHit Snap · Direct TurretAim",
            "sneeky_legacy_mm",
            function() return Env.sneeky_legacy_mm end,
            function(v)
                Env.sneeky_legacy_mm = v
                if v then
                    pcall(enableLegacyRocketMetamethodHook)
                else
                    pcall(GunMods.boostGuidedMissileTurnSpeed, nil, false)
                end
            end,
            "Main",
            290
        )

        addToggleCard(
            Pages["Main"],
            13,
            "🚤 Lock Submarines (No Player Inside)",
            "Silent Aim + Auto-Aim detect & lock enemy Submarines (even submerged)",
            "sneeky_lock_submarines",
            function() return Env.sneeky_lock_submarines end,
            function(v) Env.sneeky_lock_submarines = v end,
            "Main",
            315
        )

        addToggleCard(
            Pages["Main"],
            14,
            "✈️ Lock AC-130 Gunship (No Player Inside)",
            "Silent Aim + Auto-Aim detect & lock enemy AC-130 Gunships only",
            "sneeky_lock_ac130",
            function() return Env.sneeky_lock_ac130 end,
            function(v) Env.sneeky_lock_ac130 = v end,
            "Main",
            340
        )

        addToggleCard(
            Pages["Main"],
            15,
            "🛸 Lock Drones / UAVs (All Types)",
            "Silent Aim + Auto-Aim lock enemy Drones, UAVs, Reapers, FPV & Kamikaze drones",
            "sneeky_lock_drones",
            function() return Env.sneeky_lock_drones end,
            function(v) Env.sneeky_lock_drones = v end,
            "Main",
            25
        )
    end

    -- Farm Tab (Cash & Rebirth 1–10 Upgrades ONLY · Auto Base Collector TP · 100% Stop · $500K Auto Rebirth)
    do
        local F = Pages["Farm"]
        local _, farmTitleLbl, farmSubLbl = addStatusCard(
            F,
            1,
            "💰 War Tycoon Auto Farm · Scanning Base...",
            "Base: 0% | Cash: $0 | Rebirths: 0 | Left: 0",
            Theme.Green
        )

        FarmModule.onAutoBuyStopped = function()
            notifySync("AutoBuyUpgrades")
        end

        local function bindFarmTap(btn, cb)
            local lastT = 0
            local function go()
                local now = M.clock()
                if (now - lastT) < 0.22 then return end
                lastT = now
                cb()
            end
            btn.Activated:Connect(go)
            btn.MouseButton1Click:Connect(go)
        end

        addToggleCard(
            F, 2,
            "🏗️ Auto Upgrade Base (Green / Cash / Rebirth 1–10 · 100% Stop)",
            "Buys all green/affordable Cash & Rebirth (1–10) pads • Skips Invite/Spin/Task/Pass",
            "AutoBuyUpgrades",
            function() return Config.AutoBuyUpgrades end,
            function(v)
                Config.AutoBuyUpgrades = v
                if v and not FarmModule.running then FarmModule.start() end
            end,
            "Farm", 25
        )

        addToggleCard(
            F, 3,
            "💵 Auto Collect Base Money (Auto-Claims When Cash Low · No Bunker)",
            "Automatically teleports to main base collector whenever cash isn't enough",
            "AutoCollectCash",
            function() return Config.AutoCollectCash end,
            function(v)
                Config.AutoCollectCash = v
                if v and not FarmModule.running then FarmModule.start() end
            end,
            "Farm", 75
        )

        addToggleCard(
            F, 4,
            "🔁 Auto Rebirth (Auto-Pay $500K at 100% Base)",
            "Automatically rebirths when base hits 100% and you have $500K cash",
            "AutoRebirth",
            function() return Config.AutoRebirth end,
            function(v)
                Config.AutoRebirth = v
                if v and not FarmModule.running then FarmModule.start() end
            end,
            "Farm", 125
        )

        addToggleCard(
            F, 5,
            "↩️ Return to Previous Position After TP Collect / Upgrade",
            "Automatically snaps back to where you were standing after teleporting",
            "AutoBuyReturnPos",
            function() return Config.AutoBuyReturnPos end,
            function(v) Config.AutoBuyReturnPos = v end,
            "Farm", 175
        )

        local actRow = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 28),
            BackgroundTransparency = 1,
            LayoutOrder = 6,
            ZIndex = 4,
        }, F)
        local TpCollectBtn = UILib.new("TextButton", {
            Size = UDim2.new(0.5, -3, 1, 0),
            Position = UDim2.fromOffset(0, 0),
            BackgroundColor3 = Color3.fromRGB(24, 62, 48),
            Text = "📍 TP Collect Base Cash",
            TextColor3 = Theme.Green,
            Font = Enum.Font.GothamBold,
            TextSize = 9,
            ZIndex = 5,
        }, actRow)
        UILib.corner(TpCollectBtn, UDim.new(0, 6))
        UILib.stroke(TpCollectBtn, Theme.Green, 1, 0.35)
        UILib.attachPressSpring(TpCollectBtn)

        local RebirthNowBtn = UILib.new("TextButton", {
            Size = UDim2.new(0.5, -3, 1, 0),
            Position = UDim2.new(0.5, 3, 0, 0),
            BackgroundColor3 = Color3.fromRGB(64, 24, 68),
            Text = "🔁 Rebirth Now ($500K)",
            TextColor3 = Theme.SakuraSoft,
            Font = Enum.Font.GothamBold,
            TextSize = 9,
            ZIndex = 5,
        }, actRow)
        UILib.corner(RebirthNowBtn, UDim.new(0, 6))
        UILib.stroke(RebirthNowBtn, Theme.SakuraPink, 1, 0.35)
        UILib.attachPressSpring(RebirthNowBtn)

        bindFarmTap(TpCollectBtn, function()
            Core.playMeowSFX()
            TpCollectBtn.Text = "⏳ Teleporting..."
            task.spawn(function()
                FarmModule.collectMoneyOnce(true)
                if TpCollectBtn and TpCollectBtn.Parent then
                    TpCollectBtn.Text = "✅ Claimed!"
                    task.delay(0.9, function()
                        if TpCollectBtn and TpCollectBtn.Parent then TpCollectBtn.Text = "📍 TP Collect Base Cash" end
                    end)
                end
            end)
        end)

        bindFarmTap(RebirthNowBtn, function()
            Core.playMeowSFX()
            RebirthNowBtn.Text = "⏳ Rebirthing..."
            task.spawn(function()
                local okR = FarmModule.tryRebirth(true)
                if RebirthNowBtn and RebirthNowBtn.Parent then
                    RebirthNowBtn.Text = okR and "✅ Sent!" or "❌ Need $500K"
                    task.delay(1.2, function()
                        if RebirthNowBtn and RebirthNowBtn.Parent then RebirthNowBtn.Text = "🔁 Rebirth Now ($500K)" end
                    end)
                end
            end)
        end)

        -- Lightweight Farm tab live status refresh (runs ONLY when Farm tab is visible!)
        task.spawn(function()
            while Config.Active and myGen == Runtime.Gen and UI.Main and UI.Main.Parent do
                if UI.Main.Visible and not Config.Minimized and Runtime.activeTabName == "Farm" then
                    local tyc = FarmModule.getMyTycoon()
                    local cash, reb, uncol = FarmModule.getPlayerStats(tyc)
                    local rebTag = (reb >= 10) and M.fmtStr("%d [MAX 10+]", reb) or M.fmtStr("%d/10", reb)
                    local nextTag = FarmModule.cachedNextPrice and ("$" .. Core.fmtCompact(FarmModule.cachedNextPrice)) or "None"
                    if farmTitleLbl and farmTitleLbl.Parent then
                        farmTitleLbl.Text = M.fmtStr("💰 %s (%d%%) | Bought: %d | Reb+: %d | %s",
                            FarmModule.tycoonName, FarmModule.cachedCompletion, FarmModule.boughtCnt, FarmModule.rebirthCnt, FarmModule.lastAction)
                    end
                    if farmSubLbl and farmSubLbl.Parent then
                        farmSubLbl.Text = M.fmtStr("Cash: $%s | Uncol: $%s | Reb: %s | Left: %d | Next: %s",
                            Core.fmtCompact(cash), Core.fmtCompact(uncol), rebTag, FarmModule.cachedRemaining, nextTag)
                    end
                    task.wait(0.70)
                else
                    task.wait(1.2)
                end
            end
        end)
    end

    -- Esp Tab (Player ESP + Kill-Cam Full-Vehicle Highlight ESP)
    addStatusCard(
        Pages["Esp"],
        1,
        "👁️ Player & Vehicle ESP Suite",
        "Players (Name/HP/Studs) • Full-Body Kill-Cam Highlight for All Vehicles",
        Theme.CyberCyan
    )

    addToggleCard(
        Pages["Esp"],
        2,
        "👁️ Player ESP (Name | Health | Studs)",
        "Shows Name, Health, Studs (Inf Range + Stream-Proof)",
        "sneeky_esp",
        function() return Env.sneeky_esp end,
        function(v) Env.sneeky_esp = v end,
        "Esp",
        40
    )

    addToggleCard(
        Pages["Esp"],
        3,
        "🚁 Vehicle ESP (Sub/Plane/Jet/Ship/Tank/Heli/Car)",
        "Full-vehicle AlwaysOnTop Highlight (game kill-cam style, no name labels)",
        "sneeky_vehicle_esp",
        function() return Env.sneeky_vehicle_esp end,
        function(v) Env.sneeky_vehicle_esp = v end,
        "Esp",
        85
    )

    addToggleCard(
        Pages["Esp"],
        4,
        "🎨 Vehicle ESP Category Colors",
        "OFF: Kill-Cam Red (game style) • ON: Color per Sub/Ship/Plane/Heli/Tank",
        "sneeky_vehicle_esp_cat_colors",
        function() return Env.sneeky_vehicle_esp_cat_colors end,
        function(v) Env.sneeky_vehicle_esp_cat_colors = v end,
        "Esp",
        130
    )

    addToggleCard(
        Pages["Esp"],
        5,
        "🛡️ Skip Own Occupied Vehicle",
        "Hides highlight on the vehicle you are currently driving/piloting",
        "VehicleESPSkipOwn",
        function() return Config.VehicleESPSkipOwn end,
        function(v) Config.VehicleESPSkipOwn = v end,
        "Esp",
        175
    )

    local EspRefreshBtn = UILib.new("TextButton", {
        Size = UDim2.new(1, -6, 0, 30),
        BackgroundColor3 = Color3.fromRGB(36, 24, 54),
        Text = "🔄 Refresh Entire ESP (Rebuild Players & All Vehicles)",
        TextColor3 = Theme.CyberCyan,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        LayoutOrder = 6,
        ZIndex = 4,
    }, Pages["Esp"])
    UILib.corner(EspRefreshBtn, UDim.new(0, 7))
    UILib.stroke(EspRefreshBtn, Theme.CyberCyan, 1)
    UILib.attachPressSpring(EspRefreshBtn)

    EspRefreshBtn.MouseButton1Click:Connect(function()
        Core.playMeowSFX()
        ESPModule.refresh()
        VehicleESPModule.refresh()
        EspRefreshBtn.Text = "✅ Player & Vehicle ESP Rebuilt!"
        task.delay(0.9, function()
            if EspRefreshBtn and EspRefreshBtn.Parent then
                EspRefreshBtn.Text = "🔄 Refresh Entire ESP (Rebuild Players & All Vehicles)"
            end
        end)
    end)

    -- Vehicles Tab (Clean: Fire Rate, Bullet Speed, C-RAM Support, Revert & Bulletproof Dump)
    do
        local G = Pages["Vehicles"]
        addStatusCard(
            G,
            1,
            "🚜 Vehicles, Tanks, Helis, Planes, Ships, Subs & C-RAM",
            "Server-Valid Fire Rate · Bullet Speed (1.18x) · AI Ballistic Auto-Aim",
            Theme.CyberCyan
        )

        local function bindTap(btn, cb)
            local lastTap = 0
            local function fire()
                local now = M.clock()
                if (now - lastTap) < 0.22 then return end
                lastTap = now
                cb()
            end
            btn.Activated:Connect(fire)
            btn.MouseButton1Click:Connect(fire)
        end

        -- Full-Screen High-ZIndex Dump Modal parented to UI.GUI (NEVER clipped or blocked on Mobile/PC!)
        local DumpModal = UILib.new("Frame", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = Color3.fromRGB(6, 4, 12),
            BackgroundTransparency = 0.22,
            Visible = false,
            Active = true,
            ZIndex = 100,
        }, UI.GUI)

        local DumpCard = UILib.new("Frame", {
            Size = UDim2.fromOffset(456, 316),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Theme.BgGlass,
            BorderSizePixel = 0,
            Active = true,
            ZIndex = 101,
        }, DumpModal)
        UILib.corner(DumpCard, UDim.new(0, 11))
        UILib.stroke(DumpCard, Theme.CyberCyan, 1.8)
        UILib.new("UIScale", {Scale = UI.BaseWindowScale or 1}, DumpCard)

        local DumpTitle = UILib.new("TextLabel", {
            Size = UDim2.new(1, -240, 0, 24),
            Position = UDim2.fromOffset(10, 7),
            BackgroundTransparency = 1,
            Text = "📋 Vehicle & C-RAM Dump v30",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 9,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 102,
        }, DumpCard)

        local DumpOneLineBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(66, 24),
            Position = UDim2.new(1, -228, 0, 7),
            BackgroundColor3 = Color3.fromRGB(54, 28, 66),
            Text = "📄 1-Line",
            TextColor3 = Theme.SakuraSoft,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            ZIndex = 102,
        }, DumpCard)
        UILib.corner(DumpOneLineBtn, UDim.new(0, 6))
        UILib.stroke(DumpOneLineBtn, Theme.SakuraPink, 1)

        local DumpCopyBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(66, 24),
            Position = UDim2.new(1, -158, 0, 7),
            BackgroundColor3 = Color3.fromRGB(36, 24, 54),
            Text = "📋 Full",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            ZIndex = 102,
        }, DumpCard)
        UILib.corner(DumpCopyBtn, UDim.new(0, 6))
        UILib.stroke(DumpCopyBtn, Theme.CyberCyan, 1)

        local DumpSaveBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(50, 24),
            Position = UDim2.new(1, -88, 0, 7),
            BackgroundColor3 = Color3.fromRGB(28, 48, 56),
            Text = "💾 File",
            TextColor3 = Theme.Green,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            ZIndex = 102,
        }, DumpCard)
        UILib.corner(DumpSaveBtn, UDim.new(0, 6))
        UILib.stroke(DumpSaveBtn, Theme.Green, 1, 0.35)

        local DumpCloseBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(26, 24),
            Position = UDim2.new(1, -34, 0, 7),
            BackgroundColor3 = Theme.Red,
            Text = "X",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            ZIndex = 102,
        }, DumpCard)
        UILib.corner(DumpCloseBtn, UDim.new(0, 6))

        local DumpScroll = UILib.new("ScrollingFrame", {
            Size = UDim2.new(1, -16, 1, -44),
            Position = UDim2.fromOffset(8, 36),
            BackgroundColor3 = Color3.fromRGB(12, 9, 20),
            BorderSizePixel = 0,
            ScrollBarThickness = 4,
            ScrollBarImageColor3 = Theme.SakuraPink,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(),
            ZIndex = 102,
        }, DumpCard)
        UILib.corner(DumpScroll, UDim.new(0, 6))
        UILib.stroke(DumpScroll, Theme.Stroke, 1)

        local DumpBox = UILib.new("TextBox", {
            Size = UDim2.new(1, -10, 0, 240),
            Position = UDim2.fromOffset(5, 5),
            BackgroundTransparency = 1,
            Text = "",
            TextColor3 = Theme.Text,
            Font = Enum.Font.Code,
            TextSize = 9,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            TextWrapped = true,
            MultiLine = true,
            TextEditable = true,
            ClearTextOnFocus = false,
            AutomaticSize = Enum.AutomaticSize.Y,
            ZIndex = 103,
        }, DumpScroll)

        local lastDumpText, lastCompactText, showingOneLine = "", "", false
        DumpBox.FocusLost:Connect(function()
            local expected = showingOneLine and lastCompactText or lastDumpText
            if expected ~= "" and DumpBox.Text ~= expected then
                DumpBox.Text = expected
            end
        end)

        bindTap(DumpOneLineBtn, function()
            Core.playMeowSFX()
            showingOneLine = true
            local srcTxt = (lastCompactText ~= "") and lastCompactText or lastDumpText
            local okC, verC = GunMods.tryCopyToClipboard(srcTxt, true)
            DumpBox.Text = srcTxt
            DumpOneLineBtn.Text = okC and (verC and "✅ Verified" or "✅ Copied") or "⚠️ Select"
            DumpTitle.Text = okC and "✅ 1-Line Copied! Paste in chat." or "Tap text -> Select All -> Copy"
            task.delay(1.4, function()
                if DumpOneLineBtn and DumpOneLineBtn.Parent then DumpOneLineBtn.Text = "📄 1-Line" end
            end)
        end)
        bindTap(DumpCopyBtn, function()
            Core.playMeowSFX()
            showingOneLine = false
            local okC, verC, usedOne = GunMods.tryCopyToClipboard(lastDumpText, false)
            DumpBox.Text = lastDumpText
            DumpCopyBtn.Text = okC and (verC and "✅ Verified" or "✅ Copied") or "⚠️ Select"
            if okC then
                DumpTitle.Text = usedOne and "✅ Copied (1-Line Safe)!" or "✅ Full Dump Copied!"
            else
                DumpTitle.Text = "Tap text -> Select All -> Copy"
            end
            task.delay(1.4, function()
                if DumpCopyBtn and DumpCopyBtn.Parent then DumpCopyBtn.Text = "📋 Full" end
            end)
        end)
        bindTap(DumpSaveBtn, function()
            Core.playMeowSFX()
            local saved = false
            if type(writefile) == "function" then
                saved = pcall(writefile, "yui_wt_dump.txt", lastDumpText)
            end
            DumpSaveBtn.Text = saved and "✅ Saved" or "❌ N/A"
            DumpTitle.Text = saved and "💾 Saved workspace/yui_wt_dump.txt!" or "⚠️ writefile unavailable"
            task.delay(1.4, function()
                if DumpSaveBtn and DumpSaveBtn.Parent then DumpSaveBtn.Text = "💾 File" end
            end)
        end)
        bindTap(DumpCloseBtn, function()
            Core.playMeowSFX()
            DumpModal.Visible = false
        end)

        local DumpBtn = UILib.new("TextButton", {
            Size = UDim2.new(1, -6, 0, 30),
            BackgroundColor3 = Color3.fromRGB(36, 24, 54),
            Text = "📋 Open Live Vehicle / C-RAM / Remote Dump",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            LayoutOrder = 2,
            ZIndex = 6,
        }, G)
        UILib.corner(DumpBtn, UDim.new(0, 7))
        UILib.stroke(DumpBtn, Theme.CyberCyan, 1)
        UILib.attachPressSpring(DumpBtn)
        bindTap(DumpBtn, function()
            Core.playMeowSFX()
            showingOneLine = false
            DumpTitle.Text = "⏳ Scanning Vehicle, C-RAM & Remotes..."
            DumpBox.Text = "Scanning current vehicle, C-RAM & recent combat remotes..."
            DumpScroll.CanvasPosition = Vector2.new(0, 0)
            DumpModal.Visible = true
            task.spawn(function()
                local okD, dumpTxt, compactTxt, copied, verified, usedOne, saved = pcall(GunMods.buildDiagnosticDump)
                if not (DumpBox and DumpBox.Parent) then return end
                if okD and type(dumpTxt) == "string" then
                    lastDumpText = dumpTxt
                    lastCompactText = compactTxt or dumpTxt
                    DumpBox.Text = dumpTxt
                    DumpScroll.CanvasPosition = Vector2.new(0, 0)
                    if copied then
                        DumpTitle.Text = usedOne and "✅ Copied (1-Line Safe)! Paste now"
                            or (verified and "✅ Verified Copied! Paste now" or "✅ Copied! (Or tap text to copy)")
                    elseif saved then
                        DumpTitle.Text = "💾 Saved yui_wt_dump.txt · Tap text to copy"
                    else
                        DumpTitle.Text = "Tap text -> Select All -> Copy (or 📄 1-Line)"
                    end
                else
                    lastDumpText = "Dump Error: " .. tostring(dumpTxt)
                    lastCompactText = lastDumpText
                    DumpBox.Text = lastDumpText
                    DumpTitle.Text = "⚠️ Dump Error"
                end
            end)
        end)

        addToggleCard(
            G, 3,
            "🔥 Vehicle & C-RAM Fire Rate + Laser Spread (100% Real Dmg)",
            "1.20x BMPT/Explosive · 1.25x CRAM · 2.2x MGs · Skips Stryker & 100mm/120mm+ cannons",
            "GunFireRateEnabled",
            function() return Config.GunFireRateEnabled end,
            function(v)
                Config.GunFireRateEnabled = v
                if v then task.spawn(GunMods.applyAll) else task.spawn(GunMods.restoreCategory, "firerate") end
            end,
            "Vehicles", 45
        )
        addInputCard(
            G, 4,
            "⚡ Fire Rate Target RPM (0 - inf | Default: 2400)",
            "Auto-calibrated for 100% real damage · Stryker M-SHORAD fire rate is never touched",
            "GunFireRateValue",
            function() return formatFovValue(Config.GunFireRateValue) end,
            "2400 or inf",
            function(raw)
                local parsed = parseFovInput(raw)
                if parsed ~= nil then
                    Config.GunFireRateValue = parsed
                    if Config.GunFireRateEnabled then task.spawn(GunMods.applyAll) end
                    return true
                end
                return false
            end,
            "Vehicles", 85
        )

        local RevertBtn = UILib.new("TextButton", {
            Size = UDim2.new(1, -6, 0, 28),
            BackgroundColor3 = Color3.fromRGB(72, 24, 46),
            Text = "↩️ Revert All Vehicle & C-RAM Mods to Stock",
            TextColor3 = Theme.SakuraSoft,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            LayoutOrder = 5,
            ZIndex = 4,
        }, G)
        UILib.corner(RevertBtn, UDim.new(0, 7))
        UILib.stroke(RevertBtn, Theme.SakuraPink, 1)
        UILib.attachPressSpring(RevertBtn)
        bindTap(RevertBtn, function()
            Core.playMeowSFX()
            Config.GunFireRateEnabled = false
            notifySync("GunFireRateEnabled")
            task.spawn(GunMods.restoreAll)
            RevertBtn.Text = "✅ All Vehicle & C-RAM Stats Restored!"
            task.delay(1.2, function()
                if RevertBtn and RevertBtn.Parent then
                    RevertBtn.Text = "↩️ Revert All Vehicle & C-RAM Mods to Stock"
                end
            end)
        end)
    end

    -- Visual Tab (Korblox Right Leg & Headless Head Only)
    createStatusLabel(Pages["Visual"], "Client Avatar Visuals (Korblox & Headless)", Theme.CyberCyan, false, 9)
    createPerfToggle(Pages["Visual"], "Visual", "Korblox Right Leg", "KorbloxRight", function(on)
        if on then
            if Player.Character then Visuals.applyKorblox(Player.Character) end
        else
            Visuals.removeKorblox(Player.Character)
        end
    end)
    createPerfToggle(Pages["Visual"], "Visual", "Headless Head", "Headless", function(on)
        if on then
            if Player.Character then Visuals.applyHeadless(Player.Character) end
        else
            if Player.Character then Visuals.removeHeadless(Player.Character) end
        end
    end)

    -- Performance Tab (All controls & live telemetry from Perf Stats)
    do
        local P = Pages["Performance"]
        UI.miscFpsLine  = createStatusLabel(P, "FPS: 60 (1% Low: 60 · Peak: 60) | Jump: 1x (+0 FPS)", Theme.Green, true, 9)
        UI.miscPingLine = createStatusLabel(P, "Ping: 0 ms (±0 ms) | Frame: 16.6 ms | Drops: 0", Theme.Text, false, 9)
        UI.miscNetLine  = createStatusLabel(P, "Net I/O: ↓ 0.0 KB/s · ↑ 0.0 KB/s | Status: OPTIMAL", Theme.CyberCyan, false, 9)
        UI.miscMemLine  = createStatusLabel(P, "Memory: -- MB Total | Lua Heap: -- MB | GC: +0 KB", Theme.Text, false, 9)
        UI.miscHwLine   = createStatusLabel(P, "Slice: 0.1ms / 1.6ms | Cycle: 100% (2W) | Cap: 120 | AI: Zero-Freeze", Theme.Yellow, false, 8)

        local actRow = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 22),
            BackgroundTransparency = 1,
            LayoutOrder = nextOrder(),
            ZIndex = 4,
        }, P)
        local purgeBtn = UILib.new("TextButton", {
            Size = UDim2.new(0.5, -3, 1, 0),
            Position = UDim2.fromOffset(0, 0),
            BackgroundColor3 = Color3.fromRGB(46, 26, 72),
            Text = "🧹 Purge Lua Memory",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            ZIndex = 5,
        }, actRow)
        UILib.corner(purgeBtn, UDim.new(0, 5))
        UILib.stroke(purgeBtn, Theme.CyberCyan, 1, 0.45)
        UILib.attachPressSpring(purgeBtn)

        local rstBtn = UILib.new("TextButton", {
            Size = UDim2.new(0.5, -3, 1, 0),
            Position = UDim2.new(0.5, 3, 0, 0),
            BackgroundColor3 = Color3.fromRGB(58, 26, 48),
            Text = "🔄 Reset Perf Stats",
            TextColor3 = Theme.SakuraSoft,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            ZIndex = 5,
        }, actRow)
        UILib.corner(rstBtn, UDim.new(0, 5))
        UILib.stroke(rstBtn, Theme.SakuraPink, 1, 0.45)
        UILib.attachPressSpring(rstBtn)

        local function bindPerfTap(btn, cb)
            local lastT = 0
            local function go()
                local now = M.clock()
                if (now - lastT) < 0.22 then return end
                lastT = now
                cb()
            end
            btn.Activated:Connect(go)
            btn.MouseButton1Click:Connect(go)
        end
        bindPerfTap(purgeBtn, function()
            Core.playMeowSFX()
            local n = Perf.purgeMemory()
            purgeBtn.Text = M.fmtStr("✅ Purged (%d)", n or 0)
            task.delay(1.1, function()
                if purgeBtn and purgeBtn.Parent then purgeBtn.Text = "🧹 Purge Lua Memory" end
            end)
        end)
        bindPerfTap(rstBtn, function()
            Core.playMeowSFX()
            Perf.resetBaseline()
            rstBtn.Text = "✅ Stats Reset!"
            task.delay(1.0, function()
                if rstBtn and rstBtn.Parent then rstBtn.Text = "🔄 Reset Perf Stats" end
            end)
        end)

        createPerfToggle(P, "Performance", "📊 Live Floating Perf HUD (Draggable Mini Bar)", "PerfOverlay", Perf.setPerfOverlay,
            "shows live FPS, 1% Low, Frame ms, Ping, Mem & AI state even with Hub closed")
        createPerfToggle(P, "Performance", "⚡ Zero-Freeze Script Optimizer (Auto Anti-Lag)", "ScriptZeroLag", Perf.setScriptZeroLag,
            "hard frame-slice guard + pauses heavy UI VFX & background scans under load")
        createPerfToggle(P, "Performance", "🧠 AI Performance Mode v4 (Adaptive Neural Governor)", "AIPerfMode", Perf.setAIPerfMode,
            "Luau-native 6-stage governor: turbo-max, frame-guard, cache-trim, net-focus (zero gfx loss)")
        createPerfToggle(P, "Performance", "🥔 Universal Potato Graphics (Max FPS · Reversible)", "FPSBoost", Perf.setFPSBoost,
            "Level01 quality + strips textures/shadows/VFX/clouds; restores original GFX when OFF")
        createPerfToggle(P, "Performance", "🖥️ Disable 3D Rendering (OLED Black Battery Saver)", "Disable3DRender", Perf.setDisable3DRender,
            "pure pitch-black screen + 3D off for max AFK FPS & battery health")
        createPerfToggle(P, "Performance", "🌫️ Remove Fog & Atmosphere", "RemoveFog", Perf.setRemoveFog)
        createPerfToggle(P, "Performance", "📡 Ping Booster (Replication Focus & 0ms Lag)", "PingBoost", Perf.setPingBoost)
        createPerfNumberInput(P, "FPS Cap (0 = Unlocked | Max: 1000)", "FPSCap", 0, 1000, false, function(v)
            Perf.applyFPSCap(v, false)
        end)
        createPerfNumberInput(P, "Cycle Jump / FPS Jump (1x - 100x Real Uncap)", "CycleJump", 1, 100, false, Perf.applyCycleSettings)
        createPerfNumberInput(P, "Cycle Rate (CPU Slice & Workers: 50% - 1000%)", "CycleRate", 50, 1000, false, Perf.applyCycleSettings)
    end

    -- Misc Tab (Fly, Walk Speed & Walk on Water)
    do
        local P = Pages["Misc"]
        createStatusLabel(P, "Character Physics & Movement Overrides", Theme.CyberCyan, false, 9)
        createPerfToggle(P, "Misc", "🛡️ No Fall Damage (Always ON)", "NoFallDamage", function(on)
            if on then pcall(enableLegacyRocketMetamethodHook) end
        end, "blocks fall-damage remotes & cushions high-speed falls automatically")
        createPerfToggle(P, "Misc", "🕊️ Fly + NoClip (3D Camera Flight · Space/Shift)", "FlyEnabled", function(on)
            if not on then CharPhysics.destroyFly() end
        end, "smooth zero-fling 3D flight with automatic wall/floor noclip")
        createPerfNumberInput(P, "Fly Speed (0 to Inf | Default: 80)", "FlySpeed", 0, nil, true)
        createPerfToggle(P, "Misc", "Walk Speed (Persistent · Works With Shift/Run & Jump)", "WalkSpeedEnabled", function()
            CharPhysics.applyWalkSpeed()
        end)
        createPerfNumberInput(P, "Walk Speed Value (0 to Inf | Default: 100)", "WalkSpeedValue", 0, nil, true, function()
            if Config.WalkSpeedEnabled then CharPhysics.applyWalkSpeed() end
        end)
        createPerfToggle(P, "Misc", "Walk on Water (Terrain & Ocean Surface)", "WalkOnWater", CharPhysics.setWalkOnWater)
    end

    -- Settings Tab (UI Lifecycle Controls: Integrated Refresh + Rescan Restart, Kill Switch)
    addStatusCard(
        Pages["Settings"],
        1,
        "🛡️ AI Game & Staff Scanner",
        M.fmtStr("Game: %s  |  Players: %d  |  VM: %s", GameInfo.gameName, #Players:GetPlayers(), Core.ExecutorName),
        Theme.CyberCyan
    )

    local RefreshBtn = UILib.new("TextButton", {
        Size = UDim2.new(1, -6, 0, 30),
        BackgroundColor3 = Color3.fromRGB(48, 28, 74),
        Text = "🔄 Refresh & Rescan Script (Full Error Recovery Restart)",
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        LayoutOrder = 4,
        ZIndex = 4,
    }, Pages["Settings"])
    UILib.corner(RefreshBtn, UDim.new(0, 7))
    UILib.stroke(RefreshBtn, Theme.SakuraPink, 1)
    UILib.attachPressSpring(RefreshBtn)

    do
        local realName = (Player.DisplayName and Player.DisplayName ~= "") and Player.DisplayName or Player.Name
        local drawerOpen = false
        local HideBtn = UILib.new("TextButton", {
            Size = UDim2.new(1, -6, 0, 28),
            BackgroundColor3 = Theme.Card,
            Text = Config.HideNameEnabled and ("🎭 Hide Name: " .. Config.HideNameAlias .. "  v") or "🎭 Hide Name: OFF (Click to Choose)  v",
            TextColor3 = Config.HideNameEnabled and Theme.SakuraPink or Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            LayoutOrder = 2,
            ZIndex = 4,
        }, Pages["Settings"])
        UILib.corner(HideBtn, UDim.new(0, 7))
        local hideRgb = UILib.attachRGBLightning(HideBtn, 1.35, 0.36, 0.04, 180, "Settings")
        hideRgb.isActive = (Config.HideNameEnabled == true)
        UILib.attachPressSpring(HideBtn)

        local Drawer = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 28),
            BackgroundColor3 = Theme.BgGlass,
            BorderSizePixel = 0,
            Visible = false,
            LayoutOrder = 3,
            ZIndex = 4,
        }, Pages["Settings"])
        UILib.corner(Drawer, UDim.new(0, 6))
        UILib.stroke(Drawer, Theme.SakuraPink, 1, 0.45)
        UILib.new("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 4),
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
        }, Drawer)
        UILib.new("UIPadding", {PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}, Drawer)

        local BtnEn = UILib.new("TextButton", {
            Size = UDim2.new(0.32, -2, 0, 20),
            BackgroundColor3 = Color3.fromRGB(48, 28, 74),
            Text = "ANONYMOUS",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            ZIndex = 5,
        }, Drawer)
        UILib.corner(BtnEn, UDim.new(0, 5))
        UILib.attachPressSpring(BtnEn)

        local BtnJp = UILib.new("TextButton", {
            Size = UDim2.new(0.32, -2, 0, 20),
            BackgroundColor3 = Color3.fromRGB(48, 28, 74),
            Text = "アノニマス",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            ZIndex = 5,
        }, Drawer)
        UILib.corner(BtnJp, UDim.new(0, 5))
        UILib.attachPressSpring(BtnJp)

        local BtnReal = UILib.new("TextButton", {
            Size = UDim2.new(0.36, -2, 0, 20),
            BackgroundColor3 = Color3.fromRGB(28, 52, 64),
            Text = realName,
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 5,
        }, Drawer)
        BtnReal:SetAttribute("YuiKeepRealName", true)
        UILib.corner(BtnReal, UDim.new(0, 5))
        UILib.attachPressSpring(BtnReal)

        local function refreshHideUi()
            hideRgb.isActive = (Config.HideNameEnabled == true)
            if Config.HideNameEnabled then
                HideBtn.Text = M.fmtStr("🎭 Hide Name: %s  %s", Config.HideNameAlias, drawerOpen and "^" or "v")
                HideBtn.TextColor3 = Theme.SakuraPink
                BtnEn.BackgroundColor3 = (Config.HideNameAlias == "ANONYMOUS") and Theme.TabPill or Color3.fromRGB(48, 28, 74)
                BtnJp.BackgroundColor3 = (Config.HideNameAlias == "アノニマス") and Theme.TabPill or Color3.fromRGB(48, 28, 74)
                BtnReal.BackgroundColor3 = Color3.fromRGB(28, 52, 64)
            else
                HideBtn.Text = M.fmtStr("🎭 Hide Name: %s (Original)  %s", realName, drawerOpen and "^" or "v")
                HideBtn.TextColor3 = Theme.Text
                BtnEn.BackgroundColor3 = Color3.fromRGB(48, 28, 74)
                BtnJp.BackgroundColor3 = Color3.fromRGB(48, 28, 74)
                BtnReal.BackgroundColor3 = Theme.TabPill
            end
        end
        HideBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            drawerOpen = not drawerOpen
            Drawer.Visible = drawerOpen
            refreshHideUi()
        end)
        BtnEn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            Config.HideNameEnabled = true
            Config.HideNameAlias = "ANONYMOUS"
            refreshHideUi()
            Visuals.refreshHideNames()
        end)
        BtnJp.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            Config.HideNameEnabled = true
            Config.HideNameAlias = "アノニマス"
            refreshHideUi()
            Visuals.refreshHideNames()
        end)
        BtnReal.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            Config.HideNameEnabled = false
            Visuals.restoreHiddenNames()
            refreshHideUi()
        end)
    end

    local function bindSetTap(btn, cb)
        local lastT = 0
        local function go()
            local now = M.clock()
            if (now - lastT) < 0.25 then return end
            lastT = now
            cb()
        end
        btn.Activated:Connect(go)
        btn.MouseButton1Click:Connect(go)
    end

    local RejoinBtn = UILib.new("TextButton", {
        Size = UDim2.new(1, -6, 0, 30),
        BackgroundColor3 = Color3.fromRGB(32, 46, 68),
        Text = "🔁 Rejoin Same Server (Exact JobId)",
        TextColor3 = Theme.CyberCyan,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        LayoutOrder = 5,
        ZIndex = 4,
    }, Pages["Settings"])
    UILib.corner(RejoinBtn, UDim.new(0, 7))
    UILib.stroke(RejoinBtn, Theme.CyberCyan, 1)
    UILib.attachPressSpring(RejoinBtn)
    bindSetTap(RejoinBtn, function()
        Core.playMeowSFX()
        RejoinBtn.Text = "⏳ Rejoining Same Server..."
        pcall(function()
            if #Players:GetPlayers() <= 1 then
                Services.TeleportService:Teleport(game.PlaceId, Player)
            else
                Services.TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, Player)
            end
        end)
    end)

    -- Smart Server Hop (Random Active / Low-Pop / High-Pop + Auto-Retry on Teleport Failure)
    do
        Env.__YUI_HOPPED_JOBS = Env.__YUI_HOPPED_JOBS or {}
        Env.__YUI_HOPPED_JOBS[tostring(game.JobId)] = true
        local hopping = false
        local hopDrawerOpen = false
        local pendingCandidates = {}
        local pendingIdx = 0

        local HopBtn = UILib.new("TextButton", {
            Size = UDim2.new(1, -6, 0, 30),
            BackgroundColor3 = Color3.fromRGB(28, 52, 58),
            Text = "🌐 Server Hop (Random / Low-Pop / High-Pop)  v",
            TextColor3 = Theme.Green,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            LayoutOrder = 6,
            ZIndex = 4,
        }, Pages["Settings"])
        UILib.corner(HopBtn, UDim.new(0, 7))
        UILib.stroke(HopBtn, Theme.Green, 1)
        UILib.attachPressSpring(HopBtn)

        local HopDrawer = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 30),
            BackgroundColor3 = Theme.BgGlass,
            BorderSizePixel = 0,
            Visible = false,
            LayoutOrder = 7,
            ZIndex = 4,
        }, Pages["Settings"])
        UILib.corner(HopDrawer, UDim.new(0, 6))
        UILib.stroke(HopDrawer, Theme.Green, 1, 0.45)
        UILib.new("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 4),
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
        }, HopDrawer)
        UILib.new("UIPadding", {PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}, HopDrawer)

        local HopRandBtn = UILib.new("TextButton", {
            Size = UDim2.new(0.34, -2, 0, 22),
            BackgroundColor3 = Color3.fromRGB(36, 56, 66),
            Text = "🎲 Random",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            ZIndex = 5,
        }, HopDrawer)
        UILib.corner(HopRandBtn, UDim.new(0, 5))
        UILib.attachPressSpring(HopRandBtn)

        local HopLowBtn = UILib.new("TextButton", {
            Size = UDim2.new(0.33, -2, 0, 22),
            BackgroundColor3 = Color3.fromRGB(26, 58, 46),
            Text = "📉 Low-Pop",
            TextColor3 = Theme.Green,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            ZIndex = 5,
        }, HopDrawer)
        UILib.corner(HopLowBtn, UDim.new(0, 5))
        UILib.attachPressSpring(HopLowBtn)

        local HopHighBtn = UILib.new("TextButton", {
            Size = UDim2.new(0.33, -2, 0, 22),
            BackgroundColor3 = Color3.fromRGB(64, 30, 54),
            Text = "🔥 High-Pop",
            TextColor3 = Theme.SakuraSoft,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            ZIndex = 5,
        }, HopDrawer)
        UILib.corner(HopHighBtn, UDim.new(0, 5))
        UILib.attachPressSpring(HopHighBtn)

        local function fetchUrlText(url)
            local reqFn = (type(request) == "function" and request)
                or (type(http_request) == "function" and http_request)
                or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
                or (type(fluxus) == "table" and type(fluxus.request) == "function" and fluxus.request)
                or (type(http) == "table" and type(http.request) == "function" and http.request)
                or nil
            if reqFn then
                local okR, res = pcall(reqFn, {Url = url, Method = "GET"})
                if okR and type(res) == "table" and type(res.Body) == "string" and #res.Body > 2 then
                    return res.Body
                end
            end
            local okG, body = pcall(function() return game:HttpGet(url) end)
            if okG and type(body) == "string" and #body > 2 then
                return body
            end
            return nil
        end

        local function tryTeleportNext()
            while pendingIdx < #pendingCandidates do
                pendingIdx += 1
                local pick = pendingCandidates[pendingIdx]
                if pick and pick.id then
                    Env.__YUI_HOPPED_JOBS[tostring(pick.id)] = true
                    if HopBtn and HopBtn.Parent then
                        HopBtn.Text = M.fmtStr("🚀 Hopping (%d/%d players)...", pick.playing or 0, pick.maxPlayers or 0)
                    end
                    local okT = pcall(function()
                        Services.TeleportService:TeleportToPlaceInstance(game.PlaceId, pick.id, Player)
                    end)
                    if okT then
                        return true
                    end
                end
            end
            return false
        end

        Core.track(Services.TeleportService.TeleportInitFailed:Connect(function(plr)
            if not hopping or plr ~= Player then return end
            task.delay(0.35, function()
                if hopping and not tryTeleportNext() then
                    hopping = false
                    if HopBtn and HopBtn.Parent then
                        HopBtn.Text = "⚠️ Server full — Tap to Retry Hop  v"
                    end
                end
            end)
        end))

        local function startServerHop(mode)
            if hopping then return end
            hopping = true
            pendingCandidates = {}
            pendingIdx = 0
            local modeTag = (mode == "LOW") and "Low-Pop" or ((mode == "HIGH") and "High-Pop" or "Random")
            HopBtn.Text = M.fmtStr("⏳ Searching %s Servers...", modeTag)

            task.spawn(function()
                local sortOrder = (mode == "LOW") and "Asc" or "Desc"
                local cursor = ""
                local found = {}
                local visited = Env.__YUI_HOPPED_JOBS or {}

                for page = 1, 3 do
                    local url = M.fmtStr(
                        "https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100%s",
                        game.PlaceId, sortOrder, (cursor ~= "" and ("&cursor=" .. cursor) or "")
                    )
                    local raw = fetchUrlText(url)
                    if not raw then break end
                    local okJ, decoded = pcall(HttpService.JSONDecode, HttpService, raw)
                    if not (okJ and type(decoded) == "table" and type(decoded.data) == "table") then break end
                    for _, srv in ipairs(decoded.data) do
                        local sid = srv and srv.id
                        local pl = tonumber(srv and srv.playing) or 0
                        local mx = tonumber(srv and srv.maxPlayers) or 0
                        local minOpen = (mode == "HIGH") and 2 or 1
                        if type(sid) == "string" and sid ~= "" and sid ~= game.JobId and pl > 0 and mx > 0 and (mx - pl) >= minOpen then
                            if not visited[sid] then
                                found[#found + 1] = {id = sid, playing = pl, maxPlayers = mx, ping = tonumber(srv.ping) or 999}
                            end
                        end
                    end
                    if #found >= 12 or not decoded.nextPageCursor or decoded.nextPageCursor == "" then
                        break
                    end
                    cursor = tostring(decoded.nextPageCursor)
                end

                -- If all servers were previously visited, clear visited cache (except current JobId) and accept any valid server
                if #found == 0 then
                    Env.__YUI_HOPPED_JOBS = {[tostring(game.JobId)] = true}
                    local url = M.fmtStr("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100", game.PlaceId, sortOrder)
                    local raw = fetchUrlText(url)
                    if raw then
                        local okJ, decoded = pcall(HttpService.JSONDecode, HttpService, raw)
                        if okJ and type(decoded) == "table" and type(decoded.data) == "table" then
                            for _, srv in ipairs(decoded.data) do
                                local sid = srv and srv.id
                                local pl = tonumber(srv and srv.playing) or 0
                                local mx = tonumber(srv and srv.maxPlayers) or 0
                                if type(sid) == "string" and sid ~= "" and sid ~= game.JobId and pl > 0 and pl < mx then
                                    found[#found + 1] = {id = sid, playing = pl, maxPlayers = mx, ping = tonumber(srv.ping) or 999}
                                end
                            end
                        end
                    end
                end

                if #found > 0 then
                    if mode == "LOW" then
                        table.sort(found, function(a, b)
                            if a.playing ~= b.playing then return a.playing < b.playing end
                            return a.ping < b.ping
                        end)
                    elseif mode == "HIGH" then
                        table.sort(found, function(a, b)
                            if a.playing ~= b.playing then return a.playing > b.playing end
                            return a.ping < b.ping
                        end)
                    else
                        -- Fisher-Yates shuffle for true Random Active Server Hop
                        for i = #found, 2, -1 do
                            local j = math.random(1, i)
                            found[i], found[j] = found[j], found[i]
                        end
                    end
                    pendingCandidates = found
                    pendingIdx = 0
                    if not tryTeleportNext() then
                        hopping = false
                        if HopBtn and HopBtn.Parent then
                            HopBtn.Text = "⚠️ Teleport failed — Tap to Retry  v"
                        end
                    end
                else
                    -- Graceful fallback when executor blocks Roblox Games API
                    if HopBtn and HopBtn.Parent then
                        HopBtn.Text = "🚀 Fallback Teleporting to New Server..."
                    end
                    local okF = pcall(function()
                        Services.TeleportService:Teleport(game.PlaceId, Player)
                    end)
                    if not okF then
                        hopping = false
                        if HopBtn and HopBtn.Parent then
                            HopBtn.Text = "⚠️ Server Hop Unavailable  v"
                        end
                    end
                end
            end)
        end

        bindSetTap(HopBtn, function()
            Core.playMeowSFX()
            if hopping then return end
            hopDrawerOpen = not hopDrawerOpen
            HopDrawer.Visible = hopDrawerOpen
            HopBtn.Text = M.fmtStr("🌐 Server Hop (Random / Low-Pop / High-Pop)  %s", hopDrawerOpen and "^" or "v")
        end)
        bindSetTap(HopRandBtn, function()
            Core.playMeowSFX()
            startServerHop("RANDOM")
        end)
        bindSetTap(HopLowBtn, function()
            Core.playMeowSFX()
            startServerHop("LOW")
        end)
        bindSetTap(HopHighBtn, function()
            Core.playMeowSFX()
            startServerHop("HIGH")
        end)
    end

    local KillBtn = UILib.new("TextButton", {
        Size = UDim2.new(1, -6, 0, 30),
        BackgroundColor3 = Theme.Red,
        Text = "💀 Kill Switch (Close & Unload UI)",
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        LayoutOrder = 8,
        ZIndex = 4,
    }, Pages["Settings"])
    UILib.corner(KillBtn, UDim.new(0, 7))
    UILib.attachPressSpring(KillBtn)

    UI.KillConfirmTab = UILib.new("Frame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(9, 7, 15),
        BackgroundTransparency = 0.05,
        Visible = false,
        Active = true,
        ZIndex = 50,
    }, UI.Main)
    UILib.corner(UI.KillConfirmTab, UDim.new(0, 12))

    local ConfirmCard = UILib.new("Frame", {
        Size = UDim2.fromOffset(278, 146),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Theme.BgGlass,
        BorderSizePixel = 0,
        ZIndex = 51,
    }, UI.KillConfirmTab)
    UILib.corner(ConfirmCard, UDim.new(0, 10))
    UILib.stroke(ConfirmCard, Theme.SakuraPink, 1.8)

    UILib.new("TextLabel", {
        Size = UDim2.new(1, -16, 0, 60),
        Position = UDim2.fromOffset(8, 12),
        BackgroundTransparency = 1,
        Text = "are you sure?😭",
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 19,
        ZIndex = 52,
    }, ConfirmCard)

    local NoBtn = UILib.new("TextButton", {
        Size = UDim2.fromOffset(112, 34),
        Position = UDim2.new(0, 14, 1, -44),
        BackgroundColor3 = Theme.Card,
        Text = "no🙂‍↔️",
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        ZIndex = 52,
    }, ConfirmCard)
    UILib.corner(NoBtn, UDim.new(0, 7))
    UILib.stroke(NoBtn, Theme.Stroke, 1.2)
    UILib.attachPressSpring(NoBtn)

    local YesBtn = UILib.new("TextButton", {
        Size = UDim2.fromOffset(112, 34),
        Position = UDim2.new(1, -126, 1, -44),
        BackgroundColor3 = Theme.Red,
        Text = "yes🙂‍↕️",
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        ZIndex = 52,
    }, ConfirmCard)
    UILib.corner(YesBtn, UDim.new(0, 7))
    UILib.attachPressSpring(YesBtn)

    RefreshBtn.MouseButton1Click:Connect(function()
        Core.playMeowSFX()
        task.spawn(onRefresh)
    end)

    KillBtn.MouseButton1Click:Connect(function()
        Core.playMeowSFX()
        UI.KillConfirmTab.Visible = true
    end)

    NoBtn.MouseButton1Click:Connect(function()
        Core.playMeowSFX()
        UI.KillConfirmTab.Visible = false
    end)

    YesBtn.MouseButton1Click:Connect(function()
        Core.playMeowSFX()
        UI.KillConfirmTab.Visible = false
        task.spawn(onKill)
    end)

    Perf.applyFPSCap(Config.FPSCap)
    Perf.applyCycleSettings()
    Perf.setScriptZeroLag(Config.ScriptZeroLag)
end

----------------------------------------------------------------
-- Lifecycle & Cleanup
----------------------------------------------------------------
local function teardownUIOnly()
    Runtime.Gen += 1
    for _, c in ipairs(Runtime.conns) do
        pcall(function() c:Disconnect() end)
    end
    Runtime.conns = {}
    Runtime.RGBLightningItems = {}
    if Runtime.UI.ToggleGui then pcall(function() Runtime.UI.ToggleGui:Destroy() end) end
    if Runtime.UI.GUI then pcall(function() Runtime.UI.GUI:Destroy() end) end
    Runtime.UI = {}
    Runtime.Pages = {}
    Runtime.TabButtons = {}
end

local hardRefresh, destroyAll

hardRefresh = function()
    pcall(resetAllFeaturesToNormal)
    pcall(stopCombatAndVisualSystems)
    pcall(teardownUIOnly)
    ThreatScanner.playerCache = {}
    Config.Active = true
    Config.Minimized = false
    ThreatScanner.runLoadingScanner(function()
        startCombatAndVisualSystems()
        buildPlainHubUI(hardRefresh, destroyAll)
    end, destroyAll)
end

destroyAll = function()
    Config.Active = false
    Env.__YUI_HUB_LOADED = false
    Env.__YUI_SILENT_GET_TARGET = nil
    Env.__YUI_WT_NAMECALL_HANDLER = nil
    Env.__YUI_WT_INDEX_HANDLER = nil
    Env.__YUI_WT_NC_PLANNER = nil
    Env.__YUI_WT_INDEX_PLANNER = nil
    Env.__YUI_WT_LIVE_REFS = nil
    Env.__YUI_WT_LIVE_REFS_V10 = nil
    Env.__YUI_WT_LIVE_REFS_V11 = nil
    Env.__YUI_WT_LIVE_REFS_V15 = nil
    Env.__YUI_WT_LIVE_REFS_V36 = nil
    Env.__YUI_WT_NC_HANDLER_V36 = nil
    Env.__YUI_WT_IDX_HANDLER_V36 = nil
    Env.__YUI_AC_HANDLER = nil
    Env.__YUI_ROCKET_HANDLER = nil
    resetAllFeaturesToNormal()
    stopCombatAndVisualSystems()
    teardownUIOnly()
    if Runtime.SoundContainer then
        pcall(function() Runtime.SoundContainer:Destroy() end)
    end
    Runtime.MeowSounds = {}
    Env.YuiHubPlainUI = nil
    Env.__YUI_HUB_CLEANUP = nil
end

Env.YuiHubPlainUI = destroyAll
Env.__YUI_HUB_CLEANUP = destroyAll

-- Run AI Game & Staff Scanner FIRST, then open Yui Hub UI and start Silent Aim + FOV + Wallcheck + ESP + Perf + Visuals
ThreatScanner.runLoadingScanner(function()
    startCombatAndVisualSystems()
    buildPlainHubUI(hardRefresh, destroyAll)
end, destroyAll)

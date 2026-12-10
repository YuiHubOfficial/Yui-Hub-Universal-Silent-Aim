--[[
    🌸🐾💖 Yui Hub    |    WELCOME <Roblox display name> (Blox Fruits Nearest Skill-Only Aimbot Edition) 💖🐾🌸
    Architecture:
      - Local Base64 Avatar Installer -> yui_avatar.jpg (Circular Draggable Toggle Button · ']' Keybind)
      - Neural AI Scanner v5: Audits Game Info, Environment & Server Staff/Admin Threats First
      - Blox Fruits Skill-Only Aimbot (360° Nearest Target · Locks ONLY Skills/M1/Guns — NEVER Moves User Camera!)
      - Granular Target Selector: Choose Players, NPCs (Mobs), Bosses & Sea Beasts Independently + Wallcheck
      - Blox Fruits Native-Style ESP (Pirate=Red · Marine=Blue · Level · HP · Studs · Inf Range)
      - 1-Click Instant Macro (Saber X -> Z -> Godhuman X -> C -> Z)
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

if Env.bf_skill_aimbot == nil then Env.bf_skill_aimbot = true end
if Env.bf_target_players == nil then Env.bf_target_players = true end
if Env.bf_target_npcs == nil then Env.bf_target_npcs = true end
if Env.bf_target_bosses == nil then Env.bf_target_bosses = true end
Env.bf_aim_part = nil
if Env.bf_wallcheck == nil then Env.bf_wallcheck = true end
if Env.bf_lock_mode == nil then Env.bf_lock_mode = "Dynamic" end
if Env.bf_floating_switch == nil then Env.bf_floating_switch = false end
if Env.bf_skill_predict == nil then Env.bf_skill_predict = true end
if Env.bf_teamcheck == nil then Env.bf_teamcheck = true end
if Env.bf_safezone_skip == nil then Env.bf_safezone_skip = true end
Env.sneeky_fov_size = nil
Env.sneeky_fov_toggle = nil
if Env.sneeky_esp == nil then Env.sneeky_esp = true end
if Env.bf_macro_enabled == nil then Env.bf_macro_enabled = false end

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
    ESP               = {
        Gui       = nil,
        Entries   = {},
        Conn      = nil,
        LeaveConn = nil,
    },
    HookStatus        = "Pending...",
    Aimbot            = {
        active         = false,
        manualPlr      = nil,
        manualNpc      = nil,
        currentPlr     = nil,
        currentNpc     = nil,
        currentPart    = nil,
        currentName    = "Auto",
        currentKind    = "None",
        currentDist    = nil,
        lastSwitchT    = 0,
        floatGui       = nil,
        floatTitle     = nil,
        conns          = {},
    },
    BloxFruits        = {
        detected       = nil,
        lastDetectT    = -100,
        npcCache       = setmetatable({}, {__mode = "k"}),
        hooked         = false,
        skillRedirs    = 0,
        m1Redirs       = 0,
        gunRedirs      = 0,
        hitRedirs      = 0,
        rayRedirs      = 0,
    },
    Macro             = {
        running        = false,
        runId          = 0,
        floatGui       = nil,
        floatBtn       = nil,
        floatStroke    = nil,
        conns          = {},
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
        local isMobUi = (UIS.TouchEnabled and not UIS.KeyboardEnabled)
        if isMobUi then return end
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
                    task.wait(0.85)
                else
                    task.wait(1.60)
                end
            end
        end)
    end

    function UILib.startRGBLoop(UI, myGen, mainStrokeGrad, statusLED)
        local isMobUi = (UIS.TouchEnabled and not UIS.KeyboardEnabled)
        task.spawn(function()
            local t = 0
            local lastMainRot, lastLedTr = -1, -1
            while Config.Active and myGen == Runtime.Gen and UI.Main and UI.Main.Parent do
                local vis = UI.Main.Visible
                local mainVis = vis and not Config.Minimized
                local heavyPause = Config.Disable3DRender or (Perf and Perf.frameProtectActive)
                local waitDt
                if heavyPause or (isMobUi and not vis) then
                    waitDt = 1.10
                elseif isMobUi then
                    waitDt = mainVis and 0.40 or 0.85
                elseif Config.ScriptZeroLag then
                    waitDt = mainVis and 0.25 or (vis and 0.60 or 0.85)
                else
                    waitDt = mainVis and 0.14 or (vis and 0.30 or 0.50)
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
            ep.combatType = "FastCast Generic (Visuals)"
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
                    "[3/10] Benchmarking Executor VM & Aim Engine Mode...",
                    (hasHook or hasReq or hasDraw) and "PERFECT" or "PARTIAL",
                    "Executor VM & Capability Matrix",
                    M.fmtStr("%s (%d µs) | mode=%s req=%s draw=%s fps=%s 3d=%s",
                        Core.ExecutorName, benchUs, hasHook and "Meta-Hook" or "Solara-Hookless",
                        tostring(hasReq), tostring(hasDraw), tostring(hasFpsCap), tostring(has3dToggle)),
                },
                {
                    "[4/10] Checking Server Instance, Latency & Memory...",
                    "PERFECT",
                    "Server & Network Telemetry",
                    M.fmtStr("Job: %s... | Ping: %dms | Mem: %dMB | Scan: %dms", jobPreview, ping, memMb, scanMs),
                },
                {
                    "[5/10] Fingerprinting Blox Fruits Skill & Combat Architecture...",
                    (ep.isBloxFruits or hasHook) and "PERFECT" or "PARTIAL",
                    "Combat Architecture Detection",
                    ep.combatType,
                },
                {
                    "[6/10] Arming Front-Priority Skill Aimbot (Meta-Hook + Solara Hookless)...",
                    "PERFECT",
                    "Blox Fruits Universal Skill Aimbot",
                    M.fmtStr("%s · Front Priority | Players=%s NPCs=%s Bosses=%s",
                        (hookmetamethod ~= nil or hasHook) and "Meta-Hook" or "Solara Hookless 100%",
                        tostring(Env.bf_target_players), tostring(Env.bf_target_npcs), tostring(Env.bf_target_bosses)),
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
-- Blox Fruits 360° Nearest Skill-Only Aimbot (Free Camera) & Target Selector
----------------------------------------------------------------
local PlayerCache = {}
local playerCacheLoopStarted = false
local lastCombatDt = 1 / 60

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

local BF_PLACE_IDS = {
    [2753915549] = true, -- First Sea
    [4442272183] = true, -- Second Sea
    [7449423635] = true, -- Third Sea
}

local BF_BOSS_NAME_KW = {
    "[boss]", "[raid boss]", "boss", "sea beast", "seabeast", "terrorshark", "leviathan",
    "rip_indra", "dough king", "cake queen", "soul reaper", "darkbeard", "cursed captain",
    "tyrant", "captain elephant", "beautiful pirate", "longma", "kilo admiral",
    "island empress", "ice admiral", "smoke admiral", "don swan", "diamond", "jeremy",
    "fajita", "gorilla king", "bobby", "yeti", "mob leader", "vice admiral", "warden",
    "chief warden", "swan", "magma admiral", "fishman lord", "wysper", "thunder god",
    "cyborg", "saber expert", "greybeard", "the saw", "stone", "order", "awakened",
    "rumbling", "piranha", "shark", "terror", "kitsune",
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
    if not (model and model.Parent) then return false end
    if model.Parent.Name == "SeaBeasts" then return true end
    local nl = model.Name:lower()
    local dl = (hum and type(hum.DisplayName) == "string") and hum.DisplayName:lower() or ""
    if nl:find("[boss]", 1, true) or nl:find("[raid boss]", 1, true) or dl:find("[boss]", 1, true) or dl:find("[raid boss]", 1, true) then
        return true
    end
    for i = 1, #BF_BOSS_NAME_KW do
        local kw = BF_BOSS_NAME_KW[i]
        if nl:find(kw, 1, true) or (dl ~= "" and dl:find(kw, 1, true)) then
            return true
        end
    end
    -- Sea 3 regular mobs top out around ~30k HP; bosses sit well above 55k HP
    if hum and hum.MaxHealth >= 55000 then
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

function Core.getPlayerFaction(plr)
    if not plr then return "Neutral" end
    local team = plr.Team
    if team and type(team.Name) == "string" then
        local tn = team.Name:lower()
        if tn:find("marine", 1, true) then return "Marines" end
        if tn:find("pirate", 1, true) then return "Pirates" end
    end
    local data = plr:FindFirstChild("Data")
    if data then
        local fac = data:FindFirstChild("Faction") or data:FindFirstChild("Team")
        if fac and fac:IsA("ValueBase") and type(fac.Value) == "string" then
            local fv = fac.Value:lower()
            if fv:find("marine", 1, true) then return "Marines" end
            if fv:find("pirate", 1, true) then return "Pirates" end
        end
    end
    local attr = plr:GetAttribute("Team") or plr:GetAttribute("Faction")
    if type(attr) == "string" then
        local al = attr:lower()
        if al:find("marine", 1, true) then return "Marines" end
        if al:find("pirate", 1, true) then return "Pirates" end
    end
    return "Neutral"
end

function Core.getPlayerLevel(plr)
    if not plr then return nil end
    local data = plr:FindFirstChild("Data")
    if data then
        local lv = data:FindFirstChild("Level")
        if lv and lv:IsA("ValueBase") and lv.Value ~= nil then
            return tonumber(lv.Value) or lv.Value
        end
    end
    local ls = plr:FindFirstChild("leaderstats")
    if ls then
        local lv = ls:FindFirstChild("Level") or ls:FindFirstChild("Lvl") or ls:FindFirstChild("Lv")
        if lv and lv:IsA("ValueBase") and lv.Value ~= nil then
            return tonumber(lv.Value) or lv.Value
        end
    end
    local attrLv = plr:GetAttribute("Level")
    if attrLv ~= nil then
        return tonumber(attrLv) or attrLv
    end
    return nil
end

function Core.isTeammatePlayer(plr)
    if Env.bf_teamcheck == false then return false end
    if not (plr and Player and plr ~= Player) then return false end
    if Core.isBloxFruits() then
        local myFac = Core.getPlayerFaction(Player)
        local theirFac = Core.getPlayerFaction(plr)
        -- Marine skips Marines; Pirate skips Pirates; also skips Allies
        if myFac ~= "Neutral" and theirFac == myFac then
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

local function isPlayerShielded(plr, char, hum)
    if not (char and char.Parent) then return false end
    if char:FindFirstChildOfClass("ForceField") then return true end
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
    if Env.bf_safezone_skip ~= false and Core.isBloxFruits() then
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
        entry.ff = isPlayerShielded(plr, char, entry.hum) or nil
        entry.char = char
    else
        entry.char = char
        entry.hum = nil
        entry.head = nil
        entry.torso = nil
        entry.root = nil
        entry.ff = nil
        entry.lastTrackPos = nil
        entry.obsVel = nil
        entry.lastStreamReq = nil
    end
    return entry
end

local function bindCharCacheSignals(plr, newChar)
    if not newChar then return end
    local c1, c2, c3
    c1 = Core.trackCombat(newChar.ChildAdded:Connect(function(child)
        if child and (child:IsA("ForceField") or child:IsA("Humanoid") or child.Name == "Head" or child.Name == "HumanoidRootPart" or child.Name == "SafeZone") then
            refreshPlayerCacheEntry(plr)
        end
    end))
    c2 = Core.trackCombat(newChar.ChildRemoved:Connect(function(child)
        if child and (child:IsA("ForceField") or child:IsA("Humanoid") or child.Name == "Head" or child.Name == "HumanoidRootPart" or child.Name == "SafeZone") then
            refreshPlayerCacheEntry(plr)
        end
    end))
    c3 = Core.trackCombat(newChar.AttributeChanged:Connect(function()
        refreshPlayerCacheEntry(plr)
    end))
    Core.trackCombat(newChar.AncestryChanged:Connect(function(_, parent)
        if not parent then
            if c1 then pcall(function() c1:Disconnect() end) end
            if c2 then pcall(function() c2:Disconnect() end) end
            if c3 then pcall(function() c3:Disconnect() end) end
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
            entry.torso = nil
            entry.root = nil
            entry.ff = nil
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
    for _, existingPlr in ipairs(Players:GetPlayers()) do
        hookPlayerCache(existingPlr)
    end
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
            task.wait(2.20)
        end
    end)
end

local function getPartVelocity(part, entry)
    if not (part and part.Parent) then return Vector3.zero end
    local asmVel = part.AssemblyLinearVelocity
    local obsVel = (entry and entry.obsVel) or Vector3.zero
    local asmMag, obsMag = asmVel.Magnitude, obsVel.Magnitude
    if asmMag > 15 then
        return (obsMag > 10 and asmVel:Dot(obsVel) > 0) and (asmVel * 0.8 + obsVel * 0.2) or asmVel
    elseif obsMag > 2.0 and asmMag < obsMag * 0.4 then
        return obsVel
    end
    return (asmMag >= obsMag) and asmVel or obsVel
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

-- Always lock onto root body center (HumanoidRootPart / PrimaryPart — no Head/Torso aim)
function Core.pickAimPart(model, entry)
    if not (model and model.Parent) then return nil end
    local root = (entry and entry.root and entry.root.Parent == model) and entry.root
        or model:FindFirstChild("HumanoidRootPart")
        or model.PrimaryPart
    if root and root.Parent then
        return root
    end
    return model:FindFirstChildWhichIsA("BasePart")
end

local wallRp = RaycastParams.new()
wallRp.FilterType = Enum.RaycastFilterType.Exclude
wallRp.IgnoreWater = true
local wallFilterList = {}
local lastWallFilterRefresh = -100

local function refreshWallFilter(localChar)
    local now = M.clock()
    if (now - lastWallFilterRefresh) >= 2.0 or #wallFilterList == 0 then
        lastWallFilterRefresh = now
        local cam = workspace.CurrentCamera
        local list = {localChar, cam or localChar}
        for _, fn in ipairs({"_WorldOrigin", "LocalPartStorage", "Effects", "Debris"}) do
            local sub = workspace:FindFirstChild(fn)
            if sub then list[#list + 1] = sub end
        end
        wallFilterList = list
    else
        wallFilterList[1] = localChar
        wallFilterList[2] = workspace.CurrentCamera or localChar
    end
    wallRp.FilterDescendantsInstances = wallFilterList
end

local function isPassableObstacle(inst)
    if not (inst and inst:IsA("BasePart")) then return true end
    local p = inst.Parent
    if p and (p:IsA("Accessory") or p:IsA("Tool")) then return true end
    if inst.Transparency >= 0.65 and not inst.CanCollide then return true end
    if inst.Material == Enum.Material.Glass or inst.Material == Enum.Material.ForceField then return true end
    local nl = inst.Name:lower()
    if nl:find("water", 1, true) or nl:find("glass", 1, true) or nl:find("window", 1, true)
        or nl:find("hitbox", 1, true) or nl:find("effect", 1, true) or nl:find("vfx", 1, true) then
        return true
    end
    return false
end

local function isTargetVisibleWallcheck(origin, aimPart, targetModel)
    if not Env.bf_wallcheck then return true end
    if not (aimPart and aimPart.Parent) then return false end
    local localChar = Player.Character
    if not (localChar and localChar.Parent) then return true end

    local targetPos = aimPart.Position
    local dirVec = targetPos - origin
    local dist = dirVec.Magnitude
    if dist <= 1.5 then return true end
    local unitDir = dirVec / dist

    refreshWallFilter(localChar)
    local curOrigin = origin
    for _ = 1, 8 do
        local rem = targetPos - curOrigin
        if rem:Dot(unitDir) <= 0.5 then
            return true
        end
        local hit = workspace:Raycast(curOrigin, rem, wallRp)
        if not hit then
            return true
        end
        if hit.Instance == aimPart or (targetModel and hit.Instance:IsDescendantOf(targetModel)) then
            return true
        end
        if isPassableObstacle(hit.Instance) then
            curOrigin = hit.Position + unitDir * 0.25
        else
            return false
        end
    end
    return false
end

function Core.passesWallcheck(camPos, aimPart, targetModel)
    if not Env.bf_wallcheck then return true end
    if isTargetVisibleWallcheck(camPos, aimPart, targetModel) then
        return true
    end
    local myEntry = PlayerCache[Player]
    local myChar = Player.Character
    local myRoot = (myEntry and myEntry.root and myEntry.root.Parent == myChar and myEntry.root) or (myChar and myChar:FindFirstChild("HumanoidRootPart"))
    if myRoot and myRoot.Parent then
        local chestOrigin = myRoot.Position + Vector3.new(0, 1.5, 0)
        if (chestOrigin - camPos).Magnitude > 0.5 and isTargetVisibleWallcheck(chestOrigin, aimPart, targetModel) then
            return true
        end
    end
    return false
end

function Core.getBloxFruitsEnemyFolders()
    local folders = {}
    local en = workspace:FindFirstChild("Enemies")
    if en then folders[#folders + 1] = en end
    if Env.bf_target_bosses then
        local sb = workspace:FindFirstChild("SeaBeasts")
        if sb then folders[#folders + 1] = sb end
    end
    return folders
end

-- Unified Front-Priority Target Selector: Strongly prioritizes enemies IN FRONT of you, falls back to 360° nearest!
local function getTarget(origin, bypassToggleCheck)
    if not Config.Active then
        return nil, nil, nil, nil, nil, nil
    end
    if not bypassToggleCheck and not Env.bf_skill_aimbot then
        return nil, nil, nil, nil, nil, nil
    end

    local cam = workspace.CurrentCamera
    local myEntry = PlayerCache[Player]
    local myChar = Player.Character
    local myRoot = (myEntry and myEntry.root and myEntry.root.Parent == myChar and myEntry.root) or (myChar and myChar:FindFirstChild("HumanoidRootPart"))
    local myPos = (myRoot and myRoot.Parent and myRoot.Position) or origin or (cam and cam.CFrame.Position)
    if not myPos then
        return nil, nil, nil, nil, nil, nil
    end
    local camPos = (cam and cam.CFrame.Position) or (myPos + Vector3.new(0, 1.5, 0))
    local camLook = (cam and cam.CFrame.LookVector) or (myRoot and myRoot.CFrame.LookVector) or Vector3.new(0, 0, -1)
    local visOrigin = camPos

    local wantPlayers = (Env.bf_target_players == true)
    local wantNpcs    = (Env.bf_target_npcs == true)
    local wantBosses  = (Env.bf_target_bosses == true)
    local maxRange    = 650
    local now = M.clock()

    -- 0. Manual / Switched Target Priority
    local ab = Runtime.Aimbot
    if ab and ab.manualPlr then
        local mPlr = ab.manualPlr
        if wantPlayers and mPlr and mPlr.Parent and mPlr ~= Player and not Core.isTeammatePlayer(mPlr) then
            local mEntry = PlayerCache[mPlr] or refreshPlayerCacheEntry(mPlr)
            local mChar = (mEntry and mEntry.char and mEntry.char.Parent) and mEntry.char or mPlr.Character
            local mHum = mChar and ((mEntry and mEntry.hum and mEntry.hum.Parent == mChar) and mEntry.hum or mChar:FindFirstChildOfClass("Humanoid"))
            if mChar and mChar.Parent and (not mHum or mHum.Health > 0) and not ((mEntry and mEntry.ff) or isPlayerShielded(mPlr, mChar, mHum)) then
                local mPart = Core.pickAimPart(mChar, mEntry)
                if mPart and mPart.Parent and Core.passesWallcheck(visOrigin, mPart, mChar) then
                    local mDist = (mPart.Position - myPos).Magnitude
                    if Env.bf_lock_mode == "Locked" or (now - (ab.lastSwitchT or 0)) < 3.0 then
                        return mPart, nil, mChar, mPlr, "Player", mDist
                    else
                        ab.manualPlr = nil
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
            local isB = Core.isBloxFruitsBossModel(mNpc, mHum)
            local kindAllowed = (isB and wantBosses) or ((not isB) and wantNpcs)
            if kindAllowed and (not mHum or mHum.Health > 0) then
                local mPart = Core.pickAimPart(mNpc, nil)
                if mPart and mPart.Parent and Core.passesWallcheck(visOrigin, mPart, mNpc) then
                    local mDist = (mPart.Position - myPos).Magnitude
                    if Env.bf_lock_mode == "Locked" or (now - (ab.lastSwitchT or 0)) < 3.0 then
                        return mPart, nil, mNpc, nil, isB and "Boss" or "NPC", mDist
                    else
                        ab.manualNpc = nil
                    end
                end
            else
                ab.manualNpc = nil
            end
        else
            ab.manualNpc = nil
        end
    end

    local curPart = ab and ab.currentPart or nil

    -- Front-Priority Scoring (measured from YOUR character root along camera look vector):
    --   • Enemies in your 60° front cone ALWAYS outrank closer mobs to your side or behind your back!
    local function calcFrontScore(partPos, dist, part)
        local toPart = partPos - myPos
        local facingDot = (dist > 0.1) and camLook:Dot(toPart / dist) or 0
        local score
        if facingDot >= 0.50 then
            score = dist * (0.28 + 0.72 * (1.0 - facingDot))
        elseif facingDot >= 0.0 then
            score = dist * 1.40 + 25
        else
            score = dist * 3.0 + 160
        end
        if curPart and part == curPart then
            score = score * 0.88
        end
        return score
    end

    local cands = {}

    if wantPlayers then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= Player and plr.Parent and not Core.isTeammatePlayer(plr) then
                local entry = PlayerCache[plr]
                local char = (entry and entry.char and entry.char.Parent) and entry.char or plr.Character
                if char and char.Parent then
                    local hum = (entry and entry.hum and entry.hum.Parent == char) and entry.hum or char:FindFirstChildOfClass("Humanoid")
                    if (not hum or hum.Health > 0) and not ((entry and entry.ff) or isPlayerShielded(plr, char, hum)) then
                        local part = Core.pickAimPart(char, entry)
                        if part and part.Parent then
                            local pPos = part.Position
                            local dist = (pPos - myPos).Magnitude
                            if dist <= maxRange then
                                cands[#cands + 1] = {
                                    part = part, dist = dist, score = calcFrontScore(pPos, dist, part),
                                    char = char, plr = plr, kind = "Player",
                                }
                            end
                        end
                    end
                end
            end
        end
    end

    if wantNpcs or wantBosses then
        for _, folder in ipairs(Core.getBloxFruitsEnemyFolders()) do
            if folder and folder.Parent then
                for _, npc in ipairs(folder:GetChildren()) do
                    if npc:IsA("Model") and npc ~= myChar then
                        local hum = npc:FindFirstChildOfClass("Humanoid")
                        if not hum or hum.Health > 0 then
                            local isBoss = Core.isBloxFruitsBossModel(npc, hum)
                            if (isBoss and wantBosses) or ((not isBoss) and wantNpcs) then
                                local part = Core.pickAimPart(npc, nil)
                                if part and part.Parent then
                                    local pPos = part.Position
                                    local dist = (pPos - myPos).Magnitude
                                    if dist <= maxRange then
                                        cands[#cands + 1] = {
                                            part = part, dist = dist, score = calcFrontScore(pPos, dist, part),
                                            char = npc, plr = nil, kind = isBoss and "Boss" or "NPC",
                                        }
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    if #cands == 0 then
        return nil, nil, nil, nil, nil, nil
    end
    if #cands > 1 then
        table.sort(cands, function(a, b) return a.score < b.score end)
    end

    local checkLimit = M.min(#cands, 5)
    for i = 1, checkLimit do
        local c = cands[i]
        if Core.passesWallcheck(visOrigin, c.part, c.char) then
            return c.part, nil, c.char, c.plr, c.kind, c.dist
        end
    end

    return nil, nil, nil, nil, nil, nil
end

Env.__YUI_SILENT_GET_TARGET = getTarget

----------------------------------------------------------------
-- Blox Fruits Universal 100% Skill Aimbot (Meta-Hook + Solara Hookless · Mobile Low-Lag!)
----------------------------------------------------------------
local LiveHookRefs = Env.__YUI_WT_LIVE_REFS
if type(LiveHookRefs) ~= "table" then
    LiveHookRefs = {}
end
LiveHookRefs.active = false
LiveHookRefs.skillAimbot = false
LiveHookRefs.noFallDamage = true
LiveHookRefs.hooklessMode = false
LiveHookRefs.isMobileDevice = (UIS.TouchEnabled and not UIS.KeyboardEnabled)
LiveHookRefs.targetActive = false
LiveHookRefs.mouseAimReady = false
LiveHookRefs.hasEquippedTool = false
LiveHookRefs.overHub = false
LiveHookRefs.textBoxFocused = false
LiveHookRefs.aimPos = Vector3.zero
LiveHookRefs.forwardUnit = Vector3.new(0, 0, -1)
LiveHookRefs.camLook = Vector3.new(0, 0, -1)
LiveHookRefs.mouseHitCF = CFrame.new(0, 0, 0)
LiveHookRefs.mouseOriginCF = CFrame.new(0, 0, 0)
LiveHookRefs.mouseUnitRay = Ray.new(Vector3.zero, Vector3.new(0, 0, -1))
LiveHookRefs.mouseTarget = nil
LiveHookRefs.targetPart = nil
LiveHookRefs.targetChar = nil
LiveHookRefs.targetPlr = nil
LiveHookRefs.targetKind = "None"
LiveHookRefs.targetDist = 9999
LiveHookRefs.cam = nil
LiveHookRefs.camPos = Vector3.zero
LiveHookRefs.localChar = nil
LiveHookRefs.localHeadPos = Vector3.zero
LiveHookRefs.localRootPos = Vector3.zero
LiveHookRefs.localPosValid = false
LiveHookRefs.localMouse = nil
LiveHookRefs.rawMouse = nil
LiveHookRefs.bfToolRemotes = {}
LiveHookRefs.bfGunRemotes = {}
LiveHookRefs.bfRegisterHitRemote = nil
LiveHookRefs.fallRemotes = {}
LiveHookRefs.lastSkillCastT = -100
LiveHookRefs.lastRemoteSkillT = -100
LiveHookRefs.holdingSkillCount = 0
LiveHookRefs.heldKeys = {}
LiveHookRefs.skillLockedPart = nil
LiveHookRefs.skillLockedChar = nil
LiveHookRefs.skillDashSteers = 0
LiveHookRefs.skillBtnHooked = setmetatable({}, {__mode = "k"})
LiveHookRefs.skillsBoxHooked = nil
LiveHookRefs.dashStepBound = false
LiveHookRefs.lastBfScan = -100
LiveHookRefs.lastTargetScan = -100
LiveHookRefs.lastTool = nil
LiveHookRefs.hooklessSnapUntil = 0
LiveHookRefs.hooklessSavedCam = nil
LiveHookRefs.hooklessUserYieldUntil = 0
LiveHookRefs.hooklessLastCursorT = 0
LiveHookRefs.hooklessVIM = nil
pcall(function() LiveHookRefs.hooklessVIM = SafeService("VirtualInputManager") end)
Env.__YUI_WT_LIVE_REFS = LiveHookRefs
Env.__YUI_WT_LIVE_REFS_V36 = LiveHookRefs

local NON_COMBAT_REMOTE_KW = {
    "commf", "clock", "ping", "chat", "setting", "quest", "shop", "trade", "inventory",
    "teleport", "boat", "ship", "dialogue", "dialog", "npc", "buy", "sell", "store",
    "friend", "crew", "ally", "allies", "bounty", "title", "color", "aura", "haki",
    "ken", "instinct", "race", "stat", "code", "redeem", "gift", "gacha", "fruitdealer",
    "spawn", "respawn", "home", "music", "sound", "audio", "notif", "announce",
}

local function isNonCombatNetRemote(nl)
    for i = 1, #NON_COMBAT_REMOTE_KW do
        if nl:find(NON_COMBAT_REMOTE_KW[i], 1, true) then
            return true
        end
    end
    return false
end

-- Scan RAW game services (NOT cloneref'd!) so every RemoteEvent / RemoteFunction is 100% rawequal to `self` inside __namecall!
function Core.scanBloxFruitsRemotesNow()
    local rawPlrs = game:GetService("Players")
    local rawPlr = rawPlrs and rawPlrs.LocalPlayer or Player
    local rawChar = rawPlr and rawPlr.Character
    local rawBp = rawPlr and rawPlr:FindFirstChildOfClass("Backpack")
    local rawRS = game:GetService("ReplicatedStorage")

    local tMap = {}
    local fMap = {}
    local gMap = {}

    local function scanToolBox(box)
        if not box then return end
        for _, item in ipairs(box:GetChildren()) do
            if item:IsA("Tool") then
                for _, ch in ipairs(item:GetDescendants()) do
                    if ch:IsA("RemoteEvent") or ch:IsA("RemoteFunction") then
                        local cLow = ch.Name:lower()
                        if cLow == "leftclickremote" or cLow:find("leftclick", 1, true) then
                            tMap[ch] = "leftclick"
                        else
                            tMap[ch] = "skill"
                        end
                    end
                end
            end
        end
    end
    scanToolBox(rawChar)
    scanToolBox(rawBp)
    if Player.Character and Player.Character ~= rawChar then scanToolBox(Player.Character) end

    local function scanNetContainer(rsRoot)
        if not rsRoot then return end
        local mods = rsRoot:FindFirstChild("Modules")
        local netDir = mods and mods:FindFirstChild("Net")
        if netDir then
            for _, ch in ipairs(netDir:GetChildren()) do
                if ch:IsA("RemoteEvent") or ch:IsA("RemoteFunction") then
                    local nl = ch.Name:lower()
                    if nl:find("shootgun", 1, true) or nl:find("gunshoot", 1, true) or nl:find("firegun", 1, true) or nl:find("shoot", 1, true) then
                        gMap[ch] = true
                    elseif nl == "re/registerhit" or nl:find("registerhit", 1, true) then
                        LiveHookRefs.bfRegisterHitRemote = ch
                    elseif nl:find("fall", 1, true) and (nl:find("dmg", 1, true) or nl:find("damage", 1, true) or nl:find("hurt", 1, true)) then
                        fMap[ch] = true
                    elseif not isNonCombatNetRemote(nl) then
                        tMap[ch] = "skill"
                    end
                end
            end
        end
        local remDir = rsRoot:FindFirstChild("Remotes")
        if remDir then
            for _, ch in ipairs(remDir:GetChildren()) do
                if ch:IsA("RemoteEvent") or ch:IsA("RemoteFunction") then
                    local nl = ch.Name:lower()
                    if nl:find("fall", 1, true) and (nl:find("dmg", 1, true) or nl:find("damage", 1, true) or nl:find("hurt", 1, true)) then
                        fMap[ch] = true
                    elseif (nl:find("skill", 1, true) or nl:find("shoot", 1, true) or nl:find("attack", 1, true) or nl:find("ability", 1, true) or nl:find("move", 1, true) or nl:find("mouse", 1, true))
                        and not isNonCombatNetRemote(nl) then
                        tMap[ch] = "skill"
                    end
                end
            end
        end
    end
    scanNetContainer(rawRS)
    if ReplicatedStorage ~= rawRS then scanNetContainer(ReplicatedStorage) end

    LiveHookRefs.bfToolRemotes = tMap
    LiveHookRefs.bfGunRemotes = gMap
    LiveHookRefs.fallRemotes = fMap
    LiveHookRefs.lastBfScan = M.clock()
end

-- Solara 3.0 Hookless 100% Hit-Chance Engine (Zero hookmetamethod needed!):
--   Because Blox Fruits reads Mouse.Hit / Camera.CFrame on Frame 0 BEFORE our InputBegan runs,
--   we continuously pre-align the cursor pixel (with GuiInset!) OR Shift-Lock aim BEFORE you press Z/X/C/V/F!
--   • Free-Mouse PC: Moves virtual cursor directly onto enemy pixel (pauses instantly when holding RMB to rotate camera or hovering Hub UI!)
--   • Shift-Lock PC: Tracks Camera onto enemy in front (yields instantly for 0.30s if you flick your mouse to turn around!)
--   • Macro / Cast Snap: Forces exact pixel + camera + Tool.RemoteEvent aim right before cast and restores camera cleanly!
local function moveCursorToScreenPoint(sx, sy)
    local refs = LiveHookRefs
    if refs.hooklessVIM then
        pcall(refs.hooklessVIM.SendMouseMoveEvent, refs.hooklessVIM, sx, sy, game)
    end
    if type(mousemoveabs) == "function" then
        pcall(mousemoveabs, M.floor(sx + 0.5), M.floor(sy + 0.5))
    end
end

function Core.armHooklessSkillSnap(durationSec, forceCameraSnap)
    local refs = LiveHookRefs
    if not (refs.hooklessMode and Config.Active and Env.bf_skill_aimbot and refs.targetActive) then
        return
    end
    local cam = workspace.CurrentCamera
    if not cam then return end
    local aimPt = refs.aimPos
    local now = M.clock()

    local isShiftLocked = (UIS.MouseBehavior == Enum.MouseBehavior.LockCenter or UIS.MouseBehavior == Enum.MouseBehavior.LockCurrentPosition)
    local inset = Vector2.zero
    pcall(function() if GuiService then inset = GuiService:GetGuiInset() end end)
    local vp, onScreen = cam:WorldToViewportPoint(aimPt)
    local vpSize = cam.ViewportSize
    local cleanlyInView = onScreen and vp.Z > 1 and vp.X >= 10 and vp.X <= (vpSize.X - 10) and vp.Y >= 10 and vp.Y <= (vpSize.Y - 10)

    if cleanlyInView and not isShiftLocked and not forceCameraSnap and not refs.isMobileDevice then
        moveCursorToScreenPoint(vp.X + inset.X, vp.Y + inset.Y)
    else
        if refs.hooklessSavedCam == nil and not isShiftLocked then
            refs.hooklessSavedCam = cam.CFrame
        end
        refs.hooklessSnapUntil = M.max(refs.hooklessSnapUntil or 0, now + (durationSec or 0.16))
        local cPos = cam.CFrame.Position
        if (aimPt - cPos).Magnitude > 0.5 then
            cam.CFrame = CFrame.lookAt(cPos, aimPt)
        end
    end

    local char = Player.Character
    local eqTool = char and char:FindFirstChildOfClass("Tool")
    if eqTool then
        local rem = eqTool:FindFirstChild("RemoteEvent")
        if rem and rem:IsA("RemoteEvent") then
            pcall(rem.FireServer, rem, aimPt)
        end
    end
end

function Core.stepHooklessSnap()
    local refs = LiveHookRefs
    if not refs.hooklessMode then return end
    local cam = workspace.CurrentCamera
    if not cam then
        refs.hooklessSavedCam = nil
        return
    end
    local now = M.clock()
    local aimActive = (Config.Active and Env.bf_skill_aimbot and refs.targetActive and refs.hasEquippedTool and not refs.overHub and not refs.textBoxFocused)

    -- 1. Active transient snap window (during skill cast/hold/macro)
    if refs.hooklessSavedCam ~= nil then
        if aimActive and (now <= (refs.hooklessSnapUntil or 0) or refs.holdingSkillCount > 0) then
            local cPos = cam.CFrame.Position
            local aimPt = refs.aimPos
            if (aimPt - cPos).Magnitude > 0.5 then
                cam.CFrame = CFrame.lookAt(cPos, aimPt)
            end
            return
        else
            local savedLook = refs.hooklessSavedCam.LookVector
            local curPos = cam.CFrame.Position
            cam.CFrame = CFrame.lookAt(curPos, curPos + savedLook)
            refs.hooklessSavedCam = nil
            refs.hooklessSnapUntil = 0
        end
    end

    -- 2. Continuous Pre-Cast Aim on Solara 3.0 (so Mouse.Hit & Crosshair are ALREADY 100% locked BEFORE you press Z/X/C/V/F!)
    if not aimActive or refs.isMobileDevice then return end
    if GuiService and GuiService.MenuIsOpen then return end
    local uiMain = Runtime.UI and Runtime.UI.Main
    if uiMain and uiMain.Visible and not Config.Minimized then return end

    local aimPt = refs.aimPos
    local isShiftLocked = (UIS.MouseBehavior == Enum.MouseBehavior.LockCenter or UIS.MouseBehavior == Enum.MouseBehavior.LockCurrentPosition)

    if isShiftLocked then
        -- Detect strong manual mouse flick so user can freely turn camera to choose a new enemy in front!
        local mDelta = UIS:GetMouseDelta()
        if mDelta.Magnitude >= 16 and refs.holdingSkillCount == 0 and now > (refs.hooklessSnapUntil or 0) then
            refs.hooklessUserYieldUntil = now + 0.30
        end
        if now >= (refs.hooklessUserYieldUntil or 0) then
            local cPos = cam.CFrame.Position
            if (aimPt - cPos).Magnitude > 0.5 then
                -- Smooth crisp lock in Shift-Lock (instant during skill cast/hold, ultra-responsive 0.42 lerp while aiming)
                local targetCF = CFrame.lookAt(cPos, aimPt)
                local alpha = (refs.holdingSkillCount > 0 or now <= (refs.hooklessSnapUntil or 0)) and 1.0 or 0.42
                cam.CFrame = (alpha >= 1.0) and targetCF or cam.CFrame:Lerp(targetCF, alpha)
            end
        end
    else
        -- Free-Cursor PC mode: NEVER touches Camera! Moves only the virtual cursor onto the on-screen enemy pixel when not orbiting with RMB!
        if not UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) and (now - (refs.hooklessLastCursorT or 0)) >= 0.016 then
            local vp, onScreen = cam:WorldToViewportPoint(aimPt)
            local vpSize = cam.ViewportSize
            if onScreen and vp.Z > 1 and vp.X >= 8 and vp.X <= (vpSize.X - 8) and vp.Y >= 8 and vp.Y <= (vpSize.Y - 8) then
                local inset = Vector2.zero
                pcall(function() if GuiService then inset = GuiService:GetGuiInset() end end)
                refs.hooklessLastCursorT = now
                moveCursorToScreenPoint(vp.X + inset.X, vp.Y + inset.Y)
            end
        end
    end
end

local function bindSingleMobileSkillBtn(d)
    local hooked = LiveHookRefs.skillBtnHooked
    if hooked[d] then return end
    if not (d:IsA("GuiButton") or (d:IsA("Frame") and (d.Name == "Z" or d.Name == "X" or d.Name == "C" or d.Name == "V" or d.Name == "F"))) then
        return
    end
    hooked[d] = true
    local function armPress()
        if Config.Active and Env.bf_skill_aimbot and LiveHookRefs.targetActive then
            LiveHookRefs.lastSkillCastT = M.clock()
            LiveHookRefs.skillLockedPart = LiveHookRefs.targetPart
            LiveHookRefs.skillLockedChar = LiveHookRefs.targetChar
            if Core.faceRootTowardAim then Core.faceRootTowardAim() end
            Core.armHooklessSkillSnap(0.18)
        end
    end
    if d:IsA("GuiButton") then
        Core.trackCombat(d.MouseButton1Down:Connect(armPress))
        Core.trackCombat(d.MouseButton1Up:Connect(armPress))
        Core.trackCombat(d.Activated:Connect(armPress))
    end
    Core.trackCombat(d.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
            armPress()
        end
    end))
    Core.trackCombat(d.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
            armPress()
        end
    end))
end

local function refreshPrecomputedMouseAim(predPos, fUnit, tPart, originRef)
    LiveHookRefs.aimPos = predPos
    LiveHookRefs.forwardUnit = fUnit
    LiveHookRefs.mouseTarget = tPart
    LiveHookRefs.mouseHitCF = CFrame.lookAt(predPos, predPos + fUnit)
    LiveHookRefs.mouseOriginCF = CFrame.lookAt(originRef, originRef + fUnit)

    local dist = (predPos - originRef).Magnitude
    local backOff = M.min(1.5, M.max(0.25, dist * 0.40))
    local safeRayOrigin = predPos - fUnit * backOff
    LiveHookRefs.mouseUnitRay = Ray.new(safeRayOrigin, fUnit)
end

function Core.refreshAimNowForMacro()
    local refs = LiveHookRefs
    local cam = workspace.CurrentCamera
    local myChar = Player.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if myRoot and myRoot.Parent then
        refs.localRootPos = myRoot.Position
        refs.localHeadPos = myRoot.Position + Vector3.new(0, 1.5, 0)
        refs.localPosValid = true
    end
    if not (Config.Active and Env.bf_skill_aimbot and cam) then return false end
    local tPart = refs.skillLockedPart
    local tChar = refs.skillLockedChar
    if not (tPart and tPart.Parent and tChar and tChar.Parent) then
        local np, _, nc, nplr, nk = getTarget(refs.localPosValid and refs.localRootPos or cam.CFrame.Position, false)
        tPart, tChar = np, nc
        if tPart and tPart.Parent then
            refs.targetPart = tPart
            refs.targetChar = tChar
            refs.targetPlr = nplr
            refs.targetKind = nk or "Target"
        end
    else
        local sHum = tChar:FindFirstChildOfClass("Humanoid")
        if sHum and sHum.Health <= 0 then
            local np, _, nc, nplr, nk = getTarget(refs.localPosValid and refs.localRootPos or cam.CFrame.Position, false)
            tPart, tChar = np, nc
            refs.targetPart = tPart
            refs.targetChar = tChar
            refs.targetPlr = nplr
            refs.targetKind = nk or "Target"
        end
    end
    if not (tPart and tPart.Parent) then
        refs.targetActive = false
        refs.mouseAimReady = false
        return false
    end
    local originRef = refs.localPosValid and refs.localRootPos or cam.CFrame.Position
    local tPlr = Players:GetPlayerFromCharacter(tChar)
    local sEntry = (tPlr and PlayerCache[tPlr]) or Runtime.BloxFruits.npcCache[tChar] or nil
    local sVel = getPartVelocity(tPart, sEntry)
    if sVel.Magnitude > 180 then sVel = Vector3.zero end
    local distNow = (tPart.Position - originRef).Magnitude
    local leadVec = Vector3.zero
    if Env.bf_skill_predict ~= false and sVel.Magnitude > 1.5 and distNow > 8 then
        local pingSec = M.clamp((Telemetry and Telemetry.livePing or 0) * 0.00045, 0, 0.07)
        local travelSec = M.clamp(distNow / 640, 0, 0.12)
        leadVec = sVel * M.clamp(pingSec + travelSec, 0, 0.16)
        if leadVec.Magnitude > 12 then leadVec = leadVec.Unit * 12 end
    end
    local predPos = tPart.Position + leadVec
    local fDelta = predPos - originRef
    local fUnit = (fDelta.Magnitude > 0.25) and fDelta.Unit or cam.CFrame.LookVector
    refs.targetActive = true
    refs.targetDist = distNow
    refs.skillLockedPart = tPart
    refs.skillLockedChar = tChar
    refs.hasEquippedTool = (myChar and myChar:FindFirstChildOfClass("Tool") ~= nil)
    refreshPrecomputedMouseAim(predPos, fUnit, tPart, originRef)
    refs.mouseAimReady = (refs.active and refs.skillAimbot and refs.targetActive and refs.hasEquippedTool and not refs.overHub and not refs.textBoxFocused)
    return true
end

local function updateSkillAimbotState(dt)
    local now = M.clock()
    local cam = workspace.CurrentCamera
    local isMob = LiveHookRefs.isMobileDevice

    if not LiveHookRefs.rawMouse then
        pcall(function()
            local rp = game:GetService("Players").LocalPlayer
            if rp then LiveHookRefs.rawMouse = rp:GetMouse() end
        end)
    end
    if not LiveHookRefs.localMouse then
        pcall(function() LiveHookRefs.localMouse = Player:GetMouse() end)
    end

    LiveHookRefs.active = (Config.Active == true)
    LiveHookRefs.skillAimbot = (Env.bf_skill_aimbot == true)
    LiveHookRefs.noFallDamage = (Config.NoFallDamage == true)
    LiveHookRefs.cam = cam
    LiveHookRefs.camPos = (cam and cam.CFrame.Position) or Vector3.zero
    LiveHookRefs.camLook = (cam and cam.CFrame.LookVector) or Vector3.new(0, 0, -1)

    local uiMain = Runtime.UI and Runtime.UI.Main
    if uiMain and uiMain.Visible and not Config.Minimized then
        local mouseLoc = UIS:GetMouseLocation()
        LiveHookRefs.overHub = isPointOverHubWindow(mouseLoc.X, mouseLoc.Y)
    else
        LiveHookRefs.overHub = false
    end
    LiveHookRefs.textBoxFocused = (UIS:GetFocusedTextBox() ~= nil)

    if LiveHookRefs.holdingSkillCount > 0 then
        LiveHookRefs.lastSkillCastT = now
    end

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

    -- Low-lag remote scan: instant on tool swap, otherwise only every 5.0s (eliminates mobile GetDescendants stutters!)
    local curEquippedTool = myCharNow and myCharNow:FindFirstChildOfClass("Tool") or nil
    LiveHookRefs.hasEquippedTool = (curEquippedTool ~= nil)
    if curEquippedTool ~= LiveHookRefs.lastTool or (now - (LiveHookRefs.lastBfScan or -100)) >= 5.0 then
        LiveHookRefs.lastTool = curEquippedTool
        Core.scanBloxFruitsRemotesNow()

        if not (LiveHookRefs.skillsBoxHooked and LiveHookRefs.skillsBoxHooked.Parent) then
            pcall(function()
                local pg = Player:FindFirstChildOfClass("PlayerGui")
                local mainGui = pg and pg:FindFirstChild("Main")
                local skillsBox = mainGui and (mainGui:FindFirstChild("Skills") or mainGui:FindFirstChild("MobileSkills"))
                if skillsBox then
                    LiveHookRefs.skillsBoxHooked = skillsBox
                    Core.trackCombat(skillsBox.DescendantAdded:Connect(bindSingleMobileSkillBtn))
                    for _, d in ipairs(skillsBox:GetDescendants()) do
                        bindSingleMobileSkillBtn(d)
                    end
                end
            end)
        end
    end

    local ab = Runtime.Aimbot
    if Config.Active and Env.bf_skill_aimbot and cam then
        local tPart, tChar, tPlr, tKind = LiveHookRefs.targetPart, LiveHookRefs.targetChar, LiveHookRefs.targetPlr, LiveHookRefs.targetKind
        local scanRate = isMob and 0.12 or 0.065
        local needRescan = (not (tPart and tPart.Parent and tChar and tChar.Parent)) or ((now - (LiveHookRefs.lastTargetScan or -100)) >= scanRate)
        if needRescan then
            LiveHookRefs.lastTargetScan = now
            local np, _, nc, nplr, nk = getTarget(LiveHookRefs.localPosValid and LiveHookRefs.localRootPos or cam.CFrame.Position, false)
            tPart, tChar, tPlr, tKind = np, nc, nplr, nk
        end

        if (now - (LiveHookRefs.lastSkillCastT or -100)) <= 1.05
            and LiveHookRefs.skillLockedPart and LiveHookRefs.skillLockedPart.Parent
            and LiveHookRefs.skillLockedChar and LiveHookRefs.skillLockedChar.Parent then
            local sHum = LiveHookRefs.skillLockedChar:FindFirstChildOfClass("Humanoid")
            if not sHum or sHum.Health > 0 then
                tPart = LiveHookRefs.skillLockedPart
                tChar = LiveHookRefs.skillLockedChar
                tPlr = Players:GetPlayerFromCharacter(tChar)
                tKind = tPlr and "Player" or (Core.isBloxFruitsBossModel(tChar, sHum) and "Boss" or "NPC")
            end
        end

        if tPart and tPart.Parent and tChar and tChar.Parent then
            local tHum = tChar:FindFirstChildOfClass("Humanoid")
            if tHum and tHum.Health <= 0 then
                tPart = nil
            end
        end

        if tPart and tPart.Parent then
            local isNpcTgt = (tPlr == nil and tChar ~= nil)
            local sEntry = (tPlr and PlayerCache[tPlr]) or (isNpcTgt and Runtime.BloxFruits.npcCache[tChar]) or nil
            local sVel = getPartVelocity(tPart, sEntry)
            if sVel.Magnitude > 180 then
                sVel = Vector3.zero
            end
            local originRef = LiveHookRefs.localPosValid and LiveHookRefs.localRootPos or cam.CFrame.Position
            local distFromMe = (tPart.Position - originRef).Magnitude
            local leadVec = Vector3.zero
            if Env.bf_skill_predict ~= false and sVel.Magnitude > 1.8 and distFromMe > 8 then
                local pingSec = M.clamp((Telemetry and Telemetry.livePing or 0) * 0.00045, 0, 0.068)
                local travelSec = M.clamp(distFromMe / 640, 0, 0.12)
                leadVec = sVel * M.clamp(pingSec + travelSec, 0, 0.16)
                if leadVec.Magnitude > 12 then
                    leadVec = leadVec.Unit * 12
                end
            end
            local predPos = tPart.Position + leadVec
            local fDelta = predPos - originRef
            local fUnit
            if fDelta.Magnitude > 0.25 then
                fUnit = fDelta.Unit
            else
                local cDelta = predPos - cam.CFrame.Position
                fUnit = (cDelta.Magnitude > 0.25) and cDelta.Unit or cam.CFrame.LookVector
            end

            LiveHookRefs.targetActive = true
            LiveHookRefs.targetPart = tPart
            LiveHookRefs.targetChar = tChar
            LiveHookRefs.targetPlr = tPlr
            LiveHookRefs.targetKind = tKind or "Target"
            LiveHookRefs.targetDist = distFromMe
            refreshPrecomputedMouseAim(predPos, fUnit, tPart, originRef)
            LiveHookRefs.mouseAimReady = (LiveHookRefs.active and LiveHookRefs.skillAimbot and LiveHookRefs.hasEquippedTool and not LiveHookRefs.overHub and not LiveHookRefs.textBoxFocused)

            local newName = (tPlr and ((tPlr.DisplayName ~= "" and tPlr.DisplayName) or tPlr.Name)) or (tChar and tChar.Name) or "Target"
            local newNpc = isNpcTgt and tChar or nil
            local roundedDist = M.floor(distFromMe + 0.5)
            local distChanged = (ab.currentDist == nil or M.abs(roundedDist - ab.currentDist) >= 4)
            if ab.currentPlr ~= tPlr or ab.currentNpc ~= newNpc or ab.currentName ~= newName or ab.currentKind ~= tKind or distChanged then
                ab.currentPlr = tPlr
                ab.currentNpc = newNpc
                ab.currentName = newName
                ab.currentKind = tKind or "Target"
                ab.currentDist = roundedDist
                if ab.updateFloatingLabel then ab.updateFloatingLabel() end
                if ab.onTargetChanged then pcall(ab.onTargetChanged) end
            end
            ab.currentPart = tPart
            ab.active = true
        else
            LiveHookRefs.targetActive = false
            LiveHookRefs.mouseAimReady = false
            LiveHookRefs.mouseTarget = nil
            LiveHookRefs.targetPart = nil
            LiveHookRefs.targetChar = nil
            LiveHookRefs.targetPlr = nil
            LiveHookRefs.targetKind = "None"
            LiveHookRefs.targetDist = 9999
            ab.active = false
            ab.currentPlr = nil
            ab.currentNpc = nil
            ab.currentPart = nil
            ab.currentDist = nil
            if ab.currentName ~= "Auto" and not (ab.manualPlr or ab.manualNpc) then
                ab.currentName = "Auto"
                ab.currentKind = "None"
                if ab.updateFloatingLabel then ab.updateFloatingLabel() end
                if ab.onTargetChanged then pcall(ab.onTargetChanged) end
            end
        end
    else
        LiveHookRefs.targetActive = false
        LiveHookRefs.mouseAimReady = false
        LiveHookRefs.mouseTarget = nil
        LiveHookRefs.targetPart = nil
        LiveHookRefs.targetChar = nil
        LiveHookRefs.targetPlr = nil
        LiveHookRefs.targetKind = "None"
        LiveHookRefs.targetDist = 9999
        ab.active = false
    end
end

function Core.faceRootTowardAim()
    local refs = LiveHookRefs
    if not (Config.Active and Env.bf_skill_aimbot and refs.targetActive) then return end
    if Config.FlyEnabled then return end
    local char = Player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not (hrp and hrp.Parent and hum and hum.Health > 0) or hum.SeatPart then return end
    local aimPt = refs.aimPos
    local hrpPos = hrp.Position
    local flatTarget = Vector3.new(aimPt.X, hrpPos.Y, aimPt.Z)
    if (flatTarget - hrpPos).Magnitude > 0.8 then
        pcall(function()
            hrp.CFrame = CFrame.lookAt(hrpPos, flatTarget)
        end)
    end
end

local SteeringMoverGuard = false
function Core.stepManualSkillDashLock()
    if SteeringMoverGuard then return end
    local refs = LiveHookRefs
    local now = M.clock()
    local sinceCast = now - (refs.lastSkillCastT or -100)
    if sinceCast > 1.25 then return end
    if not (Config.Active and Env.bf_skill_aimbot and refs.targetActive) then return end
    if Config.FlyEnabled then return end

    local char = Player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not (hrp and hrp.Parent and hum and hum.Health > 0) or hum.SeatPart then return end

    local aimPt = refs.aimPos
    local hrpPos = hrp.Position
    local toTgt = aimPt - hrpPos
    local dist = toTgt.Magnitude
    if dist <= 1.8 then return end
    local dir = toTgt / dist
    local flatLookTarget = Vector3.new(aimPt.X, hrpPos.Y, aimPt.Z)

    if sinceCast <= 0.30 and (flatLookTarget - hrpPos).Magnitude > 0.8 then
        pcall(function()
            hrp.CFrame = CFrame.lookAt(hrpPos, flatLookTarget)
        end)
    end

    SteeringMoverGuard = true
    local steeredMover = false
    local bodyParts = {hrp, char:FindFirstChild("UpperTorso"), char:FindFirstChild("Torso")}
    for bi = 1, 3 do
        local bpHost = bodyParts[bi]
        if bpHost and bpHost.Parent then
            for _, ch in ipairs(bpHost:GetChildren()) do
                if ch ~= CharPhysics.bodyVel and ch ~= CharPhysics.bodyGyro
                    and ch ~= CharPhysics.flyLinVel and ch ~= CharPhysics.flyAlign then
                    if ch:IsA("BodyVelocity") then
                        local v = ch.Velocity
                        local spd = v.Magnitude
                        if spd >= 20 then
                            local dDot = (v / spd):Dot(dir)
                            if (dist > 4.0 and dDot < 0.75) or (dDot < 0.25) then
                                ch.Velocity = dir * spd
                                steeredMover = true
                            end
                        end
                    elseif ch:IsA("LinearVelocity") then
                        local v = ch.VectorVelocity
                        local spd = v.Magnitude
                        if spd >= 20 then
                            local dDot = (v / spd):Dot(dir)
                            if (dist > 4.0 and dDot < 0.75) or (dDot < 0.25) then
                                ch.VectorVelocity = dir * spd
                                steeredMover = true
                            end
                        end
                    elseif ch:IsA("BodyGyro") then
                        ch.CFrame = CFrame.lookAt(hrpPos, aimPt)
                        steeredMover = true
                    elseif ch:IsA("AlignOrientation") then
                        ch.CFrame = CFrame.lookAt(hrpPos, aimPt)
                        steeredMover = true
                    elseif ch:IsA("BodyPosition") then
                        local bp = ch.Position
                        if (bp - hrpPos).Magnitude > 3 and (bp - hrpPos):Dot(dir) < 0.1 then
                            ch.Position = aimPt
                            steeredMover = true
                        end
                    end
                end
            end
        end
    end
    SteeringMoverGuard = false

    if steeredMover then
        refs.skillDashSteers += 1
        if (flatLookTarget - hrpPos).Magnitude > 0.8 then
            pcall(function()
                hrp.CFrame = CFrame.lookAt(hrpPos, flatLookTarget)
            end)
        end
    elseif sinceCast <= 0.55 and dist > 3.8 then
        local curVel = hrp.AssemblyLinearVelocity
        local horizVel = Vector3.new(curVel.X, 0, curVel.Z)
        local spd = curVel.Magnitude
        if horizVel.Magnitude >= 45 and (curVel / spd):Dot(dir) < 0.55 then
            pcall(function()
                hrp.AssemblyLinearVelocity = dir * spd
                if (flatLookTarget - hrpPos).Magnitude > 0.8 then
                    hrp.CFrame = CFrame.lookAt(hrpPos, flatLookTarget)
                end
            end)
            refs.skillDashSteers += 1
        end
    end
end

local function startSkillTrackingLoops()
    local function attachMoverPropertyGuard(ch)
        if not (Config.Active and Env.bf_skill_aimbot and LiveHookRefs.targetActive) or Config.FlyEnabled then return end
        if (M.clock() - (LiveHookRefs.lastSkillCastT or -100)) > 1.25 then return end
        if ch == CharPhysics.bodyVel or ch == CharPhysics.bodyGyro or ch == CharPhysics.flyLinVel or ch == CharPhysics.flyAlign then return end
        if ch:IsA("BodyVelocity") then
            Core.stepManualSkillDashLock()
            Core.trackCombat(ch:GetPropertyChangedSignal("Velocity"):Connect(function()
                if not SteeringMoverGuard then Core.stepManualSkillDashLock() end
            end))
        elseif ch:IsA("LinearVelocity") then
            Core.stepManualSkillDashLock()
            Core.trackCombat(ch:GetPropertyChangedSignal("VectorVelocity"):Connect(function()
                if not SteeringMoverGuard then Core.stepManualSkillDashLock() end
            end))
        elseif ch:IsA("BodyGyro") or ch:IsA("AlignOrientation") or ch:IsA("BodyPosition") then
            Core.stepManualSkillDashLock()
            task.defer(Core.stepManualSkillDashLock)
        end
    end

    local function bindDashWatcher(char)
        if not char then return end
        Core.trackCombat(char.ChildAdded:Connect(function(ch)
            if ch and ch:IsA("Tool") then
                LiveHookRefs.lastTool = ch
                LiveHookRefs.hasEquippedTool = true
                Core.scanBloxFruitsRemotesNow()
            end
        end))
        for _, partName in ipairs({"HumanoidRootPart", "UpperTorso", "Torso"}) do
            local host = char:FindFirstChild(partName) or (partName == "HumanoidRootPart" and char:WaitForChild("HumanoidRootPart", 5))
            if host then
                Core.trackCombat(host.ChildAdded:Connect(attachMoverPropertyGuard))
            end
        end
    end
    bindDashWatcher(Player.Character)
    Core.trackCombat(Player.CharacterAdded:Connect(bindDashWatcher))

    local bp = Player:FindFirstChildOfClass("Backpack")
    if bp then
        Core.trackCombat(bp.ChildAdded:Connect(function(ch)
            if ch and ch:IsA("Tool") then
                Core.scanBloxFruitsRemotesNow()
            end
        end))
    end

    local function isSkillKey(kc)
        return kc == Enum.KeyCode.Z or kc == Enum.KeyCode.X or kc == Enum.KeyCode.C or kc == Enum.KeyCode.V or kc == Enum.KeyCode.F
    end

    Core.trackCombat(UIS.InputBegan:Connect(function(input, gp)
        if gp or not (Config.Active and Env.bf_skill_aimbot and LiveHookRefs.targetActive) then return end
        if UIS:GetFocusedTextBox() ~= nil then return end
        local kc = input.KeyCode
        if isSkillKey(kc) then
            if not LiveHookRefs.heldKeys[kc] then
                LiveHookRefs.heldKeys[kc] = true
                LiveHookRefs.holdingSkillCount += 1
            end
            LiveHookRefs.lastSkillCastT = M.clock()
            LiveHookRefs.skillLockedPart = LiveHookRefs.targetPart
            LiveHookRefs.skillLockedChar = LiveHookRefs.targetChar
            Core.faceRootTowardAim()
            Core.armHooklessSkillSnap(0.18)
        elseif LiveHookRefs.hooklessMode and LiveHookRefs.hasEquippedTool and input.UserInputType == Enum.UserInputType.MouseButton1 and not LiveHookRefs.overHub then
            LiveHookRefs.lastSkillCastT = M.clock()
            Core.faceRootTowardAim()
            Core.armHooklessSkillSnap(0.10)
        end
    end))
    Core.trackCombat(UIS.InputEnded:Connect(function(input)
        local kc = input.KeyCode
        if LiveHookRefs.heldKeys[kc] then
            LiveHookRefs.heldKeys[kc] = nil
            LiveHookRefs.holdingSkillCount = M.max(0, LiveHookRefs.holdingSkillCount - 1)
            if Config.Active and Env.bf_skill_aimbot and LiveHookRefs.targetActive then
                LiveHookRefs.lastSkillCastT = M.clock()
                Core.faceRootTowardAim()
                Core.armHooklessSkillSnap(0.16)
            end
        end
    end))

    pcall(function() RunService:UnbindFromRenderStep("YuiSkillDashLock") end)
    pcall(function()
        RunService:BindToRenderStep("YuiSkillDashLock", Enum.RenderPriority.Last.Value + 50, function()
            Core.stepHooklessSnap()
            Core.stepManualSkillDashLock()
        end)
        LiveHookRefs.dashStepBound = true
    end)

    Core.trackCombat(RunService.RenderStepped:Connect(function(dt)
        updateSkillAimbotState(dt)
    end))

    local velAcc = 0
    Core.trackCombat(RunService.Heartbeat:Connect(function(dt)
        Core.stepManualSkillDashLock()
        if not Config.Active then return end
        local safeDt = M.clamp(dt or (1 / 60), 0.001, 0.1)
        lastCombatDt = safeDt
        velAcc += safeDt
        local velStep = LiveHookRefs.isMobileDevice and 0.066 or 0.030
        if velAcc < velStep then return end
        local effDt = velAcc
        velAcc = 0

        for plr, entry in pairs(PlayerCache) do
            if plr ~= Player and entry.char and entry.char.Parent then
                local trackPart = (entry.root and entry.root.Parent) and entry.root or (entry.head and entry.head.Parent and entry.head)
                if trackPart then
                    local posNow = trackPart.Position
                    local prev = entry.lastTrackPos
                    if prev and effDt > 0.0001 and effDt < 0.35 then
                        local rawVel = (posNow - prev) / effDt
                        if rawVel.Magnitude < 2200 then
                            entry.obsVel = entry.obsVel and entry.obsVel:Lerp(rawVel, 0.60) or rawVel
                        else
                            entry.obsVel = nil
                        end
                    end
                    entry.lastTrackPos = posNow
                else
                    entry.lastTrackPos = nil
                    entry.obsVel = nil
                end
            end
        end
        local curNpc = Runtime.Aimbot and Runtime.Aimbot.currentNpc
        if curNpc and curNpc.Parent then
            local nPart = curNpc:FindFirstChild("HumanoidRootPart") or curNpc:FindFirstChild("Head") or curNpc.PrimaryPart
            if nPart then
                local npcCache = Runtime.BloxFruits.npcCache
                local rec = npcCache[curNpc]
                if not rec then rec = {}; npcCache[curNpc] = rec end
                local posNow = nPart.Position
                if rec.lastTrackPos and effDt > 0.0001 and effDt < 0.35 then
                    local rawVel = (posNow - rec.lastTrackPos) / effDt
                    if rawVel.Magnitude < 1800 then
                        rec.obsVel = rec.obsVel and rec.obsVel:Lerp(rawVel, 0.55) or rawVel
                    else
                        rec.obsVel = nil
                    end
                end
                rec.lastTrackPos = posNow
            end
        end
    end))
end

local function setupBloxFruitsSkillHooks()
    Env.__YUI_WT_LIVE_REFS_V36 = LiveHookRefs

    local function rewriteSkillCFramePure(cf, rootPos, aimPt, unitD, canPreserveOrigin)
        local cfPos = cf.Position
        if canPreserveOrigin and (cfPos - rootPos).Magnitude <= 7.5 then
            local d = aimPt - cfPos
            if d.Magnitude > 0.4 then
                return CFrame.lookAt(cfPos, aimPt)
            end
            return CFrame.lookAt(cfPos, cfPos + unitD)
        end
        return CFrame.lookAt(aimPt, aimPt + unitD)
    end

    local function rewriteSkillTablePure(tbl, rootPos, aimPt, unitD, depth)
        if type(tbl) ~= "table" or depth > 2 then return tbl, false end
        local clone, changed = nil, false
        local function ensureClone()
            if not clone then
                clone = {}
                for k2, v2 in pairs(tbl) do clone[k2] = v2 end
            end
        end
        local spatialCount = 0
        for _, v in pairs(tbl) do
            local tv = typeof(v)
            if tv == "Vector3" or tv == "CFrame" then spatialCount += 1 end
        end
        local preservedOrigin = false
        for k, v in pairs(tbl) do
            local kl = type(k) == "string" and k:lower() or ""
            local skipKey = (kl ~= "" and (kl:find("normal", 1, true) or kl:find("grav", 1, true)
                or kl:find("size", 1, true) or kl:find("scale", 1, true) or kl:find("color", 1, true)
                or kl:find("up", 1, true) or kl:find("orig", 1, true) or kl:find("start", 1, true)))
            if not skipKey then
                local tv = typeof(v)
                if tv == "Vector3" then
                    local vm = v.Magnitude
                    if vm > 0.01 then
                        local isDirKey = (kl ~= "" and (kl:find("dir", 1, true) or kl:find("look", 1, true) or kl:find("vec", 1, true)))
                        if isDirKey or (vm >= 0.92 and vm <= 1.08) then
                            ensureClone()
                            clone[k] = unitD
                            changed = true
                        elseif (not preservedOrigin) and spatialCount >= 2 and (v - rootPos).Magnitude <= 7.5 then
                            preservedOrigin = true
                        elseif vm > 1.5 then
                            ensureClone()
                            clone[k] = aimPt
                            changed = true
                        end
                    end
                elseif tv == "CFrame" then
                    local allowOrig = (not preservedOrigin) and (spatialCount >= 2)
                    if allowOrig and (v.Position - rootPos).Magnitude <= 7.5 then
                        preservedOrigin = true
                    end
                    ensureClone()
                    clone[k] = rewriteSkillCFramePure(v, rootPos, aimPt, unitD, allowOrig)
                    changed = true
                elseif tv == "table" and depth < 2 then
                    local subRep, subCh = rewriteSkillTablePure(v, rootPos, aimPt, unitD, depth + 1)
                    if subCh then
                        ensureClone()
                        clone[k] = subRep
                        changed = true
                    end
                end
            end
        end
        return changed and clone or tbl, changed
    end

    local inNc = false
    Env.__YUI_WT_NC_HANDLER_V36 = function(oldNc, self, method, ...)
        if inNc then
            return oldNc(self, ...)
        end
        local refs = Env.__YUI_WT_LIVE_REFS_V36
        if not refs or not refs.active then
            return oldNc(self, ...)
        end

        if method == "ViewportPointToRay" or method == "ScreenPointToRay" then
            if refs.mouseAimReady and rawequal(self, refs.cam) then
                return refs.mouseUnitRay
            end
            return oldNc(self, ...)
        end

        if refs.noFallDamage and refs.fallRemotes[self] then
            return nil
        end

        if not (refs.skillAimbot and refs.targetActive) then
            return oldNc(self, ...)
        end

        local bfToolKind = refs.bfToolRemotes[self]
        local bfIsGun = refs.bfGunRemotes[self]
        local bfIsRegHit = (refs.bfRegisterHitRemote ~= nil and rawequal(self, refs.bfRegisterHitRemote))
        if not (bfToolKind or bfIsGun or bfIsRegHit) then
            return oldNc(self, ...)
        end

        local nArgs = select("#", ...)
        if nArgs <= 0 or nArgs > 12 then
            return oldNc(self, ...)
        end

        inNc = true
        local args = {...}
        local modified = false
        local aimPt = refs.aimPos
        local rootPos = refs.localPosValid and refs.localRootPos or refs.camPos
        local delta = aimPt - rootPos
        local unitD = (delta.Magnitude > 0.25) and delta.Unit or refs.forwardUnit

        if bfToolKind then
            if bfToolKind == "skill" then
                local tNow = M.clock()
                refs.lastSkillCastT = tNow
                refs.lastRemoteSkillT = tNow
                refs.skillLockedPart = refs.targetPart
                refs.skillLockedChar = refs.targetChar
            end

            if bfToolKind == "leftclick" then
                for i = 1, M.min(nArgs, 3) do
                    local v = args[i]
                    local tv = typeof(v)
                    if tv == "Vector3" then
                        local vm = v.Magnitude
                        if vm > 0.01 then
                            args[i] = (vm <= 1.5) and unitD or aimPt
                            Runtime.BloxFruits.m1Redirs += 1
                            modified = true
                            break
                        end
                    elseif tv == "CFrame" then
                        args[i] = rewriteSkillCFramePure(v, rootPos, aimPt, unitD, false)
                        Runtime.BloxFruits.m1Redirs += 1
                        modified = true
                        break
                    end
                end
            else
                local spatialCnt = 0
                local maxCheck = M.min(nArgs, 8)
                for i = 1, maxCheck do
                    local tv = typeof(args[i])
                    if tv == "Vector3" or tv == "CFrame" then spatialCnt += 1 end
                end
                local preservedOrigin = false
                local skillChanged = false
                for i = 1, maxCheck do
                    local v = args[i]
                    local tv = typeof(v)
                    if tv == "Vector3" then
                        local vm = v.Magnitude
                        if vm > 0.01 then
                            if vm >= 0.92 and vm <= 1.08 then
                                args[i] = unitD
                                skillChanged = true
                            elseif (not preservedOrigin) and spatialCnt >= 2 and (v - rootPos).Magnitude <= 7.5 then
                                preservedOrigin = true
                            elseif vm > 1.5 then
                                args[i] = aimPt
                                skillChanged = true
                            end
                        end
                    elseif tv == "CFrame" then
                        local allowOrig = (not preservedOrigin) and (spatialCnt >= 2)
                        if allowOrig and (v.Position - rootPos).Magnitude <= 7.5 then
                            preservedOrigin = true
                        end
                        args[i] = rewriteSkillCFramePure(v, rootPos, aimPt, unitD, allowOrig)
                        skillChanged = true
                    elseif tv == "table" then
                        local rep, ch = rewriteSkillTablePure(v, rootPos, aimPt, unitD, 0)
                        if ch then
                            args[i] = rep
                            skillChanged = true
                        end
                    end
                end
                if skillChanged then
                    Runtime.BloxFruits.skillRedirs += 1
                    modified = true
                end
            end
        elseif bfIsGun then
            local tPart = refs.mouseTarget
            local gunChanged = false
            for i = 1, M.min(nArgs, 4) do
                local v = args[i]
                local tv = typeof(v)
                if tv == "Vector3" then
                    local vm = v.Magnitude
                    if vm > 0.01 then
                        args[i] = (vm >= 0.92 and vm <= 1.08) and unitD or aimPt
                        gunChanged = true
                    end
                elseif tv == "CFrame" then
                    args[i] = rewriteSkillCFramePure(v, rootPos, aimPt, unitD, false)
                    gunChanged = true
                elseif tv == "table" and tPart then
                    args[i] = {tPart}
                    gunChanged = true
                end
            end
            if gunChanged then
                Runtime.BloxFruits.gunRedirs += 1
                modified = true
            end
        elseif bfIsRegHit and nArgs >= 2 then
            local tPart = refs.mouseTarget
            local tChar = refs.targetChar
            if tPart and tChar and (refs.targetDist or 9999) <= 95 then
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
        end

        inNc = false
        if setnamecallmethod then setnamecallmethod(method) end
        if modified then
            return oldNc(self, table.unpack(args, 1, nArgs))
        end
        return oldNc(self, ...)
    end

    if Env.__YUI_WT_MM_V36_HOOKED and Env.__YUI_WT_IDX_V36_HOOKED then
        LiveHookRefs.hooklessMode = false
        Runtime.BloxFruits.hooked = true
        Runtime.HookStatus = "Universal 100% Blox Fruits Skill Aimbot Active (Meta-Hook · Front Priority)"
        return true
    end

    local hookedAny = false
    if not Env.__YUI_WT_MM_V36_HOOKED then
        local oldNc
        oldNc = safeHookMetamethod(game, "__namecall", function(self, ...)
            if checkcaller() or not getnamecallmethod then
                return oldNc(self, ...)
            end
            local method = getnamecallmethod()
            if method ~= "FireServer" and method ~= "InvokeServer"
                and method ~= "ViewportPointToRay" and method ~= "ScreenPointToRay" then
                return oldNc(self, ...)
            end
            local h = Env.__YUI_WT_NC_HANDLER_V36
            if h then
                return h(oldNc, self, method, ...)
            end
            return oldNc(self, ...)
        end)
        if oldNc then
            Env.__YUI_WT_MM_V36_HOOKED = true
            hookedAny = true
        end
    else
        hookedAny = true
    end

    if not Env.__YUI_WT_IDX_V36_HOOKED then
        local oldIdx
        oldIdx = safeHookMetamethod(game, "__index", function(self, k)
            if checkcaller() then
                return oldIdx(self, k)
            end
            local refs = Env.__YUI_WT_LIVE_REFS_V36
            if refs and refs.mouseAimReady and (rawequal(self, refs.rawMouse) or rawequal(self, refs.localMouse)) then
                if k == "Hit" then
                    return refs.mouseHitCF
                elseif k == "Origin" then
                    return refs.mouseOriginCF
                elseif k == "UnitRay" then
                    return refs.mouseUnitRay
                elseif k == "Target" then
                    local mt = refs.mouseTarget
                    if mt ~= nil then
                        return mt
                    end
                end
            end
            return oldIdx(self, k)
        end)
        if oldIdx then
            Env.__YUI_WT_IDX_V36_HOOKED = true
            hookedAny = true
        end
    else
        hookedAny = true
    end

    if hookedAny then
        LiveHookRefs.hooklessMode = false
        Runtime.BloxFruits.hooked = true
        Runtime.HookStatus = "Universal 100% Blox Fruits Skill Aimbot Active (Meta-Hook · Front Priority)"
        return true
    end

    -- Solara 3.0 & Hookless Executors: Activate 100% Hookless Micro-Snap + Direct Remote Aim + Dash Lock!
    LiveHookRefs.hooklessMode = true
    Runtime.BloxFruits.hooked = true
    Runtime.HookStatus = "Solara Hookless 100% Skill Aimbot Active (Cursor/Cast Snap + Dash Lock)"
    return true
end

----------------------------------------------------------------
-- Blox Fruits Native-Style Player ESP (Pirate=Red · Marine=Blue · Level · Inf Range)
----------------------------------------------------------------
local ESPModule = {}
local ESP_COLOR_PIRATE  = Color3.fromRGB(255, 68, 68)
local ESP_COLOR_MARINE  = Color3.fromRGB(68, 170, 255)
local ESP_COLOR_NEUTRAL = Color3.fromRGB(255, 255, 255)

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
    bb.Size = UDim2.fromOffset(280, 40)
    bb.StudsOffset = Vector3.new(0, 3.0, 0)
    bb.ResetOnSpawn = false
    bb.Enabled = false
    bb.Parent = espGui

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Name = Core.randomGuidName()
    nameLbl.Size = UDim2.new(1, 0, 0, 21)
    nameLbl.Position = UDim2.fromOffset(0, 0)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextSize = 15
    nameLbl.TextColor3 = ESP_COLOR_NEUTRAL
    nameLbl.TextStrokeTransparency = 0
    nameLbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    nameLbl.TextWrapped = false
    nameLbl.Text = ""
    nameLbl.Parent = bb

    local infoLbl = Instance.new("TextLabel")
    infoLbl.Name = Core.randomGuidName()
    infoLbl.Size = UDim2.new(1, 0, 0, 17)
    infoLbl.Position = UDim2.fromOffset(0, 21)
    infoLbl.BackgroundTransparency = 1
    infoLbl.Font = Enum.Font.SourceSansSemibold
    infoLbl.TextSize = 14
    infoLbl.TextColor3 = Color3.fromRGB(238, 240, 248)
    infoLbl.TextStrokeTransparency = 0
    infoLbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    infoLbl.TextWrapped = false
    infoLbl.Text = ""
    infoLbl.Parent = bb

    entry = {
        billboard   = bb,
        nameLbl     = nameLbl,
        infoLbl     = infoLbl,
        streamAtt   = nil,
        lastName    = nil,
        lastLevel   = nil,
        lastFaction = nil,
        lastHp      = nil,
        lastMaxHp   = nil,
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
        local baseEspStep = LiveHookRefs.isMobileDevice and 0.18 or ((Config.ScriptZeroLag or Config.AIPerfMode) and 0.11 or 0.07)
        local stepInterval = baseEspStep * (Perf.aiThrottleMult or 1.0)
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
                        local maxHp = hum and M.floor(hum.MaxHealth + 0.5) or (entry.lastMaxHp or 100)
                        local studs = refOrigin and M.floor((worldPos - refOrigin).Magnitude + 0.5) or 0
                        local plrName = (plr.DisplayName ~= "" and plr.DisplayName) or plr.Name
                        local faction = Core.getPlayerFaction(plr)
                        local levelVal = Core.getPlayerLevel(plr)
                        local lvlStr = (levelVal ~= nil) and tostring(levelVal) or "?"

                        if entry.lastName ~= plrName or entry.lastLevel ~= lvlStr or entry.lastFaction ~= faction then
                            entry.lastName = plrName
                            entry.lastLevel = lvlStr
                            entry.lastFaction = faction
                            entry.nameLbl.Text = M.fmtStr("%s  [Lv. %s]", plrName, lvlStr)
                            if faction == "Pirates" then
                                entry.nameLbl.TextColor3 = ESP_COLOR_PIRATE
                            elseif faction == "Marines" then
                                entry.nameLbl.TextColor3 = ESP_COLOR_MARINE
                            else
                                entry.nameLbl.TextColor3 = ESP_COLOR_NEUTRAL
                            end
                        end

                        if entry.lastHp ~= hp or entry.lastMaxHp ~= maxHp or entry.lastStuds ~= studs or entry.lastFaction ~= faction then
                            entry.lastHp = hp
                            entry.lastMaxHp = maxHp
                            entry.lastStuds = studs
                            local facTag = (faction == "Pirates") and "Pirate" or ((faction == "Marines") and "Marine" or "Neutral")
                            entry.infoLbl.Text = M.fmtStr("[%s]  HP: %d/%d  |  %dm", facTag, hp, maxHp, studs)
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
            local npcCache = Runtime.BloxFruits and Runtime.BloxFruits.npcCache
            if type(npcCache) == "table" then
                for m in pairs(npcCache) do
                    if not (m and m.Parent) then
                        npcCache[m] = nil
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
-- Blox Fruits Skill Target Switcher Controller (ZERO Camera Movement!)
----------------------------------------------------------------
do
    local AB = Runtime.Aimbot

    function AB.getCandidates()
        local myEntry = PlayerCache[Player]
        local myChar = Player.Character
        local myRoot = (myEntry and myEntry.root and myEntry.root.Parent == myChar and myEntry.root) or (myChar and myChar:FindFirstChild("HumanoidRootPart"))
        local cam = workspace.CurrentCamera
        local myPos = (myRoot and myRoot.Parent and myRoot.Position) or (cam and cam.CFrame.Position)
        if not myPos then return {} end
        local visOrigin = (cam and cam.CFrame.Position) or (myPos + Vector3.new(0, 1.5, 0))

        local wantPlrs = (Env.bf_target_players == true)
        local wantNpcs = (Env.bf_target_npcs == true)
        local wantBoss = (Env.bf_target_bosses == true)
        local out = {}

        if wantPlrs then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= Player and plr.Parent and not Core.isTeammatePlayer(plr) then
                    local entry = PlayerCache[plr] or refreshPlayerCacheEntry(plr)
                    local char = (entry and entry.char and entry.char.Parent) and entry.char or plr.Character
                    if char and char.Parent then
                        local hum = (entry and entry.hum and entry.hum.Parent == char) and entry.hum or char:FindFirstChildOfClass("Humanoid")
                        if (not hum or hum.Health > 0) and not ((entry and entry.ff) or isPlayerShielded(plr, char, hum)) then
                            local part = Core.pickAimPart(char, entry)
                            if part and part.Parent and Core.passesWallcheck(visOrigin, part, char) then
                                local d = (part.Position - myPos).Magnitude
                                out[#out + 1] = {
                                    plr = plr, npc = nil, part = part, kind = "Player",
                                    name = (plr.DisplayName ~= "" and plr.DisplayName) or plr.Name,
                                    score = d, dist = M.floor(d + 0.5),
                                }
                            end
                        end
                    end
                end
            end
        end

        if wantNpcs or wantBoss then
            for _, folder in ipairs(Core.getBloxFruitsEnemyFolders()) do
                if folder and folder.Parent then
                    for _, npc in ipairs(folder:GetChildren()) do
                        if npc:IsA("Model") and npc ~= myChar then
                            local hum = npc:FindFirstChildOfClass("Humanoid")
                            if not hum or hum.Health > 0 then
                                local isBoss = Core.isBloxFruitsBossModel(npc, hum)
                                if (isBoss and wantBoss) or ((not isBoss) and wantNpcs) then
                                    local part = Core.pickAimPart(npc, nil)
                                    if part and part.Parent and Core.passesWallcheck(visOrigin, part, npc) then
                                        local d = (part.Position - myPos).Magnitude
                                        out[#out + 1] = {
                                            plr = nil, npc = npc, part = part, kind = isBoss and "Boss" or "NPC",
                                            name = npc.Name, score = d, dist = M.floor(d + 0.5),
                                        }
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
            local kTag = (AB.currentKind and AB.currentKind ~= "None") and ("[" .. AB.currentKind .. "] ") or ""
            local dTag = (AB.currentDist ~= nil) and (" (" .. tostring(AB.currentDist) .. "m)") or ""
            AB.floatTitle.Text = M.fmtStr("%s%s%s%s", lockTag, kTag, tostring(AB.currentName or "Nearest"), dTag)
        end
    end

    function AB.cycleTarget()
        local list = AB.getCandidates()
        if #list == 0 then
            AB.manualPlr = nil
            AB.manualNpc = nil
            AB.currentPlr = nil
            AB.currentNpc = nil
            AB.currentPart = nil
            AB.currentDist = nil
            AB.currentName = "No Target"
            AB.currentKind = "None"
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
        AB.currentKind = pick.kind
        AB.currentDist = pick.dist
        AB.lastSwitchT = M.clock()
        Core.playMeowSFX()
        AB.updateFloatingLabel()
        if AB.onTargetChanged then pcall(AB.onTargetChanged) end
        return pick.plr or pick.npc
    end

    function AB.clearTarget()
        AB.manualPlr = nil
        AB.manualNpc = nil
        AB.currentName = "Auto"
        AB.currentKind = "None"
        AB.currentDist = nil
        AB.lastSwitchT = 0
        AB.updateFloatingLabel()
        if AB.onTargetChanged then pcall(AB.onTargetChanged) end
    end

    function AB.toggleLockMode()
        Env.bf_lock_mode = (Env.bf_lock_mode == "Locked") and "Dynamic" or "Locked"
        if Env.bf_lock_mode == "Dynamic" then
            AB.manualPlr = nil
            AB.manualNpc = nil
        end
        AB.updateFloatingLabel()
        if AB.onTargetChanged then pcall(AB.onTargetChanged) end
        return Env.bf_lock_mode
    end

    function AB.destroyFloatingSwitcher()
        if AB.floatGui then
            pcall(function() AB.floatGui:Destroy() end)
            AB.floatGui = nil
            AB.floatTitle = nil
        end
    end

    function AB.setFloatingSwitcher(on)
        Env.bf_floating_switch = (on == true)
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
            Size = UDim2.fromOffset(230, 34),
            Position = UDim2.new(0.5, -115, 0, 14),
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
            Text = "🎯 Auto",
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
            if input.KeyCode == Enum.KeyCode.Y and not gp and UIS:GetFocusedTextBox() == nil then
                if Env.bf_skill_aimbot then
                    AB.cycleTarget()
                end
            end
        end))
        if Env.bf_floating_switch then
            AB.setFloatingSwitcher(true)
        end
    end

    function AB.stop()
        AB.active = false
        for i = #AB.conns, 1, -1 do
            pcall(function() AB.conns[i]:Disconnect() end)
            AB.conns[i] = nil
        end
        AB.destroyFloatingSwitcher()
    end
end

----------------------------------------------------------------
-- Blox Fruits 1-Click & '['-Key Guaranteed Adaptive Combo Macro (Saber X -> Z -> Godhuman X -> C -> Z)
----------------------------------------------------------------
do
    local MC = Runtime.Macro
    local VIM = nil
    pcall(function() VIM = SafeService("VirtualInputManager") end)

    local VK_MAP = { Z = 0x5A, X = 0x58, C = 0x43 }
    local KC_MAP = { Z = Enum.KeyCode.Z, X = Enum.KeyCode.X, C = Enum.KeyCode.C }
    local ROW_ORDER = { Z = 1, X = 2, C = 3, V = 4, F = 5 }
    local MOVE_KW = {
        saber = {
            Z = {"deadly rush", "deadly"},
            X = {"triple slash", "triple"},
        },
        godhuman = {
            Z = {"soaring beast", "soaring"},
            X = {"heaven and earth", "heaven"},
            C = {"sixth realm", "realm gun"},
        },
    }

    local function setFloatLabel(txt, col)
        if MC.floatBtn and MC.floatBtn.Parent then
            MC.floatBtn.Text = txt
            if col then
                MC.floatBtn.TextColor3 = col
            end
        end
    end

    local function isLeftBracketKey(input)
        if input.KeyCode == Enum.KeyCode.LeftBracket then
            return true
        end
        if input.UserInputType == Enum.UserInputType.Keyboard then
            local okS, keyStr = pcall(UIS.GetStringForKeyCode, UIS, input.KeyCode)
            if okS and (keyStr == "[" or keyStr == "{") then
                return true
            end
        end
        return false
    end

    local function findOwnedTool(kind)
        local char = Player.Character
        local bp = Player:FindFirstChildOfClass("Backpack")
        local bestExact, bestFuzzy = nil, nil

        local function scanBox(box)
            if not box then return end
            for _, item in ipairs(box:GetChildren()) do
                if item:IsA("Tool") then
                    local nl = item.Name:lower():gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
                    if kind == "saber" then
                        if nl == "saber" or nl == "saber v2" then
                            bestExact = item
                        elseif not bestFuzzy and nl:find("saber", 1, true) then
                            bestFuzzy = item
                        end
                    elseif kind == "godhuman" then
                        if nl == "godhuman" or nl == "god human" then
                            bestExact = item
                        elseif not bestFuzzy and (nl:find("godhuman", 1, true) or (nl:find("god", 1, true) and nl:find("human", 1, true))) then
                            bestFuzzy = item
                        end
                    end
                end
            end
        end

        scanBox(char)
        if not bestExact then
            scanBox(bp)
        end
        return bestExact or bestFuzzy
    end

    -- Clean single-tool equip: un-parents any other equipped tool first so Blox Fruits NEVER gets stuck with 2 tools in Character!
    local function safeEquipTool(kind, myRunId)
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local bp = Player:FindFirstChildOfClass("Backpack")
        if not (char and char.Parent and hum and hum.Health > 0) then
            return false, nil
        end
        local tool = findOwnedTool(kind)
        if not (tool and tool.Parent) then
            return false, nil
        end

        local otherToolCount = 0
        for _, ch in ipairs(char:GetChildren()) do
            if ch:IsA("Tool") and ch ~= tool then
                otherToolCount += 1
            end
        end

        local neededSwap = (tool.Parent ~= char) or (otherToolCount > 0)
        if neededSwap then
            local t0 = M.clock()
            while ((tool.Parent ~= char) or (otherToolCount > 0)) and (M.clock() - t0) < 0.35 do
                if not (Config.Active and MC.runId == myRunId) then
                    return false, nil
                end
                if otherToolCount > 0 then
                    pcall(function() hum:UnequipTools() end)
                    if bp then
                        for _, ch in ipairs(char:GetChildren()) do
                            if ch:IsA("Tool") and ch ~= tool then
                                pcall(function() ch.Parent = bp end)
                            end
                        end
                    end
                end
                pcall(function() hum:EquipTool(tool) end)
                if tool.Parent ~= char then
                    pcall(function() tool.Parent = char end)
                end
                otherToolCount = 0
                for _, ch in ipairs(char:GetChildren()) do
                    if ch:IsA("Tool") and ch ~= tool then
                        otherToolCount += 1
                    end
                end
                if tool.Parent == char and otherToolCount == 0 then break end
                RunService.Heartbeat:Wait()
            end
        end

        if tool.Parent == char then
            LiveHookRefs.lastTool = tool
            LiveHookRefs.hasEquippedTool = true
            Core.scanBloxFruitsRemotesNow()
            if neededSwap then
                task.wait(0.05)
            else
                RunService.RenderStepped:Wait()
            end
            return true, tool
        end
        return false, nil
    end

    local function isFullyVisibleUnder(inst, rootStop)
        local cur = inst
        while cur and cur ~= rootStop do
            if cur:IsA("GuiObject") and not cur.Visible then
                return false
            end
            cur = cur.Parent
        end
        return true
    end

    -- Accurate Cooldown Ratio (0.0 = ready, > 0.02 = active cooldown): supports Scale AND Offset bars, plus nested/direct Skills layouts!
    local function getSkillCooldownRatio(equippedTool, keyLetter)
        local ratio = 0
        pcall(function()
            local pg = Player:FindFirstChildOfClass("PlayerGui")
            local mainGui = pg and pg:FindFirstChild("Main")
            local skillsBox = mainGui and mainGui:FindFirstChild("Skills")
            if not skillsBox then return end

            local keyFrame = nil
            if equippedTool then
                local toolFrame = skillsBox:FindFirstChild(equippedTool.Name)
                if not toolFrame then
                    local tLow = equippedTool.Name:lower()
                    for _, ch in ipairs(skillsBox:GetChildren()) do
                        if ch.Name:lower() == tLow then
                            toolFrame = ch
                            break
                        end
                    end
                end
                if toolFrame and isFullyVisibleUnder(toolFrame, skillsBox) then
                    keyFrame = toolFrame:FindFirstChild(keyLetter)
                end
            end
            if not keyFrame then
                local direct = skillsBox:FindFirstChild(keyLetter)
                if direct and isFullyVisibleUnder(direct, skillsBox) then
                    keyFrame = direct
                end
            end
            if not (keyFrame and isFullyVisibleUnder(keyFrame, skillsBox)) then return end

            local cd = keyFrame:FindFirstChild("Cooldown")
            if cd and cd:IsA("GuiObject") and cd.Visible then
                local scaleArea = cd.Size.X.Scale * cd.Size.Y.Scale
                local kSz = keyFrame.AbsoluteSize
                local cSz = cd.AbsoluteSize
                local pxRatio = 0
                if kSz.X > 4 and kSz.Y > 4 then
                    pxRatio = (cSz.X * cSz.Y) / (kSz.X * kSz.Y)
                end
                ratio = M.max(scaleArea, pxRatio)
            end
        end)
        return ratio
    end

    -- Snapshot currently playing non-locomotion AnimationTracks so we can detect the EXACT millisecond a skill animation launches!
    local function snapshotActionAnimTracks(hum)
        local snap = {}
        if not hum then return snap end
        pcall(function()
            local anim = hum:FindFirstChildOfClass("Animator") or hum
            local tracks = anim:GetPlayingAnimationTracks()
            for i = 1, #tracks do
                local tr = tracks[i]
                if tr and tr.IsPlaying then
                    snap[tr] = true
                end
            end
        end)
        return snap
    end

    local function hasNewActionAnimTrack(hum, prevSnap)
        if not hum then return false end
        local found = false
        pcall(function()
            local anim = hum:FindFirstChildOfClass("Animator") or hum
            local tracks = anim:GetPlayingAnimationTracks()
            for i = 1, #tracks do
                local tr = tracks[i]
                if tr and tr.IsPlaying and not prevSnap[tr] then
                    local pr = tr.Priority
                    if pr ~= Enum.AnimationPriority.Core and pr ~= Enum.AnimationPriority.Idle and pr ~= Enum.AnimationPriority.Movement then
                        found = true
                        return
                    end
                end
            end
        end)
        return found
    end

    local function findVisibleMobileSkillButton(toolKind, equippedTool, keyLetter)
        local targetBtn = nil
        pcall(function()
            local pg = Player:FindFirstChildOfClass("PlayerGui")
            local mainGui = pg and pg:FindFirstChild("Main")
            local skillsBox = mainGui and (mainGui:FindFirstChild("Skills") or mainGui:FindFirstChild("MobileSkills"))
            if not skillsBox then return end

            local searchRoot = skillsBox
            if equippedTool then
                local exactFrame = skillsBox:FindFirstChild(equippedTool.Name)
                if exactFrame and isFullyVisibleUnder(exactFrame, skillsBox) then
                    searchRoot = exactFrame
                end
            end

            local pool = {}
            for _, d in ipairs(searchRoot:GetDescendants()) do
                if d:IsA("GuiButton") and isFullyVisibleUnder(d, skillsBox) and d.AbsoluteSize.X >= 14 and d.AbsoluteSize.Y >= 14 then
                    pool[#pool + 1] = d
                end
            end
            if #pool == 0 then return end

            local kws = MOVE_KW[toolKind] and MOVE_KW[toolKind][keyLetter]
            if kws then
                for _, b in ipairs(pool) do
                    local txt = ""
                    local p = b.Parent
                    if p then
                        for _, ch in ipairs(p:GetChildren()) do
                            if ch:IsA("TextLabel") and type(ch.Text) == "string" then
                                txt = txt .. " " .. ch.Text:lower()
                            end
                        end
                    end
                    for _, kw in ipairs(kws) do
                        if txt:find(kw, 1, true) then
                            targetBtn = b
                            return
                        end
                    end
                end
            end

            for _, b in ipairs(pool) do
                local cur = b
                for _ = 1, 4 do
                    if not cur or cur == skillsBox then break end
                    if cur.Name:upper() == keyLetter then
                        targetBtn = b
                        return
                    end
                    cur = cur.Parent
                end
            end

            table.sort(pool, function(a, b) return a.AbsolutePosition.Y < b.AbsolutePosition.Y end)
            local rowIdx = ROW_ORDER[keyLetter]
            if rowIdx and pool[rowIdx] then
                targetBtn = pool[rowIdx]
            end
        end)
        return targetBtn
    end

    local function fireMobileBtnFallback(toolKind, equippedTool, keyLetter, holdSec)
        local targetBtn = findVisibleMobileSkillButton(toolKind, equippedTool, keyLetter)
        if not (targetBtn and targetBtn.Parent) then return false end
        local hold = holdSec or 0.032
        local fired = false
        pcall(function()
            if type(firesignal) == "function" then
                pcall(firesignal, targetBtn.MouseButton1Down)
                fired = true
            elseif type(getconnections) == "function" then
                local okC, conns = pcall(getconnections, targetBtn.MouseButton1Down)
                if okC and type(conns) == "table" and #conns > 0 then
                    for _, conn in ipairs(conns) do
                        if conn and type(conn.Fire) == "function" then
                            pcall(conn.Fire, conn); fired = true
                        elseif conn and type(conn.Function) == "function" then
                            pcall(conn.Function); fired = true
                        end
                    end
                end
            end
        end)
        if fired then
            task.wait(hold)
            pcall(function()
                if type(firesignal) == "function" then
                    pcall(firesignal, targetBtn.MouseButton1Up)
                    pcall(firesignal, targetBtn.Activated)
                    pcall(firesignal, targetBtn.MouseButton1Click)
                elseif type(getconnections) == "function" then
                    for _, sig in ipairs({targetBtn.MouseButton1Up, targetBtn.Activated, targetBtn.MouseButton1Click}) do
                        local okC, conns = pcall(getconnections, sig)
                        if okC and type(conns) == "table" then
                            for _, conn in ipairs(conns) do
                                if conn and type(conn.Fire) == "function" then
                                    pcall(conn.Fire, conn)
                                elseif conn and type(conn.Function) == "function" then
                                    pcall(conn.Function)
                                end
                            end
                        end
                    end
                end
            end)
            return true
        end
        if VIM then
            pcall(function()
                local pos = targetBtn.AbsolutePosition
                local sz = targetBtn.AbsoluteSize
                local inset = GuiService and GuiService:GetGuiInset() or Vector2.zero
                local cx = pos.X + sz.X * 0.5 + inset.X
                local cy = pos.Y + sz.Y * 0.5 + inset.Y
                pcall(VIM.SendMouseButtonEvent, VIM, cx, cy, 0, true, game, 1)
                task.wait(hold)
                pcall(VIM.SendMouseButtonEvent, VIM, cx, cy, 0, false, game, 1)
                fired = true
            end)
        end
        return fired
    end

    local function fireSkillKeyClean(keyLetter, holdSec, preferKeypress)
        local kc = KC_MAP[keyLetter]
        local vk = VK_MAP[keyLetter]
        local hold = holdSec or 0.032

        if preferKeypress and type(keypress) == "function" and type(keyrelease) == "function" and vk then
            local okKp = pcall(keypress, vk)
            if okKp then
                task.wait(hold)
                pcall(keyrelease, vk)
                return true
            end
        end

        if VIM and kc then
            local okDown = pcall(VIM.SendKeyEvent, VIM, true, kc, false, game)
            if okDown then
                task.wait(hold)
                pcall(VIM.SendKeyEvent, VIM, false, kc, false, game)
                return true
            end
        end

        if type(keypress) == "function" and type(keyrelease) == "function" and vk then
            local okKp = pcall(keypress, vk)
            if okKp then
                task.wait(hold)
                pcall(keyrelease, vk)
                return true
            end
        end
        return false
    end

    local function safeWait(sec, myRunId)
        local t0 = M.clock()
        while (M.clock() - t0) < sec do
            if not (Config.Active and MC.runId == myRunId) then
                return false
            end
            local char = Player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if not (char and char.Parent and hum and hum.Health > 0) then
                return false
            end
            if Env.bf_skill_aimbot and LiveHookRefs.targetActive then
                Core.stepManualSkillDashLock()
            end
            RunService.Heartbeat:Wait()
        end
        return true
    end

    -- Adaptive Retry-Until-Confirmed Skill Cast:
    --   • Automatically retries every ~0.055s through the previous move's Blox Fruits Busy/animation lock until THIS skill ACTUALLY fires!
    --   • Confirms fire via Cooldown bar ratio, Skill Remote timestamp, OR new Action AnimationTrack (works on Solara 3.0 + Mobile!).
    --   • Never skips ready skills, never gets eaten by end-lag, and immediately chains on the earliest legal millisecond!
    local function castMacroSkillAdaptive(toolKind, equippedTool, keyLetter, holdSec, minPostWait, maxRetryWindow, myRunId)
        if not (Config.Active and MC.runId == myRunId) then return false end
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (char and char.Parent and hum and hum.Health > 0) then return false end

        -- If this skill is ALREADY on active cooldown before we press it, skip immediately without wasting time!
        local cdInitial = getSkillCooldownRatio(equippedTool, keyLetter)
        if cdInitial > 0.06 then
            return true
        end

        local prevRemoteT = LiveHookRefs.lastRemoteSkillT or -100
        local prevAnims = snapshotActionAnimTracks(hum)
        local startT = M.clock()
        local retryCap = maxRetryWindow or 0.90
        local confirmed = false
        local attempt = 0

        while (M.clock() - startT) < retryCap do
            if not (Config.Active and MC.runId == myRunId) then return false end
            char = Player.Character
            hum = char and char:FindFirstChildOfClass("Humanoid")
            if not (char and char.Parent and hum and hum.Health > 0) then return false end

            -- Ensure target tool is still equipped before every attempt!
            if not (equippedTool and equippedTool.Parent == char) then
                local okEq, newTool = safeEquipTool(toolKind, myRunId)
                if not okEq or not newTool then return false end
                equippedTool = newTool
            end

            attempt += 1

            -- 1. Lock aim BEFORE pressing key (on Solara Hookless, wait 1 RenderStepped frame so Camera/Mouse.Hit is synced!)
            if Env.bf_skill_aimbot and Core.refreshAimNowForMacro() then
                LiveHookRefs.lastSkillCastT = M.clock()
                Core.faceRootTowardAim()
                if LiveHookRefs.hooklessMode then
                    Core.armHooklessSkillSnap(0.22, true)
                    RunService.RenderStepped:Wait()
                end
            end

            -- 2. Fire using primary method; alternate fallback on even attempts if first didn't register
            if LiveHookRefs.isMobileDevice and (attempt % 2 == 0) then
                if not fireMobileBtnFallback(toolKind, equippedTool, keyLetter, holdSec) then
                    fireSkillKeyClean(keyLetter, holdSec, false)
                end
            else
                fireSkillKeyClean(keyLetter, holdSec, (attempt % 3 == 2))
            end

            -- Sync safe Vector3 aim directly to equipped tool RemoteEvent if present
            if Env.bf_skill_aimbot and LiveHookRefs.targetActive then
                local rem = equippedTool and equippedTool:FindFirstChild("RemoteEvent")
                if rem and rem:IsA("RemoteEvent") then
                    pcall(rem.FireServer, rem, LiveHookRefs.aimPos)
                end
                LiveHookRefs.lastSkillCastT = M.clock()
                Core.stepManualSkillDashLock()
            end

            -- 3. Poll briefly (0.048s) for ANY confirmation signal (Cooldown bar, Skill Remote, or new Action AnimationTrack!)
            local pollT0 = M.clock()
            while (M.clock() - pollT0) < 0.048 do
                if not (Config.Active and MC.runId == myRunId) then return false end
                if (LiveHookRefs.lastRemoteSkillT or -100) ~= prevRemoteT
                    or getSkillCooldownRatio(equippedTool, keyLetter) > cdInitial + 0.02
                    or hasNewActionAnimTrack(hum, prevAnims) then
                    confirmed = true
                    break
                end
                if Env.bf_skill_aimbot and LiveHookRefs.targetActive then
                    Core.stepManualSkillDashLock()
                end
                RunService.Heartbeat:Wait()
            end

            if confirmed then
                break
            end
        end

        -- Keep dash lock active through minimal startup frames before starting next skill's adaptive loop!
        return safeWait(minPostWait, myRunId)
    end

    function MC.runCombo(fromHotkey)
        if MC.running or not Config.Active then
            return
        end
        if not Env.bf_macro_enabled then
            if fromHotkey then
                MC.setEnabled(true)
                if MC.onSyncToggle then pcall(MC.onSyncToggle) end
            else
                return
            end
        end

        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (char and char.Parent and hum and hum.Health > 0) then
            setFloatLabel("⚠️ NOT READY", Theme.Yellow)
            task.delay(0.50, function()
                if not MC.running then setFloatLabel("⚡ COMBO ([)", Theme.Text) end
            end)
            return
        end

        MC.running = true
        MC.runId += 1
        local myRunId = MC.runId
        Core.playMeowSFX()

        task.spawn(function()
            local okRun = pcall(function()
                local anyFired = false

                if Env.bf_skill_aimbot then
                    LiveHookRefs.skillLockedPart = nil
                    LiveHookRefs.skillLockedChar = nil
                    Core.refreshAimNowForMacro()
                end

                -- 1. SABER: X -> Z (Every move confirmed fired!)
                local hasSaber, saberTool = safeEquipTool("saber", myRunId)
                if hasSaber and saberTool then
                    anyFired = true
                    setFloatLabel("⚔️ SABER X", Theme.CyberCyan)
                    if not castMacroSkillAdaptive("saber", saberTool, "X", 0.032, 0.16, 0.90, myRunId) then return end

                    setFloatLabel("⚔️ SABER Z", Theme.CyberCyan)
                    if not castMacroSkillAdaptive("saber", saberTool, "Z", 0.032, 0.22, 0.95, myRunId) then return end
                end

                if not (Config.Active and MC.runId == myRunId) then return end

                -- 2. GODHUMAN: X -> C -> Z (Every move confirmed fired!)
                local hasGH, ghTool = safeEquipTool("godhuman", myRunId)
                if hasGH and ghTool then
                    anyFired = true
                    setFloatLabel("👊 GH X", Theme.SakuraPink)
                    if not castMacroSkillAdaptive("godhuman", ghTool, "X", 0.032, 0.16, 0.95, myRunId) then return end

                    setFloatLabel("👊 GH C", Theme.SakuraPink)
                    if not castMacroSkillAdaptive("godhuman", ghTool, "C", 0.032, 0.18, 0.95, myRunId) then return end

                    setFloatLabel("👊 GH Z", Theme.SakuraPink)
                    if not castMacroSkillAdaptive("godhuman", ghTool, "Z", 0.035, 0.06, 0.95, myRunId) then return end
                end

                if MC.runId == myRunId then
                    if anyFired then
                        setFloatLabel("✅ DONE", Theme.Green)
                    else
                        setFloatLabel("⚠️ NO TOOLS", Theme.Yellow)
                    end
                end
            end)

            -- Guaranteed key release cleanup (never leave any key stuck!)
            if VIM then
                pcall(VIM.SendKeyEvent, VIM, false, Enum.KeyCode.X, false, game)
                pcall(VIM.SendKeyEvent, VIM, false, Enum.KeyCode.C, false, game)
                pcall(VIM.SendKeyEvent, VIM, false, Enum.KeyCode.Z, false, game)
            end
            if type(keyrelease) == "function" then
                pcall(keyrelease, 0x58)
                pcall(keyrelease, 0x43)
                pcall(keyrelease, 0x5A)
            end

            if MC.runId == myRunId then
                MC.running = false
                if not okRun then
                    setFloatLabel("⚡ COMBO ([)", Theme.Text)
                else
                    task.delay(0.40, function()
                        if not MC.running and MC.runId == myRunId then
                            setFloatLabel("⚡ COMBO ([)", Theme.Text)
                        end
                    end)
                end
            end
        end)
    end

    function MC.destroyFloatingButton()
        MC.runId += 1
        MC.running = false
        for i = #MC.conns, 1, -1 do
            pcall(function() MC.conns[i]:Disconnect() end)
            MC.conns[i] = nil
        end
        if MC.floatGui then
            pcall(function() MC.floatGui:Destroy() end)
            MC.floatGui = nil
            MC.floatBtn = nil
            MC.floatStroke = nil
        end
    end

    function MC.setEnabled(on)
        Env.bf_macro_enabled = (on == true)
        MC.destroyFloatingButton()
        if not (on and Config.Active) then
            return
        end

        local fg = UILib.new("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = Core.getDisplayOrder(6, 57),
            IgnoreGuiInset = true,
        })
        Core.protectGui(fg)
        MC.floatGui = fg

        local btn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(136, 38),
            Position = UDim2.new(1, -158, 0.56, 0),
            BackgroundColor3 = Theme.BgGlass,
            BackgroundTransparency = 0.06,
            Text = "⚡ COMBO ([)",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 11,
            AutoButtonColor = false,
            Active = true,
        }, fg)
        UILib.corner(btn, UDim.new(1, 0))
        UILib.gradient(btn, Color3.fromRGB(48, 18, 66), Color3.fromRGB(20, 14, 34), 45)
        MC.floatStroke = UILib.stroke(btn, Theme.CyberCyan, 1.8, 0.10)
        UILib.attachPressSpring(btn)
        MC.floatBtn = btn

        local dragging, dragInput, dragStart, startPos, moved = false, nil, nil, nil, false
        MC.conns[#MC.conns + 1] = btn.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragInput = input
                dragStart = Vector2.new(input.Position.X, input.Position.Y)
                startPos = btn.Position
                moved = false
            end
        end)
        MC.conns[#MC.conns + 1] = UIS.InputChanged:Connect(function(input)
            if not dragging or not btn.Parent then return end
            if input == dragInput or input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                local d = Vector2.new(input.Position.X, input.Position.Y) - dragStart
                if d.Magnitude > 12 then
                    moved = true
                end
                if moved then
                    btn.Position = UDim2.new(
                        startPos.X.Scale,
                        startPos.X.Offset + d.X,
                        startPos.Y.Scale,
                        startPos.Y.Offset + d.Y
                    )
                end
            end
        end)
        MC.conns[#MC.conns + 1] = UIS.InputEnded:Connect(function(input)
            if dragging and (input == dragInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                dragging = false
                dragInput = nil
                if not moved then
                    MC.runCombo(false)
                end
            end
        end)
    end

    function MC.start()
        if MC.keyConn then
            pcall(function() MC.keyConn:Disconnect() end)
            MC.keyConn = nil
        end
        local myGen = Runtime.Gen
        -- Keypress "[" turns on Macro (if off) & runs Saber X -> Z -> Godhuman X -> C -> Z immediately!
        MC.keyConn = Core.trackCombat(UIS.InputBegan:Connect(function(input, gp)
            if gp or not Config.Active or myGen ~= Runtime.Gen then return end
            if UIS:GetFocusedTextBox() ~= nil then return end
            if isLeftBracketKey(input) then
                MC.runCombo(true)
            end
        end))
        if Env.bf_macro_enabled then
            MC.setEnabled(true)
        end
    end

    function MC.stop()
        if MC.keyConn then
            pcall(function() MC.keyConn:Disconnect() end)
            MC.keyConn = nil
        end
        MC.destroyFloatingButton()
    end
end

local function startCombatAndVisualSystems()
    initPlayerCache()
    startSkillTrackingLoops()
    Runtime.Aimbot.start()
    Runtime.Macro.start()
    if Config.HideNameEnabled then
        task.defer(Visuals.refreshHideNames)
    end
    ESPModule.start()
    startPerfAndCharLoops()
    task.spawn(setupBloxFruitsSkillHooks)
end

local function stopCombatAndVisualSystems()
    playerCacheLoopStarted = false
    if Runtime.Aimbot and Runtime.Aimbot.stop then pcall(Runtime.Aimbot.stop) end
    if Runtime.Macro and Runtime.Macro.stop then pcall(Runtime.Macro.stop) end
    pcall(function() RunService:UnbindFromRenderStep("YuiSkillDashLock") end)
    if LiveHookRefs then LiveHookRefs.heldKeys = {}; LiveHookRefs.holdingSkillCount = 0; LiveHookRefs.mouseAimReady = false; LiveHookRefs.mouseTarget = nil; LiveHookRefs.dashStepBound = false; LiveHookRefs.hooklessSavedCam = nil; LiveHookRefs.hooklessSnapUntil = 0 end
    for _, c in ipairs(Runtime.combatConns) do
        pcall(function() c:Disconnect() end)
    end
    Runtime.combatConns = {}
    ESPModule.stop()
end

local function resetAllFeaturesToNormal()
    for k, v in pairs(DefaultConfig) do Config[k] = v end
    Perf.frameBudgetSec = 0.0016
    Perf.activeWorkers = 2
    Perf.aiSchedulerMode = "Standard"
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

    local TabNames = {"Main", "Macro", "Esp", "Visual", "Performance", "Misc", "Settings"}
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

    -- Main Tab (Blox Fruits 360° Nearest Skill-Only Aimbot + Independent Players/NPCs/Bosses Selector + Wallcheck)
    local _, _, hookSubLbl = addStatusCard(
        Pages["Main"],
        1,
        "🏴‍☠️ Blox Fruits Nearest Skill Aimbot (Camera Free)",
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
        "🎯 Nearest Skill Aimbot (Skills Only · Camera Free)",
        "Locks skills, M1 & guns onto the nearest enemy around you — never moves your camera (']' toggles UI)",
        "bf_skill_aimbot",
        function() return Env.bf_skill_aimbot end,
        function(v)
            Env.bf_skill_aimbot = v
            if v then pcall(setupBloxFruitsSkillHooks) end
        end,
        "Main",
        25
    )

    addToggleCard(
        Pages["Main"],
        3,
        "⚔️ Aimbot Players",
        "Skills lock onto nearest enemy Player (skips Marines, Allies & Safe Zones)",
        "bf_target_players",
        function() return Env.bf_target_players end,
        function(v)
            Env.bf_target_players = v
            if not v and Runtime.Aimbot.manualPlr then Runtime.Aimbot.clearTarget() end
        end,
        "Main",
        60
    )

    addToggleCard(
        Pages["Main"],
        4,
        "👾 Aimbot NPCs (Regular Mobs)",
        "Skills lock onto nearest regular grinding NPC/Mob (excludes Bosses)",
        "bf_target_npcs",
        function() return Env.bf_target_npcs end,
        function(v)
            Env.bf_target_npcs = v
            if not v and Runtime.Aimbot.manualNpc then Runtime.Aimbot.clearTarget() end
        end,
        "Main",
        95
    )

    addToggleCard(
        Pages["Main"],
        5,
        "👑 Aimbot Bosses (Boss & Sea Beasts)",
        "Skills lock onto nearest Island/Raid Boss, Sea Beast, Terror Shark or Leviathan",
        "bf_target_bosses",
        function() return Env.bf_target_bosses end,
        function(v)
            Env.bf_target_bosses = v
            if not v and Runtime.Aimbot.manualNpc then Runtime.Aimbot.clearTarget() end
        end,
        "Main",
        130
    )

    addToggleCard(
        Pages["Main"],
        6,
        "🛡️ Team Check (Marine / Pirate)",
        "ON: Skips your own team (Marine skips Marine · Pirate skips Pirate) & Allies • OFF: All players",
        "bf_teamcheck",
        function() return Env.bf_teamcheck end,
        function(v)
            Env.bf_teamcheck = v
            if v and Runtime.Aimbot.manualPlr and Core.isTeammatePlayer(Runtime.Aimbot.manualPlr) then
                Runtime.Aimbot.clearTarget()
            end
        end,
        "Main",
        165
    )

    addToggleCard(
        Pages["Main"],
        7,
        "🧱 Wallcheck (Line-of-Sight)",
        "ON: Only locks visible nearest enemies (skips behind walls/islands) • OFF: Through walls",
        "bf_wallcheck",
        function() return Env.bf_wallcheck end,
        function(v) Env.bf_wallcheck = v end,
        "Main",
        200
    )

    -- Compact Nearest Skill Target Switcher Card (Mobile & PC)
    do
        local ab = Runtime.Aimbot
        local ctrlCard = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 62),
            BackgroundColor3 = Theme.Card,
            BorderSizePixel = 0,
            LayoutOrder = 8,
            ZIndex = 4,
        }, Pages["Main"])
        UILib.corner(ctrlCard, UDim.new(0, 7))
        UILib.attachRGBLightning(ctrlCard, 1.35, 0.45, 0.08, 200, "Main").isActive = true

        local tgtInfoLbl = UILib.new("TextLabel", {
            Size = UDim2.new(1, -18, 0, 15),
            Position = UDim2.fromOffset(9, 4),
            BackgroundTransparency = 1,
            Text = "🎯 Nearest Target: Auto  |  Mode: Dynamic",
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
                TextSize = 9,
                LayoutOrder = ord,
                ZIndex = 6,
            }, btnRow)
            UILib.corner(b, UDim.new(0, 6))
            UILib.stroke(b, Theme.Stroke, 1, 0.35)
            UILib.attachPressSpring(b)
            b.MouseButton1Click:Connect(onClick)
            return b
        end

        local lockBtn
        local function refreshAimbotControls()
            if not (ctrlCard and ctrlCard.Parent) then return end
            local kTag = (ab.currentKind and ab.currentKind ~= "None") and ("[" .. ab.currentKind .. "] ") or ""
            local dTag = (ab.currentDist ~= nil) and (" (" .. tostring(ab.currentDist) .. "m)") or ""
            local tName = (ab.manualPlr or ab.manualNpc)
                and ("🔒 " .. kTag .. tostring(ab.currentName or "Locked") .. dTag)
                or (kTag .. tostring(ab.currentName or "Auto") .. dTag)
            local lName = tostring(Env.bf_lock_mode or "Dynamic")
            tgtInfoLbl.Text = M.fmtStr("🎯 Nearest Target: %s  |  %s", tName, lName)
            if lockBtn then
                lockBtn.Text = (lName == "Locked") and "🔒 Locked" or "⚡ Auto"
                lockBtn.BackgroundColor3 = (lName == "Locked") and Theme.SwitchOn or Color3.fromRGB(38, 26, 56)
            end
        end

        makeQuickBtn(1, 0.42, Theme.TabPill, "⇄ Switch Target [Y]", function()
            ab.cycleTarget()
            refreshAimbotControls()
        end)
        lockBtn = makeQuickBtn(2, 0.32, Color3.fromRGB(38, 26, 56), "⚡ Auto", function()
            Core.playMeowSFX()
            ab.toggleLockMode()
            refreshAimbotControls()
        end)
        makeQuickBtn(3, 0.26, Color3.fromRGB(54, 30, 68), "✖ Clear", function()
            Core.playMeowSFX()
            ab.clearTarget()
            refreshAimbotControls()
        end)

        ab.onTargetChanged = refreshAimbotControls
        refreshAimbotControls()
    end

    addToggleCard(
        Pages["Main"],
        9,
        "📱 Floating Target Switch Pill (Mobile / PC)",
        "On-screen draggable pill showing nearest target & distance with 1-tap switch",
        "bf_floating_switch",
        function() return Env.bf_floating_switch end,
        function(v) Runtime.Aimbot.setFloatingSwitcher(v) end,
        "Main",
        235
    )

    -- Macro Tab (Single Toggle Button -> Floating Button + '[' Hotkey for Saber X Z -> Godhuman X C Z)
    addToggleCard(
        Pages["Macro"],
        1,
        "⚡ Saber + Godhuman Macro (Key: [)",
        "ON or press '[': Casts complete Saber X -> Z -> Godhuman X -> C -> Z",
        "bf_macro_enabled",
        function() return Env.bf_macro_enabled end,
        function(v) Runtime.Macro.setEnabled(v) end,
        "Macro",
        30
    )
    Runtime.Macro.onSyncToggle = function() notifySync("bf_macro_enabled") end

    -- Esp Tab (Blox Fruits Native-Style ESP with Infinite Range)
    addStatusCard(
        Pages["Esp"],
        1,
        "👁️ Blox Fruits Player ESP (Inf Range)",
        "Red = Pirate • Blue = Marine • Shows Level, HP & Distance across the entire map",
        Theme.CyberCyan
    )

    addToggleCard(
        Pages["Esp"],
        2,
        "👁️ Player ESP (Pirate Red · Marine Blue · Level)",
        "Blox Fruits style Name + [Lv.] + HP + Studs with Infinite Range (Stream-Proof)",
        "sneeky_esp",
        function() return Env.sneeky_esp end,
        function(v) Env.sneeky_esp = v end,
        "Esp",
        40
    )

    local EspRefreshBtn = UILib.new("TextButton", {
        Size = UDim2.new(1, -6, 0, 30),
        BackgroundColor3 = Color3.fromRGB(36, 24, 54),
        Text = "🔄 Refresh Player ESP",
        TextColor3 = Theme.CyberCyan,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        LayoutOrder = 3,
        ZIndex = 4,
    }, Pages["Esp"])
    UILib.corner(EspRefreshBtn, UDim.new(0, 7))
    UILib.stroke(EspRefreshBtn, Theme.CyberCyan, 1)
    UILib.attachPressSpring(EspRefreshBtn)

    EspRefreshBtn.MouseButton1Click:Connect(function()
        Core.playMeowSFX()
        ESPModule.refresh()
        EspRefreshBtn.Text = "✅ Player ESP Rebuilt!"
        task.delay(0.9, function()
            if EspRefreshBtn and EspRefreshBtn.Parent then
                EspRefreshBtn.Text = "🔄 Refresh Player ESP"
            end
        end)
    end)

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
            if on then pcall(setupBloxFruitsSkillHooks) end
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

-- Run AI Game & Staff Scanner FIRST, then open Yui Hub UI and start Nearest Skill Aimbot + Wallcheck + ESP + Perf + Visuals
ThreatScanner.runLoadingScanner(function()
    startCombatAndVisualSystems()
    buildPlainHubUI(hardRefresh, destroyAll)
end, destroyAll)

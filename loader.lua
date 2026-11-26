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
local YUI_AVATAR_BASE64 = [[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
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

if Env.sneeky_silent_aim == nil then Env.sneeky_silent_aim = true end
if Env.sneeky_fov_size == nil then Env.sneeky_fov_size = 140 end
if Env.sneeky_wallcheck == nil then Env.sneeky_wallcheck = true end
if Env.sneeky_fov_toggle == nil then Env.sneeky_fov_toggle = true end
if Env.sneeky_esp == nil then Env.sneeky_esp = true end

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

local function SafeService(name)
    local ok, svc = pcall(function() return cloneref(game:GetService(name)) end)
    return (ok and svc) or game:GetService(name)
end

local Services = {
    Players           = SafeService("Players"),
    UIS               = SafeService("UserInputService"),
    TweenService      = SafeService("TweenService"),
    RunService        = SafeService("RunService"),
    Stats             = SafeService("Stats"),
    HttpService       = SafeService("HttpService"),
    Marketplace       = SafeService("MarketplaceService"),
    ReplicatedStorage = SafeService("ReplicatedStorage"),
}

local Players           = Services.Players
local UIS               = Services.UIS
local TweenService      = Services.TweenService
local RunService        = Services.RunService
local Stats             = Services.Stats
local HttpService       = Services.HttpService
local ReplicatedStorage = Services.ReplicatedStorage
local Player            = Players.LocalPlayer or Players.PlayerAdded:Wait()

local M = {
    clock  = os.clock,
    floor  = math.floor,
    min    = math.min,
    max    = math.max,
    clamp  = math.clamp,
    abs    = math.abs,
    sin    = math.sin,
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

local Config = {
    Active    = true,
    Minimized = false,
}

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
        Gui     = nil,
        Entries = {},
        Conn    = nil,
        LeaveConn = nil,
    },
    HookStatus        = "Pending...",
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
                if d.Magnitude > 6 then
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
                if UI.Main.Visible and not Config.Minimized then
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
            while Config.Active and myGen == Runtime.Gen and UI.Main and UI.Main.Parent do
                local vis = UI.Main.Visible
                local mainVis = vis and not Config.Minimized
                local waitDt = mainVis and 0.055 or (vis and 0.09 or 0.14)
                t += waitDt
                local baseRot = (t * 165) % 360
                if vis then
                    mainStrokeGrad.Rotation = (baseRot * 0.85) % 360
                    statusLED.BackgroundTransparency = 0.16 + M.abs(M.sin(t * 2.8)) * 0.48
                end
                local activeTab = Runtime.activeTabName
                local pulseGlow = 0.5 + 0.5 * M.sin(t * 5.0)
                for i = 1, #Runtime.RGBLightningItems do
                    local item = Runtime.RGBLightningItems[i]
                    if item.stroke and item.stroke.Parent then
                        local isAlways = (item.pageTag == "_ALWAYS")
                        if isAlways or (mainVis and item.pageTag == activeTab) then
                            item.grad.Rotation = (baseRot + item.phase) % 360
                            item.stroke.Transparency = item.isActive
                                and (item.activeTrans + (1 - pulseGlow) * 0.14)
                                or item.baseTrans
                        end
                    end
                end
                task.wait(waitDt)
            end
        end)
    end

    function UILib.createMainChrome(UI, myGen, fullW, fullH, minH, tabCount)
        UI.ToggleGui = UILib.new("ScreenGui", {ResetOnSpawn = false, DisplayOrder = 55, IgnoreGuiInset = true})
        Core.protectGui(UI.ToggleGui)
        UI.GUI = UILib.new("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = 45,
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

        local edge = 14
        Core.makeWindowDraggable(UI.Main, {
            Header,
            UILib.new("Frame", {Size = UDim2.new(1, 12, 0, edge), Position = UDim2.fromOffset(-6, -6), BackgroundTransparency = 1, Active = true, ZIndex = 6}, UI.Main),
            UILib.new("Frame", {Size = UDim2.new(1, 12, 0, edge), Position = UDim2.new(0, -6, 1, -edge + 6), BackgroundTransparency = 1, Active = true, ZIndex = 15}, UI.Main),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, 12), Position = UDim2.fromOffset(-6, -6), BackgroundTransparency = 1, Active = true, ZIndex = 15}, UI.Main),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, 12), Position = UDim2.new(1, -edge + 6, 0, -6), BackgroundTransparency = 1, Active = true, ZIndex = 15}, UI.Main),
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
                TextSize = 9,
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
-- NEURAL AI SCANNER v4 [TURBO] — Game & Game Staff Audit Only
----------------------------------------------------------------
local ThreatScanner = {
    playerCache = {},
}

do
    local THREAT_KW = {
        "co-owner", "co owner", "coowner", "owner", "founder", "creator",
        "administrator", "admin", "moderator", "mod", "staff", "developer",
        "dev", "tester", "qa", "scripter", "builder", "modeler", "contributor",
        "manager", "director", "head", "supervisor", "support", "helper",
    }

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

    function ThreatScanner.inspectPlayer(plr, forceFresh)
        if not plr then return nil end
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
            for _, box in ipairs({plr, plr:FindFirstChild("leaderstats")}) do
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

        if plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            if head then
                for _, bb in ipairs(head:GetChildren()) do
                    if bb:IsA("BillboardGui") then
                        for _, d in ipairs(bb:GetDescendants()) do
                            if d:IsA("TextLabel") and d.Text ~= "" and matchStaffKw(d.Text) then
                                reasons[#reasons + 1] = "Overhead Tag: " .. d.Text:sub(1, 24)
                                break
                            end
                        end
                    end
                end
            end
        end

        for _, box in ipairs({plr:FindFirstChildOfClass("Backpack"), plr.Character}) do
            if box then
                for _, item in ipairs(box:GetChildren()) do
                    if item:IsA("Tool") then
                        local tn = item.Name:lower()
                        if tn:find("admin") or tn:find("ban") or tn:find("kick") or tn:find("btools") or tn:find("mod") or tn:find("staff") then
                            reasons[#reasons + 1] = "Staff Tool: " .. item.Name
                        end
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

        -- Parallel timeout-guarded Roblox Official Staff & Creator Group rank checks
        local netDone = 0
        local netTotal = (game.CreatorType == Enum.CreatorType.Group and game.CreatorId > 0) and 2 or 1

        task.spawn(function()
            local okRbx, isRbxAdmin = pcall(plr.IsInGroup, plr, 1200769)
            if okRbx and isRbxAdmin then
                reasons[#reasons + 1] = "Roblox Official Staff/Admin"
                severity = "CRITICAL"
            end
            netDone += 1
        end)

        if netTotal == 2 then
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
        local allPlayers = Players:GetPlayers()
        local threats = {}
        local doneCount = 0
        local total = #allPlayers
        for _, plr in ipairs(allPlayers) do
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
        return threats, allPlayers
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
            Text = "🌸 Yui Hub  |  NEURAL AI SCANNER v4 [TURBO]",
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
                strokeGrad.Rotation = (strokeGrad.Rotation + 4) % 360
                pulseT += 0.08
                if #detectedThreats > 0 and threatGlowStroke and threatGlowStroke.Parent then
                    local pulse = 0.5 + 0.5 * M.sin(pulseT * 4.2)
                    threatGlowStroke.Transparency = 0.04 + (1 - pulse) * 0.25
                    local tBtn = scanTabBtns["THREAT"]
                    if tBtn and activeFilter ~= "THREAT" then
                        tBtn.BackgroundColor3 = Color3.fromRGB(M.floor(115 + pulse * 95), 14, 34)
                    end
                end
                task.wait(0.08)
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
            local ping, memMb = 0, 0
            local metaDone, threatDone = false, false
            local playerCount = #Players:GetPlayers()

            task.spawn(function()
                pcall(function() ping = math.round(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) end)
                pcall(function() memMb = M.floor(Stats:GetTotalMemoryUsageMb() + 0.5) end)
            end)

            task.spawn(function()
                Core.fetchGameMetadata()
                metaDone = true
            end)

            task.spawn(function()
                playerCount = refreshThreatRows(false)
                threatDone = true
            end)

            local syncT0 = M.clock()
            while not (metaDone and threatDone) and (M.clock() - syncT0) < 1.55 do
                task.wait(0.04)
            end

            threatJoinConn = Players.PlayerAdded:Connect(function(newPlr)
                if not LoadGui.Parent then return end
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

            local steps = {
                {
                    "[1/6] Identifying Game & Experience Metadata...",
                    GameInfo.fetched and "PERFECT" or "PARTIAL",
                    "Game Identity & PlaceInfo",
                    M.fmtStr("%s | PlaceId: %d | GameId: %d", GameInfo.gameName, GameInfo.placeId, GameInfo.gameId),
                },
                {
                    "[2/6] Verifying Game Creator & Ownership Type...",
                    (GameInfo.creatorId > 0) and "PERFECT" or "PARTIAL",
                    "Creator & Group Registry",
                    M.fmtStr("Creator: %s | Type: %s | ID: %d", GameInfo.creatorName, GameInfo.creatorType, GameInfo.creatorId),
                },
                {
                    "[3/6] Checking Server Instance & Network Latency...",
                    "PERFECT",
                    "Server Instance & Connection",
                    M.fmtStr("Job: %s... | Ping: %dms | Mem: %dMB | Audit: %dms", jobPreview, ping, memMb, scanMs),
                },
                {
                    "[4/6] Verifying Local Avatar & UI Runtime...",
                    hasAvatarFile and "PERFECT" or "PARTIAL",
                    "Avatar Asset & Executor VM",
                    M.fmtStr("VM: %s | %s=%s", Core.ExecutorName, YUI_AVATAR_FILE, tostring(hasAvatarFile)),
                },
                {
                    "[5/6] Auditing Active Players & Group Ranks...",
                    (#detectedThreats > 0) and "RESTRICTED" or "PERFECT",
                    "Server Player & Group Role Scan",
                    M.fmtStr("Audited %d/%d active player(s) against Creator & Roblox Staff groups", playerCount, #Players:GetPlayers()),
                },
                {
                    "[6/6] Finalizing Staff / Admin Threat Assessment...",
                    (#detectedThreats > 0) and "RESTRICTED" or "PERFECT",
                    "Parallel Staff / Admin Threat Audit",
                    (#detectedThreats > 0)
                        and M.fmtStr("ALERT: %d Staff/Admin/Owner threat(s) found! Check Threats tab", #detectedThreats)
                        or M.fmtStr("Clean Server: 0 Staff, Mods, Devs or Owners across %d player(s)", playerCount),
                },
            }

            local stepWait = 0.09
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
                StatusText.Text = M.fmtStr("[AI-v4 READY] ✅ %d Optimal | ⚡ %d Partial | Score %d%% | 0 Threats", counts.PERFECT, counts.PARTIAL, finalScore)
                StatusText.TextColor3 = Theme.Green
                SummaryLabel.Text = "Game & Staff scan passed (0 threats). Tap LAUNCH HUB."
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
                StatusText.Text = "[AI-v4] Re-scanning game & server players..."
                StatusText.TextColor3 = Theme.CyberCyan
                task.spawn(function()
                    Core.fetchGameMetadata()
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
-- Sneeky War Tycoon Silent Aim, Wallcheck, FOV DrawLib & Bullet Hook
----------------------------------------------------------------
local rp = RaycastParams.new()
rp.FilterType = Enum.RaycastFilterType.Exclude
rp.IgnoreWater = true

local function isVisible(part, origin)
    local char = Player.Character
    if not (char and part) then
        return false, nil
    end

    local filterList = {char}
    local lps = workspace:FindFirstChild("LocalPartStorage")
    if lps then
        filterList[#filterList + 1] = lps
    end

    local gs = workspace:FindFirstChild("Game Systems")
    if gs then
        for _, childName in ipairs({
            "ACS_WorkSpace",
            "Boat Workspace",
            "Tank Workspace",
            "Vehicle Workspace",
            "Helicopter Workspace",
            "Hovercraft Workspace",
            "Plane Workspace",
            "Gunship Workspace",
            "Submarine Workspace",
            "FireDamage",
        }) do
            local sub = gs:FindFirstChild(childName)
            if sub then
                filterList[#filterList + 1] = sub
            end
        end
    end

    rp.FilterDescendantsInstances = filterList

    local dir = part.Position - origin
    local result = workspace:Raycast(origin, dir, rp)
    if not result then
        return true, nil
    end

    if result.Instance:IsDescendantOf(part.Parent) then
        return true, result.Instance
    end

    return false, result.Instance
end

local function getTarget(origin)
    if not Config.Active or not Env.sneeky_silent_aim then
        return nil
    end

    local cam = workspace.CurrentCamera
    if not cam then
        return nil
    end
    origin = origin or cam.CFrame.Position

    local isMobile = UIS.TouchEnabled and not UIS.KeyboardEnabled and not UIS.MouseEnabled
    local refPos = isMobile and Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2) or UIS:GetMouseLocation()
    local cPart, cDistance = nil, tonumber(Env.sneeky_fov_size) or 140

    for _, player in next, Players:GetPlayers() do
        if player == Player then continue end

        local char = player.Character
        if not char or char:FindFirstChildOfClass("ForceField") then continue end

        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum and hum.Health <= 0 then continue end

        local tPart = char:FindFirstChild("Head") or char.PrimaryPart or char:FindFirstChild("HumanoidRootPart")
        if not tPart then continue end

        local pos, onScreen = cam:WorldToViewportPoint(tPart.Position)
        if not onScreen then continue end

        if Env.sneeky_wallcheck then
            local v, nTPart = isVisible(tPart, origin)
            if not v then
                local fallbackPart = char.PrimaryPart or char:FindFirstChild("HumanoidRootPart")
                if fallbackPart and fallbackPart ~= tPart then
                    v, nTPart = isVisible(fallbackPart, origin)
                end
                if not v then continue end
            end
            if nTPart then
                tPart = nTPart
            end
        end

        local distance = (Vector2.new(pos.X, pos.Y) - refPos).Magnitude
        if distance < cDistance then
            cPart = tPart
            cDistance = distance
        end
    end

    return cPart
end

Env.__YUI_SILENT_GET_TARGET = getTarget

local DrawLib = {}
DrawLib.__index = DrawLib

function DrawLib.new(sFOV, tFunc, mCenter)
    local self = setmetatable({}, DrawLib)
    self.size = tonumber(sFOV) or 140
    self.func = tFunc
    self.on = false
    self.center = mCenter and (UIS.TouchEnabled and not UIS.KeyboardEnabled and not UIS.MouseEnabled)

    if DrawingImmediate then
        self.signal = DrawingImmediate.GetPaint(1)
    elseif Drawing and cleardrawcache then
        self.fov = Drawing.new("Circle")
        self.fov.Color = Color3.new(1, 0, 0)
        self.fov.Radius = M.clamp(self.size == math.huge and 9999 or self.size, 0, 9999)
        self.fov.Thickness = 1
        self.fov.Transparency = 1
        self.fov.Filled = false
        self.fov.NumSides = 256
        self.fov.Visible = self.on

        self.line = Drawing.new("Line")
        self.line.Thickness = 2
        self.line.Color = Color3.new(1, 0, 0)
        self.line.Transparency = 0.5
        self.line.Visible = self.on
    else
        self.p = Instance.new("ScreenGui")
        self.p.ResetOnSpawn = false
        self.p.IgnoreGuiInset = true
        self.p.DisplayOrder = 40
        Core.protectGui(self.p)

        do
            self.fov = Instance.new("Frame", self.p)
            self.fov.Name = Core.randomGuidName()
            self.fov.AnchorPoint = Vector2.new(0.5, 0.5)
            local r = M.clamp(self.size == math.huge and 9999 or self.size, 0, 9999)
            self.fov.Size = UDim2.new(0, r * 2, 0, r * 2)
            self.fov.Position = UDim2.new(0, 0, 0, 0)
            self.fov.BackgroundTransparency = 1
            self.fov.Visible = self.on

            local corner = Instance.new("UICorner", self.fov)
            corner.Name = Core.randomGuidName()
            corner.CornerRadius = UDim.new(1, 0)

            local stroke = Instance.new("UIStroke", self.fov)
            stroke.Name = Core.randomGuidName()
            stroke.Color = Color3.new(1, 0, 0)
            stroke.Thickness = 1
            stroke.LineJoinMode = Enum.LineJoinMode.Round
            stroke.Transparency = 0
            self.fovStroke = stroke
        end

        do
            self.line = Instance.new("Frame", self.p)
            self.line.Name = Core.randomGuidName()
            self.line.AnchorPoint = Vector2.new(0.5, 0.5)
            self.line.Size = UDim2.new(0, 0, 0, 0)
            self.line.Position = UDim2.new(0, 0, 0, 0)
            self.line.BackgroundTransparency = 0.5
            self.line.Visible = self.on

            local lStroke = Instance.new("UIStroke", self.line)
            lStroke.Name = Core.randomGuidName()
            lStroke.Color = Color3.new(1, 0, 0)
            lStroke.Thickness = 1
            lStroke.LineJoinMode = Enum.LineJoinMode.Round
            lStroke.Transparency = 0.5
        end
    end

    local function cSet(isGreen)
        local colour = isGreen and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
        if self.p then
            if self.fovStroke then
                self.fovStroke.Color = colour
            end
        elseif self.signal then
            return colour
        elseif self.fov then
            self.fov.Color = colour
        end
    end

    self.connection = self.signal and self.signal:Connect(function()
        if self.on and Config.Active then
            local cam = workspace.CurrentCamera
            if not cam then return end
            local pos = self.center and Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2) or UIS:GetMouseLocation()
            local set = false
            local renderRadius = M.clamp(self.size == math.huge and 9999 or self.size, 0, 9999)

            local c, cpos = self.func(cam.CFrame.Position)
            if c or cpos then
                local p, onScreen = cam:WorldToViewportPoint(cpos or (c.ClassName == "Model" and c:GetPivot().Position or c.Position))
                if onScreen then
                    p = Vector2.new(p.X, p.Y)
                    DrawingImmediate.Line(pos, p, Color3.new(1, 0, 0), 1, 2)
                    set = true
                else
                    set = false
                end
            else
                set = false
            end
            DrawingImmediate.Circle(pos, renderRadius, cSet(set), 1, 256, 1)
        end
    end) or RunService.RenderStepped:Connect(function()
        local cam = workspace.CurrentCamera
        if self.on and Config.Active and cam then
            local pos = self.center and Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2) or UIS:GetMouseLocation()
            local renderRadius = M.clamp(self.size == math.huge and 9999 or self.size, 0, 9999)

            if self.fov then
                if self.p then
                    self.fov.Position = UDim2.new(0, pos.X, 0, pos.Y)
                    self.fov.Size = UDim2.new(0, renderRadius * 2, 0, renderRadius * 2)
                else
                    self.fov.Position = pos
                    self.fov.Radius = renderRadius
                end
                self.fov.Visible = true
            end

            if self.line then
                local c, cpos = self.func(cam.CFrame.Position)
                if c or cpos then
                    local p, onScreen = cam:WorldToViewportPoint(cpos or (c.ClassName == "Model" and c:GetPivot().Position or c.Position))
                    if onScreen then
                        p = Vector2.new(p.X, p.Y)
                        if self.p then
                            local npos = (pos + p) / 2
                            local l = (pos - p).Magnitude
                            local a = math.atan2(p.Y - pos.Y, p.X - pos.X)

                            self.line.Position = UDim2.fromOffset(npos.X, npos.Y)
                            self.line.Size = UDim2.fromOffset(l, 0)
                            self.line.Rotation = math.deg(a)
                        else
                            self.line.From = pos
                            self.line.To = p
                        end
                        self.line.Visible = true
                        cSet(true)
                        return
                    end
                end
                self.line.Visible = false
                cSet(false)
            end
        else
            if self.fov then self.fov.Visible = false end
            if self.line then self.line.Visible = false end
            cSet(false)
        end
    end)

    return self
end

function DrawLib:set(sFOV)
    self.size = tonumber(sFOV) or 140
end

function DrawLib:start()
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
        self.line = nil
    elseif self.signal then
        self.signal = nil
    else
        pcall(function()
            if self.fov and self.fov.Remove then self.fov:Remove() end
            if self.line and self.line.Remove then self.line:Remove() end
            if type(cleardrawcache) == "function" then
                cleardrawcache()
            end
        end)
    end
end

local function setupWarTycoonBulletHook()
    if Env.__YUI_WT_HOOKED then
        Runtime.HookStatus = "ActiveCast Hooked (Bullet Redirect ON)"
        return true
    end
    if not (type(hookfunction) == "function" and type(require) == "function") then
        Runtime.HookStatus = "Executor missing hookfunction/require"
        return false, Runtime.HookStatus
    end

    local bfs = ReplicatedStorage:FindFirstChild("BulletFireSystem") or ReplicatedStorage:WaitForChild("BulletFireSystem", 8)
    local fcr = bfs and (bfs:FindFirstChild("FastCastRedux") or bfs:WaitForChild("FastCastRedux", 5))
    local acMod = fcr and (fcr:FindFirstChild("ActiveCast") or fcr:WaitForChild("ActiveCast", 5))
    if not acMod then
        Runtime.HookStatus = "ActiveCast module not found (Non-War Tycoon?)"
        return false, Runtime.HookStatus
    end

    local okReq, ac = pcall(require, acMod)
    if not okReq or type(ac) ~= "table" or type(rawget(ac, "new")) ~= "function" then
        Runtime.HookStatus = "Failed to require ActiveCast"
        return false, Runtime.HookStatus
    end

    local old
    old = clonefunction(hookfunction(rawget(ac, "new"), newcclosure(function(_, origin, __, ___, ...)
        local getter = Env.__YUI_SILENT_GET_TARGET
        local c = getter and getter(origin) or nil
        if c then
            local dir = c.Position - origin
            return old(_, origin, dir, dir.Unit * 9e9, ...)
        end
        return old(_, origin, __, ___, ...)
    end)))

    Env.__YUI_WT_HOOKED = true
    Runtime.HookStatus = "ActiveCast Hooked (Bullet Redirect ON)"
    return true
end

----------------------------------------------------------------
-- Video-Style Player ESP (Name: <Name> | Health: <Health> | Studs: <Studs>)
----------------------------------------------------------------
local ESPModule = {}

function ESPModule.ensureGui()
    if Runtime.ESP.Gui and Runtime.ESP.Gui.Parent then
        return Runtime.ESP.Gui
    end
    local gui = Instance.new("ScreenGui")
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 35
    Core.protectGui(gui)
    Runtime.ESP.Gui = gui
    return gui
end

function ESPModule.removeEntry(plr)
    local entry = Runtime.ESP.Entries[plr]
    if entry then
        if entry.billboard then pcall(function() entry.billboard:Destroy() end) end
        if entry.highlight then pcall(function() entry.highlight:Destroy() end) end
        Runtime.ESP.Entries[plr] = nil
    end
end

function ESPModule.getOrCreateEntry(plr)
    local entry = Runtime.ESP.Entries[plr]
    local espGui = ESPModule.ensureGui()
    if entry and entry.billboard and entry.billboard.Parent and entry.highlight and entry.highlight.Parent then
        return entry
    end
    ESPModule.removeEntry(plr)

    local bb = Instance.new("BillboardGui")
    bb.Name = Core.randomGuidName()
    bb.AlwaysOnTop = true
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

    local hl = Instance.new("Highlight")
    hl.Name = Core.randomGuidName()
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.FillTransparency = 0.65
    hl.OutlineTransparency = 0.15
    hl.Enabled = false
    hl.Parent = espGui

    entry = {
        billboard = bb,
        label     = lbl,
        highlight = hl,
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

    Runtime.ESP.Conn = Core.trackCombat(RunService.RenderStepped:Connect(function()
        if not Config.Active or not Env.sneeky_esp then
            for _, entry in pairs(Runtime.ESP.Entries) do
                if entry.billboard then entry.billboard.Enabled = false end
                if entry.highlight then entry.highlight.Enabled = false end
            end
            return
        end

        local myChar = Player.Character
        local myRoot = myChar and (myChar:FindFirstChild("HumanoidRootPart") or myChar.PrimaryPart or myChar:FindFirstChild("Head"))
        local cam = workspace.CurrentCamera
        local refOrigin = (myRoot and myRoot.Position) or (cam and cam.CFrame.Position)

        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= Player then
                local entry = ESPModule.getOrCreateEntry(plr)
                local char = plr.Character
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                local head = char and char:FindFirstChild("Head")
                local root = char and (head or char.PrimaryPart or char:FindFirstChild("HumanoidRootPart"))

                if char and hum and hum.Health > 0 and root then
                    local hp = M.floor(hum.Health * 10 + 0.5) / 10
                    local studs = refOrigin and M.floor((root.Position - refOrigin).Magnitude + 0.5) or 0
                    local teamCol = (plr.TeamColor and plr.TeamColor.Color) or Theme.Green

                    entry.label.Text = M.fmtStr("Name: %s | Health: %s | Studs: %d", plr.Name, tostring(hp), studs)
                    entry.billboard.Adornee = head or root
                    entry.billboard.Enabled = true

                    entry.highlight.FillColor = teamCol
                    entry.highlight.OutlineColor = teamCol
                    entry.highlight.Adornee = char
                    entry.highlight.Enabled = true
                else
                    entry.billboard.Enabled = false
                    entry.highlight.Enabled = false
                end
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

local function startCombatAndVisualSystems()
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
    task.spawn(setupWarTycoonBulletHook)
end

local function stopCombatAndVisualSystems()
    for _, c in ipairs(Runtime.combatConns) do
        pcall(function() c:Disconnect() end)
    end
    Runtime.combatConns = {}
    if Runtime.FovDraw then
        pcall(function() Runtime.FovDraw:terminate() end)
        Runtime.FovDraw = nil
    end
    ESPModule.stop()
end

----------------------------------------------------------------
-- Yui Hub UI (Main First: Silent Aim, FOV 0-inf Default 140, Wallcheck, ESP)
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

    local TabNames = {"Main", "Visual", "Home", "Misc", "Settings"}
    local ActiveTabPill, TabBtnHolder = UILib.createMainChrome(UI, myGen, 478, 340, 34, #TabNames)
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

    -- Main Tab (First — Silent Aim, FOV Circle, FOV Size 0-inf Default 140, Wallcheck, Player ESP)
    local _, _, hookSubLbl = addStatusCard(
        Pages["Main"],
        1,
        "🎯 War Tycoon Combat & ESP Suite",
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
        "🎯 Silent Aim (FastCast Bullet TP)",
        "Redirects bullets inside FOV to closest visible enemy",
        "sneeky_silent_aim",
        function() return Env.sneeky_silent_aim end,
        function(v) Env.sneeky_silent_aim = v end,
        "Main",
        25
    )

    addToggleCard(
        Pages["Main"],
        3,
        "⭕ FOV Circle & Tracer (Red / Green)",
        "Green when enemy detected inside FOV • Red when no enemy",
        "sneeky_fov_toggle",
        function() return Env.sneeky_fov_toggle end,
        function(v)
            Env.sneeky_fov_toggle = v
            if Runtime.FovDraw then
                if v then Runtime.FovDraw:start() else Runtime.FovDraw:stop() end
            end
        end,
        "Main",
        70
    )

    addInputCard(
        Pages["Main"],
        4,
        "📏 FOV Radius (0 - inf)",
        "Default 140 (War Tycoon Sniper Scope) — type 0..inf",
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
        115
    )

    addToggleCard(
        Pages["Main"],
        5,
        "🧱 Wallcheck (Cover Detection)",
        "ON: Ignores enemies behind walls • OFF: Shoots through walls",
        "sneeky_wallcheck",
        function() return Env.sneeky_wallcheck end,
        function(v) Env.sneeky_wallcheck = v end,
        "Main",
        160
    )

    addToggleCard(
        Pages["Main"],
        6,
        "👁️ Player ESP (Name | Health | Studs)",
        "Overhead tag + team highlight matching video style",
        "sneeky_esp",
        function() return Env.sneeky_esp end,
        function(v) Env.sneeky_esp = v end,
        "Main",
        205
    )

    -- Visual Tab (Synced ESP & FOV Quick Controls)
    addStatusCard(
        Pages["Visual"],
        1,
        "👁️ Visual & ESP Controls",
        "Synced live with Main tab settings",
        Theme.SakuraSoft
    )

    addToggleCard(
        Pages["Visual"],
        2,
        "👁️ Player ESP (Name | Health | Studs)",
        "Shows Name, Health, Studs and AlwaysOnTop highlight",
        "sneeky_esp",
        function() return Env.sneeky_esp end,
        function(v) Env.sneeky_esp = v end,
        "Visual",
        30
    )

    addToggleCard(
        Pages["Visual"],
        3,
        "⭕ FOV Circle & Tracer",
        "Turns green on enemy lock, red when idle",
        "sneeky_fov_toggle",
        function() return Env.sneeky_fov_toggle end,
        function(v)
            Env.sneeky_fov_toggle = v
            if Runtime.FovDraw then
                if v then Runtime.FovDraw:start() else Runtime.FovDraw:stop() end
            end
        end,
        "Visual",
        80
    )

    addInputCard(
        Pages["Visual"],
        4,
        "📏 FOV Radius (0 - inf)",
        "Default 140 — type any number >= 0 or inf",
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
        "Visual",
        130
    )

    -- Home Tab (Game & Staff Status Summary)
    addStatusCard(
        Pages["Home"],
        1,
        "🌸 Yui Hub  •  War Tycoon Edition",
        "Silent Aim + Dynamic FOV + Wallcheck + Video ESP active",
        Theme.CyberCyan
    )
    addStatusCard(
        Pages["Home"],
        2,
        "🎮 Game: " .. GameInfo.gameName,
        M.fmtStr("PlaceId: %d  |  Creator: %s (%s)", GameInfo.placeId, GameInfo.creatorName, GameInfo.creatorType),
        Theme.SakuraSoft
    )
    addStatusCard(
        Pages["Home"],
        3,
        "🖼️ Toggle Avatar: " .. YUI_AVATAR_FILE,
        (type(YUI_AVATAR_BASE64) == "string" and YUI_AVATAR_BASE64:match("%S"))
            and "Embedded Base64 avatar loaded"
            or "Empty slot ready — paste Base64 inside YUI_AVATAR_BASE64 = [[ ]]",
        Theme.Green
    )

    -- Misc Tab
    addStatusCard(
        Pages["Misc"],
        1,
        "✨ Misc Tab",
        "ActiveCast Hook: " .. Runtime.HookStatus,
        Theme.Muted
    )

    -- Settings Tab (UI Lifecycle Controls: Re-Run AI Scanner, Refresh UI, Kill Switch)
    addStatusCard(
        Pages["Settings"],
        1,
        "🛡️ AI Game & Staff Scanner",
        M.fmtStr("Server Players: %d  |  VM: %s", #Players:GetPlayers(), Core.ExecutorName),
        Theme.CyberCyan
    )

    local RescanLaunchBtn = UILib.new("TextButton", {
        Size = UDim2.new(1, -6, 0, 30),
        BackgroundColor3 = Color3.fromRGB(36, 24, 54),
        Text = "🔍 Open AI Game & Staff Scanner",
        TextColor3 = Theme.CyberCyan,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        LayoutOrder = 2,
        ZIndex = 4,
    }, Pages["Settings"])
    UILib.corner(RescanLaunchBtn, UDim.new(0, 7))
    UILib.stroke(RescanLaunchBtn, Theme.CyberCyan, 1)
    UILib.attachPressSpring(RescanLaunchBtn)

    local RefreshBtn = UILib.new("TextButton", {
        Size = UDim2.new(1, -6, 0, 30),
        BackgroundColor3 = Color3.fromRGB(48, 28, 74),
        Text = "🔄 Refresh UI (Reload Clean)",
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        LayoutOrder = 3,
        ZIndex = 4,
    }, Pages["Settings"])
    UILib.corner(RefreshBtn, UDim.new(0, 7))
    UILib.stroke(RefreshBtn, Theme.SakuraPink, 1)
    UILib.attachPressSpring(RefreshBtn)

    local KillBtn = UILib.new("TextButton", {
        Size = UDim2.new(1, -6, 0, 30),
        BackgroundColor3 = Theme.Red,
        Text = "💀 Kill Switch (Close & Unload UI)",
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        LayoutOrder = 4,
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

    RescanLaunchBtn.MouseButton1Click:Connect(function()
        Core.playMeowSFX()
        if UI.Main then UI.Main.Visible = false end
        ThreatScanner.runLoadingScanner(function()
            if UI.Main then UI.Main.Visible = true end
        end, onKill)
    end)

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
    teardownUIOnly()
    Config.Active = true
    Config.Minimized = false
    startCombatAndVisualSystems()
    buildPlainHubUI(hardRefresh, destroyAll)
end

destroyAll = function()
    Config.Active = false
    Env.__YUI_HUB_LOADED = false
    Env.__YUI_SILENT_GET_TARGET = nil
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

-- Run AI Game & Staff Scanner FIRST, then open Yui Hub UI and start Silent Aim + FOV + Wallcheck + ESP
ThreatScanner.runLoadingScanner(function()
    startCombatAndVisualSystems()
    buildPlainHubUI(hardRefresh, destroyAll)
end, destroyAll)

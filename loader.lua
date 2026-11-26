--[[
    yui Hub     |      PRIVATE 👾🤖
    Target Domain: War Tycoon / Warfare Tycoon (BlueStacks / Mobile / PC Optimized)
    Architecture:
      - Zero-Lag Silent Aim + Bullet Teleport + Guaranteed R15 Wallbang (FOV ON or OFF)
      - Fast-Path __namecall + Optional Legacy Mouse Hook (No __index Freeze on BlueStacks)
      - Embedded Base64 Avatar Loader -> yui_avatar.jpg (Toggle Button + Header Badge)
      - Video-Matched Dynamic FOV Ring (Red = Clear | Green = Enemy Locked)
      - Video-Matched Player ESP ("Name: <Player> | Health: <HP> | Studs: <Dist>")
      - Modern Cute Pink Cyber-Hacker Glass UI (Zero Sharp Edges, Static Zero-Overdraw Mode)
      - Built-In F9 Hook Probe (For verifying live game raycast/remote callers)
]]

if not game:IsLoaded() then
    pcall(function()
        game.Loaded:Wait()
    end)
end

--// Embedded Base64 Avatar (.jpg) — Paste raw Base64 of yui_avatar.jpg inside [[ ]]
local YUI_AVATAR_BASE64 = [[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]]
local YUI_AVATAR_FILE   = "yui_avatar.jpg"

local getgenv = (type(getgenv) == "function" and getgenv) or function() return _G end
local env = getgenv()

-- Clean up previous active instance on re-execution
if env.__YUI_HUB_LOADED and type(env.__YUI_HUB_CLEANUP) == "function" then
    pcall(env.__YUI_HUB_CLEANUP)
end
env.__YUI_HUB_LOADED = true

--// Build-Agnostic Config & Backwards-Compatible Globals
local CONFIG = {
    MaxRaycastLength   = 14500, -- Roblox Workspace:Raycast hard cap is 15000
    MaxLegacyRayLength = 4900,  -- Roblox FindPartOnRay* hard cap is 5000
    BulletTpBackOffset = 2.5,   -- Studs behind hit point along incoming direction
    BulletTpRayLength  = 10.0,  -- Short ray guaranteed to intersect LockedPart
    TargetScanInterval = 0.05,  -- 20 Hz target acquisition (live pos read at fire time)
    LosCacheInterval   = 0.12,  -- Cached visibility raycast interval
    HudRefreshInterval = 0.20,  -- 5 Hz ESP & telemetry text refresh
    FxAnimInterval     = 0.10,  -- 10 Hz when optional neon animation is turned ON
    ProbeMaxLogs       = 20,
    -- Note: Game-specific remote names are NOT hardcoded (unverified on current build).
    -- Enable "HOOK PROBE" in Visuals tab to inspect live raycast & FireServer callers.
}

if env.yui_silent_aim == nil then
    env.yui_silent_aim = (env.sneeky_silent_aim ~= nil) and env.sneeky_silent_aim or true
end
if env.yui_bullet_tp == nil then
    env.yui_bullet_tp = true
end
if env.yui_wallbang == nil then
    if env.yui_wallcheck ~= nil then
        env.yui_wallbang = not env.yui_wallcheck
    elseif env.sneeky_wallcheck ~= nil then
        env.yui_wallbang = not env.sneeky_wallcheck
    else
        env.yui_wallbang = true
    end
end
env.yui_wallcheck = not env.yui_wallbang
env.sneeky_wallcheck = not env.yui_wallbang

if env.yui_fov_enabled == nil then
    env.yui_fov_enabled = (env.yui_fov_visible ~= nil) and env.yui_fov_visible or true
end
if env.yui_fov_visible == nil then
    env.yui_fov_visible = env.yui_fov_enabled
end
if env.yui_fov_size == nil then
    env.yui_fov_size = tonumber(env.sneeky_fov_size) or 140
end
if env.yui_esp_enabled == nil then env.yui_esp_enabled = true end
if env.yui_teamcheck == nil then env.yui_teamcheck = true end
if env.yui_skip_shield == nil then env.yui_skip_shield = true end
if env.yui_neon_fx == nil then env.yui_neon_fx = false end -- OFF by default for max BlueStacks/Mobile FPS
if env.yui_hit_part == nil then env.yui_hit_part = "Head" end -- "Head" | "Torso" | "HumanoidRootPart"
if env.yui_toggle_image == nil or env.yui_toggle_image == "yui_hub.png" then
    env.yui_toggle_image = YUI_AVATAR_FILE
end

--// Services & Executor Polyfills
local cloneref = (type(cloneref) == "function") and cloneref or function(obj) return obj end
local hookfunc = (type(hookfunction) == "function" and hookfunction)
    or (type(replaceclosure) == "function" and replaceclosure)
    or nil
local getCallingScript = (type(getcallingscript) == "function") and getcallingscript or nil
local IsExecutorCall = (type(checkcaller) == "function") and checkcaller or function() return false end

-- Keep un-clonerefed RawWorkspace for O(1) rawequal checks inside hooks (zero __index calls)
local RawWorkspace = game:GetService("Workspace")
local Workspace = cloneref(RawWorkspace)
local Players = cloneref(game:GetService("Players"))
local RunService = cloneref(game:GetService("RunService"))
local UserInputService = cloneref(game:GetService("UserInputService"))
local TweenService = cloneref(game:GetService("TweenService"))
local CoreGui = cloneref(game:GetService("CoreGui"))
local Teams = cloneref(game:GetService("Teams"))

local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
    task.wait()
    LocalPlayer = Players.LocalPlayer
end

local RawCamera = RawWorkspace.CurrentCamera
local Camera = RawCamera
local LocalHead = nil
local CachedCamLook = Vector3.new(0, 0, -1)

--// Pure-Luau + Executor Base64 Decoder -> yui_avatar.jpg Asset Loader
local B64_LOOKUP = {}
do
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    for i = 1, #alphabet do
        B64_LOOKUP[string.byte(alphabet, i)] = i - 1
    end
end

local function DecodeBase64(rawStr)
    if type(rawStr) ~= "string" or rawStr == "" then
        return nil
    end

    -- Strip optional data:image/jpeg;base64, prefix and all whitespace
    local clean = rawStr:gsub("^data:[^,]+,", ""):gsub("%s+", "")
    if clean == "" then
        return nil
    end

    local nativeDecode = (type(crypt) == "table" and (crypt.base64decode or crypt.base64_decode))
        or (type(base64) == "table" and base64.decode)
        or (type(base64_decode) == "function" and base64_decode)
        or (type(syn) == "table" and type(syn.crypt) == "table" and type(syn.crypt.base64) == "table" and syn.crypt.base64.decode)
        or nil

    if type(nativeDecode) == "function" then
        local ok, decoded = pcall(nativeDecode, clean)
        if ok and type(decoded) == "string" and #decoded > 0 then
            return decoded
        end
    end

    local out = {}
    local len = #clean
    local idx = 1
    while idx <= len do
        local c1 = B64_LOOKUP[string.byte(clean, idx)]
        local c2 = B64_LOOKUP[string.byte(clean, idx + 1)]
        local b3 = string.byte(clean, idx + 2)
        local b4 = string.byte(clean, idx + 3)
        local c3 = b3 and B64_LOOKUP[b3] or nil
        local c4 = b4 and B64_LOOKUP[b4] or nil

        if c1 ~= nil and c2 ~= nil then
            local n = (c1 * 262144) + (c2 * 4096) + ((c3 or 0) * 64) + (c4 or 0)
            local o1 = math.floor(n / 65536) % 256
            local o2 = math.floor(n / 256) % 256
            local o3 = n % 256

            if c3 ~= nil and c4 ~= nil then
                out[#out + 1] = string.char(o1, o2, o3)
            elseif c3 ~= nil then
                out[#out + 1] = string.char(o1, o2)
            else
                out[#out + 1] = string.char(o1)
            end
        end
        idx += 4
    end

    local result = table.concat(out)
    return (#result > 0) and result or nil
end

local function LoadAvatarAsset(fileName, b64Data)
    local targetFile = (type(fileName) == "string" and fileName ~= "") and fileName or YUI_AVATAR_FILE

    if type(b64Data) == "string" and b64Data:match("%S") and type(writefile) == "function" then
        local bytes = DecodeBase64(b64Data)
        if bytes and #bytes > 0 then
            pcall(writefile, targetFile, bytes)
        end
    end

    local getAsset = (type(getcustomasset) == "function" and getcustomasset)
        or (type(getsynasset) == "function" and getsynasset)
        or nil
    if not getAsset then
        return ""
    end

    local ok, assetId = pcall(function()
        if type(isfile) == "function" and not isfile(targetFile) then
            return nil
        end
        return getAsset(targetFile)
    end)

    return (ok and type(assetId) == "string") and assetId or ""
end

--// Modern Cute Pink Cyber-Hacker Palette (OLED-Friendly Low-Glare Dark Base)
local THEME = {
    VoidBg       = Color3.fromRGB(10, 7, 17),
    ShellBg      = Color3.fromRGB(14, 10, 23),
    InnerBg      = Color3.fromRGB(19, 13, 30),
    HeaderBg     = Color3.fromRGB(28, 18, 43),
    CardBg       = Color3.fromRGB(25, 16, 38),
    CardActive   = Color3.fromRGB(46, 21, 59),
    InputBg      = Color3.fromRGB(13, 9, 22),
    ChipBg       = Color3.fromRGB(32, 20, 48),
    SwitchOff    = Color3.fromRGB(48, 32, 66),
    PinkHot      = Color3.fromRGB(255, 72, 172),
    PinkSakura   = Color3.fromRGB(255, 134, 204),
    PinkSoft     = Color3.fromRGB(255, 182, 226),
    PinkPale     = Color3.fromRGB(255, 232, 246),
    VioletPulse  = Color3.fromRGB(168, 84, 255),
    CyberMint    = Color3.fromRGB(64, 255, 196),
    BorderSoft   = Color3.fromRGB(76, 44, 104),
    FovEmpty     = Color3.fromRGB(255, 42, 66),
    FovLocked    = Color3.fromRGB(34, 255, 128),
    Danger       = Color3.fromRGB(255, 86, 122),
    TextBright   = Color3.fromRGB(255, 246, 252),
    TextMuted    = Color3.fromRGB(178, 148, 204),
}

local CORE_LIMBS = {
    Head = true, UpperTorso = true, LowerTorso = true, Torso = true,
    HumanoidRootPart = true, ["Left Arm"] = true, ["Right Arm"] = true,
    ["Left Leg"] = true, ["Right Leg"] = true,
}

local RAY_NAME_SET = {
    Raycast = true,
    FindPartOnRay = true,
    FindPartOnRayWithIgnoreList = true,
    FindPartOnRayWithWhitelist = true,
    Spherecast = true,
    Blockcast = true,
}

local CAM_RAY_SET = {
    ViewportPointToRay = true,
    ScreenPointToRay = true,
}

local IGNORED_CALLERS = {
    CameraModule = true,
    Popper = true,
    Poppercam = true,
    ZoomController = true,
    Invisicam = true,
    ControlModule = true,
    PlayerModule = true,
    Animate = true,
    RbxCharacterSounds = true,
}

--// Runtime State
local HooksActive   = true
local SilentAimOn   = env.yui_silent_aim == true
local BulletTpOn    = env.yui_bullet_tp == true
local WallbangOn    = env.yui_wallbang == true
local FovEnabled    = env.yui_fov_enabled == true
local FovVisible    = env.yui_fov_visible == true
local EspOn         = env.yui_esp_enabled == true
local TeamcheckOn   = env.yui_teamcheck == true
local SkipShieldOn  = env.yui_skip_shield == true
local NeonFxOn      = env.yui_neon_fx == true
local HookProbeOn   = false
local FovRadius     = math.clamp(tonumber(env.yui_fov_size) or 140, 10, 2500)
local HitPartMode   = env.yui_hit_part or "Head"

local LockedPart       = nil
local LockedPlayer     = nil
local LockedModel      = nil
local LastWallbangPart = nil
local InHook           = false
local ProbeCount       = 0

local Connections   = {}
local PlayerEntries = {}
local CachedFFA     = true
local LastFFATick   = 0
local UIOpen        = true
local ActiveTab     = "COMBAT"

local LOSParams = RaycastParams.new()
LOSParams.FilterType = Enum.RaycastFilterType.Exclude
LOSParams.IgnoreWater = true

-- Dedicated WallbangParams: guaranteed hit on R15 parts regardless of CanCollide/CollisionGroup
local WallbangParams = RaycastParams.new()
WallbangParams.FilterType = Enum.RaycastFilterType.Include
WallbangParams.IgnoreWater = true
WallbangParams.RespectCanCollide = false
WallbangParams.CollisionGroup = "Default"

local function AddConn(c)
    if c then
        table.insert(Connections, c)
    end
    return c
end

local function IsFiniteVec3(v)
    return typeof(v) == "Vector3"
        and v.X == v.X and v.Y == v.Y and v.Z == v.Z
        and math.abs(v.X) < 1e7 and math.abs(v.Y) < 1e7 and math.abs(v.Z) < 1e7
end

-- Only mutate RaycastParams when locked target actually changes (zero per-frame table allocs)
local function SyncWallbangFilter(part)
    if part == LastWallbangPart then
        return
    end
    LastWallbangPart = part
    if part and part.Parent then
        WallbangParams.FilterDescendantsInstances = { part }
    else
        WallbangParams.FilterDescendantsInstances = {}
    end
end

local function GetLiveTargetPart()
    local part = LockedPart
    if not part or not part.Parent then
        return nil, nil
    end
    local model = LockedModel
    if model and not model.Parent then
        return nil, nil
    end
    local pos = part.Position
    if not IsFiniteVec3(pos) then
        return nil, nil
    end
    return part, pos
end

-- Track LocalPlayer Head without per-raycast FindFirstChild calls
local function BindLocalCharacter(char)
    LocalHead = char and char:FindFirstChild("Head") or nil
    if char and not LocalHead then
        task.spawn(function()
            local h = char:WaitForChild("Head", 5)
            if h and char.Parent and LocalPlayer.Character == char then
                LocalHead = h
            end
        end)
    end
end
BindLocalCharacter(LocalPlayer.Character)
AddConn(LocalPlayer.CharacterAdded:Connect(BindLocalCharacter))
AddConn(LocalPlayer.CharacterRemoving:Connect(function()
    LocalHead = nil
end))

--// UI Geometry Helpers (Strict Zero Sharp Edges)
local function Round(parent, radiusPx)
    local c = Instance.new("UICorner")
    c.CornerRadius = radiusPx and UDim.new(0, radiusPx) or UDim.new(1, 0)
    c.Parent = parent
    return c
end

local function Stroke(parent, thickness, color, transparency)
    local s = Instance.new("UIStroke")
    s.Thickness = thickness or 1.2
    s.Color = color or THEME.BorderSoft
    s.Transparency = transparency or 0
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = parent
    return s
end

local function SmoothTween(obj, dur, goal, style, dir)
    local ok, tw = pcall(function()
        local ti = TweenInfo.new(dur, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out)
        local t = TweenService:Create(obj, ti, goal)
        t:Play()
        return t
    end)
    return ok and tw or nil
end

--// Load Avatar Once (Shared by Floating Toggle Button & Header Avatar)
local AvatarAssetId = LoadAvatarAsset(env.yui_toggle_image, YUI_AVATAR_BASE64)

--// Protected ScreenGui Mount
local Gui = Instance.new("ScreenGui")
Gui.Name = "yuiHub_CyberKawaii_Gui"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Gui.DisplayOrder = 999999

local function MountGui(targetGui)
    if type(gethui) == "function" then
        local ok = pcall(function()
            targetGui.Parent = gethui()
        end)
        if ok and targetGui.Parent then return end
    end
    local okCore = pcall(function()
        targetGui.Parent = CoreGui
    end)
    if okCore and targetGui.Parent then return end

    local pGui = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 15)
    if pGui then
        targetGui.Parent = pGui
    end
end
MountGui(Gui)

AddConn(Gui.AncestryChanged:Connect(function(_, parent)
    if env.__YUI_HUB_LOADED and not parent then
        task.defer(function()
            if env.__YUI_HUB_LOADED then
                MountGui(Gui)
            end
        end)
    end
end))

AddConn(RawWorkspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
    RawCamera = RawWorkspace.CurrentCamera
    Camera = RawCamera
end))

--// Video-Matched Dynamic FOV Ring (Natively centered via scale 0.5, 0.5 — zero per-frame updates)
local FovCircle = Instance.new("Frame")
FovCircle.Name = "yuiFovCircle"
FovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FovCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
FovCircle.Size = UDim2.new(0, FovRadius * 2, 0, FovRadius * 2)
FovCircle.BackgroundTransparency = 1
FovCircle.Visible = FovEnabled and FovVisible
FovCircle.ZIndex = 2
FovCircle.Parent = Gui
Round(FovCircle)

local FovStroke = Stroke(FovCircle, 1.9, THEME.FovEmpty, 0.08)

--// Floating Circular Avatar Toggle Button (Uses YUI_AVATAR_BASE64 -> yui_avatar.jpg)
local ToggleShell = Instance.new("Frame")
ToggleShell.Name = "yuiHubToggleShell"
ToggleShell.AnchorPoint = Vector2.new(0.5, 0.5)
ToggleShell.Position = UDim2.new(0.065, 0, 0.45, 0)
ToggleShell.Size = UDim2.new(0, 62, 0, 62)
ToggleShell.BackgroundColor3 = THEME.PinkHot
ToggleShell.BackgroundTransparency = 0.84
ToggleShell.BorderSizePixel = 0
ToggleShell.ZIndex = 88
ToggleShell.Parent = Gui
Round(ToggleShell)

local ToggleAuraGrad = Instance.new("UIGradient")
ToggleAuraGrad.Rotation = 45
ToggleAuraGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0.0, THEME.PinkHot),
    ColorSequenceKeypoint.new(0.5, THEME.VioletPulse),
    ColorSequenceKeypoint.new(1.0, THEME.CyberMint),
})
ToggleAuraGrad.Parent = ToggleShell

local ToggleButton = Instance.new("ImageButton")
ToggleButton.Name = "yuiHubToggleBtn"
ToggleButton.AnchorPoint = Vector2.new(0.5, 0.5)
ToggleButton.Position = UDim2.new(0.5, 0, 0.5, 0)
ToggleButton.Size = UDim2.new(0, 54, 0, 54)
ToggleButton.BackgroundColor3 = THEME.ShellBg
ToggleButton.BorderSizePixel = 0
ToggleButton.AutoButtonColor = false
ToggleButton.ScaleType = Enum.ScaleType.Crop
ToggleButton.Image = AvatarAssetId
ToggleButton.ZIndex = 90
ToggleButton.Parent = ToggleShell
Round(ToggleButton)

local ToggleStroke = Stroke(ToggleButton, 2.4, Color3.fromRGB(255, 255, 255), 0.02)
local ToggleGrad = Instance.new("UIGradient")
ToggleGrad.Rotation = 135
ToggleGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0.0, THEME.PinkHot),
    ColorSequenceKeypoint.new(0.5, THEME.VioletPulse),
    ColorSequenceKeypoint.new(1.0, THEME.PinkSoft),
})
ToggleGrad.Parent = ToggleStroke

if AvatarAssetId == "" then
    local FallbackFace = Instance.new("TextLabel")
    FallbackFace.Size = UDim2.new(1, 0, 0, 22)
    FallbackFace.Position = UDim2.new(0, 0, 0, 10)
    FallbackFace.BackgroundTransparency = 1
    FallbackFace.Font = Enum.Font.GothamBlack
    FallbackFace.TextSize = 13
    FallbackFace.TextColor3 = THEME.PinkPale
    FallbackFace.Text = "YUI"
    FallbackFace.ZIndex = 91
    FallbackFace.Parent = ToggleButton

    local FallbackSub = Instance.new("TextLabel")
    FallbackSub.Size = UDim2.new(1, 0, 0, 12)
    FallbackSub.Position = UDim2.new(0, 0, 0, 31)
    FallbackSub.BackgroundTransparency = 1
    FallbackSub.Font = Enum.Font.Code
    FallbackSub.TextSize = 8
    FallbackSub.TextColor3 = THEME.PinkSakura
    FallbackSub.Text = "♡.jpg"
    FallbackSub.ZIndex = 91
    FallbackSub.Parent = ToggleButton
end

-- Live Target Lock Indicator Pip on Floating Toggle Button
local ToggleStatusPip = Instance.new("Frame")
ToggleStatusPip.Name = "LockPip"
ToggleStatusPip.AnchorPoint = Vector2.new(1, 1)
ToggleStatusPip.Position = UDim2.new(1, -2, 1, -2)
ToggleStatusPip.Size = UDim2.new(0, 14, 0, 14)
ToggleStatusPip.BackgroundColor3 = THEME.PinkHot
ToggleStatusPip.BorderSizePixel = 0
ToggleStatusPip.ZIndex = 95
ToggleStatusPip.Parent = ToggleShell
Round(ToggleStatusPip)
Stroke(ToggleStatusPip, 2.0, THEME.VoidBg, 0)

--// Main Cyber-Kawaii Glassmorphic Panel (Zero Sharp Edges, Low-Overdraw BlueStacks Safe)
local PANEL_W = 344
local PANEL_H = 426

local HubFrame = Instance.new("Frame")
HubFrame.Name = "yuiHubMainFrame"
HubFrame.AnchorPoint = Vector2.new(0.5, 0.5)
HubFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
HubFrame.Size = UDim2.new(0, PANEL_W, 0, PANEL_H)
HubFrame.BackgroundColor3 = THEME.VoidBg
HubFrame.BackgroundTransparency = 0.04
HubFrame.BorderSizePixel = 0
HubFrame.ClipsDescendants = false
HubFrame.ZIndex = 10
HubFrame.Parent = Gui
Round(HubFrame, 28)

local HubScale = Instance.new("UIScale")
HubScale.Scale = 1
HubScale.Parent = HubFrame

-- Single Lightweight Soft Ambient Halo (Replaces heavy multi-layer overdraw for 60 FPS on BlueStacks)
local SoftHalo = Instance.new("Frame")
SoftHalo.Name = "SoftHalo"
SoftHalo.AnchorPoint = Vector2.new(0.5, 0.5)
SoftHalo.Position = UDim2.new(0.5, 0, 0.5, 0)
SoftHalo.Size = UDim2.new(1, 12, 1, 12)
SoftHalo.BackgroundColor3 = THEME.PinkHot
SoftHalo.BackgroundTransparency = 0.88
SoftHalo.BorderSizePixel = 0
SoftHalo.ZIndex = 8
SoftHalo.Parent = HubFrame
Round(SoftHalo, 33)

local HaloGrad = Instance.new("UIGradient")
HaloGrad.Rotation = 45
HaloGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0.0, THEME.PinkHot),
    ColorSequenceKeypoint.new(0.5, THEME.VioletPulse),
    ColorSequenceKeypoint.new(1.0, THEME.PinkSoft),
})
HaloGrad.Parent = SoftHalo

local HubStroke = Stroke(HubFrame, 2.0, Color3.fromRGB(255, 255, 255), 0.04)
local HubGrad = Instance.new("UIGradient")
HubGrad.Rotation = 135
HubGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0.0, THEME.PinkHot),
    ColorSequenceKeypoint.new(0.45, THEME.VioletPulse),
    ColorSequenceKeypoint.new(0.8, THEME.PinkSoft),
    ColorSequenceKeypoint.new(1.0, THEME.PinkHot),
})
HubGrad.Parent = HubStroke

-- Floating Cute-Hacker Top Crest Capsule
local CrestPill = Instance.new("Frame")
CrestPill.Name = "TopCrestPill"
CrestPill.AnchorPoint = Vector2.new(0.5, 0.5)
CrestPill.Position = UDim2.new(0.5, 0, 0, 0)
CrestPill.Size = UDim2.new(0, 184, 0, 20)
CrestPill.BackgroundColor3 = THEME.ShellBg
CrestPill.BorderSizePixel = 0
CrestPill.ZIndex = 32
CrestPill.Parent = HubFrame
Round(CrestPill)
local CrestStroke = Stroke(CrestPill, 1.3, THEME.PinkHot, 0.1)

local CrestLabel = Instance.new("TextLabel")
CrestLabel.Size = UDim2.new(1, 0, 1, 0)
CrestLabel.BackgroundTransparency = 1
CrestLabel.Font = Enum.Font.Code
CrestLabel.TextSize = 9
CrestLabel.TextColor3 = THEME.PinkSoft
CrestLabel.Text = "♡ yui.sys // root@war.tycoon ♡"
CrestLabel.ZIndex = 33
CrestLabel.Parent = CrestPill

-- Inner Rounded Glass Surface
local InnerBox = Instance.new("Frame")
InnerBox.Name = "InnerBox"
InnerBox.AnchorPoint = Vector2.new(0.5, 0.5)
InnerBox.Position = UDim2.new(0.5, 0, 0.5, 0)
InnerBox.Size = UDim2.new(1, -10, 1, -10)
InnerBox.BackgroundColor3 = THEME.InnerBg
InnerBox.BackgroundTransparency = 0.05
InnerBox.BorderSizePixel = 0
InnerBox.ClipsDescendants = true
InnerBox.ZIndex = 11
InnerBox.Parent = HubFrame
Round(InnerBox, 23)

local InnerBgGrad = Instance.new("UIGradient")
InnerBgGrad.Rotation = 128
InnerBgGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0.0, Color3.fromRGB(32, 18, 48)),
    ColorSequenceKeypoint.new(0.45, Color3.fromRGB(18, 12, 28)),
    ColorSequenceKeypoint.new(1.0, Color3.fromRGB(12, 8, 20)),
})
InnerBgGrad.Parent = InnerBox

-- Floating Rounded Header Card
local HeaderCard = Instance.new("Frame")
HeaderCard.Name = "HeaderCard"
HeaderCard.Position = UDim2.new(0, 10, 0, 14)
HeaderCard.Size = UDim2.new(1, -20, 0, 56)
HeaderCard.BackgroundColor3 = THEME.HeaderBg
HeaderCard.BackgroundTransparency = 0.14
HeaderCard.BorderSizePixel = 0
HeaderCard.ZIndex = 15
HeaderCard.Parent = InnerBox
Round(HeaderCard, 20)
Stroke(HeaderCard, 1.15, THEME.BorderSoft, 0.2)

local HeaderAvatarRing = Instance.new("Frame")
HeaderAvatarRing.Name = "AvatarRing"
HeaderAvatarRing.AnchorPoint = Vector2.new(0, 0.5)
HeaderAvatarRing.Position = UDim2.new(0, 10, 0.5, 0)
HeaderAvatarRing.Size = UDim2.new(0, 38, 0, 38)
HeaderAvatarRing.BackgroundColor3 = THEME.InputBg
HeaderAvatarRing.BorderSizePixel = 0
HeaderAvatarRing.ZIndex = 16
HeaderAvatarRing.Parent = HeaderCard
Round(HeaderAvatarRing)
local HeaderAvatarStroke = Stroke(HeaderAvatarRing, 1.8, THEME.PinkHot, 0.08)

local HeaderAvatarImg = Instance.new("ImageLabel")
HeaderAvatarImg.Name = "HeaderAvatar"
HeaderAvatarImg.AnchorPoint = Vector2.new(0.5, 0.5)
HeaderAvatarImg.Position = UDim2.new(0.5, 0, 0.5, 0)
HeaderAvatarImg.Size = UDim2.new(1, -4, 1, -4)
HeaderAvatarImg.BackgroundColor3 = THEME.ShellBg
HeaderAvatarImg.BorderSizePixel = 0
HeaderAvatarImg.ScaleType = Enum.ScaleType.Crop
HeaderAvatarImg.Image = AvatarAssetId
HeaderAvatarImg.ZIndex = 17
HeaderAvatarImg.Parent = HeaderAvatarRing
Round(HeaderAvatarImg)

local PulseDot = Instance.new("Frame")
PulseDot.Name = "HeaderLockDot"
PulseDot.AnchorPoint = Vector2.new(1, 1)
PulseDot.Position = UDim2.new(1, 1, 1, 1)
PulseDot.Size = UDim2.new(0, 11, 0, 11)
PulseDot.BackgroundColor3 = THEME.PinkHot
PulseDot.BorderSizePixel = 0
PulseDot.ZIndex = 19
PulseDot.Parent = HeaderAvatarRing
Round(PulseDot)
Stroke(PulseDot, 1.8, THEME.HeaderBg, 0)

if AvatarAssetId == "" then
    local HeaderFace = Instance.new("TextLabel")
    HeaderFace.Size = UDim2.new(1, 0, 1, 0)
    HeaderFace.BackgroundTransparency = 1
    HeaderFace.Font = Enum.Font.GothamBlack
    HeaderFace.TextSize = 10
    HeaderFace.TextColor3 = THEME.PinkSoft
    HeaderFace.Text = "♡YUI"
    HeaderFace.ZIndex = 18
    HeaderFace.Parent = HeaderAvatarImg
end

local TitleText = Instance.new("TextLabel")
TitleText.Position = UDim2.new(0, 56, 0, 9)
TitleText.Size = UDim2.new(0, 82, 0, 19)
TitleText.BackgroundTransparency = 1
TitleText.Font = Enum.Font.GothamBlack
TitleText.TextSize = 15
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.TextColor3 = THEME.TextBright
TitleText.Text = "yui Hub"
TitleText.ZIndex = 17
TitleText.Parent = HeaderCard

local PrivateBadge = Instance.new("Frame")
PrivateBadge.Name = "PrivateTag"
PrivateBadge.Position = UDim2.new(0, 126, 0, 10)
PrivateBadge.Size = UDim2.new(0, 88, 0, 18)
PrivateBadge.BackgroundColor3 = THEME.CardActive
PrivateBadge.BorderSizePixel = 0
PrivateBadge.ZIndex = 17
PrivateBadge.Parent = HeaderCard
Round(PrivateBadge)
Stroke(PrivateBadge, 1.0, THEME.PinkHot, 0.3)

local PrivateLbl = Instance.new("TextLabel")
PrivateLbl.Size = UDim2.new(1, 0, 1, 0)
PrivateLbl.BackgroundTransparency = 1
PrivateLbl.Font = Enum.Font.Code
PrivateLbl.TextSize = 9
PrivateLbl.TextColor3 = THEME.PinkPale
PrivateLbl.Text = "PRIVATE 👾🤖"
PrivateLbl.ZIndex = 18
PrivateLbl.Parent = PrivateBadge

local SubtitleText = Instance.new("TextLabel")
SubtitleText.Position = UDim2.new(0, 56, 0, 31)
SubtitleText.Size = UDim2.new(1, -104, 0, 15)
SubtitleText.BackgroundTransparency = 1
SubtitleText.Font = Enum.Font.Code
SubtitleText.TextSize = 9
SubtitleText.TextXAlignment = Enum.TextXAlignment.Left
SubtitleText.TextTruncate = Enum.TextTruncate.AtEnd
SubtitleText.TextColor3 = THEME.PinkSoft
SubtitleText.Text = ">_ cyber.kawaii • drag header / 4 edges"
SubtitleText.ZIndex = 17
SubtitleText.Parent = HeaderCard

local MinBtn = Instance.new("TextButton")
MinBtn.Name = "MinimizeBtn"
MinBtn.AnchorPoint = Vector2.new(1, 0.5)
MinBtn.Position = UDim2.new(1, -10, 0.5, 0)
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.BackgroundColor3 = THEME.InputBg
MinBtn.BorderSizePixel = 0
MinBtn.Font = Enum.Font.GothamBlack
MinBtn.TextSize = 16
MinBtn.TextColor3 = THEME.PinkSoft
MinBtn.Text = "–"
MinBtn.AutoButtonColor = false
MinBtn.ZIndex = 26
MinBtn.Parent = HeaderCard
Round(MinBtn)
Stroke(MinBtn, 1.1, THEME.BorderSoft, 0.15)

-- Live Hacker Telemetry Console Pill (Target Lock + Live Feature Chips)
local StatusBar = Instance.new("Frame")
StatusBar.Name = "TelemetryBar"
StatusBar.Position = UDim2.new(0, 10, 0, 76)
StatusBar.Size = UDim2.new(1, -20, 0, 28)
StatusBar.BackgroundColor3 = THEME.InputBg
StatusBar.BorderSizePixel = 0
StatusBar.ZIndex = 20
StatusBar.Parent = InnerBox
Round(StatusBar)
local StatusStroke = Stroke(StatusBar, 1.1, THEME.BorderSoft, 0.2)

local StatusPrompt = Instance.new("TextLabel")
StatusPrompt.Position = UDim2.new(0, 10, 0, 0)
StatusPrompt.Size = UDim2.new(0, 18, 1, 0)
StatusPrompt.BackgroundTransparency = 1
StatusPrompt.Font = Enum.Font.Code
StatusPrompt.TextSize = 10
StatusPrompt.TextColor3 = THEME.PinkHot
StatusPrompt.Text = ">_"
StatusPrompt.ZIndex = 21
StatusPrompt.Parent = StatusBar

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Position = UDim2.new(0, 28, 0, 0)
StatusLabel.Size = UDim2.new(1, -124, 1, 0)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Font = Enum.Font.Code
StatusLabel.TextSize = 9
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.TextTruncate = Enum.TextTruncate.AtEnd
StatusLabel.TextColor3 = THEME.PinkSoft
StatusLabel.Text = "SCANNING TARGETS..."
StatusLabel.ZIndex = 21
StatusLabel.Parent = StatusBar

local ChipGroup = Instance.new("Frame")
ChipGroup.Name = "LiveChips"
ChipGroup.AnchorPoint = Vector2.new(1, 0.5)
ChipGroup.Position = UDim2.new(1, -6, 0.5, 0)
ChipGroup.Size = UDim2.new(0, 90, 0, 18)
ChipGroup.BackgroundTransparency = 1
ChipGroup.ZIndex = 21
ChipGroup.Parent = StatusBar

local ChipLayout = Instance.new("UIListLayout")
ChipLayout.FillDirection = Enum.FillDirection.Horizontal
ChipLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
ChipLayout.VerticalAlignment = Enum.VerticalAlignment.Center
ChipLayout.Padding = UDim.new(0, 4)
ChipLayout.Parent = ChipGroup

local function MakeMicroChip(text)
    local chip = Instance.new("Frame")
    chip.Size = UDim2.new(0, 27, 0, 17)
    chip.BackgroundColor3 = THEME.ChipBg
    chip.BorderSizePixel = 0
    chip.ZIndex = 22
    chip.Parent = ChipGroup
    Round(chip)
    local st = Stroke(chip, 1.0, THEME.BorderSoft, 0.3)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.Code
    lbl.TextSize = 8
    lbl.TextColor3 = THEME.TextMuted
    lbl.Text = text
    lbl.ZIndex = 23
    lbl.Parent = chip

    return { Frame = chip, Stroke = st, Label = lbl }
end

local ChipTP  = MakeMicroChip("TP")
local ChipWB  = MakeMicroChip("WB")
local ChipFOV = MakeMicroChip("FOV")

local function RefreshLiveChips()
    local function Paint(chip, on, accent)
        chip.Frame.BackgroundColor3 = on and THEME.CardActive or THEME.ChipBg
        chip.Stroke.Color = on and accent or THEME.BorderSoft
        chip.Label.TextColor3 = on and THEME.TextBright or THEME.TextMuted
    end
    Paint(ChipTP, SilentAimOn and BulletTpOn, THEME.CyberMint)
    Paint(ChipWB, SilentAimOn and WallbangOn, THEME.PinkHot)
    Paint(ChipFOV, FovEnabled, THEME.VioletPulse)
end
RefreshLiveChips()

-- Modern Segmented Pill Tab Bar with Animated Sliding Pill
local TabDock = Instance.new("Frame")
TabDock.Name = "TabDock"
TabDock.Position = UDim2.new(0, 10, 0, 110)
TabDock.Size = UDim2.new(1, -20, 0, 34)
TabDock.BackgroundColor3 = THEME.InputBg
TabDock.BorderSizePixel = 0
TabDock.ZIndex = 20
TabDock.Parent = InnerBox
Round(TabDock)
Stroke(TabDock, 1.1, THEME.BorderSoft, 0.25)

local TabSlider = Instance.new("Frame")
TabSlider.Name = "ActiveTabSlider"
TabSlider.Position = UDim2.new(0, 3, 0, 3)
TabSlider.Size = UDim2.new(0.5, -4, 1, -6)
TabSlider.BackgroundColor3 = THEME.PinkHot
TabSlider.BorderSizePixel = 0
TabSlider.ZIndex = 21
TabSlider.Parent = TabDock
Round(TabSlider)

local TabSliderGrad = Instance.new("UIGradient")
TabSliderGrad.Rotation = 15
TabSliderGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0.0, THEME.PinkHot),
    ColorSequenceKeypoint.new(1.0, THEME.VioletPulse),
})
TabSliderGrad.Parent = TabSlider

local function MakeTabPage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Position = UDim2.new(0, 10, 0, 150)
    page.Size = UDim2.new(1, -20, 1, -180)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = THEME.PinkHot
    page.ScrollBarImageTransparency = 0.35
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.ZIndex = 20
    page.Parent = InnerBox

    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 2)
    pad.PaddingRight = UDim.new(0, 6)
    pad.PaddingTop = UDim.new(0, 2)
    pad.PaddingBottom = UDim.new(0, 8)
    pad.Parent = page

    local layout = Instance.new("UIListLayout")
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 8)
    layout.Parent = page

    return page
end

local CombatPage = MakeTabPage("CombatPage")
local VisualsPage = MakeTabPage("VisualsPage")
VisualsPage.Visible = false

local TabButtons = {}

local function SetActiveTab(tabKey)
    ActiveTab = tabKey
    CombatPage.Visible = (tabKey == "COMBAT")
    VisualsPage.Visible = (tabKey == "VISUALS")

    local goalPos = (tabKey == "COMBAT") and UDim2.new(0, 3, 0, 3) or UDim2.new(0.5, 1, 0, 3)
    SmoothTween(TabSlider, 0.20, { Position = goalPos }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

    for key, btn in pairs(TabButtons) do
        local selected = (key == tabKey)
        SmoothTween(btn, 0.14, {
            TextColor3 = selected and Color3.fromRGB(255, 255, 255) or THEME.TextMuted,
        })
    end
end

local function MakeTabButton(key, label, xScale)
    local b = Instance.new("TextButton")
    b.Name = "Tab_" .. key
    b.Position = UDim2.new(xScale, 0, 0, 0)
    b.Size = UDim2.new(0.5, 0, 1, 0)
    b.BackgroundTransparency = 1
    b.BorderSizePixel = 0
    b.Font = Enum.Font.GothamBold
    b.TextSize = 10
    b.TextColor3 = (key == ActiveTab) and Color3.fromRGB(255, 255, 255) or THEME.TextMuted
    b.Text = label
    b.AutoButtonColor = false
    b.ZIndex = 23
    b.Parent = TabDock
    Round(b)

    AddConn(b.MouseButton1Click:Connect(function()
        SetActiveTab(key)
    end))

    TabButtons[key] = b
    return b
end

-- Uses Android/BlueStacks-safe glyphs (no missing tofu boxes)
MakeTabButton("COMBAT", "★ COMBAT & AIM", 0)
MakeTabButton("VISUALS", "⌘ VISUALS & LAB", 0.5)

-- Cute Hacker Footer Capsule
local FooterBar = Instance.new("Frame")
FooterBar.Name = "FooterCapsule"
FooterBar.AnchorPoint = Vector2.new(0.5, 1)
FooterBar.Position = UDim2.new(0.5, 0, 1, -8)
FooterBar.Size = UDim2.new(1, -24, 0, 18)
FooterBar.BackgroundColor3 = THEME.InputBg
FooterBar.BackgroundTransparency = 0.25
FooterBar.BorderSizePixel = 0
FooterBar.ZIndex = 20
FooterBar.Parent = InnerBox
Round(FooterBar)
Stroke(FooterBar, 1.0, THEME.BorderSoft, 0.45)

local FooterText = Instance.new("TextLabel")
FooterText.Size = UDim2.new(1, -16, 1, 0)
FooterText.Position = UDim2.new(0, 8, 0, 0)
FooterText.BackgroundTransparency = 1
FooterText.Font = Enum.Font.Code
FooterText.TextSize = 8
FooterText.TextColor3 = THEME.TextMuted
FooterText.Text = "♡ yui.hub // zero-lag bluestacks & mobile ready ♡"
FooterText.ZIndex = 21
FooterText.Parent = FooterBar

--// Plush Rounded Cyber-Kawaii Control Builders
local function MakeSoftToggle(parent, order, glyph, titleStr, hintStr, getter, setter)
    local row = Instance.new("TextButton")
    row.Name = titleStr
    row.LayoutOrder = order
    row.Size = UDim2.new(1, 0, 0, 46)
    row.BackgroundColor3 = THEME.CardBg
    row.BorderSizePixel = 0
    row.Text = ""
    row.AutoButtonColor = false
    row.ZIndex = 22
    row.Parent = parent
    Round(row, 18)

    local rowStroke = Stroke(row, 1.15, THEME.BorderSoft, 0.25)

    local iconWrap = Instance.new("Frame")
    iconWrap.AnchorPoint = Vector2.new(0, 0.5)
    iconWrap.Position = UDim2.new(0, 9, 0.5, 0)
    iconWrap.Size = UDim2.new(0, 28, 0, 28)
    iconWrap.BackgroundColor3 = THEME.InputBg
    iconWrap.BorderSizePixel = 0
    iconWrap.ZIndex = 23
    iconWrap.Parent = row
    Round(iconWrap, 12)
    local iconStroke = Stroke(iconWrap, 1.0, THEME.BorderSoft, 0.3)

    local iconLbl = Instance.new("TextLabel")
    iconLbl.Size = UDim2.new(1, 0, 1, 0)
    iconLbl.BackgroundTransparency = 1
    iconLbl.Font = Enum.Font.GothamBold
    iconLbl.TextSize = 12
    iconLbl.TextColor3 = THEME.PinkSoft
    iconLbl.Text = glyph
    iconLbl.ZIndex = 24
    iconLbl.Parent = iconWrap

    local titleLbl = Instance.new("TextLabel")
    titleLbl.Position = UDim2.new(0, 45, 0, 7)
    titleLbl.Size = UDim2.new(1, -104, 0, 16)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.TextSize = 11
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.TextColor3 = THEME.TextBright
    titleLbl.Text = titleStr
    titleLbl.ZIndex = 23
    titleLbl.Parent = row

    local hintLbl = Instance.new("TextLabel")
    hintLbl.Position = UDim2.new(0, 45, 0, 24)
    hintLbl.Size = UDim2.new(1, -104, 0, 14)
    hintLbl.BackgroundTransparency = 1
    hintLbl.Font = Enum.Font.Code
    hintLbl.TextSize = 8
    hintLbl.TextXAlignment = Enum.TextXAlignment.Left
    hintLbl.TextTruncate = Enum.TextTruncate.AtEnd
    hintLbl.TextColor3 = THEME.TextMuted
    hintLbl.Text = hintStr
    hintLbl.ZIndex = 23
    hintLbl.Parent = row

    local switchTrack = Instance.new("Frame")
    switchTrack.AnchorPoint = Vector2.new(1, 0.5)
    switchTrack.Position = UDim2.new(1, -10, 0.5, 0)
    switchTrack.Size = UDim2.new(0, 44, 0, 24)
    switchTrack.BackgroundColor3 = THEME.SwitchOff
    switchTrack.BorderSizePixel = 0
    switchTrack.ZIndex = 23
    switchTrack.Parent = row
    Round(switchTrack)
    local switchStroke = Stroke(switchTrack, 1.0, THEME.BorderSoft, 0.35)

    local knob = Instance.new("Frame")
    knob.AnchorPoint = Vector2.new(0, 0.5)
    knob.Position = UDim2.new(0, 3, 0.5, 0)
    knob.Size = UDim2.new(0, 18, 0, 18)
    knob.BackgroundColor3 = THEME.TextMuted
    knob.BorderSizePixel = 0
    knob.ZIndex = 24
    knob.Parent = switchTrack
    Round(knob)

    local knobCore = Instance.new("Frame")
    knobCore.AnchorPoint = Vector2.new(0.5, 0.5)
    knobCore.Position = UDim2.new(0.5, 0, 0.5, 0)
    knobCore.Size = UDim2.new(0, 6, 0, 6)
    knobCore.BackgroundColor3 = THEME.PinkHot
    knobCore.BackgroundTransparency = 1
    knobCore.BorderSizePixel = 0
    knobCore.ZIndex = 25
    knobCore.Parent = knob
    Round(knobCore)

    local function Refresh(instant)
        local on = getter()
        local trackGoal  = on and THEME.PinkHot or THEME.SwitchOff
        local knobPos    = on and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
        local knobCol    = on and Color3.fromRGB(255, 255, 255) or THEME.TextMuted
        local strokeCol  = on and THEME.PinkHot or THEME.BorderSoft
        local cardCol    = on and THEME.CardActive or THEME.CardBg
        local iconCol    = on and THEME.PinkHot or THEME.TextMuted
        local coreTrans  = on and 0.15 or 1

        if instant then
            switchTrack.BackgroundColor3 = trackGoal
            switchStroke.Color = strokeCol
            knob.Position = knobPos
            knob.BackgroundColor3 = knobCol
            knobCore.BackgroundTransparency = coreTrans
            rowStroke.Color = strokeCol
            row.BackgroundColor3 = cardCol
            iconStroke.Color = strokeCol
            iconLbl.TextColor3 = iconCol
        else
            SmoothTween(switchTrack, 0.16, { BackgroundColor3 = trackGoal })
            SmoothTween(switchStroke, 0.16, { Color = strokeCol })
            SmoothTween(knob, 0.18, { Position = knobPos, BackgroundColor3 = knobCol }, Enum.EasingStyle.Back)
            SmoothTween(knobCore, 0.14, { BackgroundTransparency = coreTrans })
            SmoothTween(rowStroke, 0.16, { Color = strokeCol })
            SmoothTween(row, 0.16, { BackgroundColor3 = cardCol })
            SmoothTween(iconStroke, 0.16, { Color = strokeCol })
            SmoothTween(iconLbl, 0.16, { TextColor3 = iconCol })
        end
    end

    AddConn(row.MouseButton1Click:Connect(function()
        setter()
        Refresh(false)
        RefreshLiveChips()
    end))

    Refresh(true)
    return row, Refresh
end

--// COMBAT TAB CONTROLS
MakeSoftToggle(CombatPage, 1, "◎", "SILENT AIM", "Redirects gun raycasts & aim rays to target", function()
    return SilentAimOn
end, function()
    SilentAimOn = not SilentAimOn
    env.yui_silent_aim = SilentAimOn
    env.sneeky_silent_aim = SilentAimOn
end)

MakeSoftToggle(CombatPage, 2, "⚡", "BULLET TELEPORT", "Shifts ray origin right onto target (instant hit)", function()
    return BulletTpOn
end, function()
    BulletTpOn = not BulletTpOn
    env.yui_bullet_tp = BulletTpOn
end)

MakeSoftToggle(CombatPage, 3, "❖", "WALLBANG", "Shoot through cover (works with FOV ON or OFF)", function()
    return WallbangOn
end, function()
    WallbangOn = not WallbangOn
    env.yui_wallbang = WallbangOn
    env.yui_wallcheck = not WallbangOn
    env.sneeky_wallcheck = not WallbangOn
end)

MakeSoftToggle(CombatPage, 4, "◯", "FOV LIMIT", "OFF = Full-screen & 360° target lock + wallbang", function()
    return FovEnabled
end, function()
    FovEnabled = not FovEnabled
    env.yui_fov_enabled = FovEnabled
    FovCircle.Visible = FovEnabled and FovVisible
end)

MakeSoftToggle(CombatPage, 5, "♡", "TEAM CHECK", "Ignore teammates in team-based modes", function()
    return TeamcheckOn
end, function()
    TeamcheckOn = not TeamcheckOn
    env.yui_teamcheck = TeamcheckOn
end)

-- Segmented Rounded Aim Part Selector (HEAD | TORSO | ROOT)
local PartCard = Instance.new("Frame")
PartCard.Name = "AimPartCard"
PartCard.LayoutOrder = 6
PartCard.Size = UDim2.new(1, 0, 0, 62)
PartCard.BackgroundColor3 = THEME.CardBg
PartCard.BorderSizePixel = 0
PartCard.ZIndex = 22
PartCard.Parent = CombatPage
Round(PartCard, 18)
Stroke(PartCard, 1.15, THEME.BorderSoft, 0.25)

local PartCardTitle = Instance.new("TextLabel")
PartCardTitle.Position = UDim2.new(0, 14, 0, 7)
PartCardTitle.Size = UDim2.new(1, -28, 0, 15)
PartCardTitle.BackgroundTransparency = 1
PartCardTitle.Font = Enum.Font.GothamBold
PartCardTitle.TextSize = 10
PartCardTitle.TextXAlignment = Enum.TextXAlignment.Left
PartCardTitle.TextColor3 = THEME.TextBright
PartCardTitle.Text = "★ TARGET HITBOX"
PartCardTitle.ZIndex = 23
PartCardTitle.Parent = PartCard

local PartPillRow = Instance.new("Frame")
PartPillRow.Position = UDim2.new(0, 10, 0, 26)
PartPillRow.Size = UDim2.new(1, -20, 0, 28)
PartPillRow.BackgroundColor3 = THEME.InputBg
PartPillRow.BorderSizePixel = 0
PartPillRow.ZIndex = 23
PartPillRow.Parent = PartCard
Round(PartPillRow)
Stroke(PartPillRow, 1.0, THEME.BorderSoft, 0.3)

local PartPad = Instance.new("UIPadding")
PartPad.PaddingLeft = UDim.new(0, 3)
PartPad.PaddingRight = UDim.new(0, 3)
PartPad.PaddingTop = UDim.new(0, 3)
PartPad.PaddingBottom = UDim.new(0, 3)
PartPad.Parent = PartPillRow

local PartListLayout = Instance.new("UIListLayout")
PartListLayout.FillDirection = Enum.FillDirection.Horizontal
PartListLayout.Padding = UDim.new(0, 4)
PartListLayout.Parent = PartPillRow

local PartOptions = {
    { key = "Head", label = "HEAD" },
    { key = "Torso", label = "TORSO" },
    { key = "HumanoidRootPart", label = "ROOT" },
}
local PartBtns = {}

local function RefreshPartButtons()
    for key, btn in pairs(PartBtns) do
        local on = (key == HitPartMode)
        SmoothTween(btn, 0.14, {
            BackgroundColor3 = on and THEME.PinkHot or THEME.InputBg,
            TextColor3 = on and Color3.fromRGB(255, 255, 255) or THEME.TextMuted,
        })
    end
end

for _, opt in ipairs(PartOptions) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1 / 3, -3, 1, 0)
    b.BackgroundColor3 = (opt.key == HitPartMode) and THEME.PinkHot or THEME.InputBg
    b.BorderSizePixel = 0
    b.Font = Enum.Font.GothamBold
    b.TextSize = 9
    b.TextColor3 = (opt.key == HitPartMode) and Color3.fromRGB(255, 255, 255) or THEME.TextMuted
    b.Text = opt.label
    b.AutoButtonColor = false
    b.ZIndex = 24
    b.Parent = PartPillRow
    Round(b)

    AddConn(b.MouseButton1Click:Connect(function()
        HitPartMode = opt.key
        env.yui_hit_part = HitPartMode
        RefreshPartButtons()
    end))

    PartBtns[opt.key] = b
end

-- Rounded FOV Size Card with Stepper (- / Input / +) + Quick Preset Pills
local FovCard = Instance.new("Frame")
FovCard.Name = "FovSizeCard"
FovCard.LayoutOrder = 7
FovCard.Size = UDim2.new(1, 0, 0, 78)
FovCard.BackgroundColor3 = THEME.CardBg
FovCard.BorderSizePixel = 0
FovCard.ZIndex = 22
FovCard.Parent = CombatPage
Round(FovCard, 18)
Stroke(FovCard, 1.15, THEME.BorderSoft, 0.25)

local FovTitle = Instance.new("TextLabel")
FovTitle.Position = UDim2.new(0, 14, 0, 7)
FovTitle.Size = UDim2.new(0.45, 0, 0, 16)
FovTitle.BackgroundTransparency = 1
FovTitle.Font = Enum.Font.GothamBold
FovTitle.TextSize = 11
FovTitle.TextXAlignment = Enum.TextXAlignment.Left
FovTitle.TextColor3 = THEME.TextBright
FovTitle.Text = "FOV RADIUS"
FovTitle.ZIndex = 23
FovTitle.Parent = FovCard

local FovSub = Instance.new("TextLabel")
FovSub.Position = UDim2.new(0, 14, 0, 23)
FovSub.Size = UDim2.new(0.45, 0, 0, 13)
FovSub.BackgroundTransparency = 1
FovSub.Font = Enum.Font.Code
FovSub.TextSize = 8
FovSub.TextXAlignment = Enum.TextXAlignment.Left
FovSub.TextColor3 = THEME.TextMuted
FovSub.Text = "10 - 2500 px"
FovSub.ZIndex = 23
FovSub.Parent = FovCard

local StepWrap = Instance.new("Frame")
StepWrap.AnchorPoint = Vector2.new(1, 0)
StepWrap.Position = UDim2.new(1, -10, 0, 8)
StepWrap.Size = UDim2.new(0, 134, 0, 28)
StepWrap.BackgroundColor3 = THEME.InputBg
StepWrap.BorderSizePixel = 0
StepWrap.ZIndex = 23
StepWrap.Parent = FovCard
Round(StepWrap)
Stroke(StepWrap, 1.1, THEME.PinkHot, 0.35)

local MinusBtn = Instance.new("TextButton")
MinusBtn.Position = UDim2.new(0, 3, 0.5, -11)
MinusBtn.Size = UDim2.new(0, 24, 0, 22)
MinusBtn.BackgroundColor3 = THEME.CardActive
MinusBtn.BorderSizePixel = 0
MinusBtn.Font = Enum.Font.GothamBlack
MinusBtn.TextSize = 14
MinusBtn.TextColor3 = THEME.PinkSoft
MinusBtn.Text = "-"
MinusBtn.AutoButtonColor = false
MinusBtn.ZIndex = 25
MinusBtn.Parent = StepWrap
Round(MinusBtn)

local PlusBtn = Instance.new("TextButton")
PlusBtn.Position = UDim2.new(1, -27, 0.5, -11)
PlusBtn.Size = UDim2.new(0, 24, 0, 22)
PlusBtn.BackgroundColor3 = THEME.CardActive
PlusBtn.BorderSizePixel = 0
PlusBtn.Font = Enum.Font.GothamBlack
PlusBtn.TextSize = 14
PlusBtn.TextColor3 = THEME.PinkSoft
PlusBtn.Text = "+"
PlusBtn.AutoButtonColor = false
PlusBtn.ZIndex = 25
PlusBtn.Parent = StepWrap
Round(PlusBtn)

local FovTextBox = Instance.new("TextBox")
FovTextBox.Name = "FovSizeBox"
FovTextBox.Position = UDim2.new(0, 29, 0, 0)
FovTextBox.Size = UDim2.new(1, -58, 1, 0)
FovTextBox.BackgroundTransparency = 1
FovTextBox.BorderSizePixel = 0
FovTextBox.ClearTextOnFocus = false
FovTextBox.Font = Enum.Font.Code
FovTextBox.TextSize = 11
FovTextBox.TextColor3 = THEME.PinkPale
FovTextBox.PlaceholderText = "140"
FovTextBox.Text = tostring(FovRadius)
FovTextBox.ZIndex = 25
FovTextBox.Parent = StepWrap
Round(FovTextBox)

local PresetRow = Instance.new("Frame")
PresetRow.Name = "FovPresets"
PresetRow.Position = UDim2.new(0, 10, 0, 44)
PresetRow.Size = UDim2.new(1, -20, 0, 24)
PresetRow.BackgroundTransparency = 1
PresetRow.ZIndex = 23
PresetRow.Parent = FovCard

local PresetLayout = Instance.new("UIListLayout")
PresetLayout.FillDirection = Enum.FillDirection.Horizontal
PresetLayout.Padding = UDim.new(0, 6)
PresetLayout.Parent = PresetRow

local PresetBtns = {}

local function SetFovRadius(val, updateBox)
    local clamped = math.clamp(math.floor(val + 0.5), 10, 2500)
    FovRadius = clamped
    env.yui_fov_size = clamped
    env.sneeky_fov_size = clamped
    FovCircle.Size = UDim2.new(0, clamped * 2, 0, clamped * 2)
    if updateBox then
        FovTextBox.Text = tostring(clamped)
    end
    for presetVal, pBtn in pairs(PresetBtns) do
        local active = (presetVal == clamped)
        SmoothTween(pBtn, 0.14, {
            BackgroundColor3 = active and THEME.PinkHot or THEME.InputBg,
            TextColor3 = active and Color3.fromRGB(255, 255, 255) or THEME.TextMuted,
        })
    end
end

for _, preset in ipairs({ 80, 140, 240, 420 }) do
    local p = Instance.new("TextButton")
    p.Size = UDim2.new(0.25, -5, 1, 0)
    p.BackgroundColor3 = (FovRadius == preset) and THEME.PinkHot or THEME.InputBg
    p.BorderSizePixel = 0
    p.Font = Enum.Font.Code
    p.TextSize = 9
    p.TextColor3 = (FovRadius == preset) and Color3.fromRGB(255, 255, 255) or THEME.TextMuted
    p.Text = tostring(preset) .. "px"
    p.AutoButtonColor = false
    p.ZIndex = 24
    p.Parent = PresetRow
    Round(p)
    Stroke(p, 1.0, THEME.BorderSoft, 0.35)

    AddConn(p.MouseButton1Click:Connect(function()
        SetFovRadius(preset, true)
    end))
    PresetBtns[preset] = p
end

AddConn(MinusBtn.MouseButton1Click:Connect(function()
    SetFovRadius(FovRadius - 20, true)
end))
AddConn(PlusBtn.MouseButton1Click:Connect(function()
    SetFovRadius(FovRadius + 20, true)
end))
AddConn(FovTextBox:GetPropertyChangedSignal("Text"):Connect(function()
    local raw = tostring(FovTextBox.Text or ""):gsub("[^%d%.]", "")
    local n = tonumber(raw)
    if n then
        SetFovRadius(n, false)
    end
end))
AddConn(FovTextBox.FocusLost:Connect(function()
    local raw = tostring(FovTextBox.Text or ""):gsub("[^%d%.]", "")
    local n = tonumber(raw)
    SetFovRadius(n or FovRadius, true)
end))

--// VISUALS & LAB TAB CONTROLS
MakeSoftToggle(VisualsPage, 1, "◈", "FOV RING DISPLAY", "Red = Clear | Green = Enemy Locked", function()
    return FovVisible
end, function()
    FovVisible = not FovVisible
    env.yui_fov_visible = FovVisible
    FovCircle.Visible = FovEnabled and FovVisible
end)

MakeSoftToggle(VisualsPage, 2, "◉", "PLAYER ESP", "Name | Health | Studs floating tag", function()
    return EspOn
end, function()
    EspOn = not EspOn
    env.yui_esp_enabled = EspOn
end)

MakeSoftToggle(VisualsPage, 3, "★", "SKIP SPAWN SHIELD", "Deprioritize ForceField spawn-protected players", function()
    return SkipShieldOn
end, function()
    SkipShieldOn = not SkipShieldOn
    env.yui_skip_shield = SkipShieldOn
end)

MakeSoftToggle(VisualsPage, 4, "✿", "NEON BORDER FX", "Keep OFF on BlueStacks/Mobile for max FPS", function()
    return NeonFxOn
end, function()
    NeonFxOn = not NeonFxOn
    env.yui_neon_fx = NeonFxOn
end)

MakeSoftToggle(VisualsPage, 5, ">_", "HOOK PROBE (F9 LOG)", "Logs first 20 raycast & FireServer calls on shot", function()
    return HookProbeOn
end, function()
    HookProbeOn = not HookProbeOn
    if HookProbeOn then
        ProbeCount = 0
        warn("[yui Hub PROBE] Enabled — fire 1 shot and inspect F9 console.")
    end
end)

-- Avatar Status Info Pill Card
local AvatarCard = Instance.new("Frame")
AvatarCard.Name = "AvatarInfoCard"
AvatarCard.LayoutOrder = 6
AvatarCard.Size = UDim2.new(1, 0, 0, 44)
AvatarCard.BackgroundColor3 = THEME.CardBg
AvatarCard.BorderSizePixel = 0
AvatarCard.ZIndex = 22
AvatarCard.Parent = VisualsPage
Round(AvatarCard, 18)
Stroke(AvatarCard, 1.1, THEME.BorderSoft, 0.25)

local AvatarCardTitle = Instance.new("TextLabel")
AvatarCardTitle.Position = UDim2.new(0, 14, 0, 6)
AvatarCardTitle.Size = UDim2.new(1, -28, 0, 15)
AvatarCardTitle.BackgroundTransparency = 1
AvatarCardTitle.Font = Enum.Font.GothamBold
AvatarCardTitle.TextSize = 10
AvatarCardTitle.TextXAlignment = Enum.TextXAlignment.Left
AvatarCardTitle.TextColor3 = THEME.TextBright
AvatarCardTitle.Text = "AVATAR ASSET  •  " .. YUI_AVATAR_FILE
AvatarCardTitle.ZIndex = 23
AvatarCardTitle.Parent = AvatarCard

local AvatarCardSub = Instance.new("TextLabel")
AvatarCardSub.Position = UDim2.new(0, 14, 0, 22)
AvatarCardSub.Size = UDim2.new(1, -28, 0, 14)
AvatarCardSub.BackgroundTransparency = 1
AvatarCardSub.Font = Enum.Font.Code
AvatarCardSub.TextSize = 8
AvatarCardSub.TextXAlignment = Enum.TextXAlignment.Left
AvatarCardSub.TextColor3 = (AvatarAssetId ~= "") and THEME.CyberMint or THEME.PinkSoft
AvatarCardSub.Text = (AvatarAssetId ~= "")
    and "[LOADED] yui_avatar.jpg active on toggle & header"
    or "[EMPTY] Paste JPG base64 into YUI_AVATAR_BASE64 = [[]]"
AvatarCardSub.ZIndex = 23
AvatarCardSub.Parent = AvatarCard

-- Rounded Unload Button
local UnloadBtn = Instance.new("TextButton")
UnloadBtn.Name = "UnloadHubBtn"
UnloadBtn.LayoutOrder = 7
UnloadBtn.Size = UDim2.new(1, 0, 0, 40)
UnloadBtn.BackgroundColor3 = Color3.fromRGB(48, 17, 35)
UnloadBtn.BorderSizePixel = 0
UnloadBtn.Font = Enum.Font.GothamBold
UnloadBtn.TextSize = 11
UnloadBtn.TextColor3 = THEME.Danger
UnloadBtn.Text = "×  UNLOAD YUI HUB"
UnloadBtn.AutoButtonColor = false
UnloadBtn.ZIndex = 22
UnloadBtn.Parent = VisualsPage
Round(UnloadBtn, 18)
Stroke(UnloadBtn, 1.15, THEME.Danger, 0.3)

AddConn(UnloadBtn.MouseButton1Click:Connect(function()
    if type(env.__YUI_HUB_CLEANUP) == "function" then
        pcall(env.__YUI_HUB_CLEANUP)
    end
end))

--// Smooth Open/Close Helper
local function SetPanelOpen(openState)
    UIOpen = openState
    if UIOpen then
        HubFrame.Visible = true
        HubScale.Scale = 0.88
        SmoothTween(HubScale, 0.22, { Scale = 1.0 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    else
        SmoothTween(HubScale, 0.14, { Scale = 0.88 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.delay(0.14, function()
            if not UIOpen then
                HubFrame.Visible = false
            end
        end)
    end
end

AddConn(MinBtn.MouseButton1Click:Connect(function()
    SetPanelOpen(false)
end))

--// Mobile 4-Edge + Header Drag System
do
    local activeTouch = nil
    local startTouchPos = nil
    local startPanelCenter = nil

    local function MoveByTouch(pos)
        if not activeTouch or not startTouchPos or not startPanelCenter then return end
        local delta = pos - startTouchPos
        local vp = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
        local halfW = HubFrame.AbsoluteSize.X * 0.5
        local halfH = HubFrame.AbsoluteSize.Y * 0.5
        local x = math.clamp(startPanelCenter.X + delta.X, halfW + 4, vp.X - halfW - 4)
        local y = math.clamp(startPanelCenter.Y + delta.Y, halfH + 4, vp.Y - halfH - 4)
        HubFrame.Position = UDim2.new(0, x, 0, y)
    end

    local function BindDragHandle(guiObj, highlightOnPress)
        AddConn(guiObj.InputBegan:Connect(function(input)
            if not activeTouch and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1) then
                activeTouch = input
                startTouchPos = input.Position
                startPanelCenter = HubFrame.AbsolutePosition + (HubFrame.AbsoluteSize * 0.5)
                if highlightOnPress then
                    SmoothTween(guiObj, 0.1, { BackgroundTransparency = 0.84 })
                end
            end
        end))

        AddConn(guiObj.InputEnded:Connect(function(input)
            if input == activeTouch then
                activeTouch = nil
                if highlightOnPress then
                    SmoothTween(guiObj, 0.16, { BackgroundTransparency = 1 })
                end
            end
        end))
    end

    BindDragHandle(HeaderCard, false)

    local function MakeEdgeGrip(name, size, pos, anchor)
        local grip = Instance.new("TextButton")
        grip.Name = name
        grip.Size = size
        grip.Position = pos
        grip.AnchorPoint = anchor
        grip.BackgroundColor3 = THEME.PinkHot
        grip.BackgroundTransparency = 1
        grip.BorderSizePixel = 0
        grip.Text = ""
        grip.AutoButtonColor = false
        grip.Active = true
        grip.ZIndex = 19
        grip.Parent = HubFrame
        Round(grip, 16)
        BindDragHandle(grip, true)
    end

    MakeEdgeGrip("EdgeGrip_Upper",  UDim2.new(1, -44, 0, 14), UDim2.new(0.5, 0, 0, 0),   Vector2.new(0.5, 0))
    MakeEdgeGrip("EdgeGrip_Bottom", UDim2.new(1, -44, 0, 16), UDim2.new(0.5, 0, 1, 0),   Vector2.new(0.5, 1))
    MakeEdgeGrip("EdgeGrip_Left",   UDim2.new(0, 14, 1, -44), UDim2.new(0, 0,   0.5, 0), Vector2.new(0,   0.5))
    MakeEdgeGrip("EdgeGrip_Right",  UDim2.new(0, 14, 1, -44), UDim2.new(1, 0,   0.5, 0), Vector2.new(1,   0.5))

    AddConn(UserInputService.TouchMoved:Connect(function(touch)
        if activeTouch and touch == activeTouch then
            MoveByTouch(touch.Position)
        end
    end))
    AddConn(UserInputService.InputChanged:Connect(function(input)
        if activeTouch and (input == activeTouch or input.UserInputType == Enum.UserInputType.MouseMovement) then
            MoveByTouch(input.Position)
        end
    end))
    AddConn(UserInputService.TouchEnded:Connect(function(touch)
        if activeTouch and touch == activeTouch then
            activeTouch = nil
        end
    end))
    AddConn(UserInputService.InputEnded:Connect(function(input)
        if activeTouch and input == activeTouch then
            activeTouch = nil
        end
    end))
end

--// Floating Toggle Button Drag + Open/Close
do
    local btnInput = nil
    local dragged = false
    local btnStartPos = nil
    local btnStartCenter = nil

    AddConn(ToggleButton.InputBegan:Connect(function(input)
        if not btnInput and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1) then
            btnInput = input
            dragged = false
            btnStartPos = input.Position
            btnStartCenter = ToggleShell.AbsolutePosition + (ToggleShell.AbsoluteSize * 0.5)
            SmoothTween(ToggleShell, 0.1, { Size = UDim2.new(0, 56, 0, 56) })
        end
    end))

    local function UpdateBtnDrag(pos)
        if not btnInput or not btnStartPos or not btnStartCenter then return end
        local d = pos - btnStartPos
        if d.Magnitude > 8 then
            dragged = true
        end
        if dragged then
            local vp = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
            local nx = math.clamp(btnStartCenter.X + d.X, 36, vp.X - 36)
            local ny = math.clamp(btnStartCenter.Y + d.Y, 36, vp.Y - 36)
            ToggleShell.Position = UDim2.new(0, nx, 0, ny)
        end
    end

    AddConn(UserInputService.TouchMoved:Connect(function(t)
        if btnInput and t == btnInput then
            UpdateBtnDrag(t.Position)
        end
    end))
    AddConn(UserInputService.InputChanged:Connect(function(input)
        if btnInput and (input == btnInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
            UpdateBtnDrag(input.Position)
        end
    end))
    AddConn(UserInputService.InputEnded:Connect(function(input)
        if input == btnInput then
            btnInput = nil
            SmoothTween(ToggleShell, 0.18, { Size = UDim2.new(0, 62, 0, 62) }, Enum.EasingStyle.Back)
            if not dragged then
                SetPanelOpen(not UIOpen)
            end
        end
    end))
end

--// Character & Video-Matched ESP Registry (Event-driven ForceField tracking = zero per-frame tree scan)
local function GetRigParts(char)
    local head  = char:FindFirstChild("Head")
    local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("LowerTorso")
    local root  = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
    return { Head = head, Torso = torso, Root = root }
end

local function CreatePlayerESP(char, plr)
    local adornee = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
    local bb = Instance.new("BillboardGui")
    bb.Name = "yuiHub_ESP"
    bb.AlwaysOnTop = true
    bb.MaxDistance = math.huge
    bb.Size = UDim2.new(0, 310, 0, 18)
    bb.StudsOffset = Vector3.new(0, 3.2, 0)
    bb.Adornee = adornee
    bb.Enabled = false
    bb.Parent = Gui

    local lbl = Instance.new("TextLabel")
    lbl.Name = "Tag"
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 11
    lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    lbl.TextStrokeTransparency = 0.25
    lbl.Text = string.format("Name: %s | Health: 100 | Studs: 0", plr.Name)
    lbl.Parent = bb

    return bb, lbl
end

local function RemovePlayerEntry(plr)
    if LockedPlayer == plr then
        LockedPlayer = nil
        LockedPart = nil
        LockedModel = nil
        SyncWallbangFilter(nil)
    end
    local entry = PlayerEntries[plr]
    if entry then
        if entry.AddedConn then
            pcall(function() entry.AddedConn:Disconnect() end)
        end
        if entry.RemovedConn then
            pcall(function() entry.RemovedConn:Disconnect() end)
        end
        if entry.Gui then
            pcall(function() entry.Gui:Destroy() end)
        end
        PlayerEntries[plr] = nil
    end
end

local function AddPlayerCharacter(plr, char)
    if plr == LocalPlayer or not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 8)
    if not hum or not char.Parent then return end

    RemovePlayerEntry(plr)

    local rig = GetRigParts(char)
    local espGui, espLbl = CreatePlayerESP(char, plr)

    local entry = {
        Player = plr,
        Character = char,
        Humanoid = hum,
        Rig = rig,
        Gui = espGui,
        TagLabel = espLbl,
        HasShield = (char:FindFirstChildOfClass("ForceField") ~= nil),
        LastHp = -1,
        LastDist = -1,
        VisResult = false,
        LastVisTime = 0,
        AddedConn = nil,
        RemovedConn = nil,
    }

    entry.AddedConn = char.ChildAdded:Connect(function(child)
        if PlayerEntries[plr] ~= entry then return end
        if child:IsA("ForceField") then
            entry.HasShield = true
        elseif child:IsA("BasePart") and CORE_LIMBS[child.Name] then
            entry.Rig = GetRigParts(char)
            if entry.Gui and not entry.Gui.Adornee then
                entry.Gui.Adornee = entry.Rig.Head or entry.Rig.Root
            end
        end
    end)

    entry.RemovedConn = char.ChildRemoved:Connect(function(child)
        if PlayerEntries[plr] ~= entry then return end
        if child:IsA("ForceField") then
            entry.HasShield = (char:FindFirstChildOfClass("ForceField") ~= nil)
        end
    end)

    PlayerEntries[plr] = entry
end

local function HookPlayer(plr)
    if plr == LocalPlayer then return end
    if plr.Character then
        task.spawn(AddPlayerCharacter, plr, plr.Character)
    end
    AddConn(plr.CharacterAdded:Connect(function(c)
        AddPlayerCharacter(plr, c)
    end))
    AddConn(plr.CharacterRemoving:Connect(function()
        RemovePlayerEntry(plr)
    end))
end

for _, p in ipairs(Players:GetPlayers()) do
    HookPlayer(p)
end
AddConn(Players.PlayerAdded:Connect(HookPlayer))
AddConn(Players.PlayerRemoving:Connect(RemovePlayerEntry))

--// Hostility & Visibility Helpers
local function RefreshFFA(now)
    if (now - LastFFATick) < 1.5 then return end
    LastFFATick = now

    local all = Players:GetPlayers()
    if #all <= 1 or #Teams:GetTeams() <= 1 or LocalPlayer.Team == nil then
        CachedFFA = true
        return
    end

    local team0 = LocalPlayer.Team
    for _, p in ipairs(all) do
        if p.Team ~= team0 then
            CachedFFA = false
            return
        end
    end
    CachedFFA = true
end

local function IsEnemy(plr)
    if not TeamcheckOn or CachedFFA then return true end
    if plr.Neutral or LocalPlayer.Neutral then return true end
    if plr.Team ~= nil and LocalPlayer.Team ~= nil then
        return plr.Team ~= LocalPlayer.Team
    end
    return plr.TeamColor ~= LocalPlayer.TeamColor
end

local function CanSeePart(entry, camPos, part, now)
    if WallbangOn then return true end
    if (now - entry.LastVisTime) < CONFIG.LosCacheInterval then
        return entry.VisResult
    end
    entry.LastVisTime = now

    local localChar = LocalPlayer.Character
    LOSParams.FilterDescendantsInstances = localChar and { localChar, RawCamera } or { RawCamera }

    local delta = part.Position - camPos
    local dist = delta.Magnitude
    if dist <= 0.05 then
        entry.VisResult = true
        return true
    end
    if dist > CONFIG.MaxRaycastLength then
        delta = delta.Unit * CONFIG.MaxRaycastLength
    end

    InHook = true
    local ok, hit = pcall(RawWorkspace.Raycast, RawWorkspace, camPos, delta, LOSParams)
    InHook = false

    if ok and hit then
        local seen = hit.Instance:IsDescendantOf(entry.Character)
        entry.VisResult = seen
        return seen
    end

    entry.VisResult = true
    return true
end

local function PickAimPart(entry)
    local r = entry.Rig
    if HitPartMode == "Torso" then
        return r.Torso or r.Root or r.Head
    elseif HitPartMode == "HumanoidRootPart" then
        return r.Root or r.Torso or r.Head
    end
    return r.Head or r.Torso or r.Root
end

--// Throttled Heartbeat Loop (20 Hz Target Scan, 5 Hz ESP/HUD, Optional 10 Hz Neon FX)
local LastScanTick = 0
local LastHudTick  = 0
local LastFxTick   = 0
local LastLockedVisual = nil
local LastStatusStr    = ""

AddConn(RunService.Heartbeat:Connect(function()
    local now = os.clock()
    InHook = false -- Watchdog: guarantees InHook can never stick true after an engine error

    -- Optional Neon Border Animation (OFF by default for 60 FPS on BlueStacks)
    if NeonFxOn and (now - LastFxTick) >= CONFIG.FxAnimInterval then
        LastFxTick = now
        local rot = (now * 54) % 360
        ToggleGrad.Rotation = -rot
        ToggleAuraGrad.Rotation = rot
        if UIOpen then
            HubGrad.Rotation = rot
            HaloGrad.Rotation = (rot + 90) % 360
        end
    end

    if (now - LastScanTick) < CONFIG.TargetScanInterval then
        return
    end
    LastScanTick = now

    RefreshFFA(now)

    RawCamera = RawWorkspace.CurrentCamera
    Camera = RawCamera
    if not Camera then return end

    local camCF = Camera.CFrame
    local camPos = camCF.Position
    CachedCamLook = camCF.LookVector

    local vp = Camera.ViewportSize
    local cx = vp.X * 0.5
    local cy = vp.Y * 0.5
    local maxSq = FovRadius * FovRadius

    local doHud = (now - LastHudTick) >= CONFIG.HudRefreshInterval
    if doHud then
        LastHudTick = now
    end

    -- Best target inside FOV (or on-screen when FOV is OFF)
    local bestPart = nil
    local bestPlayer = nil
    local bestModel = nil
    local bestScore = math.huge

    -- 360° fallback when FOV is OFF (allows locking enemies anywhere / behind walls)
    local fbPart = nil
    local fbPlayer = nil
    local fbModel = nil
    local fbScore = math.huge

    for plr, entry in pairs(PlayerEntries) do
        local hum = entry.Humanoid
        local char = entry.Character
        local root = entry.Rig.Root or entry.Rig.Head
        local alive = hum and hum.Parent ~= nil and hum.Health > 0 and char and char.Parent ~= nil

        if alive and root and root.Parent and IsEnemy(plr) then
            local rootPos = root.Position
            local worldDist = (rootPos - camPos).Magnitude

            if doHud and entry.Gui then
                if EspOn then
                    local screenRoot, onScreen = Camera:WorldToViewportPoint(rootPos)
                    if onScreen and screenRoot.Z > 0 then
                        entry.Gui.Enabled = true
                        local hpInt = math.floor(hum.Health)
                        local distInt = math.floor(worldDist)
                        if entry.TagLabel and (hpInt ~= entry.LastHp or distInt ~= entry.LastDist) then
                            entry.LastHp = hpInt
                            entry.LastDist = distInt
                            entry.TagLabel.Text = string.format(
                                "Name: %s | Health: %d | Studs: %d",
                                plr.Name,
                                hpInt,
                                distInt
                            )
                        end
                    elseif entry.Gui.Enabled then
                        entry.Gui.Enabled = false
                    end
                elseif entry.Gui.Enabled then
                    entry.Gui.Enabled = false
                end
            end

            if SilentAimOn then
                local part = PickAimPart(entry)
                if part and part.Parent and IsFiniteVec3(part.Position) then
                    local shieldPenalty = (SkipShieldOn and entry.HasShield) and 1e12 or 0
                    local sp, visScreen = Camera:WorldToViewportPoint(part.Position)
                    local inFront = visScreen and sp.Z > 0

                    if FovEnabled then
                        if inFront then
                            local dx = sp.X - cx
                            local dy = sp.Y - cy
                            local dSq = dx * dx + dy * dy
                            if dSq <= maxSq and CanSeePart(entry, camPos, part, now) then
                                local score = dSq + shieldPenalty
                                if score < bestScore then
                                    bestScore = score
                                    bestPart = part
                                    bestPlayer = plr
                                    bestModel = char
                                end
                            end
                        end
                    else
                        if CanSeePart(entry, camPos, part, now) then
                            if inFront then
                                local dx = sp.X - cx
                                local dy = sp.Y - cy
                                local score = (dx * dx + dy * dy) + shieldPenalty
                                if score < bestScore then
                                    bestScore = score
                                    bestPart = part
                                    bestPlayer = plr
                                    bestModel = char
                                end
                            else
                                local score = worldDist + shieldPenalty
                                if score < fbScore then
                                    fbScore = score
                                    fbPart = part
                                    fbPlayer = plr
                                    fbModel = char
                                end
                            end
                        end
                    end
                end
            end
        elseif entry.Gui and entry.Gui.Enabled then
            entry.Gui.Enabled = false
        end
    end

    if not bestPart and not FovEnabled and fbPart then
        bestPart = fbPart
        bestPlayer = fbPlayer
        bestModel = fbModel
    end

    LockedPart = bestPart
    LockedPlayer = bestPlayer
    LockedModel = bestModel
    SyncWallbangFilter(bestPart)

    if bestPart and bestPlayer then
        if LastLockedVisual ~= true then
            LastLockedVisual = true
            FovStroke.Color = THEME.FovLocked
            PulseDot.BackgroundColor3 = THEME.FovLocked
            ToggleStatusPip.BackgroundColor3 = THEME.FovLocked
            HeaderAvatarStroke.Color = THEME.FovLocked
            StatusStroke.Color = THEME.FovLocked
            CrestStroke.Color = THEME.CyberMint
        end
        if doHud and UIOpen then
            local dist = math.floor((bestPart.Position - camPos).Magnitude)
            local modeTag = FovEnabled and "LOCKED" or "360°"
            local nextStr = string.format("[%s] %s (%dm)", modeTag, bestPlayer.Name, dist)
            if nextStr ~= LastStatusStr then
                LastStatusStr = nextStr
                StatusLabel.Text = nextStr
                StatusLabel.TextColor3 = THEME.FovLocked
            end
        end
    else
        if LastLockedVisual ~= false then
            LastLockedVisual = false
            FovStroke.Color = THEME.FovEmpty
            PulseDot.BackgroundColor3 = THEME.PinkHot
            ToggleStatusPip.BackgroundColor3 = THEME.PinkHot
            HeaderAvatarStroke.Color = THEME.PinkHot
            StatusStroke.Color = THEME.BorderSoft
            CrestStroke.Color = THEME.PinkHot
        end
        if doHud and UIOpen then
            local nextStr
            if not SilentAimOn then
                nextStr = "PAUSED • SILENT OFF"
            elseif not FovEnabled then
                nextStr = "360° SCANNING ALL..."
            else
                nextStr = "SCANNING INSIDE FOV..."
            end
            if nextStr ~= LastStatusStr then
                LastStatusStr = nextStr
                StatusLabel.Text = nextStr
                StatusLabel.TextColor3 = THEME.PinkSoft
            end
        end
    end
end))

--// Ultra-Fast Hook Utilities (Zero __index Hook, Zero Recursive Property Reads, Zero Table Allocs)
local function WrapCClosure(fn)
    if type(newcclosure) == "function" then
        local ok, w = pcall(newcclosure, fn)
        if ok and w then return w end
    end
    return fn
end

-- Fast pointer identity check first (O(1) rawequal), fallback to ClassName ONLY if VM isolates wrappers
local function IsWorkspaceObj(obj)
    if rawequal(obj, RawWorkspace) then
        return true
    end
    return typeof(obj) == "Instance" and obj.ClassName == "Workspace"
end

local function IsCameraObj(obj)
    if rawequal(obj, RawCamera) then
        return true
    end
    return typeof(obj) == "Instance" and obj.ClassName == "Camera"
end

local function IsIgnoredCaller()
    if not getCallingScript then return false end
    local ok, scr = pcall(getCallingScript)
    if ok and typeof(scr) == "Instance" then
        if IGNORED_CALLERS[scr.Name] then
            return true
        end
        local parent = scr.Parent
        if parent and IGNORED_CALLERS[parent.Name] then
            return true
        end
    end
    return false
end

-- Zero FindFirstChild / zero CFrame reads inside hot raycast path
local function IsWeaponLikeRay(origin, dirVec)
    if not IsFiniteVec3(origin) or not IsFiniteVec3(dirVec) then
        return false
    end
    local mag = dirVec.Magnitude
    if mag < 0.25 then
        return false
    end

    local unit = dirVec / mag
    -- Filter straight-down short ground/footstep/suspension probes (allow upward anti-air shots)
    if unit.Y < -0.96 and mag < 20 then
        return false
    end

    -- Filter third-person camera occlusion rays shooting backwards from cached LocalHead
    local head = LocalHead
    if head and head.Parent then
        if (origin - head.Position).Magnitude < 5.5 then
            if unit:Dot(CachedCamLook) < -0.35 then
                return false
            end
        end
    end

    return true
end

local function LogProbe(tag, detail)
    if not HookProbeOn or ProbeCount >= CONFIG.ProbeMaxLogs then return end
    ProbeCount += 1
    local callerName = "?"
    if getCallingScript then
        local ok, s = pcall(getCallingScript)
        if ok and typeof(s) == "Instance" then
            callerName = s:GetFullName()
        end
    end
    print(string.format("[yui PROBE #%d][%s] caller=%s | %s", ProbeCount, tag, callerName, detail))
end

local function ComputeRedirectedRay(origin, targetPos, maxLen)
    local delta = targetPos - origin
    local dist = delta.Magnitude
    local dirUnit = (dist > 1e-4) and (delta / dist) or Vector3.new(0, 0, -1)

    if BulletTpOn then
        -- Teleport origin directly in front of live target hitbox (bypasses walls, drop, & range cap)
        local tpOrigin = targetPos - (dirUnit * CONFIG.BulletTpBackOffset)
        local tpDir = dirUnit * CONFIG.BulletTpRayLength
        return tpOrigin, tpDir
    end

    local safeLen = math.clamp(dist + 8, 1, maxLen)
    return origin, dirUnit * safeLen
end

--// Unified Zero-Allocation Raycast / Legacy Ray / Cast Interceptors
local OrigRaycastFn = nil
local OrigFindPartFn = nil
local OrigFindPartIgnoreFn = nil
local OrigFindPartWhitelistFn = nil
local OrigSpherecastFn = nil
local OrigBlockcastFn = nil
local OrigViewportRayFn = nil
local OrigScreenRayFn = nil

local function HandleWorkspaceRaycast(origFn, self, origin, direction, params)
    -- Ultra-fast exit before any checkcaller / getcallingscript / vector work
    if not HooksActive or not SilentAimOn or InHook or not LockedPart then
        return origFn(self, origin, direction, params)
    end
    if not IsWorkspaceObj(self) or IsExecutorCall() then
        return origFn(self, origin, direction, params)
    end
    if typeof(origin) == "Vector3" and typeof(direction) == "Vector3" and not IsIgnoredCaller() and IsWeaponLikeRay(origin, direction) then
        local part, livePos = GetLiveTargetPart()
        if part and livePos then
            local newOrigin, newDir = ComputeRedirectedRay(origin, livePos, CONFIG.MaxRaycastLength)
            local useParams = params
            if WallbangOn then
                SyncWallbangFilter(part)
                useParams = WallbangParams
            end
            if HookProbeOn then
                LogProbe("Raycast", string.format("tp=%s wb=%s target=%s dist=%.1f", tostring(BulletTpOn), tostring(WallbangOn), part:GetFullName(), (livePos - origin).Magnitude))
            end
            InHook = true
            local hit = origFn(self, newOrigin, newDir, useParams)
            InHook = false
            return hit
        end
    end
    return origFn(self, origin, direction, params)
end

local function HandleLegacyRay(origFn, method, self, ray, a2, a3, a4)
    if not HooksActive or not SilentAimOn or InHook or not LockedPart then
        if method == "FindPartOnRayWithWhitelist" then
            return origFn(self, ray, a2, a3)
        end
        return origFn(self, ray, a2, a3, a4)
    end
    if not IsWorkspaceObj(self) or IsExecutorCall() then
        if method == "FindPartOnRayWithWhitelist" then
            return origFn(self, ray, a2, a3)
        end
        return origFn(self, ray, a2, a3, a4)
    end
    if typeof(ray) == "Ray" and not IsIgnoredCaller() and IsWeaponLikeRay(ray.Origin, ray.Direction) then
        local part, livePos = GetLiveTargetPart()
        if part and livePos then
            local newOrigin, newDir = ComputeRedirectedRay(ray.Origin, livePos, CONFIG.MaxLegacyRayLength)
            local newRay = Ray.new(newOrigin, newDir)
            if HookProbeOn then
                LogProbe(method, string.format("tp=%s wb=%s target=%s", tostring(BulletTpOn), tostring(WallbangOn), part:GetFullName()))
            end
            if WallbangOn then
                local whitelistFn = OrigFindPartWhitelistFn or RawWorkspace.FindPartOnRayWithWhitelist
                local ignoreWater = (method == "FindPartOnRayWithWhitelist") and a3 or a4
                InHook = true
                local r1, r2, r3, r4 = whitelistFn(self, newRay, { part }, ignoreWater)
                InHook = false
                return r1, r2, r3, r4
            end
            InHook = true
            local r1, r2, r3, r4
            if method == "FindPartOnRayWithWhitelist" then
                r1, r2, r3, r4 = origFn(self, newRay, a2, a3)
            else
                r1, r2, r3, r4 = origFn(self, newRay, a2, a3, a4)
            end
            InHook = false
            return r1, r2, r3, r4
        end
    end
    if method == "FindPartOnRayWithWhitelist" then
        return origFn(self, ray, a2, a3)
    end
    return origFn(self, ray, a2, a3, a4)
end

local function HandleShapecast(origFn, method, self, a1, a2, direction, params)
    if not HooksActive or not SilentAimOn or InHook or not LockedPart then
        return origFn(self, a1, a2, direction, params)
    end
    if not IsWorkspaceObj(self) or IsExecutorCall() then
        return origFn(self, a1, a2, direction, params)
    end
    local origin = (method == "Blockcast" and typeof(a1) == "CFrame") and a1.Position or a1
    if typeof(origin) == "Vector3" and typeof(direction) == "Vector3" and not IsIgnoredCaller() and IsWeaponLikeRay(origin, direction) then
        local part, livePos = GetLiveTargetPart()
        if part and livePos then
            local newOrigin, newDir = ComputeRedirectedRay(origin, livePos, CONFIG.MaxRaycastLength)
            local newA1 = (method == "Blockcast") and CFrame.new(newOrigin, livePos) or newOrigin
            local useParams = params
            if WallbangOn then
                SyncWallbangFilter(part)
                useParams = WallbangParams
            end
            if HookProbeOn then
                LogProbe(method, string.format("tp=%s wb=%s target=%s", tostring(BulletTpOn), tostring(WallbangOn), part:GetFullName()))
            end
            InHook = true
            local hit = origFn(self, newA1, a2, newDir, useParams)
            InHook = false
            return hit
        end
    end
    return origFn(self, a1, a2, direction, params)
end

--// Layer 1: hookfunction (Zero overhead on non-raycast engine calls)
if hookfunc then
    pcall(function()
        OrigRaycastFn = hookfunc(RawWorkspace.Raycast, WrapCClosure(function(self, origin, direction, params)
            return HandleWorkspaceRaycast(OrigRaycastFn, self, origin, direction, params)
        end))
    end)

    pcall(function()
        OrigFindPartFn = hookfunc(RawWorkspace.FindPartOnRay, WrapCClosure(function(self, ray, ignoreDesc, terrainCubes, ignoreWater)
            return HandleLegacyRay(OrigFindPartFn, "FindPartOnRay", self, ray, ignoreDesc, terrainCubes, ignoreWater)
        end))
    end)

    pcall(function()
        OrigFindPartIgnoreFn = hookfunc(RawWorkspace.FindPartOnRayWithIgnoreList, WrapCClosure(function(self, ray, ignoreList, terrainCubes, ignoreWater)
            return HandleLegacyRay(OrigFindPartIgnoreFn, "FindPartOnRayWithIgnoreList", self, ray, ignoreList, terrainCubes, ignoreWater)
        end))
    end)

    pcall(function()
        OrigFindPartWhitelistFn = hookfunc(RawWorkspace.FindPartOnRayWithWhitelist, WrapCClosure(function(self, ray, whitelist, ignoreWater)
            return HandleLegacyRay(OrigFindPartWhitelistFn, "FindPartOnRayWithWhitelist", self, ray, whitelist, ignoreWater)
        end))
    end)

    pcall(function()
        OrigSpherecastFn = hookfunc(RawWorkspace.Spherecast, WrapCClosure(function(self, pos, radius, dir, params)
            return HandleShapecast(OrigSpherecastFn, "Spherecast", self, pos, radius, dir, params)
        end))
    end)

    pcall(function()
        OrigBlockcastFn = hookfunc(RawWorkspace.Blockcast, WrapCClosure(function(self, cf, size, dir, params)
            return HandleShapecast(OrigBlockcastFn, "Blockcast", self, cf, size, dir, params)
        end))
    end)

    if RawCamera then
        pcall(function()
            OrigViewportRayFn = hookfunc(RawCamera.ViewportPointToRay, WrapCClosure(function(self, x, y, depth)
                if HooksActive and SilentAimOn and not InHook and LockedPart and IsCameraObj(self) and not IsExecutorCall() and not IsIgnoredCaller() then
                    local _, livePos = GetLiveTargetPart()
                    if livePos then
                        local o = self.CFrame.Position
                        return Ray.new(o, (livePos - o).Unit)
                    end
                end
                return OrigViewportRayFn(self, x, y, depth)
            end))
        end)

        pcall(function()
            OrigScreenRayFn = hookfunc(RawCamera.ScreenPointToRay, WrapCClosure(function(self, x, y, depth)
                if HooksActive and SilentAimOn and not InHook and LockedPart and IsCameraObj(self) and not IsExecutorCall() and not IsIgnoredCaller() then
                    local _, livePos = GetLiveTargetPart()
                    if livePos then
                        local o = self.CFrame.Position
                        return Ray.new(o, (livePos - o).Unit)
                    end
                end
                return OrigScreenRayFn(self, x, y, depth)
            end))
        end)
    end
end

--// Layer 2: Fast-Path __namecall ONLY (NO global game.__index hook -> eliminates BlueStacks 0 FPS freeze!)
if type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" then
    pcall(function()
        local oldNamecall
        oldNamecall = hookmetamethod(game, "__namecall", WrapCClosure(function(self, ...)
            -- Immediate O(1) fast-path exit when paused, re-entering, or no target locked (unless probing)
            if not HooksActive or InHook or (not LockedPart and not HookProbeOn) then
                return oldNamecall(self, ...)
            end

            local method = getnamecallmethod()

            if HookProbeOn and method == "FireServer" and not IsExecutorCall() and typeof(self) == "Instance" then
                local nArgs = select("#", ...)
                local summary = {}
                for i = 1, math.min(nArgs, 5) do
                    local v = select(i, ...)
                    summary[i] = typeof(v)
                end
                LogProbe("FireServer", string.format("%s (%s)", self:GetFullName(), table.concat(summary, ", ")))
                return oldNamecall(self, ...)
            end

            if not SilentAimOn or not LockedPart then
                return oldNamecall(self, ...)
            end

            if RAY_NAME_SET[method] then
                if method == "Raycast" then
                    local a1, a2, a3 = ...
                    return HandleWorkspaceRaycast(oldNamecall, self, a1, a2, a3)
                elseif method == "FindPartOnRay" or method == "FindPartOnRayWithIgnoreList" or method == "FindPartOnRayWithWhitelist" then
                    local a1, a2, a3, a4 = ...
                    return HandleLegacyRay(oldNamecall, method, self, a1, a2, a3, a4)
                elseif method == "Spherecast" or method == "Blockcast" then
                    local a1, a2, a3, a4 = ...
                    return HandleShapecast(oldNamecall, method, self, a1, a2, a3, a4)
                end
            elseif CAM_RAY_SET[method] and IsCameraObj(self) and not IsExecutorCall() and not IsIgnoredCaller() then
                local _, livePos = GetLiveTargetPart()
                if livePos then
                    local o = self.CFrame.Position
                    return Ray.new(o, (livePos - o).Unit)
                end
            end

            return oldNamecall(self, ...)
        end))
    end)
end

--// Cleanup (Hooks revert to pure pass-through; UI and listeners destroyed cleanly)
env.__YUI_HUB_CLEANUP = function()
    env.__YUI_HUB_LOADED = false
    HooksActive = false
    SilentAimOn = false
    HookProbeOn = false
    LockedPart = nil
    LockedPlayer = nil
    LockedModel = nil
    SyncWallbangFilter(nil)

    for _, c in ipairs(Connections) do
        pcall(function() c:Disconnect() end)
    end
    table.clear(Connections)

    for p in pairs(PlayerEntries) do
        RemovePlayerEntry(p)
    end
    pcall(function() Gui:Destroy() end)
end

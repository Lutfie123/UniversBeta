--[[
╔════════════════════════════════════════════════════════════════════╗
║       💎  A M E T H Y S T   U L T I M A T E   v 1 . 0  💎       ║
║       All-In-One  •  PC + Mobile  •  Delta / Fluxus Ready         ║
╠════════════════════════════════════════════════════════════════════╣
║   3 SCRIPTS UNIFIED INTO 1:                                       ║
║   ├─ Amethyst Menu v6        (Combat / Visuals / Weapon / Move)   ║
║   ├─ Amethyst Server Finder  (Server scan / hop / teleport)       ║
║   └─ Amethyst AntiLag 2025   (FPS boost / purge / lighting)       ║
╠════════════════════════════════════════════════════════════════════╣
║   TABS:                                                            ║
║   1. Home         — Quick toggles, info, one-click presets         ║
║   2. Combat       — Aimbot, Silent Aim, FOV, TriggerBot, Hitbox   ║
║   3. Visuals      — ESP Box/Name/Health/Skeleton/Tracer, Radar     ║
║   4. Weapon       — No Recoil, No Spread, Fast Reload, Inf Ammo   ║
║   5. Movement     — Speed, Jump, Strafe, No Fall Dmg              ║
║   6. Performance  — FPS Boost, Lighting, Texture/Particle Purge   ║
║   7. Server       — Find Smallest, Hop, Rejoin, Anti-AFK          ║
║   8. Credits      — Info and version                               ║
╠════════════════════════════════════════════════════════════════════╣
║   SAFETY: Every feature pcall-wrapped • StreamingEnabled support   ║
║   Smart lava/kill filter • Double-exec guard • Multi-executor HTTP ║
╚════════════════════════════════════════════════════════════════════╝
]]

-- ════════════════════════════════════════════════════════════
-- DOUBLE EXECUTION GUARD
-- ════════════════════════════════════════════════════════════
if _G.__AmethystUltimate then
    warn("[Amethyst] Already running.")
    return
end
_G.__AmethystUltimate = true

-- ════════════════════════════════════════════════════════════
-- SERVICES
-- ════════════════════════════════════════════════════════════
local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local Lighting         = game:GetService("Lighting")
local TeleportService  = game:GetService("TeleportService")
local HttpService      = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local StarterGui       = game:GetService("StarterGui")
local CoreGui          = game:GetService("CoreGui")
local Camera           = workspace.CurrentCamera
local LocalPlayer      = Players.LocalPlayer

-- ════════════════════════════════════════════════════════════
-- RAYFIELD (single library, with fallback)
-- ════════════════════════════════════════════════════════════
local Rayfield
local rfOk = pcall(function()
    Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()
end)
if not rfOk or not Rayfield then
    pcall(function()
        Rayfield = loadstring(game:HttpGet(
            "https://raw.githubusercontent.com/SiriusSoftwareLtd/Rayfield/main/source.lua"
        ))()
    end)
end
if not Rayfield then
    warn("[Amethyst] Rayfield failed to load.")
    _G.__AmethystUltimate = nil
    return
end

-- ════════════════════════════════════════════════════════════
-- AMETHYST THEME
-- ════════════════════════════════════════════════════════════
local AmethystTheme = {
    Background                    = Color3.fromRGB(35, 10, 50),
    Topbar                        = Color3.fromRGB(50, 20, 70),
    Shadow                        = Color3.fromRGB(25, 5, 35),
    NotificationBackground        = Color3.fromRGB(45, 15, 65),
    NotificationActionsBackground = Color3.fromRGB(55, 25, 75),
    TabBackground                 = Color3.fromRGB(45, 15, 65),
    TabStroke                     = Color3.fromRGB(80, 40, 120),
    TabBackgroundSelected         = Color3.fromRGB(65, 30, 95),
    TabStrokeSelected             = Color3.fromRGB(180, 100, 255),
    ElementBackground             = Color3.fromRGB(55, 25, 75),
    ElementBackgroundHover        = Color3.fromRGB(65, 35, 90),
    SecondaryElementBackground    = Color3.fromRGB(50, 20, 70),
    ElementStroke                 = Color3.fromRGB(80, 40, 120),
    SliderBackground              = Color3.fromRGB(35, 10, 50),
    SliderProgress                = Color3.fromRGB(180, 100, 255),
    SliderStroke                  = Color3.fromRGB(120, 60, 180),
    ToggleBackground              = Color3.fromRGB(55, 25, 75),
    ToggleEnabled                 = Color3.fromRGB(180, 100, 255),
    ToggleDisabled                = Color3.fromRGB(80, 40, 100),
    ToggleEnabledStroke           = Color3.fromRGB(200, 130, 255),
    ToggleDisabledStroke          = Color3.fromRGB(70, 35, 90),
    ToggleEnabledOuterStroke      = Color3.fromRGB(150, 80, 220),
    ToggleDisabledOuterStroke     = Color3.fromRGB(55, 25, 75),
    DropdownSelected              = Color3.fromRGB(65, 30, 95),
    DropdownUnselected            = Color3.fromRGB(45, 15, 65),
    InputBackground               = Color3.fromRGB(45, 15, 65),
    InputStroke                   = Color3.fromRGB(80, 40, 120),
    PlaceholderColor              = Color3.fromRGB(140, 100, 170),
    TextColor                     = Color3.fromRGB(240, 235, 255),
    SecondaryTextColor            = Color3.fromRGB(180, 160, 210),
}

-- ════════════════════════════════════════════════════════════
-- WINDOW
-- ════════════════════════════════════════════════════════════
local Window = Rayfield:CreateWindow({
    Name            = "💎 Amethyst Ultimate v1.0",
    LoadingTitle    = "✦ A M E T H Y S T ✦",
    LoadingSubtitle = "Ultimate v1.0 | Loading...",
    Theme           = AmethystTheme,
    ConfigurationSaving = {
        Enabled    = true,
        FolderName = "AmethystUltimate",
        FileName   = "Config_v1"
    },
    KeySystem = false,
})

-- ════════════════════════════════════════════════════════════
-- PERSISTENT WATERMARK (always visible, outside Rayfield)
-- ════════════════════════════════════════════════════════════
pcall(function()
    local wg = Instance.new("ScreenGui")
    wg.Name = "AmethystWM"
    wg.ResetOnSpawn = false
    wg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    wg.DisplayOrder = 999
    wg.IgnoreGuiInset = true
    local pOk = pcall(function() wg.Parent = CoreGui end)
    if not pOk then
        pcall(function() wg.Parent = LocalPlayer:WaitForChild("PlayerGui") end)
    end

    local glow = Instance.new("TextLabel")
    glow.Size = UDim2.new(0, 200, 0, 30)
    glow.Position = UDim2.new(1, -210, 1, -40)
    glow.BackgroundTransparency = 1
    glow.Text = "Amethyst"
    glow.TextColor3 = Color3.fromRGB(180, 100, 255)
    glow.TextTransparency = 0.6
    glow.TextSize = 18
    glow.Font = Enum.Font.GothamBold
    glow.TextXAlignment = Enum.TextXAlignment.Right
    glow.TextStrokeTransparency = 0.3
    glow.TextStrokeColor3 = Color3.fromRGB(120, 50, 200)
    glow.Parent = wg

    local main = Instance.new("TextLabel")
    main.Size = UDim2.new(0, 200, 0, 30)
    main.Position = UDim2.new(1, -210, 1, -40)
    main.BackgroundTransparency = 1
    main.Text = "Amethyst"
    main.TextColor3 = Color3.fromRGB(220, 180, 255)
    main.TextSize = 16
    main.Font = Enum.Font.GothamBold
    main.TextXAlignment = Enum.TextXAlignment.Right
    main.TextStrokeTransparency = 0.5
    main.TextStrokeColor3 = Color3.fromRGB(180, 100, 255)
    main.Parent = wg

    task.spawn(function()
        while wg and wg.Parent do
            for i = 0, 1, 0.02 do
                if not wg or not wg.Parent then return end
                glow.TextTransparency = 0.5 + math.sin(i * math.pi * 2) * 0.2
                task.wait(0.05)
            end
        end
    end)
end)

-- ════════════════════════════════════════════════════════════
-- UNIFIED STATE TABLE
-- ════════════════════════════════════════════════════════════
local S = {
    -- Combat
    Aimbot        = false,
    AimbotSmooth  = 3,
    AimPart       = "Head",
    AimPredict    = false,
    AimPredictStr = 0.12,
    FOV_Show      = false,
    FOV_Lock      = false,
    FOV_Radius    = 120,
    SilentAim     = false,
    TriggerBot    = false,
    KillAura      = false,
    KillAuraRange = 25,
    Hitbox        = false,
    HitboxScale   = 2,

    -- Visuals
    Wallhack      = false,
    ESP_Box       = false,
    ESP_Name      = false,
    ESP_Health    = false,
    ESP_Skeleton  = false,
    ESP_Tracer    = false,
    ESP_Distance  = false,
    VisCheck      = false,
    ESPColor      = Color3.fromRGB(180, 100, 255),
    Crosshair     = false,
    XH_Size       = 8,
    XH_Gap        = 4,
    Fullbright    = false,
    EnemyAlert    = false,
    EnemyAlertDist = 40,
    Radar         = false,
    RadarRange    = 120,
    RadarSize     = 130,
    PlayerBotHUD  = false,
    KillCounter   = false,

    -- Weapon
    NoRecoil   = false,
    NoSpread   = false,
    FastReload = false,
    InfAmmo    = false,

    -- Movement
    Speed      = false,
    SpeedVal   = 0.05,
    Jump       = false,
    JumpVal    = 50,
    AutoStrafe = false,
    InfJump    = false,
    NoFallDmg  = false,
    FastRespawn = false,
    JumpScale  = 1,

    -- Performance
    FPSBoost      = false,
    LightingUltra = false,
    TexturePurge  = false,
    ParticlePurge = false,
    TerrainSimple = false,

    -- Server
    AntiAFK       = false,
    AutoHop       = false,
    AutoHopMax    = 6,
    ServerList    = {},
    TargetPlaceId = game.PlaceId,
}

-- ════════════════════════════════════════════════════════════
-- NOTIFICATION HELPER
-- ════════════════════════════════════════════════════════════
local function notify(title, content, dur)
    pcall(function()
        Rayfield:Notify({
            Title    = title or "",
            Content  = content or "",
            Duration = dur or 4,
        })
    end)
end

-- ════════════════════════════════════════════════════════════
-- SAFE HTTP GET (multi-executor)
-- ════════════════════════════════════════════════════════════
local function safeHttpGet(url)
    local ok, res = pcall(function() return game:HttpGet(url) end)
    if ok and res and res ~= "" then return res end
    ok, res = pcall(function()
        if request then return request({Url = url, Method = "GET"}).Body end
    end)
    if ok and res and res ~= "" then return res end
    ok, res = pcall(function()
        if http_request then return http_request({Url = url, Method = "GET"}).Body end
    end)
    if ok and res and res ~= "" then return res end
    return nil
end

-- ════════════════════════════════════════════════════════════
-- BONE DEFINITIONS
-- ════════════════════════════════════════════════════════════
local BONES_R6 = {
    {"Head","Torso"},
    {"Torso","Left Arm"},  {"Torso","Right Arm"},
    {"Torso","Left Leg"},  {"Torso","Right Leg"},
}
local BONES_R15 = {
    {"Head","UpperTorso"},
    {"UpperTorso","LowerTorso"},
    {"UpperTorso","LeftUpperArm"},  {"LeftUpperArm","LeftLowerArm"},
    {"UpperTorso","RightUpperArm"}, {"RightUpperArm","RightLowerArm"},
    {"LowerTorso","LeftUpperLeg"},  {"LeftUpperLeg","LeftLowerLeg"},
    {"LowerTorso","RightUpperLeg"}, {"RightUpperLeg","RightLowerLeg"},
}
local MAX_BONES = #BONES_R15

-- ════════════════════════════════════════════════════════════
-- PART CACHE (zero FindFirstChild in render loop)
-- ════════════════════════════════════════════════════════════
local PartCache = {}

local function buildPartCache(player)
    local char = player.Character
    if not char then PartCache[player] = nil return end
    local hum   = char:FindFirstChildOfClass("Humanoid")
    local head  = char:FindFirstChild("Head")
    local root  = char:FindFirstChild("HumanoidRootPart")
    local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
    if not hum or not head or not root then PartCache[player] = nil return end

    local isR15 = char:FindFirstChild("UpperTorso") ~= nil
    local defs  = isR15 and BONES_R15 or BONES_R6
    local bp    = {}
    for _, pair in ipairs(defs) do
        bp[#bp + 1] = { char:FindFirstChild(pair[1]), char:FindFirstChild(pair[2]) }
    end

    PartCache[player] = {
        hum = hum, head = head, root = root,
        torso = torso or root,
        boneParts = bp, numBones = #bp,
    }
end

-- ════════════════════════════════════════════════════════════
-- HITBOX SYSTEM
-- ════════════════════════════════════════════════════════════
local headOrigSizes = {}

local function applyHitbox(player)
    local pc = PartCache[player]
    if not pc or not pc.head then return end
    if S.Hitbox then
        if not headOrigSizes[player] then
            headOrigSizes[player] = pc.head.Size
        end
        local orig = headOrigSizes[player]
        if orig then
            pcall(function()
                pc.head.Size = orig * S.HitboxScale
                pc.head.Transparency = 0.85
                pc.head.CanCollide = false
            end)
        end
    else
        if headOrigSizes[player] then
            pcall(function()
                pc.head.Size = headOrigSizes[player]
                pc.head.Transparency = 0
                pc.head.CanCollide = true
            end)
            headOrigSizes[player] = nil
        end
    end
end

local function applyAllHitboxes()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then applyHitbox(p) end
    end
end

-- ════════════════════════════════════════════════════════════
-- SMART PART FILTER (protects lava/kill bricks)
-- ════════════════════════════════════════════════════════════
local DANGER_WORDS = {
    "damagebrick","lava","kill","killbrick","killpart",
    "damage","deathbrick","acid","poison","fire","hazard"
}

local function isDangerPart(part)
    if not part or not part:IsA("BasePart") then return false end
    local ln = string.lower(part.Name)
    for _, w in ipairs(DANGER_WORDS) do
        if string.find(ln, w) then return true end
    end
    local c = part.Color
    if c.R > 0.7 and c.G < 0.3 and c.B < 0.3 then return true end
    if c.R > 0.8 and c.G > 0.3 and c.G < 0.6 and c.B < 0.2 then return true end
    return false
end

-- ════════════════════════════════════════════════════════════
-- PERFORMANCE: FPS BOOST
-- ════════════════════════════════════════════════════════════
local matProcessed = {}
local fpsBoostConn = nil

local function simplifyPart(part)
    if not part:IsA("BasePart") then return end
    if matProcessed[part] then return end
    if isDangerPart(part) then return end
    pcall(function()
        part.Material = Enum.Material.SmoothPlastic
        part.Reflectance = 0
        part.CastShadow = false
    end)
    matProcessed[part] = true
end

local function runFPSBoost()
    for _, d in ipairs(workspace:GetDescendants()) do
        if S.FPSBoost then pcall(function() simplifyPart(d) end) end
    end
end

local function enableFPSListener()
    if fpsBoostConn then return end
    fpsBoostConn = workspace.DescendantAdded:Connect(function(d)
        if S.FPSBoost and d:IsA("BasePart") then
            task.defer(function() pcall(function() simplifyPart(d) end) end)
        end
    end)
end

local function disableFPSListener()
    if fpsBoostConn then fpsBoostConn:Disconnect() fpsBoostConn = nil end
end

-- ════════════════════════════════════════════════════════════
-- PERFORMANCE: LIGHTING ULTRA
-- ════════════════════════════════════════════════════════════
local savedLighting = {}
pcall(function()
    savedLighting = {
        GS = Lighting.GlobalShadows,
        BR = Lighting.Brightness,
        FE = Lighting.FogEnd,
        FS = Lighting.FogStart,
        AM = Lighting.Ambient,
        OA = Lighting.OutdoorAmbient,
        CT = Lighting.ClockTime,
    }
end)

local function applyLightingUltra()
    pcall(function()
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        Lighting.FogStart = 9e9
        Lighting.Brightness = 1.5
        Lighting.Ambient = Color3.fromRGB(160, 160, 160)
        Lighting.OutdoorAmbient = Color3.fromRGB(160, 160, 160)
        Lighting.ClockTime = 12
        pcall(function() Lighting.Technology = Enum.Technology.Compatibility end)
        for _, fx in ipairs(Lighting:GetDescendants()) do
            pcall(function()
                if fx:IsA("BloomEffect") or fx:IsA("BlurEffect") or fx:IsA("ColorCorrectionEffect")
                   or fx:IsA("SunRaysEffect") or fx:IsA("DepthOfFieldEffect") then
                    fx.Enabled = false
                end
                if fx:IsA("Atmosphere") then
                    fx.Density = 0; fx.Glare = 0; fx.Haze = 0
                end
            end)
        end
    end)
end

local function restoreLighting()
    pcall(function()
        Lighting.GlobalShadows = savedLighting.GS or true
        Lighting.Brightness = savedLighting.BR or 1
        Lighting.FogEnd = savedLighting.FE or 10000
        Lighting.FogStart = savedLighting.FS or 0
        Lighting.Ambient = savedLighting.AM or Color3.new(0, 0, 0)
        Lighting.OutdoorAmbient = savedLighting.OA or Color3.fromRGB(128, 128, 128)
        Lighting.ClockTime = savedLighting.CT or 14
        for _, fx in ipairs(Lighting:GetDescendants()) do
            pcall(function()
                if fx:IsA("BloomEffect") or fx:IsA("BlurEffect") or fx:IsA("ColorCorrectionEffect")
                   or fx:IsA("SunRaysEffect") or fx:IsA("DepthOfFieldEffect") then
                    fx.Enabled = true
                end
            end)
        end
    end)
end

-- ════════════════════════════════════════════════════════════
-- PERFORMANCE: TEXTURE PURGE
-- ════════════════════════════════════════════════════════════
local texPurgeConn = nil

local function purgeTextures()
    local n = 0
    for _, d in ipairs(workspace:GetDescendants()) do
        pcall(function()
            if d:IsA("Decal") or d:IsA("Texture") then d.Transparency = 1; n = n + 1 end
        end)
    end
    for _, c in ipairs(Lighting:GetChildren()) do
        pcall(function() if c:IsA("Sky") then c:Destroy(); n = n + 1 end end)
    end
    return n
end

local function enableTexListener()
    if texPurgeConn then return end
    texPurgeConn = workspace.DescendantAdded:Connect(function(d)
        if S.TexturePurge then
            task.defer(function()
                pcall(function()
                    if d:IsA("Decal") or d:IsA("Texture") then d.Transparency = 1 end
                end)
            end)
        end
    end)
end

local function disableTexListener()
    if texPurgeConn then texPurgeConn:Disconnect() texPurgeConn = nil end
end

-- ════════════════════════════════════════════════════════════
-- PERFORMANCE: PARTICLE PURGE + TERRAIN
-- ════════════════════════════════════════════════════════════
local function purgeParticles()
    local n = 0
    for _, d in ipairs(workspace:GetDescendants()) do
        pcall(function()
            if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam")
               or d:IsA("Smoke") or d:IsA("Fire") or d:IsA("Sparkles") then
                d.Enabled = false; n = n + 1
            end
        end)
    end
    return n
end

local function simplifyTerrain()
    pcall(function()
        local t = workspace.Terrain
        t.WaterWaveSize = 0; t.WaterWaveSpeed = 0
        t.WaterReflectance = 0; t.WaterTransparency = 0
        t.Decoration = false
    end)
end

-- ════════════════════════════════════════════════════════════
-- FULLBRIGHT
-- ════════════════════════════════════════════════════════════
local function applyFullbright(on)
    pcall(function()
        if on then
            Lighting.Brightness = 2
            Lighting.ClockTime = 14
            Lighting.FogEnd = 100000
            Lighting.GlobalShadows = false
            Lighting.Ambient = Color3.fromRGB(178, 178, 178)
            Lighting.OutdoorAmbient = Color3.fromRGB(178, 178, 178)
        else
            restoreLighting()
        end
    end)
end

-- ════════════════════════════════════════════════════════════
-- ESP POOL
-- ════════════════════════════════════════════════════════════
local ESPPool = {}

local function makeHighlight(char)
    local hl = Instance.new("Highlight")
    hl.Name = "AmethystHL"
    hl.FillColor = S.ESPColor
    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
    hl.FillTransparency = 0.4
    hl.OutlineTransparency = 0
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Enabled = S.Wallhack
    hl.Parent = char
    return hl
end

local function createESP(player)
    if ESPPool[player] or player == LocalPlayer then return end
    local c = S.ESPColor

    local box = Drawing.new("Square")
    box.Visible = false; box.Color = c; box.Thickness = 1.4; box.Filled = false

    local tracer = Drawing.new("Line")
    tracer.Visible = false; tracer.Color = Color3.new(c.R*0.85, c.G*0.85, c.B*0.85); tracer.Thickness = 1

    local distLabel = Drawing.new("Text")
    distLabel.Visible = false; distLabel.Color = Color3.fromRGB(255, 230, 80)
    distLabel.Size = 13; distLabel.Outline = true; distLabel.Center = true

    local nameLabel = Drawing.new("Text")
    nameLabel.Visible = false; nameLabel.Size = 13; nameLabel.Outline = true; nameLabel.Center = true
    nameLabel.Color = Color3.new(math.min(c.R+0.15,1), math.min(c.G+0.15,1), math.min(c.B+0.15,1))
    nameLabel.Text = player.DisplayName or player.Name

    local healthBg = Drawing.new("Square")
    healthBg.Visible = false; healthBg.Color = Color3.fromRGB(15, 5, 20); healthBg.Filled = true

    local healthBar = Drawing.new("Square")
    healthBar.Visible = false; healthBar.Color = Color3.fromRGB(100, 255, 100); healthBar.Filled = true

    local bones = {}
    for i = 1, MAX_BONES do
        local b = Drawing.new("Line")
        b.Visible = false; b.Color = c; b.Thickness = 1.2
        bones[i] = b
    end

    local radarDot = Drawing.new("Circle")
    radarDot.Radius = 4; radarDot.Filled = true; radarDot.Color = c; radarDot.Visible = false

    local highlight = nil
    if player.Character then highlight = makeHighlight(player.Character) end

    ESPPool[player] = {
        box = box, tracer = tracer, distLabel = distLabel,
        nameLabel = nameLabel, healthBg = healthBg, healthBar = healthBar,
        bones = bones, highlight = highlight, radarDot = radarDot,
    }
end

local function removeESP(player)
    local esp = ESPPool[player]
    if not esp then return end
    local function rm(o) pcall(function() o:Remove() end) end
    rm(esp.box); rm(esp.tracer); rm(esp.distLabel); rm(esp.nameLabel)
    rm(esp.healthBg); rm(esp.healthBar); rm(esp.radarDot)
    for _, b in ipairs(esp.bones) do rm(b) end
    if esp.highlight then pcall(function() esp.highlight:Destroy() end) end
    ESPPool[player] = nil
    PartCache[player] = nil
end

local function hideESP(esp)
    esp.box.Visible = false; esp.tracer.Visible = false
    esp.distLabel.Visible = false; esp.nameLabel.Visible = false
    esp.healthBg.Visible = false; esp.healthBar.Visible = false
    esp.radarDot.Visible = false
    for _, b in ipairs(esp.bones) do b.Visible = false end
end

local function healthColor(pct)
    if pct > 0.5 then
        return Color3.fromRGB(math.floor(255*(1-pct)*2), 255, 0)
    end
    return Color3.fromRGB(255, math.floor(255*pct*2), 0)
end

-- ════════════════════════════════════════════════════════════
-- CROSSHAIR
-- ════════════════════════════════════════════════════════════
local xhLines = {}
for i = 1, 4 do
    local l = Drawing.new("Line")
    l.Color = Color3.fromRGB(255, 255, 255); l.Thickness = 1.5; l.Visible = false
    xhLines[i] = l
end

local function updateCrosshair()
    if not S.Crosshair then
        for _, l in ipairs(xhLines) do l.Visible = false end
        return
    end
    local cx = Camera.ViewportSize.X * 0.5
    local cy = Camera.ViewportSize.Y * 0.5
    local g, sz = S.XH_Gap, S.XH_Size
    xhLines[1].From = Vector2.new(cx, cy-g-sz); xhLines[1].To = Vector2.new(cx, cy-g)
    xhLines[2].From = Vector2.new(cx, cy+g);    xhLines[2].To = Vector2.new(cx, cy+g+sz)
    xhLines[3].From = Vector2.new(cx-g-sz, cy); xhLines[3].To = Vector2.new(cx-g, cy)
    xhLines[4].From = Vector2.new(cx+g, cy);    xhLines[4].To = Vector2.new(cx+g+sz, cy)
    for _, l in ipairs(xhLines) do l.Visible = true end
end

-- ════════════════════════════════════════════════════════════
-- FOV CIRCLE
-- ════════════════════════════════════════════════════════════
local fovCircle = Drawing.new("Circle")
fovCircle.Color = Color3.fromRGB(255, 255, 255)
fovCircle.Thickness = 1.5; fovCircle.Filled = false
fovCircle.Visible = false; fovCircle.NumSides = 64

local function updateFOV()
    if not S.FOV_Show then fovCircle.Visible = false return end
    local vp = Camera.ViewportSize
    fovCircle.Position = Vector2.new(vp.X*0.5, vp.Y*0.5)
    fovCircle.Radius = S.FOV_Radius
    fovCircle.Visible = true
end

-- ════════════════════════════════════════════════════════════
-- ENEMY ALERT
-- ════════════════════════════════════════════════════════════
local alertCircle = Drawing.new("Circle")
alertCircle.Color = Color3.fromRGB(255, 40, 40); alertCircle.Thickness = 3
alertCircle.Filled = false; alertCircle.Visible = false; alertCircle.NumSides = 48; alertCircle.Radius = 60

local alertText = Drawing.new("Text")
alertText.Color = Color3.fromRGB(255, 60, 60); alertText.Size = 16
alertText.Outline = true; alertText.Center = true
alertText.Text = "ENEMY NEARBY"; alertText.Visible = false

local alertThrottle = 0

local function updateEnemyAlert(now)
    if not S.EnemyAlert then
        alertCircle.Visible = false; alertText.Visible = false; return
    end
    if now - alertThrottle < 0.25 then return end
    alertThrottle = now

    local lr = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not lr then alertCircle.Visible = false; alertText.Visible = false; return end

    local found = false
    local look = lr.CFrame.LookVector
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local pc = PartCache[p]
            if pc and pc.root and pc.hum and pc.hum.Health > 0 then
                local diff = pc.root.Position - lr.Position
                if diff.Magnitude <= S.EnemyAlertDist then
                    local dot = look.X * diff.Unit.X + look.Z * diff.Unit.Z
                    if dot < 0.2 then found = true; break end
                end
            end
        end
    end

    if found then
        local vp = Camera.ViewportSize
        alertCircle.Position = Vector2.new(vp.X*0.5, vp.Y*0.5)
        alertCircle.Radius = 60 + math.sin(now * 8) * 15
        alertCircle.Visible = true
        alertText.Position = Vector2.new(vp.X*0.5, vp.Y*0.5 - 80)
        alertText.Visible = true
    else
        alertCircle.Visible = false; alertText.Visible = false
    end
end

-- ════════════════════════════════════════════════════════════
-- RADAR
-- ════════════════════════════════════════════════════════════
local radarBg = Drawing.new("Square")
radarBg.Filled = true; radarBg.Color = Color3.fromRGB(8, 4, 18); radarBg.Transparency = 0.3; radarBg.Visible = false
local radarBorder = Drawing.new("Square")
radarBorder.Filled = false; radarBorder.Color = S.ESPColor; radarBorder.Thickness = 1.5; radarBorder.Visible = false
local radarSelf = Drawing.new("Circle")
radarSelf.Filled = true; radarSelf.Color = Color3.fromRGB(80, 255, 100); radarSelf.Radius = 4; radarSelf.Visible = false
local radarLabel = Drawing.new("Text")
radarLabel.Color = Color3.fromRGB(180, 100, 255); radarLabel.Size = 11; radarLabel.Outline = true
radarLabel.Center = true; radarLabel.Text = "RADAR"; radarLabel.Visible = false

local radarThrottle = 0

local function updateRadar(now)
    if not S.Radar then
        radarBg.Visible = false; radarBorder.Visible = false
        radarSelf.Visible = false; radarLabel.Visible = false
        for _, esp in pairs(ESPPool) do esp.radarDot.Visible = false end
        return
    end
    if now - radarThrottle < 0.05 then return end
    radarThrottle = now

    local sz = S.RadarSize
    local vp = Camera.ViewportSize
    local rx, ry = vp.X - sz - 10, vp.Y - sz - 10
    local half = sz * 0.5
    local rcx, rcy = rx + half, ry + half

    radarBg.Position = Vector2.new(rx, ry); radarBg.Size = Vector2.new(sz, sz); radarBg.Visible = true
    radarBorder.Position = Vector2.new(rx, ry); radarBorder.Size = Vector2.new(sz, sz)
    radarBorder.Color = S.ESPColor; radarBorder.Visible = true
    radarSelf.Position = Vector2.new(rcx, rcy); radarSelf.Visible = true
    radarLabel.Position = Vector2.new(rcx, ry + sz + 2); radarLabel.Visible = true

    local look = Camera.CFrame.LookVector
    local yaw = math.atan2(look.X, look.Z)
    local cosY, sinY = math.cos(-yaw), math.sin(-yaw)
    local lr = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

    for player, esp in pairs(ESPPool) do
        local pc = PartCache[player]
        if not pc or not pc.root or not lr then
            esp.radarDot.Visible = false
        else
            if not pc.hum or pc.hum.Health <= 0 then
                esp.radarDot.Visible = false
            else
                local relX = pc.root.Position.X - lr.Position.X
                local relZ = pc.root.Position.Z - lr.Position.Z
                local dist = math.sqrt(relX*relX + relZ*relZ)
                if dist > S.RadarRange then
                    esp.radarDot.Visible = false
                else
                    local rotX = relX*cosY - relZ*sinY
                    local rotZ = relX*sinY + relZ*cosY
                    local scale = half / S.RadarRange
                    esp.radarDot.Position = Vector2.new(
                        math.clamp(rcx + rotX*scale, rx+4, rx+sz-4),
                        math.clamp(rcy - rotZ*scale, ry+4, ry+sz-4)
                    )
                    esp.radarDot.Color = S.ESPColor
                    esp.radarDot.Visible = true
                end
            end
        end
    end
end

-- ════════════════════════════════════════════════════════════
-- HUD: PLAYER/BOT COUNTER + KILL COUNTER
-- ════════════════════════════════════════════════════════════
local SessionKills, SessionDeaths = 0, 0
local trackedHP = {}

local hudPBg = Drawing.new("Square"); hudPBg.Filled = true; hudPBg.Color = Color3.fromRGB(200, 40, 40); hudPBg.Visible = false
local hudBBg = Drawing.new("Square"); hudBBg.Filled = true; hudBBg.Color = Color3.fromRGB(40, 180, 60); hudBBg.Visible = false
local hudPTxt = Drawing.new("Text"); hudPTxt.Color = Color3.fromRGB(255,255,255); hudPTxt.Size = 15; hudPTxt.Outline = true; hudPTxt.Center = true; hudPTxt.Visible = false
local hudBTxt = Drawing.new("Text"); hudBTxt.Color = Color3.fromRGB(255,255,255); hudBTxt.Size = 15; hudBTxt.Outline = true; hudBTxt.Center = true; hudBTxt.Visible = false
local killBg = Drawing.new("Square"); killBg.Filled = true; killBg.Color = Color3.fromRGB(30, 10, 50); killBg.Visible = false
local killTxt = Drawing.new("Text"); killTxt.Color = Color3.fromRGB(255, 200, 80); killTxt.Size = 14; killTxt.Outline = true; killTxt.Center = true; killTxt.Visible = false

local hudThrottle = 0

local function updateHUDs(now)
    -- Player/Bot counter
    if not S.PlayerBotHUD then
        hudPBg.Visible = false; hudBBg.Visible = false
        hudPTxt.Visible = false; hudBTxt.Visible = false
    else
        if now - hudThrottle >= 0.5 then
            hudThrottle = now
            local realCount = #Players:GetPlayers()
            local playerChars = {}
            for _, p in ipairs(Players:GetPlayers()) do
                if p.Character then playerChars[p.Character] = true end
            end
            local botCount = 0
            for _, obj in ipairs(workspace:GetChildren()) do
                if obj:IsA("Model") and not playerChars[obj] then
                    if obj:FindFirstChildOfClass("Humanoid") then botCount = botCount + 1 end
                end
            end
            local vp = Camera.ViewportSize
            local bW, bH, gap = 56, 26, 6
            local sx = (vp.X - bW*2 - gap) * 0.5
            hudPBg.Position = Vector2.new(sx, 8); hudPBg.Size = Vector2.new(bW, bH); hudPBg.Visible = true
            hudBBg.Position = Vector2.new(sx+bW+gap, 8); hudBBg.Size = Vector2.new(bW, bH); hudBBg.Visible = true
            local cy = 8 + bH*0.5 - 8
            hudPTxt.Text = "P:" .. realCount; hudPTxt.Position = Vector2.new(sx+bW*0.5, cy); hudPTxt.Visible = true
            hudBTxt.Text = "B:" .. botCount; hudBTxt.Position = Vector2.new(sx+bW+gap+bW*0.5, cy); hudBTxt.Visible = true
        end
    end

    -- Kill counter
    if not S.KillCounter then
        killBg.Visible = false; killTxt.Visible = false
    else
        if now - hudThrottle >= 0.4 then
            -- Track enemy HP drops
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer then
                    local pc = PartCache[p]
                    if pc and pc.hum then
                        local hp = pc.hum.Health
                        local last = trackedHP[p]
                        if last and last > 0 and hp <= 0 then SessionKills = SessionKills + 1 end
                        trackedHP[p] = hp
                    end
                end
            end
            local vp = Camera.ViewportSize
            killBg.Position = Vector2.new(10, vp.Y - 36); killBg.Size = Vector2.new(120, 26); killBg.Visible = true
            local kd = SessionDeaths > 0 and string.format("%.1f", SessionKills/SessionDeaths) or tostring(SessionKills)
            killTxt.Text = "K:" .. SessionKills .. " D:" .. SessionDeaths .. " R:" .. kd
            killTxt.Position = Vector2.new(70, vp.Y - 31); killTxt.Visible = true
        end
    end
end

-- ════════════════════════════════════════════════════════════
-- AIMBOT TARGET CACHE
-- ════════════════════════════════════════════════════════════
local cachedTarget = nil
local lastTargetRefresh = 0
_G.__AmethystTarget = nil

local function getClosestEnemy(now)
    if now - lastTargetRefresh < 0.15 then return cachedTarget end
    lastTargetRefresh = now

    local best, bestDist = nil, math.huge
    local vp = Camera.ViewportSize
    local cx, cy = vp.X*0.5, vp.Y*0.5

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local pc = PartCache[p]
            if pc and pc.hum and pc.head and pc.hum.Health > 0 then
                local skip = false
                if S.VisCheck then
                    local char = p.Character
                    if char then
                        local obs = Camera:GetPartsObscuringTarget({pc.head.Position}, {LocalPlayer.Character, char})
                        if #obs > 0 then skip = true end
                    end
                end
                if not skip then
                    local sp, onScreen = Camera:WorldToViewportPoint(pc.head.Position)
                    if onScreen then
                        local dx, dy = sp.X - cx, sp.Y - cy
                        local d = math.sqrt(dx*dx + dy*dy)
                        if (not S.FOV_Lock or d <= S.FOV_Radius) and d < bestDist then
                            bestDist = d; best = p
                        end
                    end
                end
            end
        end
    end

    cachedTarget = best; _G.__AmethystTarget = best
    return best
end

-- ════════════════════════════════════════════════════════════
-- WEAPON MODIFIER
-- ════════════════════════════════════════════════════════════
local weaponThrottle = 0

local function applyWeaponMods(now)
    if now - weaponThrottle < 0.2 then return end
    weaponThrottle = now
    pcall(function()
        local char = LocalPlayer.Character
        if not char then return end
        local tool = char:FindFirstChildOfClass("Tool")
        if not tool then return end
        for _, d in ipairs(tool:GetDescendants()) do
            if d:IsA("NumberValue") or d:IsA("IntValue") then
                local n = string.lower(d.Name)
                if S.NoRecoil and (n == "recoil" or n == "kick" or n:find("recoilforce")) then
                    pcall(function() d.Value = 0 end)
                end
                if S.NoSpread and (n == "spread" or n == "accuracy" or n:find("bulletspread")) then
                    pcall(function() d.Value = 0 end)
                end
                if S.FastReload and (n == "reloadtime" or n == "reload") then
                    pcall(function() d.Value = 0.05 end)
                end
                if S.InfAmmo and (n == "ammo" or n == "currentammo" or n == "magsize" or n == "clipsize") then
                    pcall(function() d.Value = math.max(d.Value, 999) end)
                end
            end
        end
    end)
end

-- ════════════════════════════════════════════════════════════
-- SERVER: FIND SMALLEST SERVER
-- ════════════════════════════════════════════════════════════
local serverFetching = false

local function fetchSmallestServers(placeId, maxPages)
    placeId = placeId or game.PlaceId
    maxPages = maxPages or 5
    serverFetching = true
    local all = {}
    local cursor = ""
    local page = 0

    while page < maxPages do
        page = page + 1
        local url = "https://games.roblox.com/v1/games/" .. tostring(placeId)
            .. "/servers/0?sortOrder=1&excludeFullGames=true&limit=100"
        if cursor ~= "" then url = url .. "&cursor=" .. cursor end

        local raw = safeHttpGet(url)
        if not raw then break end
        local ok, data = pcall(function() return HttpService:JSONDecode(raw) end)
        if not ok or not data or not data.data then break end

        for _, sv in ipairs(data.data) do
            if sv.playing and sv.id and sv.id ~= game.JobId and sv.playing > 0 then
                all[#all + 1] = { id = sv.id, playing = sv.playing, maxPlayers = sv.maxPlayers or 0 }
            end
        end

        if data.nextPageCursor and data.nextPageCursor ~= "" then
            cursor = data.nextPageCursor
        else break end
        task.wait(0.4)
    end

    table.sort(all, function(a, b) return a.playing < b.playing end)
    serverFetching = false
    S.ServerList = all
    return all
end

local function teleportToServer(placeId, jobId)
    notify("Teleporting...", "Joining " .. string.sub(jobId, 1, 8) .. "...", 4)
    task.wait(0.5)
    local ok, err = pcall(function()
        TeleportService:TeleportToPlaceInstance(placeId, jobId, LocalPlayer)
    end)
    if not ok then
        notify("Failed", tostring(err), 4)
        task.wait(2)
        pcall(function() TeleportService:TeleportToPlaceInstance(placeId, jobId) end)
    end
end

local function findSmallestAndJoin(placeId)
    if serverFetching then notify("Wait", "Already scanning...", 2) return end
    placeId = placeId or game.PlaceId
    notify("Scanning...", "Fetching servers...", 3)
    local list = fetchSmallestServers(placeId)
    if not list or #list == 0 then notify("Error", "No servers found.", 4) return end
    notify("Found " .. #list, "Smallest: " .. list[1].playing .. " players. Joining...", 4)
    task.wait(1)
    teleportToServer(placeId, list[1].id)
end

-- ════════════════════════════════════════════════════════════
-- SILENT AIM TOOL HOOK
-- ════════════════════════════════════════════════════════════
local function hookSilentAim(tool)
    tool.Activated:Connect(function()
        if not S.SilentAim then return end
        local t = _G.__AmethystTarget
        if not t then return end
        local pc = PartCache[t]
        if not pc then return end
        local aim = (S.AimPart == "Torso") and pc.torso or pc.head
        if not aim then return end
        local saved = Camera.CFrame
        Camera.CFrame = CFrame.new(Camera.CFrame.Position, aim.Position)
        task.defer(function() Camera.CFrame = saved end)
    end)
end

-- ════════════════════════════════════════════════════════════
-- MOBILE JUMP BUTTON SCALE
-- ════════════════════════════════════════════════════════════
local local function scaleJumpButton(mult)
    pcall(function()
        local gui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        if gui then
            for _, d in ipairs(gui:GetDescendants()) do
                pcall(function()
                    if string.lower(d.Name):find("jump") and (d:IsA("ImageButton") or d:IsA("TextButton")) then
                        local orig = d:GetAttribute("_origSize")
                        if not orig then
                            d:SetAttribute("_origSize", {d.Size.X.Scale, d.Size.X.Offset, d.Size.Y.Scale, d.Size.Y.Offset})
                            orig = {d.Size.X.Scale, d.Size.X.Offset, d.Size.Y.Scale, d.Size.Y.Offset}
                        end
                        if orig then
                            d.Size = UDim2.new(orig[1]*mult, orig[2]*mult, orig[3]*mult, orig[4]*mult)
                        end
                    end
                end)
            end
        end
        pcall(function()
            local cg = CoreGui:FindFirstChild("TouchGui")
            if cg then
                for _, d in ipairs(cg:GetDescendants()) do
                    pcall(function()
                        if string.lower(d.Name):find("jump") and (d:IsA("ImageButton") or d:IsA("TextButton")) then
                            local orig = d:GetAttribute("_origSize")
                            if not orig then
                                d:SetAttribute("_origSize", {d.Size.X.Scale, d.Size.X.Offset, d.Size.Y.Scale, d.Size.Y.Offset})
                                orig = {d.Size.X.Scale, d.Size.X.Offset, d.Size.Y.Scale, d.Size.Y.Offset}
                            end
                            if orig then
                                d.Size = UDim2.new(orig[1]*mult, orig[2]*mult, orig[3]*mult, orig[4]*mult)
                            end
                        end
                    end)
                end
            end
        end)
    end)
end

-- ════════════════════════════════════════════════════════════
-- CHARACTER HOOKS
-- ════════════════════════════════════════════════════════════
local function onCharAdded(player, char)
    headOrigSizes[player] = nil
    task.wait(0.5)
    buildPartCache(player)

    local esp = ESPPool[player]
    if esp then
        if esp.highlight then pcall(function() esp.highlight:Destroy() end) end
        esp.highlight = makeHighlight(char)
    end

    if player == LocalPlayer then
        for _, obj in ipairs(char:GetChildren()) do
            if obj:IsA("Tool") then hookSilentAim(obj) end
        end
        char.ChildAdded:Connect(function(obj)
            if obj:IsA("Tool") then hookSilentAim(obj) end
        end)

        -- No fall damage
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
            end)
        end

        -- Fast respawn
        if hum and S.FastRespawn then
            hum.Died:Connect(function()
                if not S.FastRespawn then return end
                task.wait(0.5)
                pcall(function()
                    local gui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
                    if gui then
                        for _, d in ipairs(gui:GetDescendants()) do
                            if (d:IsA("TextButton") or d:IsA("ImageButton")) then
                                local nm = string.lower(d.Name)
                                local tx = d:IsA("TextButton") and string.lower(d.Text) or ""
                                if nm:find("respawn") or nm:find("play") or nm:find("deploy")
                                   or tx:find("respawn") or tx:find("play") or tx:find("deploy") then
                                    pcall(function()
                                        local vim = game:GetService("VirtualInputManager")
                                        local pos = d.AbsolutePosition + d.AbsoluteSize / 2
                                        vim:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 1)
                                        task.wait(0.05)
                                        vim:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 1)
                                    end)
                                    break
                                end
                            end
                        end
                    end
                end)
            end)
        end
    end

    task.wait(0.5)
    if S.Hitbox and player ~= LocalPlayer then applyHitbox(player) end
end

local function hookPlayer(player)
    if player.Character then
        task.spawn(function() task.wait(0.5) buildPartCache(player) end)
    end
    player.CharacterAdded:Connect(function(char) onCharAdded(player, char) end)
end

-- Death tracking
LocalPlayer.CharacterRemoving:Connect(function()
    SessionDeaths = SessionDeaths + 1
end)

-- Init all players
for _, p in ipairs(Players:GetPlayers()) do
    if p ~= LocalPlayer then createESP(p) end
    hookPlayer(p)
end

Players.PlayerAdded:Connect(function(p)
    if p == LocalPlayer then return end
    task.wait(0.5)
    createESP(p); hookPlayer(p)
end)
Players.PlayerRemoving:Connect(function(p)
    removeESP(p); headOrigSizes[p] = nil; trackedHP[p] = nil
end)

-- ════════════════════════════════════════════════════════════
-- VIEWPORT CACHE
-- ════════════════════════════════════════════════════════════
local lastVP = Vector2.new(0, 0)
local bottomCenter = Vector2.new(0, 0)

local function refreshVP()
    local vp = Camera.ViewportSize
    if vp ~= lastVP then lastVP = vp; bottomCenter = Vector2.new(vp.X*0.5, vp.Y) end
end

-- ════════════════════════════════════════════════════════════
-- ESP UPDATE (split throttle: box 60fps, skeleton 30fps)
-- ════════════════════════════════════════════════════════════
local skelThrottle = 0

local function updateESP(now)
    refreshVP()
    local anyESP = S.ESP_Box or S.ESP_Skeleton or S.ESP_Tracer or S.ESP_Distance or S.ESP_Name or S.ESP_Health
    if not anyESP then
        for _, esp in pairs(ESPPool) do hideESP(esp) end
        return
    end

    local camPos = Camera.CFrame.Position
    local doSkel = S.ESP_Skeleton and (now - skelThrottle >= 0.033)
    if doSkel then skelThrottle = now end

    for player, esp in pairs(ESPPool) do
        local pc = PartCache[player]
        if not pc then hideESP(esp)
        else
            local hum, head, root = pc.hum, pc.head, pc.root
            if not hum or hum.Health <= 0 or not head or not root then hideESP(esp)
            else
                local skipVis = false
                if S.VisCheck then
                    local char = player.Character
                    if char then
                        local obs = Camera:GetPartsObscuringTarget({head.Position}, {LocalPlayer.Character, char})
                        if #obs > 0 then hideESP(esp); skipVis = true end
                    end
                end

                if not skipVis then
                    local hSP, hOn = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.7, 0))
                    local rSP = Camera:WorldToViewportPoint(root.Position)
                    local fSP = Camera:WorldToViewportPoint(root.Position - Vector3.new(0, 3.2, 0))

                    if not hOn then hideESP(esp)
                    else
                        local boxH = math.max(fSP.Y - hSP.Y, 4)
                        local boxW = boxH * 0.55
                        local boxL = rSP.X - boxW * 0.5
                        local boxT = hSP.Y

                        if S.ESP_Box then
                            esp.box.Size = Vector2.new(boxW, boxH)
                            esp.box.Position = Vector2.new(boxL, boxT)
                            esp.box.Color = S.ESPColor; esp.box.Visible = true
                        else esp.box.Visible = false end

                        if S.ESP_Name then
                            esp.nameLabel.Position = Vector2.new(rSP.X, boxT - 16)
                            esp.nameLabel.Visible = true
                        else esp.nameLabel.Visible = false end

                        if S.ESP_Health then
                            local pct = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                            local bW, bX = 3, boxL - 5
                            local fH = math.max(math.floor(boxH * pct), 1)
                            esp.healthBg.Size = Vector2.new(bW, boxH)
                            esp.healthBg.Position = Vector2.new(bX, boxT); esp.healthBg.Visible = true
                            esp.healthBar.Size = Vector2.new(bW, fH)
                            esp.healthBar.Position = Vector2.new(bX, boxT + boxH - fH)
                            esp.healthBar.Color = healthColor(pct); esp.healthBar.Visible = true
                        else
                            esp.healthBg.Visible = false; esp.healthBar.Visible = false
                        end

                        if S.ESP_Tracer then
                            esp.tracer.From = bottomCenter
                            esp.tracer.To = Vector2.new(rSP.X, rSP.Y)
                            esp.tracer.Color = Color3.new(S.ESPColor.R*0.85, S.ESPColor.G*0.85, S.ESPColor.B*0.85)
                            esp.tracer.Visible = true
                        else esp.tracer.Visible = false end

                        if S.ESP_Distance then
                            local d = math.floor((camPos - root.Position).Magnitude)
                            esp.distLabel.Position = Vector2.new(rSP.X, boxT + boxH + 2)
                            esp.distLabel.Text = d .. "m"; esp.distLabel.Visible = true
                        else esp.distLabel.Visible = false end

                        if S.ESP_Skeleton and doSkel then
                            for i = 1, pc.numBones do
                                local bone = esp.bones[i]
                                if not bone then break end
                                local pair = pc.boneParts[i]
                                if pair[1] and pair[2] then
                                    local sA, oA = Camera:WorldToViewportPoint(pair[1].Position)
                                    local sB, oB = Camera:WorldToViewportPoint(pair[2].Position)
                                    if oA and oB then
                                        bone.From = Vector2.new(sA.X, sA.Y)
                                        bone.To = Vector2.new(sB.X, sB.Y)
                                        bone.Color = S.ESPColor; bone.Visible = true
                                    else bone.Visible = false end
                                else bone.Visible = false end
                            end
                            for i = pc.numBones + 1, MAX_BONES do
                                if esp.bones[i] then esp.bones[i].Visible = false end
                            end
                        elseif not S.ESP_Skeleton then
                            for _, b in ipairs(esp.bones) do b.Visible = false end
                        end
                    end
                end
            end
        end
    end
end

-- ════════════════════════════════════════════════════════════
-- KILL AURA
-- ════════════════════════════════════════════════════════════
local kaThrottle = 0

local function updateKillAura(now)
    if not S.KillAura then return end
    if now - kaThrottle < 0.15 then return end
    kaThrottle = now
    local char = LocalPlayer.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    local tool = char:FindFirstChildOfClass("Tool")
    if not root or not tool then return end

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local pc = PartCache[p]
            if pc and pc.root and pc.hum and pc.hum.Health > 0 then
                if (pc.root.Position - root.Position).Magnitude <= S.KillAuraRange then
                    pcall(function()
                        local aim = (S.AimPart == "Torso") and pc.torso or pc.head
                        if aim then
                            Camera.CFrame = CFrame.new(Camera.CFrame.Position, aim.Position)
                            tool:Activate()
                        end
                    end)
                    break
                end
            end
        end
    end
end

-- ════════════════════════════════════════════════════════════
-- ═══════════════════  TABS  ═══════════════════════════════
-- ════════════════════════════════════════════════════════════

-- ── TAB 1: HOME ─────────────────────────────────────────────
local HomeTab = Window:CreateTab("Home", 4483362458)

HomeTab:CreateSection("Welcome")
HomeTab:CreateParagraph({
    Title = "Amethyst Ultimate v1.0",
    Content = "3 scripts combined into 1.\n"
        .. "Game: " .. tostring(game.PlaceId) .. "\n"
        .. "Players: " .. #Players:GetPlayers(),
})

HomeTab:CreateSection("Quick Presets")

HomeTab:CreateButton({
    Name = "Enable All FPS Optimizations",
    Callback = function()
        S.FPSBoost = true; S.LightingUltra = true
        S.TexturePurge = true; S.ParticlePurge = true; S.TerrainSimple = true
        task.spawn(runFPSBoost); enableFPSListener()
        applyLightingUltra()
        local tc = purgeTextures(); enableTexListener()
        local pc = purgeParticles(); simplifyTerrain()
        notify("All FPS ON", tc .. " textures + " .. pc .. " particles removed.", 5)
    end,
})

HomeTab:CreateButton({
    Name = "Enable Full ESP",
    Callback = function()
        S.ESP_Box = true; S.ESP_Name = true; S.ESP_Health = true
        S.ESP_Tracer = true; S.Wallhack = true
        for _, esp in pairs(ESPPool) do
            if esp.highlight then esp.highlight.Enabled = true end
        end
        notify("Full ESP ON", "Box + Name + Health + Tracer + Wallhack.", 4)
    end,
})

HomeTab:CreateButton({
    Name = "Disable Everything",
    Callback = function()
        S.FPSBoost = false; S.LightingUltra = false
        S.TexturePurge = false; S.ParticlePurge = false; S.TerrainSimple = false
        S.ESP_Box = false; S.ESP_Name = false; S.ESP_Health = false
        S.ESP_Tracer = false; S.ESP_Skeleton = false; S.ESP_Distance = false
        S.Wallhack = false; S.Aimbot = false; S.SilentAim = false
        S.TriggerBot = false; S.KillAura = false; S.Crosshair = false
        S.Radar = false; S.EnemyAlert = false
        disableFPSListener(); disableTexListener(); restoreLighting()
        for _, esp in pairs(ESPPool) do
            hideESP(esp)
            if esp.highlight then esp.highlight.Enabled = false end
        end
        notify("All OFF", "Everything disabled.", 3)
    end,
})

-- ── TAB 2: COMBAT ───────────────────────────────────────────
local CombatTab = Window:CreateTab("Combat", 4483362458)

CombatTab:CreateSection("Aimbot")

CombatTab:CreateToggle({
    Name = "Aimbot", CurrentValue = false,
    Callback = function(v) S.Aimbot = v
        notify(v and "Aimbot ON" or "Aimbot OFF", "", 2)
    end,
})

CombatTab:CreateSlider({
    Name = "Smoothness (1=snap, 10=slow)",
    Range = {1, 10}, Increment = 1, CurrentValue = 3,
    Callback = function(v) S.AimbotSmooth = v end,
})

CombatTab:CreateDropdown({
    Name = "Aim Part",
    Options = {"Head", "Torso"},
    CurrentOption = {"Head"},
    MultipleOptions = false,
    Callback = function(v) S.AimPart = type(v) == "table" and v[1] or tostring(v) end,
})

CombatTab:CreateToggle({
    Name = "Aim Prediction (Lead Targets)", CurrentValue = false,
    Callback = function(v) S.AimPredict = v end,
})

CombatTab:CreateSlider({
    Name = "Prediction Strength",
    Range = {1, 30}, Increment = 1, CurrentValue = 12,
    Callback = function(v) S.AimPredictStr = v / 100 end,
})

CombatTab:CreateSection("FOV")

CombatTab:CreateToggle({
    Name = "Show FOV Circle", CurrentValue = false,
    Callback = function(v) S.FOV_Show = v end,
})

CombatTab:CreateToggle({
    Name = "FOV Lock (Only Aim Inside)", CurrentValue = false,
    Callback = function(v) S.FOV_Lock = v end,
})

CombatTab:CreateSlider({
    Name = "FOV Radius (px)",
    Range = {40, 400}, Increment = 10, CurrentValue = 120,
    Callback = function(v) S.FOV_Radius = v end,
})

CombatTab:CreateSection("Silent Aim")

CombatTab:CreateToggle({
    Name = "Silent Aim (1-frame snap)", CurrentValue = false,
    Callback = function(v) S.SilentAim = v
        notify(v and "Silent Aim ON" or "Silent Aim OFF", "", 2)
    end,
})

CombatTab:CreateSection("Auto Fire")

CombatTab:CreateToggle({
    Name = "TriggerBot (Auto Fire on Hit)", CurrentValue = false,
    Callback = function(v) S.TriggerBot = v end,
})

CombatTab:CreateToggle({
    Name = "Kill Aura (Fire Nearby)", CurrentValue = false,
    Callback = function(v) S.KillAura = v end,
})

CombatTab:CreateSlider({
    Name = "Kill Aura Range (studs)",
    Range = {10, 80}, Increment = 5, CurrentValue = 25,
    Callback = function(v) S.KillAuraRange = v end,
})

CombatTab:CreateSection("Hitbox")

CombatTab:CreateToggle({
    Name = "Hitbox Expand", CurrentValue = false,
    Callback = function(v)
        S.Hitbox = v; applyAllHitboxes()
        notify(v and "Hitbox ON" or "Hitbox OFF", "", 2)
    end,
})

CombatTab:CreateSlider({
    Name = "Hitbox Scale",
    Range = {1, 8}, Increment = 1, CurrentValue = 2,
    Callback = function(v) S.HitboxScale = v; if S.Hitbox then applyAllHitboxes() end end,
})

-- ── TAB 3: VISUALS ──────────────────────────────────────────
local VisualsTab = Window:CreateTab("Visuals", 4483362458)

VisualsTab:CreateSection("Wallhack")

VisualsTab:CreateToggle({
    Name = "Wallhack (Highlight Through Walls)", CurrentValue = false,
    Callback = function(v)
        S.Wallhack = v
        for _, esp in pairs(ESPPool) do
            if esp.highlight then esp.highlight.Enabled = v end
        end
    end,
})

VisualsTab:CreateSection("ESP")

VisualsTab:CreateToggle({ Name = "Box ESP", CurrentValue = false,
    Callback = function(v) S.ESP_Box = v; if not v then for _, e in pairs(ESPPool) do e.box.Visible = false end end end })
VisualsTab:CreateToggle({ Name = "Name Tags", CurrentValue = false,
    Callback = function(v) S.ESP_Name = v; if not v then for _, e in pairs(ESPPool) do e.nameLabel.Visible = false end end end })
VisualsTab:CreateToggle({ Name = "Health Bars", CurrentValue = false,
    Callback = function(v) S.ESP_Health = v; if not v then for _, e in pairs(ESPPool) do e.healthBg.Visible = false; e.healthBar.Visible = false end end end })
VisualsTab:CreateToggle({ Name = "Skeleton", CurrentValue = false,
    Callback = function(v) S.ESP_Skeleton = v; if not v then for _, e in pairs(ESPPool) do for _, b in ipairs(e.bones) do b.Visible = false end end end end })
VisualsTab:CreateToggle({ Name = "Tracers", CurrentValue = false,
    Callback = function(v) S.ESP_Tracer = v; if not v then for _, e in pairs(ESPPool) do e.tracer.Visible = false end end end })
VisualsTab:CreateToggle({ Name = "Distance Tags", CurrentValue = false,
    Callback = function(v) S.ESP_Distance = v; if not v then for _, e in pairs(ESPPool) do e.distLabel.Visible = false end end end })
VisualsTab:CreateToggle({ Name = "Visible Check (Hide Behind Walls)", CurrentValue = false,
    Callback = function(v) S.VisCheck = v end })

VisualsTab:CreateSection("Color")

VisualsTab:CreateColorPicker({
    Name = "ESP Color",
    Color = Color3.fromRGB(180, 100, 255),
    Callback = function(c)
        S.ESPColor = c
        for _, esp in pairs(ESPPool) do
            esp.box.Color = c
            esp.tracer.Color = Color3.new(c.R*0.85, c.G*0.85, c.B*0.85)
            esp.nameLabel.Color = Color3.new(math.min(c.R+0.15,1), math.min(c.G+0.15,1), math.min(c.B+0.15,1))
            for _, bone in ipairs(esp.bones) do bone.Color = c end
            esp.radarDot.Color = c
                        if esp.highlight then pcall(function() esp.highlight.FillColor = c end) end
        end
    end,
})

VisualsTab:CreateSection("Crosshair")

VisualsTab:CreateToggle({ Name = "Crosshair", CurrentValue = false, Callback = function(v) S.Crosshair = v end })
VisualsTab:CreateSlider({ Name = "Line Length", Range = {4, 20}, Increment = 1, CurrentValue = 8, Callback = function(v) S.XH_Size = v end })
VisualsTab:CreateSlider({ Name = "Gap", Range = {0, 10}, Increment = 1, CurrentValue = 4, Callback = function(v) S.XH_Gap = v end })

VisualsTab:CreateSection("Fullbright")

VisualsTab:CreateToggle({
    Name = "Fullbright (No Darkness)", CurrentValue = false,
    Callback = function(v) S.Fullbright = v; applyFullbright(v) end,
})

VisualsTab:CreateSection("Alert")

VisualsTab:CreateToggle({ Name = "Enemy Proximity Alert", CurrentValue = false, Callback = function(v) S.EnemyAlert = v end })
VisualsTab:CreateSlider({ Name = "Alert Distance", Range = {15, 80}, Increment = 5, CurrentValue = 40, Callback = function(v) S.EnemyAlertDist = v end })

VisualsTab:CreateSection("Radar")

VisualsTab:CreateToggle({ Name = "Radar", CurrentValue = false, Callback = function(v) S.Radar = v end })
VisualsTab:CreateSlider({ Name = "Radar Range (studs)", Range = {40, 300}, Increment = 10, CurrentValue = 120, Callback = function(v) S.RadarRange = v end })
VisualsTab:CreateSlider({ Name = "Radar Size (px)", Range = {80, 200}, Increment = 10, CurrentValue = 130, Callback = function(v) S.RadarSize = v end })

VisualsTab:CreateSection("HUD")

VisualsTab:CreateToggle({ Name = "Player / Bot Counter", CurrentValue = false, Callback = function(v) S.PlayerBotHUD = v end })
VisualsTab:CreateToggle({ Name = "Kill / Death Counter", CurrentValue = false, Callback = function(v) S.KillCounter = v end })

-- ── TAB 4: WEAPON ───────────────────────────────────────────
local WeaponTab = Window:CreateTab("Weapon", 4483362458)

WeaponTab:CreateSection("Weapon Modifiers")

WeaponTab:CreateToggle({ Name = "No Recoil", CurrentValue = false, Callback = function(v) S.NoRecoil = v end })
WeaponTab:CreateToggle({ Name = "No Spread", CurrentValue = false, Callback = function(v) S.NoSpread = v end })
WeaponTab:CreateToggle({ Name = "Fast Reload", CurrentValue = false, Callback = function(v) S.FastReload = v end })
WeaponTab:CreateToggle({ Name = "Infinite Ammo", CurrentValue = false, Callback = function(v) S.InfAmmo = v end })

-- ── TAB 5: MOVEMENT ────────────────────────────────────────
local MoveTab = Window:CreateTab("Movement", 4483362458)

MoveTab:CreateSection("Speed")

MoveTab:CreateToggle({ Name = "Speed Boost", CurrentValue = false, Callback = function(v) S.Speed = v end })
MoveTab:CreateSlider({
    Name = "Speed Value",
    Range = {1, 10}, Increment = 1, CurrentValue = 5,
    Callback = function(v) S.SpeedVal = v / 100 end,
})

MoveTab:CreateSection("Jump")

MoveTab:CreateToggle({ Name = "Jump Boost", CurrentValue = false, Callback = function(v) S.Jump = v end })
MoveTab:CreateSlider({ Name = "Jump Power", Range = {50, 80}, Increment = 1, CurrentValue = 50, Callback = function(v) S.JumpVal = v end })

MoveTab:CreateToggle({
    Name = "Infinite Jump", CurrentValue = false,
    Callback = function(v) S.InfJump = v; notify(v and "Inf Jump ON" or "Inf Jump OFF", "", 2) end,
})

MoveTab:CreateToggle({ Name = "Auto Strafe", CurrentValue = false, Callback = function(v) S.AutoStrafe = v end })

MoveTab:CreateToggle({
    Name = "No Fall Damage", CurrentValue = false,
    Callback = function(v)
        S.NoFallDmg = v
        if v then
            pcall(function()
                local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if hum then
                    hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                    hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                end
            end)
        end
    end,
})

MoveTab:CreateSection("Respawn")

MoveTab:CreateToggle({
    Name = "Fast Respawn", CurrentValue = false,
    Callback = function(v) S.FastRespawn = v; notify(v and "Fast Respawn ON" or "Fast Respawn OFF", "", 2) end,
})

MoveTab:CreateSection("Mobile")

MoveTab:CreateSlider({
    Name = "Jump Button Scale (Mobile)",
    Range = {1, 3}, Increment = 0.5, CurrentValue = 1,
    Callback = function(v) S.JumpScale = v; scaleJumpButton(v) end,
})

-- ── TAB 6: PERFORMANCE ─────────────────────────────────────
local PerfTab = Window:CreateTab("Performance", 4483362458)

PerfTab:CreateSection("FPS Boost")
PerfTab:CreateLabel("Smart filter protects lava/kill bricks.")

PerfTab:CreateToggle({
    Name = "Omega FPS Boost (Materials)", CurrentValue = false,
    Callback = function(v)
        S.FPSBoost = v
        if v then task.spawn(runFPSBoost); enableFPSListener()
            notify("FPS Boost ON", "Materials simplified.", 3)
        else disableFPSListener(); notify("FPS Boost OFF", "", 2) end
    end,
})

PerfTab:CreateSection("Lighting")

PerfTab:CreateToggle({
    Name = "Lighting Ultra", CurrentValue = false,
    Callback = function(v)
        S.LightingUltra = v
        if v then applyLightingUltra(); notify("Lighting Ultra ON", "", 2)
        else restoreLighting(); notify("Lighting Restored", "", 2) end
    end,
})

PerfTab:CreateSection("Purge")

PerfTab:CreateToggle({
    Name = "Texture Purge", CurrentValue = false,
    Callback = function(v)
        S.TexturePurge = v
        if v then local n = purgeTextures(); enableTexListener(); notify("Textures Purged", n .. " hidden.", 3)
        else disableTexListener(); notify("Texture Purge OFF", "", 2) end
    end,
})

PerfTab:CreateToggle({
    Name = "Particle Purge", CurrentValue = false,
    Callback = function(v)
        S.ParticlePurge = v
        if v then local n = purgeParticles(); notify("Particles Purged", n .. " disabled.", 3)
        else notify("Particle Purge OFF", "", 2) end
    end,
})

PerfTab:CreateToggle({
    Name = "Simplify Terrain", CurrentValue = false,
    Callback = function(v)
        S.TerrainSimple = v
        if v then simplifyTerrain(); notify("Terrain Simplified", "", 2) end
    end,
})

PerfTab:CreateSection("Manual")

PerfTab:CreateButton({
    Name = "Destroy All Decals",
    Callback = function()
        local n = 0
        for _, d in ipairs(workspace:GetDescendants()) do
            pcall(function() if d:IsA("Decal") or d:IsA("Texture") then d:Destroy(); n = n+1 end end)
        end
        notify("Done", n .. " decals destroyed.", 3)
    end,
})

PerfTab:CreateButton({
    Name = "Remove SurfaceAppearances",
    Callback = function()
        local n = 0
        for _, d in ipairs(workspace:GetDescendants()) do
            pcall(function() if d:IsA("SurfaceAppearance") or d:IsA("SpecialMesh") then d.Parent = nil; n = n+1 end end)
        end
        notify("Done", n .. " removed.", 3)
    end,
})

PerfTab:CreateButton({
    Name = "Set Rendering to Level 1",
    Callback = function()
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
        notify("Rendering", "Quality minimum.", 2)
    end,
})

-- ── TAB 7: SERVER ───────────────────────────────────────────
local ServerTab = Window:CreateTab("Server", 4483362458)

ServerTab:CreateSection("Find Smallest Server")

ServerTab:CreateButton({
    Name = "Find Smallest and Join",
    Callback = function() task.spawn(function() findSmallestAndJoin(game.PlaceId) end) end,
})

ServerTab:CreateButton({
    Name = "Scan Servers (Preview)",
    Callback = function()
        task.spawn(function()
            if serverFetching then notify("Wait", "Scanning...", 2) return end
            notify("Scanning...", "", 2)
            local list = fetchSmallestServers(game.PlaceId)
            if not list or #list == 0 then notify("No Servers", "", 3) return end
            local msg = #list .. " servers\n"
            for i = 1, math.min(#list, 5) do
                msg = msg .. "#" .. i .. ": " .. list[i].playing .. "/" .. list[i].maxPlayers .. "\n"
            end
            notify("Scan Done", msg, 8)
        end)
    end,
})

ServerTab:CreateSection("Custom Game")

local customPID = ""
ServerTab:CreateInput({
    Name = "Place ID",
    PlaceholderText = "e.g. 2753915549",
    RemoveTextAfterFocusLost = false,
    Callback = function(t) customPID = t end,
})

ServerTab:CreateButton({
    Name = "Find Smallest in Custom Game",
    Callback = function()
        local pid = tonumber(customPID)
        if not pid or pid <= 0 then notify("Invalid", "Enter a valid Place ID.", 3) return end
        task.spawn(function() findSmallestAndJoin(pid) end)
    end,
})

ServerTab:CreateSection("Quick Join (from last scan)")

for i = 1, 5 do
    ServerTab:CreateButton({
        Name = "#" .. i .. " Server",
        Callback = function()
            if #S.ServerList < i then notify("Scan First", "Not enough servers.", 3) return end
            local sv = S.ServerList[i]
            notify("Server #" .. i, sv.playing .. "/" .. sv.maxPlayers, 2)
            task.spawn(function() teleportToServer(game.PlaceId, sv.id) end)
        end,
    })
end

ServerTab:CreateSection("Hop / Rejoin")

ServerTab:CreateButton({
    Name = "Server Hop (Smallest)",
    Callback = function() task.spawn(function() findSmallestAndJoin(game.PlaceId) end) end,
})

ServerTab:CreateButton({
    Name = "Rejoin Current Server",
    Callback = function()
        notify("Rejoining...", "", 2)
        task.wait(0.5)
        pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end)
    end,
})

ServerTab:CreateSection("Auto Hop")

ServerTab:CreateToggle({
    Name = "Auto Hop if Too Many Players", CurrentValue = false,
    Callback = function(v)
        S.AutoHop = v
        notify(v and "Auto Hop ON" or "Auto Hop OFF", v and ("Threshold: " .. S.AutoHopMax) or "", 3)
    end,
})

ServerTab:CreateSlider({
    Name = "Auto Hop Threshold",
    Range = {2, 30}, Increment = 1, CurrentValue = 6,
    Callback = function(v) S.AutoHopMax = v end,
})

ServerTab:CreateSection("Utility")

ServerTab:CreateToggle({
    Name = "Anti-AFK", CurrentValue = false,
    Callback = function(v) S.AntiAFK = v; notify(v and "Anti-AFK ON" or "Anti-AFK OFF", "", 2) end,
})

ServerTab:CreateButton({
    Name = "Copy Job ID",
    Callback = function()
        pcall(function()
            if setclipboard then setclipboard(game.JobId); notify("Copied", "", 2)
            elseif toclipboard then toclipboard(game.JobId); notify("Copied", "", 2)
            else notify("Error", "Clipboard not supported.", 3) end
        end)
    end,
})

ServerTab:CreateButton({
    Name = "Show Player List",
    Callback = function()
        local msg = ""
        for i, p in ipairs(Players:GetPlayers()) do
            msg = msg .. i .. ". " .. p.Name .. "\n"
        end
        notify("Players (" .. #Players:GetPlayers() .. ")", msg, 10)
    end,
})

ServerTab:CreateParagraph({
    Title = "Server Info",
    Content = "Place: " .. tostring(game.PlaceId)
        .. "\nJob: " .. string.sub(game.JobId, 1, 20) .. "..."
        .. "\nPlayers: " .. #Players:GetPlayers(),
})

-- ── TAB 8: CREDITS ──────────────────────────────────────────
local CreditsTab = Window:CreateTab("Credits", 4483362458)

CreditsTab:CreateSection("Amethyst Ultimate v1.0")
CreditsTab:CreateParagraph({
    Title = "About",
    Content = "3 scripts unified:\n"
        .. "- Amethyst Menu v6 (Combat/ESP)\n"
        .. "- Amethyst Server Finder (Server tools)\n"
        .. "- Amethyst AntiLag 2025 (Performance)\n\n"
        .. "UI: Rayfield by Sirius Software\n"
        .. "Theme: Custom Amethyst Purple\n"
        .. "Version: 1.0.0",
})

-- ════════════════════════════════════════════════════════════
-- MAIN RENDER LOOP
-- ════════════════════════════════════════════════════════════
RunService.RenderStepped:Connect(function()
    local now = tick()

    -- Speed
    if S.Speed then pcall(function()
        local char = LocalPlayer.Character; if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        if hum and root and hum.MoveDirection.Magnitude > 0 then
            root.CFrame = root.CFrame + (hum.MoveDirection * S.SpeedVal)
        end
    end) end

    -- Jump
    if S.Jump then pcall(function()
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.UseJumpPower = true; hum.JumpPower = S.JumpVal end
    end) end

    -- Auto Strafe
    if S.AutoStrafe then pcall(function()
        local char = LocalPlayer.Character; if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        if hum and root and hum.MoveDirection.Magnitude > 0 then
            local v = root.AssemblyLinearVelocity
            root.AssemblyLinearVelocity = Vector3.new(v.X*1.01, v.Y, v.Z*1.01)
        end
    end) end

    -- No fall damage
    if S.NoFallDmg then pcall(function()
        local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if root then
            local vel = root.AssemblyLinearVelocity
            if vel.Y < -80 then
                root.AssemblyLinearVelocity = Vector3.new(vel.X, -80, vel.Z)
            end
        end
    end) end

    -- ESP
    pcall(function() updateESP(now) end)

    -- Aimbot
    if S.Aimbot then
        local target = getClosestEnemy(now)
        if target then
            local pc = PartCache[target]
            if pc then
                local aim = (S.AimPart == "Torso") and pc.torso or pc.head
                if aim then
                    local aimPos = aim.Position
                    if S.AimPredict and pc.root then
                        local vel = pc.root.AssemblyLinearVelocity
                        if vel and vel.Magnitude > 1 then
                            aimPos = aimPos + vel * S.AimPredictStr
                        end
                    end
                    Camera.CFrame = Camera.CFrame:Lerp(
                        CFrame.new(Camera.CFrame.Position, aimPos),
                        1 / S.AimbotSmooth
                    )
                end
            end
        end
    else
        getClosestEnemy(now)
    end

    -- TriggerBot
    if S.TriggerBot then pcall(function()
        local vp = Camera.ViewportSize
        local ray = Camera:ScreenPointToRay(vp.X*0.5, vp.Y*0.5)
        local params = RaycastParams.new()
        params.FilterDescendantsInstances = {LocalPlayer.Character}
        params.FilterType = Enum.RaycastFilterType.Exclude
        local result = workspace:Raycast(ray.Origin, ray.Direction * 1000, params)
        if result and result.Instance then
            local hitChar = result.Instance:FindFirstAncestorOfClass("Model")
            local hitP = hitChar and Players:GetPlayerFromCharacter(hitChar)
            if hitP and hitP ~= LocalPlayer then
                local tool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
                if tool then pcall(function() tool:Activate() end) end
            end
        end
    end) end

    -- Kill Aura
    pcall(function() updateKillAura(now) end)

    -- Weapon Mods
    if S.NoRecoil or S.NoSpread or S.FastReload or S.InfAmmo then
        pcall(function() applyWeaponMods(now) end)
    end

    -- Crosshair / FOV / Radar / Alert / HUDs
    pcall(updateCrosshair)
    pcall(updateFOV)
    pcall(function() updateRadar(now) end)
    pcall(function() updateEnemyAlert(now) end)
    pcall(function() updateHUDs(now) end)
end)

-- Infinite Jump handler
pcall(function()
    UserInputService.JumpRequest:Connect(function()
        if S.InfJump then
            pcall(function()
                local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
            end)
        end
    end)
end)

-- ════════════════════════════════════════════════════════════
-- BACKGROUND LOOPS
-- ════════════════════════════════════════════════════════════

-- Anti-AFK (VirtualUser + jump)
pcall(function()
    local vu = game:GetService("VirtualUser")
    LocalPlayer.Idled:Connect(function()
        if S.AntiAFK then
            pcall(function() vu:CaptureController(); vu:ClickButton2(Vector2.new()) end)
        end
    end)
end)

task.spawn(function()
    while true do
        task.wait(55)
        if S.AntiAFK then
            pcall(function()
                local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum.Jump = true end
            end)
        end
    end
end)

-- Auto Hop
task.spawn(function()
    while true do
        task.wait(15)
        if S.AutoHop then
            local count = #Players:GetPlayers()
            if count > S.AutoHopMax then
                notify("Auto Hop", count .. " players (max " .. S.AutoHopMax .. "). Hopping...", 4)
                task.wait(2)
                pcall(function() findSmallestAndJoin(game.PlaceId) end)
            end
        end
    end
end)

-- Teleport failure retry
pcall(function()
    TeleportService.TeleportInitFailed:Connect(function(player, result, msg)
        if player == LocalPlayer then
            notify("Teleport Failed", tostring(msg) .. "\nRetrying...", 4)
            task.wait(3)
            if #S.ServerList > 0 then
                pcall(function() teleportToServer(game.PlaceId, S.ServerList[1].id) end)
            end
        end
    end)
end)

-- ════════════════════════════════════════════════════════════
-- LOADED
-- ════════════════════════════════════════════════════════════
notify(
    "Amethyst Ultimate v1.0 Loaded",
    "3 scripts in 1\n"
    .. "8 tabs | Combat + Visuals + Weapon + Movement\n"
    .. "Performance + Server Finder + More\n"
    .. "Game: " .. tostring(game.PlaceId),
    7
)

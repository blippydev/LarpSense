-- V31: V30 aim variation + post-camera-render smooth real camera synchronization; retains ViewStream and Noctro changes.
-- Rotates actual camera CFrame only when enabled; does not move its position, alter equip state or change ViewStream positional offsets.
--[[
    LarpSense Combat V30 (Dropzone)
    Third person: uses the working ballistic shot-direction solver, not a future-space raycast
    First person: fast bounded ballistic correction (no 40x nested bisection per shot).
    Third-person prediction and bullet drop solve the actual launch direction.
    Tracers: Rivals Beam styling; use observed WeaponClientService projectile-segment casts when available;
    otherwise fall back to the outgoing WeaponFire ballistics packet.
    No wall-penetration modifications.
    Chams: persistent Noctro shader ghosts, anchored pose-follow and safe menu fallback.
    Ragebot: shared ballistic targeting, with guarded automatic input when the menu is closed.
    World visuals: reversible lighting, weather, fog and color correction.
    Anti Aim: BodyAngularVelocity yaw modes; all flight controllers removed.
    This does not alter server anti-cheat, bans, or moderation.
    Toggle menu: RightShift | Cleanup: getgenv().LarpSenseCombat:Destroy()
    V22: automatic per-shot silent-aim body-part and hitbox-position variation.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

local env = (type(getgenv) == "function" and getgenv()) or _G
if env.LarpSenseCombat and type(env.LarpSenseCombat.Destroy) == "function" then
    pcall(function() env.LarpSenseCombat:Destroy() end)
end
if env.ThugsenseCombat and type(env.ThugsenseCombat.Destroy) == "function" then
    pcall(function() env.ThugsenseCombat:Destroy() end)
end
if env.SfixCombat and type(env.SfixCombat.Destroy) == "function" then
    pcall(function() env.SfixCombat:Destroy() end)
end
if env.FecurityCombat and type(env.FecurityCombat.Destroy) == "function" then
    pcall(function() env.FecurityCombat:Destroy() end)
end
if env.__VantaDropzone and type(env.__VantaDropzone.Destroy) == "function" then
    pcall(env.__VantaDropzone.Destroy)
    env.__VantaDropzone = nil
end
if type(env.SilentAimFPP_Cleanup) == "function" then
    pcall(env.SilentAimFPP_Cleanup)
end

-- Clean up leftover flight constraints from V25 if an earlier run crashed.
-- Names are specific to V25; unrelated character physics are not modified.
do
local function clearOldSkydiveParts(character)
    if not character then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local removed = false
    for _, item in ipairs(root:GetChildren()) do
        local matches = (item.Name == "LarpSkydiveVelocity" and item:IsA("LinearVelocity"))
            or (item.Name == "LarpSkydiveOrientation" and item:IsA("AlignOrientation"))
            or (item.Name == "LarpSkydiveAttachment" and item:IsA("Attachment"))
        if matches then
            item:Destroy()
            removed = true
        end
    end
    if removed then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.PlatformStand = false
            humanoid.AutoRotate = true
            pcall(function() humanoid:ChangeState(Enum.HumanoidStateType.GettingUp) end)
        end
    end
end
pcall(clearOldSkydiveParts, LocalPlayer.Character)
end

-- LarpSense client UI, using the user's requested source.
local LARPSENSE_URL = "https://raw.githubusercontent.com/blippydev/LarpSense/refs/heads/master/LarpSense.lua"
local source = game:HttpGet(LARPSENSE_URL)
local uiChunk, uiError = loadstring(source, "@LarpSense")
assert(uiChunk, "LarpSense UI load error: " .. tostring(uiError))
local Library = uiChunk()
assert(type(Library) == "table" and type(Library.Window) == "function"
    and type(Library.Exit) == "function", "LarpSense UI API unavailable")
local Window = Library:Window({Name="Larp | Combat", Keybind=Enum.KeyCode.RightShift})

local C = {
    combat = { silentAim = false, lookSync = true, cameraSync = true, cameraSmoothness = 18, hitChance = 100, fov = 160, hitParts = { "Head" }, aimPointSpread = 80, predictionVariation = 14, prediction = true, noRecoil = false, noSpread = false },
    rage = { enabled = false, autoFire = false, fov = 310, fireDelay = 150 },
    third = { predictVertical = true, rightMouse = false },
    first = { predictVertical = true },
    target = { players = true, bots = true, teamCheck = true, wallCheck = true, range = 1500 },
    view = { circle = true, circleColor = Color3.fromRGB(148, 113, 244) },
    tracer = {
        enabled = true,
        color = Color3.fromRGB(159, 114, 255),
        style = "Beam", -- Rivals source styles
        origin = "Muzzle",
        width = 0.08,
        life = 0.6,
        expand = true,
        tail = 32,
        speed = 1650,
        fade = 0.26,
        distance = 800,
        glow = true,
    },
    chams = { players = false, bots = false, localBody = false, viewmodel = false, gear = false, throughWalls = true, theme = "Galaxy" },
    world = {
        enabled = false, fullbright = false, clockTime = 14,
        brightness = 2.5, ambient = Color3.fromRGB(135, 135, 155),
        outdoorAmbient = Color3.fromRGB(140, 140, 165),
        fog = false, fogColor = Color3.fromRGB(112, 129, 155), fogEnd = 450,
        saturation = 0, contrast = 0.06, bloom = false,
        weather = "Off", weatherDensity = 90,
    },
    spin = { enabled = false, speed = 20, mode = "Spin", jitterRate = 10, jitterStrength = 25, pauseFirstPerson = false },
    chamAnimationSpeed = 1, chamTransparency = 0.28,
    hitlogs = { enabled = true, console = true },
}
local state = { active = true, tp = 0, fp = 0, tracers = 0, segments = 0, rageTargets = 0, rageFires = 0, hits = 0, kills = 0, errors = 0, fovEffective = 160 }
local connections = {}
local function listen(signal, fn)
    local connection = signal:Connect(fn)
    table.insert(connections, connection)
    return connection
end
local function loadModule(path)
    local root = assert(ReplicatedStorage:FindFirstChild("RELOCATED_MODULES"), "RELOCATED_MODULES missing")
    for _, segment in ipairs(string.split(path, "/")) do
        root = assert(root:FindFirstChild(segment), "Missing " .. path .. " / " .. segment)
    end
    return require(root)
end
local function optionalModule(path)
    local ok, result = pcall(loadModule, path)
    return ok and type(result) == "table" and result or nil
end
local Weapon = optionalModule("Systems/Gameplay/WeaponSystem/SystemPackage/WeaponClientService")
local Ballistics = optionalModule("Systems/Gameplay/WeaponSystem/SystemPackage/Ballistics")
local WeaponStats = optionalModule("Systems/Gameplay/WeaponSystem/SystemPackage/WeaponStats")
local CameraService = optionalModule("Systems/Presentation/CameraSystem/SystemPackage/CameraClientService")
local function invoke(module, name, ...)
    local fn = module and module[name]
    if type(fn) ~= "function" then return nil end
    local ok, a, b = pcall(fn, ...)
    if ok then return a, b end
    return nil
end
local function finite(n)
    return type(n) == "number" and n == n and n ~= math.huge and n ~= -math.huge
end
local function validVector(v)
    return typeof(v) == "Vector3" and finite(v.X) and finite(v.Y) and finite(v.Z)
end
local function healthy()
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.Health <= 0 or character:GetAttribute("Eliminated") == true then return nil end
    if character:GetAttribute("InVehicle") == true then return nil end
    return character
end
local function isFirstPerson()
    local mode = invoke(CameraService, "getMode")
    local eye = invoke(CameraService, "getEyeAlpha")
    -- Mirrors the two camera conditions used by the original FPP script.
    return (mode == "ADS" or mode == "FPP") and (type(eye) ~= "number" or eye >= 0.97)
end

-- The game's third-/first-person service is preferred; proximity handles
-- character cameras that do not report ADS/FPP reliably.
local function firstPersonForVisuals()
    if isFirstPerson() or LocalPlayer.CameraMode == Enum.CameraMode.LockFirstPerson then return true end
    local cam = workspace.CurrentCamera
    local char = LocalPlayer.Character
    local head = char and char:FindFirstChild("Head")
    if cam and head and head:IsA("BasePart") then
        return (cam.CFrame.Position - head.Position).Magnitude <= 1.15
    end
    return false
end
local rawRaycast = workspace.Raycast
local rawSpherecast = workspace.Spherecast
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
local function clearSight(startPos, part, model)
    local camera = workspace.CurrentCamera
    params.FilterDescendantsInstances = { LocalPlayer.Character, camera }
    local hit = rawRaycast(workspace, startPos, part.Position - startPos, params)
    return not hit or hit.Instance:IsDescendantOf(model)
end
-- Classify models by the current Roblox player roster, not IsBot flags.
-- In this game both player avatars and NPCs live in workspace.Live.
local rosterNames = {}
local rosterClock = 0
local function refreshRoster(force)
    local now = os.clock()
    if not force and now - rosterClock < 0.55 then return end
    rosterClock = now
    table.clear(rosterNames)
    for _, player in ipairs(Players:GetPlayers()) do
        rosterNames[player.Name] = player
    end
end
local function playerForLiveModel(model)
    if not model or not model:IsA("Model") then return nil end
    refreshRoster(false)
    return rosterNames[model.Name]
end
refreshRoster(true)
listen(Players.PlayerAdded, function() refreshRoster(true) end)
listen(Players.PlayerRemoving, function() task.defer(refreshRoster, true) end)

-- Keep the chosen body part stable. Randomize *locations within it*, not
-- which limb gets selected. Coordinates are relative to the part's CFrame.
-- Center has extra weight, with upper/lower/left/right/corner positions.
local AIM_ZONES = {
    {"Center",     0.00,  0.00},
    {"Center",     0.00,  0.00},
    {"Center",     0.00,  0.00},
    {"Upper",      0.00,  0.43},
    {"Lower",      0.00, -0.43},
    {"Left",      -0.46,  0.00},
    {"Right",      0.46,  0.00},
    {"UpperLeft", -0.43,  0.40},
    {"UpperRight", 0.43,  0.40},
    {"LowerLeft", -0.43, -0.40},
    {"LowerRight", 0.43, -0.40},
}
state.lastAimZone = nil
state.randomAimPoint = function(part)
    local zone = AIM_ZONES[math.random(1, #AIM_ZONES)]
    local spread = math.clamp(tonumber(C.combat.aimPointSpread) or 80, 0, 100) / 100
    local x = math.clamp(zone[2] + (math.random() * 2 - 1) * 0.11, -0.58, 0.58) * spread
    local y = math.clamp(zone[3] + (math.random() * 2 - 1) * 0.10, -0.56, 0.56) * spread
    local z = (math.random() * 2 - 1) * 0.08 * spread
    local half = part.Size * 0.5
    state.lastAimZone = zone[1]
    return part.CFrame:PointToWorldSpace(Vector3.new(x * half.X, y * half.Y, z * half.Z))
end
local function modelParts(model)
    local result, added = {}, {}
    for _, name in ipairs(C.combat.hitParts) do
        local part = model:FindFirstChild(name)
        if not part and name == "Torso" then
            part = model:FindFirstChild("UpperTorso")
        end
        if part and part:IsA("BasePart") and not added[part] then
            added[part] = true
            result[#result + 1] = part
        end
    end
    return result
end
local function pickTarget(origin, cfg)
    local camera, live, me = workspace.CurrentCamera, workspace:FindFirstChild("Live"), healthy()
    if not camera or not live or not me or #C.combat.hitParts == 0 then return nil end
    local middle = camera.ViewportSize * 0.5
    -- Shared with the rendered FOV ring. Both aiming modes call pickTarget.
    local radius = math.clamp(tonumber(C.rage.enabled and C.rage.fov or C.combat.fov) or 160, 20, 600)
    state.fovEffective = radius
    local myTeam = me:GetAttribute("TeamId")
    local bestCandidates, bestModel, bestDist = nil, nil, radius
    for _, model in ipairs(live:GetChildren()) do
        if model == me or not model:IsA("Model") or model:GetAttribute("Eliminated") == true then continue end
        local humanoid = model:FindFirstChildOfClass("Humanoid")
        if not humanoid or humanoid.Health <= 0 then continue end
        local bot = playerForLiveModel(model) == nil
        if (bot and not C.target.bots) or (not bot and not C.target.players) then continue end
        local team = model:GetAttribute("TeamId")
        if C.target.teamCheck and myTeam ~= nil and team ~= nil and team == myTeam then continue end
        local candidates, nearest = {}, math.huge
        for _, part in ipairs(modelParts(model)) do
            if (part.Position - origin).Magnitude <= C.target.range then
                local screen, onScreen = camera:WorldToViewportPoint(part.Position)
                if onScreen and screen.Z > 0 then
                    local dist = (Vector2.new(screen.X, screen.Y) - middle).Magnitude
                    if dist <= radius and (not C.target.wallCheck or clearSight(origin, part, model)) then
                        candidates[#candidates + 1] = part
                        nearest = math.min(nearest, dist)
                    end
                end
            end
        end
        if #candidates > 0 and nearest < bestDist then
            bestCandidates, bestModel, bestDist = candidates, model, nearest
        end
    end
    if not bestCandidates then return nil end
    -- modelParts() follows the user-configured Hit Parts order. If multiple
    -- parts are checked, take the first visible one instead of alternating.
    local chosen = bestCandidates[1]
    state.lastAimPart = chosen.Name
    return chosen, bestModel
end

local function rollHitChance()
    return C.combat.hitChance >= 100 or math.random(1, 100) <= C.combat.hitChance
end

-- Shared target velocity and movement prediction.
local function targetVelocity(part, cfg)
    if not C.combat.prediction then return Vector3.zero end
    local root = part.Parent and part.Parent:FindFirstChild("HumanoidRootPart")
    local body = (root and root:IsA("BasePart")) and root or part
    local velocity = body.AssemblyLinearVelocity
    if not validVector(velocity) or velocity.Magnitude > 180 then return Vector3.zero end
    local planar = Vector3.new(velocity.X, 0, velocity.Z)
    if planar.Magnitude > 75 then planar = planar.Unit * 75 end
    local vertical = cfg.predictVertical and math.clamp(velocity.Y, -40, 40) or 0
    return Vector3.new(planar.X, vertical, planar.Z)
end

-- Vary only motion lead, sampled once for the entire shot. The physics
-- solver still accounts for projectile drop/drag; it cannot magically know
-- target changes in movement. Zero variation restores ordinary prediction.
local function shotVelocity(part, cfg)
    local velocity = targetVelocity(part, cfg)
    if not C.combat.silentAim or velocity.Magnitude < 0.1 then return velocity end
    local variance = math.clamp(tonumber(C.combat.predictionVariation) or 14, 0, 30) / 100
    if variance <= 0 then return velocity end
    local factor
    if math.random() < 0.18 then
        factor = 1 + variance * math.random() * 0.5
    else
        factor = 1 - variance * (0.30 + math.random() * 0.70)
    end
    state.lastLeadFactor = factor
    return velocity * factor
end

-- Fast FPP ballistic correction. Avoid synchronous 40-step bisection inside
-- 8 iterations (which previously blocked the weapon firing thread).
-- Approximate flight time using the game's own timeFor; correct the actual
-- projectile position using 4-5 iterations, then fail open on bad stats.
local function solveFirstPerson(origin, targetPos, velocity, stats)
    if not Ballistics or type(Ballistics.position) ~= "function"
        or type(Ballistics.timeFor) ~= "function" then return nil end
    local delta = targetPos - origin
    local distance = delta.Magnitude
    if distance < 0.5 or not finite(stats.v0) or stats.v0 <= 0
        or not finite(stats.drag) then return nil end
    if finite(stats.range) and distance > stats.range then return nil end
    local t = invoke(Ballistics, "timeFor", stats.v0, stats.drag, distance)
    if not finite(t) or t <= 0 then
        t = distance / stats.v0
    end
    if not finite(t) or t < 0 or t > 3.5 then return nil end
    local aim = targetPos + velocity * math.min(t, 0.45)
    local chosen, errorDistance, lastDesired = nil, math.huge, nil
    for _ = 1, 5 do
        local toAim = aim - origin
        if toAim.Magnitude <= 0.5 then return nil end
        chosen = toAim.Unit
        local ok, actual = pcall(Ballistics.position, origin, chosen, stats.v0, stats.drag, t)
        if not ok or not validVector(actual) then return nil end
        local desired = targetPos + velocity * math.min(t, 0.45)
        lastDesired = desired
        local miss = desired - actual
        if not validVector(miss) then return nil end
        errorDistance = miss.Magnitude
        if errorDistance <= 0.15 then return chosen, desired end
        -- Dampen the correction to avoid an oscillating / unstable solve.
        aim += miss * 0.85
        local maybeT = invoke(Ballistics, "timeFor", stats.v0, stats.drag, (aim - origin).Magnitude)
        if finite(maybeT) and maybeT > 0 and maybeT <= 3.5 then t = maybeT end
    end
    -- A wildly inaccurate approximation must not replace the real shot.
    return (errorDistance <= 3.5) and chosen or nil, lastDesired
end
-- View look control shares the per-shot predicted point between ViewStream
-- samples and the real rendered camera. The sample wrapper retains the game's
-- position/offset and all non-angle fields; the optional camera pass changes
-- orientation only, after the regular Roblox camera update.
-- Expiry prevents targeting a stale character after firing stops.
local viewLook = {
    enabled = C.combat.lookSync,
    cameraEnabled = C.combat.cameraSync,
    cameraFrames = 0,
    cameraAvailable = false,
    lookAt = nil,
    expiresAt = 0,
    hold = 0.30,
    offset = Vector3.new(0, 1.6, 0),
    samples = 0,
    shots = 0,
    yaw = nil,
    pitch = nil,
    roll = nil,
    available = false,
}
local viewStream = optionalModule("Systems/Tooling/ViewStreamSystem/SystemPackage/ViewStream")
local originalAddSample, viewSampleHook

local function captureLookTarget(position)
    if not state.active or not C.combat.silentAim
        or not (C.combat.lookSync or C.combat.cameraSync)
        or not validVector(position) then return end
    viewLook.lookAt = position
    viewLook.expiresAt = os.clock() + math.clamp(tonumber(viewLook.hold) or 0.30, 0.05, 0.8)
    viewLook.shots += 1
end

if viewStream and type(viewStream.addSample) == "function" then
    originalAddSample = viewStream.addSample
    viewSampleHook = function(batch, sample)
        if not state.active or not viewLook.enabled or not C.combat.lookSync
            or not C.combat.silentAim or type(sample) ~= "table"
            or not validVector(viewLook.lookAt) or os.clock() > viewLook.expiresAt then
            return originalAddSample(batch, sample)
        end
        local char = healthy()
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root or not root:IsA("BasePart") then
            return originalAddSample(batch, sample)
        end
        local off = sample.off
        if not validVector(off) or off.Magnitude > 32 or off.Magnitude < 0.01 then
            off = validVector(viewLook.offset) and viewLook.offset or Vector3.new(0, 1.6, 0)
        end
        local origin = root.Position + off
        local direction = viewLook.lookAt - origin
        if not validVector(direction) or direction.Magnitude <= 0.05 then
            return originalAddSample(batch, sample)
        end
        local p, y, r = CFrame.lookAt(origin, viewLook.lookAt):ToEulerAnglesYXZ()
        if not finite(p) or not finite(y) or not finite(r) then
            return originalAddSample(batch, sample)
        end
        local modified = table.clone(sample)
        modified.pitch, modified.yaw, modified.roll = math.deg(p), math.deg(y), math.deg(r)
        -- Deliberately retain original sample.off, so equip/viewmodel logic
        -- sees the exact camera-position data the game generated.
        local result = originalAddSample(batch, modified)
        if result then
            viewLook.samples += 1
            viewLook.pitch, viewLook.yaw, viewLook.roll = modified.pitch, modified.yaw, modified.roll
        end
        return result
    end
    local ok = pcall(function() viewStream.addSample = viewSampleHook end)
    if not ok and type(setreadonly) == "function" then
        pcall(setreadonly, viewStream, false)
        ok = pcall(function() viewStream.addSample = viewSampleHook end)
    end
    if ok and viewStream.addSample == viewSampleHook then
        viewLook.available = true
    else
        viewSampleHook = nil
        warn("[LarpSense] ViewStream.addSample is read-only; view look sync disabled")
    end
else
    warn("[LarpSense] ViewStream.addSample unavailable; view look sync disabled")
end
-- This is an optional status/control handle, not a second independent hook.
if type(env.ViewLookSpoof) == "table" then
    pcall(function() env.ViewLookSpoof.enabled = false end)
end
env.ViewLookSpoof = viewLook

-- Post-camera-render aim update. Retain the original camera position to avoid
-- teleporting the viewpoint or affecting weapon muzzle/equip locations.
-- Smooth using elapsed time (not a fixed frame alpha), so 30/60/144 FPS
-- produce similar turning speeds. The normal camera controller takes over
-- when the short shot target expires; we never hold/restore an old CFrame.
local actualCameraRenderName = "LarpSenseActualCamera_" .. tostring(LocalPlayer.UserId)
pcall(function() RunService:UnbindFromRenderStep(actualCameraRenderName) end)
RunService:BindToRenderStep(actualCameraRenderName, Enum.RenderPriority.Camera.Value + 1, function(dt)
    if not state.active or not C.combat.silentAim or not C.combat.cameraSync
        or not viewLook.cameraEnabled or not validVector(viewLook.lookAt)
        or os.clock() > viewLook.expiresAt or not healthy()
        or UserInputService:GetFocusedTextBox()
        or (Window.Instance and Window.Instance.Visible) then
        return
    end

    local camera = workspace.CurrentCamera
    if not camera then return end
    local current = camera.CFrame
    local delta = viewLook.lookAt - current.Position
    if not validVector(delta) or delta.Magnitude < 0.1 then return end

    local desired = CFrame.lookAt(current.Position, viewLook.lookAt)
    local speed = math.clamp(tonumber(C.combat.cameraSmoothness) or 18, 2, 45)
    local timeStep = math.clamp(tonumber(dt) or 0, 0, 1 / 15)
    local alpha = 1 - math.exp(-speed * timeStep)
    if alpha <= 0 then return end
    -- Only orientation changes: the desired and current CFrames have exactly
    -- the same Position. Other camera properties (Focus/FOV/CameraSubject)
    -- remain controlled by the game.
    camera.CFrame = current:Lerp(desired, alpha)
    viewLook.cameraFrames += 1
end)
viewLook.cameraAvailable = true

-- Third-person weapon raycast hits the CURRENT model. A predicted point in
-- front of a moving model cannot produce a genuine RaycastResult, so the old
-- pre-fire Raycast substitution frequently discarded prediction entirely.
-- Instead, redirect the final ballistic direction (same working hook as FPP).
local function thirdPersonShotOrigin()
    local char = healthy()
    if not char then return nil end
    local head = char:FindFirstChild("Head")
    local root = char:FindFirstChild("HumanoidRootPart")
    local origin = head and head:IsA("BasePart") and head.Position
        or (root and root:IsA("BasePart") and (root.Position + Vector3.new(0, 1.4, 0)))
    if not validVector(origin) then return nil end

    -- Match the original Dropzone weapon muzzle lookup, and only use it when
    -- the weapon and its muzzle remain close to the character head.
    local arm = char:FindFirstChild("Right Arm") or char:FindFirstChild("RightHand")
    local joint = arm and arm:FindFirstChild("RootPart")
    local weapon = joint and joint:IsA("Motor6D") and joint.Part1
    if weapon then
        local muzzle = weapon:FindFirstChild("MuzzleTip") or weapon:FindFirstChild("Muzzle")
        local muzzlePos = muzzle and ((muzzle:IsA("Attachment") and muzzle.WorldPosition)
            or (muzzle:IsA("BasePart") and muzzle.Position))
        if validVector(muzzlePos) and (muzzlePos - origin).Magnitude <= 12 then
            local exclusions = RaycastParams.new()
            exclusions.FilterType = Enum.RaycastFilterType.Exclude
            exclusions.FilterDescendantsInstances = {char}
            local hit = rawRaycast(workspace, origin, muzzlePos - origin, exclusions)
            if not hit then return muzzlePos end
        end
    end
    return origin
end
local function thirdPersonDirection()
    if not state.active or not (C.combat.silentAim or C.rage.enabled) or isFirstPerson() or not healthy() then return nil end
    if UserInputService:GetFocusedTextBox() then return nil end
    if C.third.rightMouse and not C.rage.enabled and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then return nil end
    local stats = invoke(Weapon, "getStats")
    if type(stats) ~= "table" or stats.isGun ~= true then return nil end
    if not finite(stats.v0) or not finite(stats.drag) or type(Ballistics) ~= "table"
        or type(Ballistics.position) ~= "function" or type(Ballistics.timeFor) ~= "function" then
        return nil
    end
    local origin = thirdPersonShotOrigin()
    if not origin then return nil end
    local part = pickTarget(origin, C.third)
    if not part then return nil end
    local velocity = shotVelocity(part, C.third)
    local aimPosition = C.combat.silentAim and state.randomAimPoint(part) or part.Position
    local direction, predictedPosition = solveFirstPerson(origin, aimPosition, velocity, stats)
    if validVector(direction) and validVector(predictedPosition) then
        captureLookTarget(predictedPosition)
    end
    return direction
end

local function firstPersonDirection()
    if not state.active or not (C.combat.silentAim or C.rage.enabled) or not isFirstPerson() or not healthy() then return nil end
    if UserInputService:GetFocusedTextBox() then return nil end
    local stats = invoke(Weapon, "getStats")
    if type(stats) ~= "table" or stats.isGun ~= true then return nil end
    local camera = workspace.CurrentCamera
    if not camera then return nil end
    local pos, look = invoke(CameraService, "getAimRay")
    if not validVector(pos) or not validVector(look) then
        pos, look = camera.CFrame.Position, camera.CFrame.LookVector
    end
    local origin = pos + look * 0.3
    local part = pickTarget(origin, C.first)
    if not part then return nil end
    if not finite(stats.v0) or not finite(stats.drag) or not finite(stats.range) then return nil end
    if type(Ballistics.position) ~= "function" or type(Ballistics.timeFor) ~= "function" then return nil end
    local velocity = shotVelocity(part, C.first)
    local aimPosition = C.combat.silentAim and state.randomAimPoint(part) or part.Position
    local direction, predictedPosition = solveFirstPerson(origin, aimPosition, velocity, stats)
    if validVector(direction) and validVector(predictedPosition) then
        captureLookTarget(predictedPosition)
    end
    return direction
end

-- One shared Ballistics.cone wrapper handles FPP silent aim AND the no-spread setting.
-- Two independent cone overrides would stomp each other.
local originalCone, coneHook
if Ballistics and type(Ballistics.cone) == "function" then
    originalCone = Ballistics.cone
    coneHook = function(direction, spread, rng)
        local output, redirected = direction, false
        -- One shot-direction path for both camera modes. No raycast result
        -- fabrication; FPP's working solver and timings are kept intact.
        if state.active and (C.rage.enabled or (C.combat.silentAim and rollHitChance())) then
            local fp = isFirstPerson()
            local ok, aimed = pcall(fp and firstPersonDirection or thirdPersonDirection)
            if ok and validVector(aimed) and aimed.Magnitude > 0.5 then
                output, redirected = aimed, true
                if fp then state.fp += 1 else state.tp += 1 end
            elseif not ok then
                state.errors += 1
                if state.errors <= 3 then warn("[LarpSense Combat] aim: " .. tostring(aimed)) end
            end
        end
        -- Once the solver has returned a direction, adding a second cone
        -- offset would shift the projectile away from the target again.
        if redirected or (state.active and C.combat.noSpread) then
            return output
        end
        return originalCone(output, spread, rng)
    end
    local ok = pcall(function() Ballistics.cone = coneHook end)
    if not ok and type(setreadonly) == "function" then
        pcall(function() setreadonly(Ballistics, false) end)
        ok = pcall(function() Ballistics.cone = coneHook end)
    end
    if not ok then warn("[Sfix Combat] Ballistics.cone could not be hooked") end
else
    warn("[Sfix Combat] Ballistics module unavailable: first-person aim inactive")
end

-- Ragebot shares the same final shot-direction solver as Silent Aim.
-- Automatic firing is optional and uses executor mouse input. The game can
-- ignore synthetic mouse input, and real hit approval remains server-side.
local rageInputDown, rageClock, rageCounted = false, 0, 0
local rageInputMethod, rageInputLocation = nil, nil
local lastWeaponFire = 0
local rageAttemptStart = 0
local rageDispatches = 0
local rageMethod = 1
local rageMethods = {"mouse1press", "virtual_input", "mouse1click", "virtual_user"}
local rageStatuses = {"Waiting for target", "Input unsupported", "Firing", "No weapon packets observed"}
local function releaseRageInput()
    if not rageInputDown then return end
    rageInputDown = false
    if rageInputMethod == "mouse1press" and type(mouse1release) == "function" then
        pcall(mouse1release)
    elseif rageInputMethod == "virtual_input" then
        local ok, vim = pcall(game.GetService, game, "VirtualInputManager")
        if ok and vim and rageInputLocation then
            pcall(vim.SendMouseButtonEvent, vim, rageInputLocation.X, rageInputLocation.Y, 0, false, game, 0)
        end
    elseif rageInputMethod == "virtual_user" then
        local ok, vu = pcall(game.GetService, game, "VirtualUser")
        if ok and vu then pcall(vu.Button1Up, vu, Vector2.zero, workspace.CurrentCamera and workspace.CurrentCamera.CFrame) end
    end
    rageInputMethod = nil
    rageInputLocation = nil
end
local function fireWithMethod(method)
    if method == "mouse1press" then
        if type(mouse1press) ~= "function" or type(mouse1release) ~= "function" then return false end
        if pcall(mouse1press) then
            rageInputDown, rageInputMethod = true, method
            task.delay(0.085, function()
                if rageInputMethod == method then releaseRageInput() end
            end)
            return true
        end
    elseif method == "virtual_input" then
        local ok, vim = pcall(game.GetService, game, "VirtualInputManager")
        if not ok or not vim then return false end
        local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
        if not vp then return false end
        local xy = Vector2.new(math.floor(vp.X * 0.5), math.floor(vp.Y * 0.5))
        if pcall(vim.SendMouseButtonEvent, vim, xy.X, xy.Y, 0, true, game, 0) then
            rageInputLocation, rageInputDown, rageInputMethod = xy, true, method
            task.delay(0.095, function()
                if rageInputMethod == method then releaseRageInput() end
            end)
            return true
        end
    elseif method == "mouse1click" then
        return type(mouse1click) == "function" and pcall(mouse1click)
    elseif method == "virtual_user" then
        local ok, vu = pcall(game.GetService, game, "VirtualUser")
        if not ok or not vu then return false end
        local cam = workspace.CurrentCamera
        if not cam then return false end
        if pcall(vu.Button1Down, vu, Vector2.new(0, 0), cam.CFrame) then
            rageInputDown, rageInputMethod = true, method
            task.delay(0.09, function()
                if rageInputMethod == method then releaseRageInput() end
            end)
            return true
        end
    end
    return false
end
local function rageFireOnce()
    if not state.active or not C.rage.enabled or not C.rage.autoFire then return false end
    if Window and Window.Instance and Window.Instance.Visible then return false end
    if rageInputDown then return false end
    local fired = false
    for i = 0, #rageMethods - 1 do
        local index = (rageMethod - 1 + i) % #rageMethods + 1
        if fireWithMethod(rageMethods[index]) then
            rageMethod, fired = index, true
            break
        end
    end
    if fired then
        state.rageFires += 1  -- dispatched input, not confirmed shot
        rageDispatches += 1
        if rageAttemptStart == 0 then rageAttemptStart = os.clock() end
    end
    return fired
end
local function rageInputHealth()
    if rageAttemptStart == 0 then return end
    -- A successful API call is NOT proof that the weapon accepted it.
    -- If no WeaponFire packets arrive, cycle input backends every ~0.8s.
    if lastWeaponFire > rageAttemptStart then
        rageAttemptStart, rageDispatches = 0, 0
        state.rageAutoStatus = "Firing (WeaponFire observed)"
    elseif rageDispatches >= 3 and os.clock() - rageAttemptStart > 0.8 then
        rageMethod = rageMethod % #rageMethods + 1
        releaseRageInput()
        rageAttemptStart, rageDispatches = 0, 0
        state.rageAutoStatus = "No WeaponFire; trying " .. rageMethods[rageMethod]
    end
end
listen(RunService.Heartbeat, function(dt)
    if not state.active or not C.rage.enabled then
        releaseRageInput()
        state.rageAutoStatus = "Off"
        return
    end
    if not healthy() or UserInputService:GetFocusedTextBox()
        or (Window and Window.Instance and Window.Instance.Visible) then
        releaseRageInput()
        state.rageAutoStatus = "Paused (menu / character)"
        return
    end
    rageClock += dt
    if rageClock < 0.07 then return end
    rageClock = 0
    local camera = workspace.CurrentCamera
    if not camera then return end
    local origin = isFirstPerson() and camera.CFrame.Position or thirdPersonShotOrigin()
    if not validVector(origin) then return end
    local part = pickTarget(origin, isFirstPerson() and C.first or C.third)
    if not part then
        releaseRageInput()
        state.rageAutoStatus = "No target"
        return
    end
    state.rageTargets += 1
    if C.rage.autoFire then
        rageInputHealth()
        if os.clock() - rageCounted >= C.rage.fireDelay / 1000 then
            rageCounted = os.clock()
            if rageFireOnce() and state.rageAutoStatus ~= "Firing (WeaponFire observed)" then
                state.rageAutoStatus = "Input dispatched; checking WeaponFire"
            end
        end
    else
        releaseRageInput()
        state.rageAutoStatus = "Auto Fire disabled"
    end
end)

-- Reversible weapon modifiers from the original Dropzone script.
-- No recoil affects local camera kicks. Additional spread helpers are hooked
-- separately from Ballistics.cone to support multiple-pellet weapons.
local modifications = {}
local function hookFunction(module, key, build)
    if type(module) ~= "table" or type(module[key]) ~= "function" then return false end
    local original = module[key]
    local replacement = build(original)
    local ok = pcall(function() module[key] = replacement end)
    if not ok and type(setreadonly) == "function" then
        pcall(setreadonly, module, false)
        ok = pcall(function() module[key] = replacement end)
    end
    if ok and module[key] == replacement then
        modifications[#modifications + 1] = { module = module, key = key, old = original, new = replacement }
        return true
    end
    return false
end
local function recoilWrapper(original)
    return function(...)
        if state.active and C.combat.noRecoil then return end
        return original(...)
    end
end
local recoilReady = hookFunction(CameraService, "addRecoil", recoilWrapper)
local kickReady = hookFunction(CameraService, "kick", recoilWrapper)
local VehicleService = optionalModule("Systems/Gameplay/VehicleSystem/SystemPackage/VehicleClientService")
local vehicleRecoilReady = hookFunction(VehicleService, "addRecoil", recoilWrapper)
local pelletReady = hookFunction(Ballistics, "pelletDirs", function(original)
    return function(direction, seed, count, ...)
        -- Preserve the weapon's original pellet count and return structure.
        local directions = original(direction, seed, count, ...)
        if not state.active or not C.combat.noSpread
            or not validVector(direction) or type(directions) ~= "table" then
            return directions
        end
        for i, value in ipairs(directions) do
            if typeof(value) == "Vector3" then
                directions[i] = direction
            end
        end
        return directions
    end
end)
local spreadReady = hookFunction(WeaponStats, "spreadOf", function(original)
    return function(...)
        if state.active and C.combat.noSpread then return 0 end
        return original(...)
    end
end)
if not recoilReady and not kickReady and not vehicleRecoilReady then
    warn("[Sfix Combat] Recoil functions not found; No recoil may have no effect")
end
if not originalCone and not pelletReady and not spreadReady then
    warn("[Sfix Combat] No spread helpers unavailable")
end

-- Rivals-style muzzle Beams with moving textures and fading; uses this game's
-- WeaponFire/WeaponHit and optionally real projectile step segments for endpoints.
local MAX_TRACERS = 80
local TRACER_TEX = {
    Plain = "", Beam = "rbxassetid://12781852245", Lightning = "rbxassetid://446111271",
    Trail = "rbxassetid://6419989824", Zigzag = "rbxassetid://1274380363",
    Heartrate = "rbxassetid://5830549480", Chain = "rbxassetid://9632168658",
    Glitch = "rbxassetid://8089467613", Swirl = "rbxassetid://5638168605",
}
local MUZZLE_NAMES = {"MuzzleTip", "Muzzle", "MuzzleAttachment", "BarrelEnd", "FirePoint", "BarrelAttachment"}
local function worldPoint(inst)
    if inst:IsA("Attachment") then return inst.WorldPosition end
    if inst:IsA("BasePart") then return inst.Position end
end
local function muzzleIn(container)
    if not container then return nil end
    for _, name in ipairs(MUZZLE_NAMES) do
        local item = container:FindFirstChild(name, true)
        if item then
            local p = worldPoint(item)
            if validVector(p) then return p end
        end
    end
end
local function viewmodelRoot()
    local camera = workspace.CurrentCamera or workspace:FindFirstChild("Camera")
    return camera and (camera:FindFirstChild("Viewmodel") or camera:FindFirstChild("ViewModel"))
end
local function muzzleStart(payload)
    local camera = workspace.CurrentCamera
    local char = LocalPlayer.Character
    local tool = char and char:FindFirstChildOfClass("Tool")
    local muzzle = muzzleIn(viewmodelRoot()) or muzzleIn(tool) or muzzleIn(char)
    if validVector(muzzle) and camera and (muzzle - camera.CFrame.Position).Magnitude < 30 then return muzzle end
    if validVector(payload.from) then return payload.from end
    if validVector(payload.origin) then return payload.origin end
    return camera and camera.CFrame.Position or Vector3.zero
end
local tracerFolder = Instance.new("Folder")
tracerFolder.Name = "LarpSenseRivalsBeams"
tracerFolder.Parent = workspace
local shots, activeTracers, pendingShotHints = {}, {}, {}
local function removeTracer(t)
    if not t then return end
    for _, inst in ipairs({t.beam, t.a0, t.a1}) do
        if inst then pcall(inst.Destroy, inst) end
    end
end
local function updateTracerLook(t)
    if not t or not t.beam then return end
    local beam = t.beam
    beam.Color = ColorSequence.new(C.tracer.color)
    beam.Width0, beam.Width1 = C.tracer.width, C.tracer.width
    local texture = TRACER_TEX[C.tracer.style] or ""
    beam.Texture = texture
    beam.TextureMode = Enum.TextureMode.Wrap
    beam.TextureLength = 4
    beam.TextureSpeed = texture ~= "" and 1.6 or 0
end
local function makeTracer(payload)
    if not state.active or not C.tracer.enabled then return nil end
    if not validVector(payload.origin) or not validVector(payload.dir) or payload.dir.Magnitude < 0.1 then return nil end
    if #activeTracers >= MAX_TRACERS then removeTracer(table.remove(activeTracers, 1)) end
    local from = muzzleStart(payload)
    local dir = payload.dir.Unit
    local cast = RaycastParams.new()
    cast.FilterType = Enum.RaycastFilterType.Exclude
    cast.FilterDescendantsInstances = {LocalPlayer.Character, workspace.CurrentCamera, tracerFolder}
    cast.IgnoreWater = true
    local ok, hit = pcall(rawRaycast, workspace, payload.origin, dir * C.tracer.distance, cast)
    local to = ok and hit and hit.Position or (payload.origin + dir * C.tracer.distance)
    local a0, a1 = Instance.new("Attachment"), Instance.new("Attachment")
    a0.Parent, a1.Parent = workspace.Terrain, workspace.Terrain
    a0.WorldPosition, a1.WorldPosition = from, to
    local beam = Instance.new("Beam")
    beam.Name = "RivalsTracer"
    beam.Attachment0, beam.Attachment1, beam.FaceCamera = a0, a1, true
    beam.LightEmission, beam.Brightness = 1, 1.2
    beam.Transparency = NumberSequence.new(0)
    beam.Parent = workspace.Terrain
    local now = os.clock()
    local t = {beam=beam,a0=a0,a1=a1,origin=from,started=now,born=now,
        life=C.tracer.life,fade=C.tracer.fade,expand=C.tracer.expand,
        width=C.tracer.width,dir=dir,casts=0,lastCast=payload.origin}
    updateTracerLook(t)
    activeTracers[#activeTracers+1] = t
    state.tracers += 1
    return t
end
local function hitTracer(t, pos)
    if t and t.a1 and validVector(pos) then
        t.a1.WorldPosition = pos
        t.life = math.min(t.life, os.clock()-t.started+0.06)
    end
end
local function addShotHint(payload,tracer)
    if not validVector(payload.origin) or not validVector(payload.dir) or payload.dir.Magnitude < 0.1 then return end
    local now = os.clock()
    pendingShotHints[#pendingShotHints+1] = {origin=payload.origin,last=payload.origin,dir=payload.dir.Unit,
        born=now,seen=now,tracer=tracer}
    if #pendingShotHints>45 then table.remove(pendingShotHints,1) end
end
local function matchShot(startPos,direction)
    if not validVector(startPos) or not validVector(direction) then return nil end
    local len=direction.Magnitude
    if len<0.0001 or len>180 then return nil end
    local dir=direction/len
    local now=os.clock()
    local best,score=nil,math.huge
    for i=#pendingShotHints,1,-1 do
        local shot=pendingShotHints[i]
        if now-shot.born>2.6 then table.remove(pendingShotHints,i)
        else
            local d=(startPos-shot.last).Magnitude
            local alignment=dir:Dot(shot.dir)
            local tolerance=math.min(105,18+len*2+(now-shot.seen)*900)
            if d<=tolerance and alignment>0.55 then
                local candidate=d+(1-alignment)*23+(now-shot.seen)*4
                if candidate<score then best,score=shot,candidate end
            end
        end
    end
    return best
end
local function isWeaponStack()
    if type(getcallingscript)=="function" then
        local ok,caller=pcall(getcallingscript)
        if ok and caller and caller.Name=="WeaponClientService" then return true end
    end
    if type(debug)=="table" and type(debug.info)=="function" then
        for level=3,11 do
            local ok,source=pcall(debug.info,level,"s")
            if not ok or source==nil then break end
            if type(source)=="string" and source:find("WeaponClientService",1,true) then return true end
        end
    end
    return false
end
local function observeSegment(startPos,direction,hit,shot)
    if not shot or not state.active then return end
    local endpoint=(hit and hit.Position) or (startPos+direction)
    if not validVector(endpoint) then return end
    shot.last,shot.seen=endpoint,os.clock()
    if shot.tracer and shot.tracer.a1 and not hit then
        shot.tracer.a1.WorldPosition=endpoint
        shot.tracer.casts += 1
        state.segments += 1
    elseif hit then
        hitTracer(shot.tracer,endpoint)
    end
end
listen(RunService.RenderStepped,function()
    if not state.active then return end
    local now=os.clock()
    for i=#activeTracers,1,-1 do
        local t=activeTracers[i]
        local age=now-t.started
        if not C.tracer.enabled or not t.beam or not t.beam.Parent or age>=t.life+t.fade then
            removeTracer(t)
            table.remove(activeTracers,i)
        elseif age>=t.life then
            local f=math.clamp((age-t.life)/math.max(0.03,t.fade),0,1)
            t.beam.Transparency=NumberSequence.new(f)
            if t.expand then
                t.beam.Width0=t.width*(1+f)
                t.beam.Width1=t.width*(1+f)*0.5
            end
        end
    end
end)
local function outgoingRemote(remote,args)
    if not state.active or not remote or not remote:IsA("RemoteEvent") then return end
    local payload=args[1]
    if remote.Name=="WeaponFire" then
        lastWeaponFire=os.clock()
        state.weaponFires=(state.weaponFires or 0)+1
    end
    if not C.tracer.enabled or type(payload)~="table" then return end
    if remote.Name=="WeaponFire" and validVector(payload.origin) and validVector(payload.dir) then
        local tracer=makeTracer(payload)
        addShotHint(payload,tracer)
        if tracer and payload.shotId~=nil then
            local id=payload.shotId
            shots[id]=tracer
            task.delay(2,function() if shots[id]==tracer then shots[id]=nil end end)
        end
    elseif remote.Name=="WeaponHit" and validVector(payload.hitPos) and payload.shotId~=nil then
        hitTracer(shots[payload.shotId],payload.hitPos)
    end
end

-- A single shared hook observes the game's casts and its FireServer calls.
-- Original calls execute first. Server damage and anti-cheat are unaffected.
local originalNamecall, namecallHook
if type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" then
    local closure = type(newcclosure) == "function" and newcclosure or function(f) return f end
    namecallHook = closure(function(object, ...)
        local method = getnamecallmethod()
        if method == "FireServer" then
            local args = { ... }
            local result = originalNamecall(object, ...)
            if state.active then
                task.defer(function() pcall(outgoingRemote, object, args) end)
            end
            return result
        end
        if object == workspace and (method == "Raycast" or method == "Spherecast") then
            local rawResult = originalNamecall(object, ...)
            if not state.active or not C.tracer.enabled then return rawResult end
            local first, second, third = ...
            local startPos, direction = first, (method == "Spherecast") and third or second
            if not validVector(startPos) or not validVector(direction)
                or direction.Magnitude > 180 or direction.Magnitude < 0.0001 then
                return rawResult
            end
            local shot = matchShot(startPos, direction)
            if not shot then return rawResult end
            if isWeaponStack() then
                observeSegment(startPos, direction, rawResult, shot)
            end
            return rawResult
        end
        return originalNamecall(object, ...)
    end)
    originalNamecall = hookmetamethod(game, "__namecall", namecallHook)
else
    warn("[LarpSense Combat] hookmetamethod missing: segment tracers unavailable")
end

-- Exactly one persistent FOV ring, shared by both camera modes.
-- ScreenGui is used instead of Drawing to simplify reload cleanup.
local fovGui = Instance.new("ScreenGui")
fovGui.Name = "LarpSenseCombatFOV"
fovGui.IgnoreGuiInset = true
fovGui.ResetOnSpawn = false
fovGui.DisplayOrder = 2
local playerGui = LocalPlayer:WaitForChild("PlayerGui")
local previous = playerGui:FindFirstChild(fovGui.Name)
if previous then previous:Destroy() end
fovGui.Parent = playerGui
local fovFrame = Instance.new("Frame")
fovFrame.Name = "Circle"
fovFrame.BackgroundTransparency = 1
fovFrame.BorderSizePixel = 0
fovFrame.AnchorPoint = Vector2.new(0.5, 0.5)
fovFrame.Position = UDim2.fromScale(0.5, 0.5)
fovFrame.Parent = fovGui
Instance.new("UICorner", fovFrame).CornerRadius = UDim.new(1, 0)
local stroke = Instance.new("UIStroke", fovFrame)
stroke.Thickness = 1.3
stroke.Transparency = 0.15
stroke.Color = C.view.circleColor
listen(RunService.RenderStepped, function()
    local cam = workspace.CurrentCamera
    local shown = state.active and C.view.circle and (C.combat.silentAim or C.rage.enabled) and cam ~= nil
    fovFrame.Visible = shown
    if shown then
        local radius = math.clamp(tonumber(C.rage.enabled and C.rage.fov or C.combat.fov) or 160, 20, 600)
        local center = cam.ViewportSize * 0.5
        fovFrame.Position = UDim2.fromOffset(center.X, center.Y)
        fovFrame.Size = UDim2.fromOffset(radius * 2, radius * 2)
        stroke.Color = C.view.circleColor
    end
end)

-- NOCTRO CHAMS V23: shader-pattern engine with workspace.Live and fallback ghosts.
-- Does not replace the player's parts or change server state; original local
-- appearance is restored on disable/unload. A single highlight per ghost model
-- provides cyan outlines in sight and a soft red silhouette behind geometry.
-- Unlike the old layered engine, there are no stacked opaque/neon shells.
local CHAM_CATEGORIES = {
    {key="players",title="Players"},{key="bots",title="Bots"},
    {key="localBody",title="Self"},{key="viewmodel",title="FPHands"},
    {key="gear",title="Gear"},
}
local function ghostConf(color,second,outline,style,walls)
    return {enabled=false,style=style or "Plasma",primary=color,
        secondary=second,outline=outline,outlines=true,walls=walls==true}
end
C.chams = {
    players=ghostConf(Color3.fromRGB(55,242,244),Color3.fromRGB(164,255,253),Color3.fromRGB(134,255,255),"Plasma",true),
    bots=ghostConf(Color3.fromRGB(55,242,244),Color3.fromRGB(164,255,253),Color3.fromRGB(134,255,255),"Flow",true),
    localBody=ghostConf(Color3.fromRGB(60,225,255),Color3.fromRGB(151,254,255),Color3.fromRGB(190,255,255),"Aurora",false),
    viewmodel=ghostConf(Color3.fromRGB(60,225,255),Color3.fromRGB(151,254,255),Color3.fromRGB(190,255,255),"Grid",false),
    gear=ghostConf(Color3.fromRGB(65,246,234),Color3.fromRGB(162,255,246),Color3.fromRGB(200,255,250),"Matrix",false),
}
local ghostSystem=(function()
    local bodyParts={}
    for _,name in ipairs({"Head","Torso","UpperTorso","LowerTorso","Left Arm","Right Arm","Left Leg","Right Leg",
        "LeftUpperArm","RightUpperArm","LeftLowerArm","RightLowerArm","LeftHand","RightHand",
        "LeftUpperLeg","RightUpperLeg","LeftLowerLeg","RightLowerLeg","LeftFoot","RightFoot"}) do
        bodyParts[name:lower():gsub("[^a-z0-9]","")]=true
    end
    local rootFolder=Instance.new("Folder")
    rootFolder.Name="LarpSenseNoctroChams"
    rootFolder.Parent=workspace
    local records={} -- original part -> replica, saved local transparency, visual group
    local groups={} -- original model -> {category -> ghost model/highlight}
    -- Noctro chams: the provided library supplies the actual HLSL patterns and
    -- Drawing.Shader setup. Its default scanner only covers Players:GetPlayers(),
    -- so the existing workspace.Live part scanner below supplies the masks.
    local NOCTRO_URL="https://noctro.cc/noch/chams/chams.lua"
    local noctroClass
    do
        local ok,result=pcall(function()
            local text=game:HttpGet(NOCTRO_URL)
            local chunk,err=loadstring(text,"@NoctroChams")
            assert(chunk,err)
            local module=chunk()
            assert(type(module)=="table" and type(module.new)=="function"
                and type(module.Themes)=="table", "Unexpected Noctro chams API")
            return module
        end)
        if ok then noctroClass=result
        else warn("[LarpSense] Noctro chams unavailable; translucent fallback: "..tostring(result)) end
    end
    local noctroEngines={}
    local colorKeys={
        players=Color3.fromRGB(255,0,255),
        bots=Color3.fromRGB(0,255,65),
        localBody=Color3.fromRGB(255,230,0),
        viewmodel=Color3.fromRGB(0,90,255),
        gear=Color3.fromRGB(255,90,0),
    }
    local tickTime,scanTime,drawTime=0,0,0
    local wasFirstPerson=firstPersonForVisuals()
    local robloxMenuOpen=false
    local menuWasOpen=false
    local lastShaderRestart=0
    local shaderRestorePending=false
    local followRenderName="LarpSenseChamFollow_"..tostring(LocalPlayer.UserId)
    local function menuVisible()
        -- Never display raw chroma-key masks over Roblox pause menus OR the
        -- LarpSense settings menu. Both menus can interrupt Drawing.Shader.
        return robloxMenuOpen or (Window.Instance and Window.Instance.Visible==true)
    end
    pcall(function()
        listen(GuiService.MenuOpened,function() robloxMenuOpen=true end)
        listen(GuiService.MenuClosed,function()
            robloxMenuOpen=false
            shaderRestorePending=true
        end)
    end)
    local rayParams=RaycastParams.new()
    rayParams.FilterType=Enum.RaycastFilterType.Exclude
    rayParams.IgnoreWater=true
    local visibilityCache={}
    local function normalized(name)
        return tostring(name):lower():gsub("[^a-z0-9]","")
    end
    local function myModel(model)
        if model==LocalPlayer.Character or model.Name==LocalPlayer.Name then return true end
        local id=tonumber(model:GetAttribute("UserId") or model:GetAttribute("OwnerUserId") or model:GetAttribute("PlayerUserId"))
        return id==LocalPlayer.UserId or Players:GetPlayerFromCharacter(model)==LocalPlayer
    end
    local function modelKind(model)
        if myModel(model) then return "localBody" end
        return playerForLiveModel(model) and "players" or "bots"
    end
    local function bodyPart(model,part)
        if not bodyParts[normalized(part.Name)] then return false end
        local parent=part.Parent
        while parent and parent~=model do
            if parent:IsA("Accessory") or parent:IsA("Tool") then return false end
            local n=normalized(parent.Name)
            if n:find("armor",1,true) or n:find("equipment",1,true) or n:find("weapon",1,true) then return false end
            parent=parent.Parent
        end
        return parent==model
    end
    local function isEquipment(model,part)
        -- The Gear category belongs to Self only. Never collect dropped
        -- projectiles, particle carriers or arbitrary enemy descendants.
        local node=part.Parent
        while node and node~=model do
            if node:IsA("Tool") or node:IsA("Accessory") then return true end
            local n=normalized(node.Name)
            if n:find("projectile",1,true) or n:find("effect",1,true)
                or n:find("tracer",1,true) or n:find("particle",1,true) then
                return false
            end
            if n=="gear" or n=="equipment" or n=="armor" or n=="armour"
                or n=="cosmetics" or n=="loadout" then return true end
            node=node.Parent
        end
        if node~=model then return false end
        local name=normalized(part.Name)
        return name:find("helmet",1,true)~=nil or name:find("vest",1,true)~=nil
            or name:find("backpack",1,true)~=nil or name:find("holster",1,true)~=nil
            or name:find("armor",1,true)~=nil or name:find("gear",1,true)~=nil
            or name:find("plate",1,true)~=nil
    end
    local function selected(group)
        -- ESP boxes are separate from Noctro. This must ONLY read
        -- the category's Enabled toggle; bots must never auto-enable.
        local config=C.chams[group]
        return config~=nil and config.enabled==true
    end
    -- The supplied Noctro module uses a single magenta chroma key, which would
    -- make every category share one color. Independent shader instances use a
    -- different chroma key per category, so player/bot/self/gear/FPHands presets
    -- remain independent without changing its actual pixel shaders.
    local function shaderTheme(conf)
        return {Pattern=conf.style,A=conf.primary,B=conf.secondary,C=conf.outline}
    end
    local function stopShader(group)
        local entry=noctroEngines[group]
        if not entry then return end
        noctroEngines[group]=nil
        if entry.engine then
            pcall(function() entry.engine:_removeShader() end)
        end
    end
    local function syncShaders()
        if not noctroClass then return end
        for _,group in ipairs({"players","bots","localBody","viewmodel","gear"}) do
            local conf=C.chams[group]
            -- Do not destroy/recreate shader passes on every camera switch.
            -- Self/Gear masks are hidden in first person instead.
            local active=selected(group)
            local current=noctroEngines[group]
            if not active then
                if current then stopShader(group) end
            else
                if not current then
                    local ok,engine=pcall(noctroClass.new,{
                        Theme=shaderTheme(conf), Parent=workspace, Outline=conf.outlines,
                        ThroughWalls=conf.walls, SelfChams=false,
                        Opacity=math.clamp(1-(C.chamTransparency or 0.28),0.10,0.95),
                        Speed=math.max(0.1,C.chamAnimationSpeed or 1),
                    })
                    if ok and engine then
                        -- Retain Noctro's shader implementation, overriding only
                        -- its hardcoded magenta chroma key for this category.
                        local originalPush=engine._push
                        local keyColor=colorKeys[group]
                        function engine:_push()
                            originalPush(self)
                            if self._shaderReady then self:_setUniform("keyColor",keyColor) end
                        end
                        current={engine=engine,key=keyColor,attempts=0,lastAttempt=os.clock()}
                        noctroEngines[group]=current
                        pcall(function() engine:_createShader() end)
                    else
                        warn("[LarpSense] Noctro shader setup failed for "..group..": "..tostring(engine))
                    end
                end
                if current then
                    local engine=current.engine
                    -- One-time bounded recovery for backends that fail to
                    -- initialize Drawing.Shader. Never retry each frame.
                    if not engine._shader and not engine:IsShaderActive()
                        and current.attempts<2
                        and os.clock()-current.lastAttempt>8 then
                        current.attempts+=1
                        current.lastAttempt=os.clock()
                        pcall(function() engine:_createShader() end)
                    end
                    -- Changing themes/colors is applied with the actual Noctro
                    -- SetTheme API; the scanner below supplies the masks.
                    local theme=shaderTheme(conf)
                    local t=engine._theme
                    if not t or t.Pattern~=theme.Pattern or t.A~=theme.A
                        or t.B~=theme.B or t.C~=theme.C then
                        pcall(function() engine:SetTheme(theme) end)
                    end
                    local opacity=math.clamp(1-(C.chamTransparency or 0.28),0.10,0.95)
                    local speed=math.max(0.1,C.chamAnimationSpeed or 1)
                    if engine.Options.Opacity~=opacity then
                        engine.Options.Opacity=opacity
                        pcall(function() engine:_push() end)
                    end
                    if engine.Options.Speed~=speed then
                        engine.Options.Speed=speed
                        pcall(function() engine:_push() end)
                    end
                end
            end
        end
    end
    local function shaderReady(group)
        local item=noctroEngines[group]
        return not menuVisible() and item~=nil and item.engine~=nil
            and item.engine._shader~=nil and item.engine:IsShaderActive()
    end
    local function planParts()
        local result={}
        if not state.active then return result end
        if not (selected("players") or selected("bots") or selected("localBody")
            or selected("gear") or selected("viewmodel")) then return result end
        local live=workspace:FindFirstChild("Live")
        local models,seen={},{}
        if live then
            for _,m in ipairs(live:GetChildren()) do
                if m:IsA("Model") and m:FindFirstChildOfClass("Humanoid") then
                    models[#models+1]=m;seen[m]=true
                end
            end
        end
        if LocalPlayer.Character and LocalPlayer.Character.Parent and not seen[LocalPlayer.Character] then
            models[#models+1]=LocalPlayer.Character
        end
        for _,model in ipairs(models) do
            local kind=modelKind(model)
            local useBody=selected(kind)
            local useGear=kind=="localBody" and selected("gear")
            local root=model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
            -- Keep Self and Gear replicas allocated during camera changes;
            -- rendering alone hides them in first person, avoiding expensive
            -- model/Shader recompilation on return to third person.
            if useBody or useGear then
                for _,part in ipairs(model:GetDescendants()) do
                    if part:IsA("BasePart") and normalized(part.Name)~="humanoidrootpart"
                        and part.Transparency<0.98 and part.Size.Magnitude>0.05
                        and part.Size.Magnitude<24
                        and (not root or (part.Position-root.Position).Magnitude<=18) then
                        local category
                        if useBody and bodyPart(model,part) then category=kind
                        elseif useGear and isEquipment(model,part) then category="gear" end
                        if category then result[part]={group=category,owner=model} end
                    end
                end
            end
        end
        if selected("viewmodel") then
            local vm=viewmodelRoot()
            local hands=vm and vm:FindFirstChild("FPHands",true)
            if hands then
                for _,part in ipairs(hands:GetDescendants()) do
                    if part:IsA("BasePart") and part.Transparency<0.98
                        and part.Size.Magnitude>0.05 and part.Size.Magnitude<24
                        and (not workspace.CurrentCamera or
                            (part.Position-workspace.CurrentCamera.CFrame.Position).Magnitude<18) then
                        result[part]={group="viewmodel",owner=hands}
                    end
                end
            end
        end
        return result
    end
    local function ensureGroup(owner,kind)
        local byCategory=groups[owner]
        if not byCategory then byCategory={};groups[owner]=byCategory end
        local entry=byCategory[kind]
        if entry and entry.model.Parent then return entry end
        local ghost=Instance.new("Model")
        ghost.Name="Ghost_"..kind.."_"..owner.Name
        ghost.Parent=rootFolder
        local highlight=Instance.new("Highlight")
        highlight.Name="SoftGhostOutline"
        highlight.Adornee=ghost
        highlight.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
        highlight.FillTransparency=0.92
        highlight.OutlineTransparency=0.40
        highlight.Parent=ghost
        entry={model=ghost,highlight=highlight,owner=owner,group=kind,phase=math.random()*5,parts=0}
        byCategory[kind]=entry
        return entry
    end
    local function clonePart(part)
        local okay,clone=pcall(function() return part:Clone() end)
        if not okay or not clone or not clone:IsA("BasePart") then
            clone=Instance.new("Part")
            clone.Shape=part:IsA("Part") and part.Shape or Enum.PartType.Block
        end
        -- Preserve the actual appearance. The old version blanked every mesh
        -- texture and removed SurfaceAppearance/Decal/Texture instances, which
        -- left only a glowing silhouette. Keep visual assets and skinned-mesh
        -- bones; strip scripts, joints, emitters and other runtime children.
        local visualClasses={
            SpecialMesh=true, SurfaceAppearance=true, Decal=true, Texture=true,
            WrapLayer=true, WrapTarget=true, Bone=true,
        }
        for _,child in ipairs(clone:GetDescendants()) do
            if not visualClasses[child.ClassName] then
                child:Destroy()
            end
        end
        -- MeshPart.TextureID and SpecialMesh.TextureId are intentionally kept.
        clone.Name="Ghost_"..part.Name
        clone.Size=part.Size*1.012
        clone.CFrame=part.CFrame
        -- Anchored replicas follow the original animated part without joining
        -- the equipped Tool's assembly or interfering with its Handle/grip.
        clone.Anchored=true
        clone.Massless=true
        clone.CanCollide=false
        clone.CanTouch=false
        clone.CanQuery=false
        clone.CastShadow=false
        clone.Reflectance=part.Reflectance
        clone.Material=part.Material
        clone.LocalTransparencyModifier=0
        clone.Transparency=math.clamp(C.chamTransparency or 0.28,0,0.9)
        -- Subtle hologram wire edges, not another opaque shell.
        local edge=Instance.new("SelectionBox")
        edge.Name="GhostEdges"
        edge.Adornee=clone
        edge.LineThickness=0.012
        edge.Transparency=0.78
        edge.SurfaceTransparency=1
        edge.Parent=clone
        return clone,edge
    end
    -- Preserve each of our own parts while the camera enters first person.
    -- Unlike chams, this is automatic and remains active even if categories
    -- are switched off. It never hides FPHands / the weapon viewmodel.
    local forcedInvisible={}
    local fpVisualNow=firstPersonForVisuals()
    local fpRenderName="LarpSenseHideSelfGear_"..tostring(LocalPlayer.UserId)
    local selfLookupAt=0
    local selfLookupFolder=nil
    local selfLiveModels={}
    local function selfModels()
        local result={}
        local own=LocalPlayer.Character
        if own and own.Parent then result[#result+1]=own end
        local live=workspace:FindFirstChild("Live")
        local now=os.clock()
        if live~=selfLookupFolder or now-selfLookupAt>0.35 then
            selfLookupAt=now
            selfLookupFolder=live
            table.clear(selfLiveModels)
            if live then
                for _,replica in ipairs(live:GetChildren()) do
                    if replica:IsA("Model") and myModel(replica) then
                        selfLiveModels[#selfLiveModels+1]=replica
                    end
                end
            end
        end
        for _,replica in ipairs(selfLiveModels) do
            if replica.Parent==live and replica~=own then result[#result+1]=replica end
        end
        return result
    end
    local function restoreOwnVisibility()
        for part,saved in pairs(forcedInvisible) do
            if part.Parent then
                local entry=records[part]
                pcall(function()
                    part.LocalTransparencyModifier=entry and 1 or saved
                end)
            end
            forcedInvisible[part]=nil
        end
    end
    local function hideOwnFirstPerson()
        if not state.active then return end
        fpVisualNow=firstPersonForVisuals()
        -- Let Roblox manage local-body camera transparency. In particular,
        -- never blanket-hide Tool/Handle parts: doing so made equipped items
        -- disappear even when Gear chams were disabled. Chams-managed parts
        -- are hidden individually by ensurePart() and restored by removePart().
        if not fpVisualNow and next(forcedInvisible) then
            restoreOwnVisibility()
        end
    end
    local function removePart(part)
        local entry=records[part]
        if not entry then return end
        records[part]=nil
        pcall(function()
            if part.Parent and part.LocalTransparencyModifier==1 then
                part.LocalTransparencyModifier=entry.originalTransparency
            end
        end)
        if entry.replica then entry.replica:Destroy() end
        if entry.visual then entry.visual.parts=math.max(0,entry.visual.parts-1) end
    end
    local function ensurePart(part,description)
        local existing=records[part]
        if existing and existing.group==description.group and existing.owner==description.owner
            and existing.replica and existing.replica.Parent then return end
        if existing then removePart(part) end
        local visual=ensureGroup(description.owner,description.group)
        local okay,replica,edge=pcall(clonePart,part)
        if not okay or not replica then return end
        replica.Parent=visual.model
        visual.parts+=1
        local originalTransparency=part.LocalTransparencyModifier
        -- Gear chams are an overlay only: leave the real Tool/Handle visible
        -- and untouched so equip, grip, click and inventory behavior stay native.
        if description.group~="gear" then
            pcall(function() part.LocalTransparencyModifier=1 end)
        end
        records[part]={replica=replica,edge=edge,visual=visual,owner=description.owner,
            group=description.group,originalTransparency=originalTransparency,
            originalMaterial=part.Material,phase=math.random()*6.283}
    end
    -- Render-step pose sync: tracks articulated limbs without physics or
    -- re-cloning the ghost every time the camera changes perspective.
    pcall(function() RunService:UnbindFromRenderStep(followRenderName) end)
    RunService:BindToRenderStep(followRenderName,Enum.RenderPriority.Camera.Value+6,function()
        if not state.active then return end
        local fp=fpVisualNow
        for original,entry in pairs(records) do
            local replica=entry.replica
            if replica and replica.Parent and original.Parent then
                if fp and entry.group=="localBody" then
                    replica.Transparency=1
                    if entry.edge then entry.edge.Transparency=1 end
                else
                    if replica.CFrame~=original.CFrame then replica.CFrame=original.CFrame end
                    local desiredSize=original.Size*1.012
                    if replica.Size~=desiredSize then replica.Size=desiredSize end
                end
            elseif replica and replica.Parent then
                replica.Transparency=1
            end
        end
    end)
    local function removeEmptyGroups()
        for owner,sets in pairs(groups) do
            for category,entry in pairs(sets) do
                if not owner.Parent or entry.parts<=0 or not entry.model.Parent then
                    entry.model:Destroy()
                    sets[category]=nil
                end
            end
            if next(sets)==nil then groups[owner]=nil end
        end
    end
    local function rescan()
        local wanted=planParts()
        local selectedParts={}
        local camera=workspace.CurrentCamera
        local eye=camera and camera.CFrame.Position or Vector3.zero
        for part,description in pairs(wanted) do
            selectedParts[#selectedParts+1]={part=part,descriptor=description,
                distance=(part.Position-eye).Magnitude}
        end
        table.sort(selectedParts,function(a,b) return a.distance<b.distance end)
        -- One translucent part per original; budget is global across targets.
        local present={}
        for i,entry in ipairs(selectedParts) do
            if i>135 then break end
            present[entry.part]=true
            ensurePart(entry.part,entry.descriptor)
        end
        for part in pairs(records) do
            if not part.Parent or not present[part] then removePart(part) end
        end
        removeEmptyGroups()
        syncShaders()
    end
    -- Refresh as soon as any character gear or avatar changes, not just on
    -- the periodic scan. Gear changes can be nested under Tools/Accessories.
    local scanQueued=false
    local function queueRescan()
        if scanQueued or not state.active then return end
        scanQueued=true
        task.defer(function()
            scanQueued=false
            if state.active then rescan() end
        end)
    end
    local localAdded,localRemoved
    local function trackCharacter(character)
        if localAdded then localAdded:Disconnect();localAdded=nil end
        if localRemoved then localRemoved:Disconnect();localRemoved=nil end
        if character then
            localAdded=character.DescendantAdded:Connect(function(instance)
                if instance:IsA("BasePart") or instance:IsA("Tool") or instance:IsA("Accessory") then
                    queueRescan()
                end
            end)
            localRemoved=character.DescendantRemoving:Connect(function(instance)
                if instance:IsA("BasePart") or instance:IsA("Tool") or instance:IsA("Accessory") then
                    queueRescan()
                end
            end)
        end
        queueRescan()
    end
    listen(LocalPlayer.CharacterAdded,trackCharacter)
    listen(LocalPlayer.CharacterRemoving,function() trackCharacter(nil) end)
    trackCharacter(LocalPlayer.Character)
    local watchedLive=nil
    local liveAdded,liveRemoved
    local function trackLive(folder)
        if liveAdded then liveAdded:Disconnect();liveAdded=nil end
        if liveRemoved then liveRemoved:Disconnect();liveRemoved=nil end
        watchedLive=folder
        if folder then
            local function gearChanged(instance)
                if instance:IsA("Tool") or instance:IsA("Accessory")
                    or (instance:IsA("Model") and instance.Parent==folder) then
                    queueRescan()
                elseif instance:IsA("BasePart") and bodyParts[normalized(instance.Name)] then
                    queueRescan()
                end
            end
            liveAdded=folder.DescendantAdded:Connect(gearChanged)
            liveRemoved=folder.DescendantRemoving:Connect(gearChanged)
        end
        queueRescan()
    end
    trackLive(workspace:FindFirstChild("Live"))
    listen(workspace.ChildAdded,function(item)
        if item.Name=="Live" then trackLive(item) end
    end)
    listen(workspace.ChildRemoved,function(item)
        if item==watchedLive then trackLive(nil) end
    end)
    -- Follow the game's camera update so Self + equipped Gear originals
    -- cannot reappear in first person. No menu setting is involved.
    pcall(function() RunService:UnbindFromRenderStep(fpRenderName) end)
    RunService:BindToRenderStep(fpRenderName,
        Enum.RenderPriority.Camera.Value+2,hideOwnFirstPerson)

    local function hiddenTarget(owner,group,camera)
        if group~="players" and group~="bots" then return false end
        if not C.chams[group].walls or not camera then return false end
        local now=os.clock()
        local last=visibilityCache[owner]
        if last and now-last.time<0.16 then return last.hidden end
        local head=owner:FindFirstChild("Head")
        local target=head and head:IsA("BasePart") and head or
            (owner:FindFirstChild("HumanoidRootPart") or owner.PrimaryPart)
        if not target then return false end
        local ignored={camera}
        if LocalPlayer.Character then ignored[#ignored+1]=LocalPlayer.Character end
        local live=workspace:FindFirstChild("Live")
        local myLive=live and live:FindFirstChild(LocalPlayer.Name)
        if myLive and myLive~=owner then ignored[#ignored+1]=myLive end
        rayParams.FilterDescendantsInstances=ignored
        local dir=target.Position-camera.CFrame.Position
        local hit=dir.Magnitude>0.01 and workspace:Raycast(camera.CFrame.Position,dir,rayParams) or nil
        local isHidden=hit~=nil and not hit.Instance:IsDescendantOf(owner)
        visibilityCache[owner]={time=now,hidden=isHidden}
        return isHidden
    end
    local function render(dt)
        if not state.active then return end
        tickTime+=dt;scanTime+=dt;drawTime+=dt
        local fp=fpVisualNow
        local openMenu=menuVisible()
        if fp~=wasFirstPerson then
            wasFirstPerson=fp
            -- Only change visibility: never re-scan, delete ghosts or compile
            -- a new Drawing.Shader because the camera moved.
            for _,sets in pairs(groups) do
                for category,visual in pairs(sets) do
                    if category=="localBody" then
                        visual.highlight.Enabled=not fp
                    end
                end
            end
        end
        if scanTime>=1.1 then
            scanTime=0
            rescan()
        end
        if openMenu~=menuWasOpen then
            menuWasOpen=openMenu
            -- Shader overlays can stop compositing while the Roblox escape
            -- menu is open. Fall back to real translucent colours until closed.
            -- On resume, restore shaders if the pause menu lost their context,
            -- but never reload a shader merely due to a camera-mode switch.
            if not openMenu then
                local shouldReload=shaderRestorePending and os.clock()-lastShaderRestart>2
                shaderRestorePending=false
                if shouldReload then lastShaderRestart=os.clock() end
                for _,group in ipairs({"players","bots","localBody","viewmodel","gear"}) do
                    local entry=noctroEngines[group]
                    if entry and entry.engine and
                        (shouldReload or not entry.engine:IsShaderActive()) then
                        pcall(function()
                            entry.engine:_removeShader()
                            entry.engine:_createShader()
                        end)
                    end
                end
            end
        end
        if drawTime<0.045 then return end
        drawTime=0
        local camera=workspace.CurrentCamera
        local speed=math.max(0.05,C.chamAnimationSpeed or 1)
        local transparency=math.clamp(C.chamTransparency or 0.28,0,0.9)
        local hiddenGroups={}
        for owner,sets in pairs(groups) do
            for category,visual in pairs(sets) do
                local config=C.chams[category]
                local hidden=hiddenTarget(owner,category,camera)
                visual.highlight.Enabled=not (fp and category=="localBody")
                hiddenGroups[visual]=hidden
                local wave=math.sin(tickTime*speed*2.8+visual.phase)
                local visibleColor=config.primary
                local obscuredColor=(C.esp and C.esp.occludedChamColor) or Color3.fromRGB(255,73,89)
                local color=hidden and obscuredColor or visibleColor
                local highlight=visual.highlight
                highlight.DepthMode=(config.walls and Enum.HighlightDepthMode.AlwaysOnTop)
                    or Enum.HighlightDepthMode.Occluded
                local shaded=shaderReady(category)
                highlight.FillColor=shaded and colorKeys[category] or color
                highlight.OutlineColor=shaded and colorKeys[category]
                    or color:Lerp(Color3.new(1,1,1),0.19)
                -- Noctro HLSL detects the exact chroma key from screen pixels.
                -- An opaque Highlight fill is necessary while the shader is
                -- ready; translucent masks mix with the scene and fail its
                -- colour-distance test (appearing as flat glows, no patterns).
                -- When Drawing.Shader is absent, keep the textured-ghost fallback.
                highlight.FillTransparency=shaded and 0 or
                    math.clamp(transparency+0.55+wave*0.02,0.78,0.96)
                highlight.OutlineTransparency=shaded and 1 or (config.outlines and
                    math.clamp(transparency-0.35+wave*0.06,0.18,0.74) or 1)
            end
        end
        for part,entry in pairs(records) do
            if not part.Parent or not entry.replica.Parent then
                removePart(part)
            else
                local conf=C.chams[entry.group]
                if fp and entry.group=="localBody" then
                    entry.replica.Transparency=1
                    if entry.edge then entry.edge.Transparency=1 end
                    continue
                end
                local hidden=hiddenGroups[entry.visual]==true
                local pulse=math.sin(tickTime*speed*3.0+entry.phase)
                local visibleColor=conf.primary
                local color=hidden and ((C.esp and C.esp.occludedChamColor) or Color3.fromRGB(255,73,89))
                    or visibleColor:Lerp(conf.secondary,0.15+0.13*(pulse+1))
                local shaded=shaderReady(entry.group)
                entry.replica.Color=shaded and colorKeys[entry.group] or color
                -- Preserve the source material so MeshPart/SurfaceAppearance
                -- textures render instead of being covered by ForceField glow.
                entry.replica.Material=entry.originalMaterial or entry.replica.Material
                entry.replica.Transparency=math.clamp(transparency-0.025+pulse*0.025,0.02,0.92)
                if entry.edge then
                    entry.edge.Color3=shaded and colorKeys[entry.group] or color
                    entry.edge.Transparency=shaded and 1 or (conf.outlines and
                        math.clamp(transparency-0.06+0.07*pulse,0.48,0.93) or 1)
                end
            end
        end
    end
    listen(RunService.Heartbeat,render)
    syncShaders()
    local function clear()
        for group in pairs(noctroEngines) do stopShader(group) end
        pcall(function() RunService:UnbindFromRenderStep(fpRenderName) end)
        pcall(function() RunService:UnbindFromRenderStep(followRenderName) end)
        if localAdded then localAdded:Disconnect();localAdded=nil end
        if localRemoved then localRemoved:Disconnect();localRemoved=nil end
        if liveAdded then liveAdded:Disconnect();liveAdded=nil end
        if liveRemoved then liveRemoved:Disconnect();liveRemoved=nil end
        for part in pairs(records) do removePart(part) end
        restoreOwnVisibility()
        for owner,sets in pairs(groups) do
            for _,entry in pairs(sets) do entry.model:Destroy() end
            groups[owner]=nil
        end
        table.clear(visibilityCache)
        if rootFolder then rootFolder:Destroy() end
    end
    return {rescan=rescan,clear=clear}
end)()
local rescanChams=ghostSystem.rescan
local clearChams=ghostSystem.clear

-- World visuals: local lighting overrides with complete property restoration.
local Lighting = game:GetService("Lighting")
local WORLD_PROPERTIES = {
    "ClockTime", "Brightness", "GlobalShadows", "Ambient", "OutdoorAmbient",
    "FogStart", "FogEnd", "FogColor", "ExposureCompensation",
}
local worldOriginal = {}
for _, prop in ipairs(WORLD_PROPERTIES) do
    local ok, value = pcall(function() return Lighting[prop] end)
    if ok then worldOriginal[prop] = value end
end
local worldCC = Instance.new("ColorCorrectionEffect")
worldCC.Name = "LarpSenseWorldColorCorrection"
worldCC.Enabled = false
worldCC.Parent = Lighting
local worldBloom = Instance.new("BloomEffect")
worldBloom.Name = "LarpSenseWorldBloom"
worldBloom.Enabled = false
worldBloom.Intensity = 0.27
worldBloom.Size = 16
worldBloom.Threshold = 1.2
worldBloom.Parent = Lighting
local worldWeather, worldEmitter
local worldClock = 0

local function removeWeather()
    if worldWeather then worldWeather:Destroy() end
    worldWeather, worldEmitter = nil, nil
end

local function updateWeather()
    if not state.active or not C.world.enabled or C.world.weather == "Off" then
        removeWeather()
        return
    end
    if not worldWeather or not worldWeather.Parent then
        worldWeather = Instance.new("Part")
        worldWeather.Name = "LarpSenseLocalWeather"
        worldWeather.Size = Vector3.new(72, 1, 72)
        worldWeather.Anchored = true
        worldWeather.CanCollide = false
        worldWeather.CanTouch = false
        worldWeather.CanQuery = false
        worldWeather.CastShadow = false
        worldWeather.Transparency = 1
        worldWeather.Parent = workspace
        worldEmitter = Instance.new("ParticleEmitter")
        worldEmitter.Name = "WeatherParticles"
        worldEmitter.Texture = "rbxasset://textures/particles/particle_main.dds"
        worldEmitter.EmissionDirection = Enum.NormalId.Bottom
        worldEmitter.Enabled = true
        worldEmitter.Parent = worldWeather
    end
    if not worldEmitter then return end
    worldEmitter.Rate = math.clamp(C.world.weatherDensity, 5, 250)
    worldEmitter.Color = ColorSequence.new(C.world.weather == "Rain"
        and Color3.fromRGB(150, 180, 228) or Color3.fromRGB(240, 245, 255))
    worldEmitter.LightEmission = C.world.weather == "Snow" and 0.25 or 0.04
    worldEmitter.Lifetime = C.world.weather == "Rain" and NumberRange.new(0.8, 1.2)
        or NumberRange.new(4, 7)
    worldEmitter.Speed = C.world.weather == "Rain" and NumberRange.new(64, 92)
        or NumberRange.new(5, 12)
    worldEmitter.Acceleration = C.world.weather == "Rain" and Vector3.new(-2, -20, 0)
        or Vector3.new(2, -3, 1)
    worldEmitter.Size = C.world.weather == "Rain" and NumberSequence.new(0.13)
        or NumberSequence.new(0.42)
    worldEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(0.8, 0.25),
        NumberSequenceKeypoint.new(1, 1),
    })
    pcall(function()
        worldEmitter.Squash = C.world.weather == "Rain" and NumberSequence.new(-0.9)
            or NumberSequence.new(0)
    end)
end

local function restoreWorld()
    for prop, value in pairs(worldOriginal) do
        pcall(function() Lighting[prop] = value end)
    end
    worldCC.Enabled = false
    worldBloom.Enabled = false
    removeWeather()
end

local function applyWorld()
    if not state.active or not C.world.enabled then
        restoreWorld()
        return
    end
    local w = C.world
    Lighting.ClockTime = w.clockTime
    Lighting.Brightness = w.fullbright and math.max(3, w.brightness) or w.brightness
    Lighting.GlobalShadows = w.fullbright and false or worldOriginal.GlobalShadows
    Lighting.Ambient = w.fullbright and Color3.new(1, 1, 1) or w.ambient
    Lighting.OutdoorAmbient = w.fullbright and Color3.new(1, 1, 1) or w.outdoorAmbient
    Lighting.FogStart = w.fog and 0 or 0
    Lighting.FogEnd = w.fog and math.max(10, w.fogEnd) or 1000000
    Lighting.FogColor = w.fogColor
    Lighting.ExposureCompensation = 0
    worldCC.Saturation = w.saturation
    worldCC.Contrast = w.contrast
    worldCC.Enabled = true
    worldBloom.Enabled = w.bloom
    updateWeather()
end

listen(RunService.Heartbeat, function(dt)
    if not state.active or not C.world.enabled then return end
    worldClock += dt
    if worldClock >= 0.25 then
        worldClock = 0
        -- Periodically reassert local lighting in games with dynamic cycles.
        applyWorld()
    end
    if worldWeather and worldWeather.Parent and workspace.CurrentCamera then
        worldWeather.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position + Vector3.new(0, 18, 0))
    end
end)

-- Anti Aim: physics-based yaw movement with selectable spin/jitter modes.
-- Does not alter HumanoidRootPart position or set its CFrame.
local spinRoot, spinForce
local function stopSpin()
    if spinForce then
        pcall(function() spinForce:Destroy() end)
    end
    spinRoot, spinForce = nil, nil
end

local function syncSpin()
    if not state.active or not C.spin.enabled
        or (C.spin.pauseFirstPerson and firstPersonForVisuals()) then
        stopSpin()
        return
    end
    local char = healthy()
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not root or not root:IsA("BasePart") or hum.Sit or root.Anchored then
        stopSpin()
        return
    end

    local speed = C.spin.speed
    if not finite(speed) then
        -- Never pass invalid slider output into physics.
        stopSpin()
        return
    end
    speed = math.clamp(speed, 0, 100)
    local mode=C.spin.mode
    local now=os.clock()
    if mode=="Yaw Jitter" then
        speed=(math.floor(now*math.clamp(C.spin.jitterRate,1,25))%2==0 and 1 or -1)*C.spin.jitterStrength
    elseif mode=="Sway" then
        speed=math.sin(now*math.clamp(C.spin.jitterRate,1,25)*0.65)*C.spin.jitterStrength
    elseif mode=="Random" then
        if now>=(C.spin.nextJitterAt or 0) then
            C.spin.nextJitterAt=now+1/math.clamp(C.spin.jitterRate,1,25)
            C.spin.randomYaw=(math.random()*2-1)*C.spin.jitterStrength
        end
        speed=C.spin.randomYaw or 0
    end
    if spinRoot ~= root or not spinForce or spinForce.Parent ~= root then
        stopSpin()
        -- Clear only our prior spinning force.
        for _, child in ipairs(root:GetChildren()) do
            if child.Name == "Spinning" and child:IsA("BodyAngularVelocity") then
                child:Destroy()
            end
        end
        local force = Instance.new("BodyAngularVelocity")
        force.Name = "Spinning"
        force.MaxTorque = Vector3.new(0, math.huge, 0)
        force.AngularVelocity = Vector3.new(0, speed, 0)
        force.Parent = root
        spinRoot, spinForce = root, force
    elseif spinForce.AngularVelocity.Y ~= speed then
        spinForce.AngularVelocity = Vector3.new(0, speed, 0)
    end
end
listen(RunService.Heartbeat, syncSpin)

-- Flight removed. No local movement forces or flight heartbeat.


-- LarpSense native pages and named MultiSections (not Sfix tab adapters).
-- Combat keeps Silent Aim in one panel and all weapon controls in another.
-- Hit log: observe the actual game HitConfirm event. Never fire it or claim
-- that a client-side signal proves a server-validated hit.
local hitHistory = {}
local hitGui = Instance.new("ScreenGui")
hitGui.Name = "LarpSenseCombatHitLogs"
hitGui.IgnoreGuiInset = true
hitGui.ResetOnSpawn = false
hitGui.DisplayOrder = 5
local oldLogGui = playerGui:FindFirstChild(hitGui.Name)
if oldLogGui then oldLogGui:Destroy() end
hitGui.Parent = playerGui
local hitStack = Instance.new("Frame")
hitStack.Name = "RecentHits"
hitStack.AnchorPoint = Vector2.new(1, 0)
hitStack.Position = UDim2.new(1, -18, 0, 105)
hitStack.Size = UDim2.fromOffset(280, 185)
hitStack.BackgroundTransparency = 1
hitStack.Parent = hitGui
local stackLayout = Instance.new("UIListLayout")
stackLayout.SortOrder = Enum.SortOrder.LayoutOrder
stackLayout.Padding = UDim.new(0, 4)
stackLayout.Parent = hitStack
local visibleHitLabels = {}
local function hitName(v)
    if typeof(v) == "Instance" then return v.Name end
    if type(v) == "string" then return v end
    return "Unknown"
end
local function onHitConfirm(data)
    if not state.active or type(data) ~= "table" then return end
    local victim = hitName(data.victim or data.victimModel)
    local zone = tostring(data.zone or data.part or (data.headshot and "Head") or "Hit")
    local damage = tonumber(data.damage)
    local headshot = data.headshot == true
    local killed = data.kill == true
    local knocked = data.knock == true
    local suffix = killed and " | KILL" or (knocked and " | KNOCK" or "")
    local damageText = finite(damage) and string.format("%.0f dmg", damage) or "hit"
    local msg = string.format("%s  |  %s  |  %s%s", victim, zone, damageText, suffix)
    state.hits += 1
    if killed then state.kills += 1 end
    local item = {time = os.date("!%H:%M:%S"), victim = victim, zone = zone,
        damage = finite(damage) and damage or nil, headshot = headshot,
        kill = killed, knock = knocked}
    table.insert(hitHistory, item)
    if #hitHistory > 100 then table.remove(hitHistory, 1) end
    if C.hitlogs.console then print("[HitConfirm] " .. msg) end
    if not C.hitlogs.enabled then return end

    local toast = Instance.new("Frame")
    toast.Name = "Hit"
    toast.Size = UDim2.new(1, 0, 0, 29)
    toast.BackgroundColor3 = Color3.fromRGB(19, 19, 26)
    toast.BackgroundTransparency = 0.16
    toast.BorderSizePixel = 0
    toast.LayoutOrder = -state.hits
    toast.Parent = hitStack
    local accent = Instance.new("Frame")
    accent.BackgroundColor3 = killed and Color3.fromRGB(112, 235, 161)
        or (headshot and Color3.fromRGB(254, 195, 105) or Color3.fromRGB(155, 112, 255))
    accent.BorderSizePixel = 0
    accent.Size = UDim2.new(0, 3, 1, 0)
    accent.Parent = toast
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -14, 1, 0)
    label.Position = UDim2.fromOffset(10, 0)
    label.BackgroundTransparency = 1
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextColor3 = Color3.fromRGB(238, 238, 244)
    label.Font = Enum.Font.Code
    label.TextSize = 12
    label.TextTruncate = Enum.TextTruncate.AtEnd
    label.Text = msg
    label.Parent = toast
    table.insert(visibleHitLabels, toast)
    while #visibleHitLabels > 5 do
        local oldest = table.remove(visibleHitLabels, 1)
        if oldest then oldest:Destroy() end
    end
    task.delay(3.3, function()
        if not state.active or not toast.Parent then return end
        TweenService:Create(toast, TweenInfo.new(0.22), {BackgroundTransparency = 1}):Play()
        TweenService:Create(label, TweenInfo.new(0.22), {TextTransparency = 1}):Play()
        TweenService:Create(accent, TweenInfo.new(0.22), {BackgroundTransparency = 1}):Play()
        task.delay(0.25, function()
            local i = table.find(visibleHitLabels, toast)
            if i then table.remove(visibleHitLabels, i) end
            if toast.Parent then toast:Destroy() end
        end)
    end)
end
local remotes = ReplicatedStorage:FindFirstChild("RELOCATED_MODULES")
remotes = remotes and remotes:FindFirstChild("Utilities")
remotes = remotes and remotes:FindFirstChild("Net")
remotes = remotes and remotes:FindFirstChild("Remotes")
local hitConfirm = remotes and remotes:FindFirstChild("HitConfirm")
if hitConfirm and hitConfirm:IsA("RemoteEvent") then
    listen(hitConfirm.OnClientEvent, onHitConfirm)
else
    warn("[LarpSense Combat] HitConfirm remote not found; hit logs will be empty")
end

-- LarpSense native pages + sections. No LarpSense adapters or toggle inversion.
local combatPage = Window:Page({Name="Combat"})
local combatTabs = combatPage:MultiSection({Name="Combat Modes", Side=1,
    Sections={"Silent Aim", "Ragebot"}})
local aimSection, rageSection = combatTabs.Sections[1], combatTabs.Sections[2]
local weaponSection = combatPage:Section({Name="Weapon", Side=2})
local targetSection = combatPage:Section({Name="Targeting", Side=2})
local hitSection = combatPage:Section({Name="Hit Logs", Side=2})

local function colorControl(section, name, flag, initial, callback)
    return section:Colorpicker({Name=name, Flag=flag, Default=initial, Callback=callback})
end
local function toggleControl(section, name, flag, initial, callback)
    return section:Toggle({Name=name, Flag=flag, Default=initial, Callback=callback})
end
local function sliderControl(section, name, flag, low, high, initial, suffix, callback, decimals)
    local step=(decimals == 1) and 0.1 or 1
    local default=finite(initial) and math.clamp(initial,low,high) or low
    return section:Slider({Name=name, Flag=flag, Min=low, Max=high, Default=default,
        Step=step, Suffix=suffix or "", Callback=function(value)
            if finite(value) and callback then callback(math.clamp(value,low,high)) end
        end})
end
local function dropdownControl(section, name, flag, choices, initial, callback, multi)
    return section:Dropdown({Name=name, Flag=flag, Items=choices, Default=initial,
        Multi=multi==true, Callback=callback})
end

toggleControl(aimSection,"Silent Aim","combat.silentAim",C.combat.silentAim,
    function(v)
        C.combat.silentAim=v
        if not v then viewLook.lookAt=nil; viewLook.expiresAt=0 end
    end)
toggleControl(aimSection,"View Look Sync","combat.lookSync",C.combat.lookSync,
    function(v)
        C.combat.lookSync=v
        viewLook.enabled=v
        if not v and not C.combat.cameraSync then
            viewLook.lookAt=nil; viewLook.expiresAt=0
        end
    end)
toggleControl(aimSection,"Actual Camera Sync","combat.cameraSync",C.combat.cameraSync,
    function(v)
        C.combat.cameraSync=v
        viewLook.cameraEnabled=v
        if not v and not C.combat.lookSync then
            viewLook.lookAt=nil; viewLook.expiresAt=0
        end
    end)
sliderControl(aimSection,"Camera Smoothness","combat.cameraSmoothness",2,45,C.combat.cameraSmoothness,"",
    function(v) C.combat.cameraSmoothness=v end)
sliderControl(aimSection,"Hit Chance","combat.hitChance",0,100,C.combat.hitChance,"%",
    function(v) C.combat.hitChance=v end)
sliderControl(aimSection,"Aim Point Spread","combat.aimPointSpread",0,100,C.combat.aimPointSpread,"%",
    function(v) C.combat.aimPointSpread=v end)
sliderControl(aimSection,"Prediction Variation","combat.predictionVariation",0,30,C.combat.predictionVariation,"%",
    function(v) C.combat.predictionVariation=v end)
aimSection:Label({Name="Hit Parts priority is stable; aim points vary within the selected part."})
dropdownControl(aimSection,"Hit Parts","combat.hitParts",
    {"Head","Torso","UpperTorso","LowerTorso","Left Arm","Right Arm","LeftUpperArm","RightUpperArm","HumanoidRootPart"},C.combat.hitParts,
    function(v) if type(v)=="table" then C.combat.hitParts=table.clone(v) end end,true)
sliderControl(aimSection,"FOV","combat.fov",20,600,C.combat.fov," px",
    function(v) C.combat.fov=v; state.fovEffective=v end)
toggleControl(aimSection,"Prediction","combat.prediction",C.combat.prediction,
    function(v) C.combat.prediction=v end)
toggleControl(aimSection,"FOV Circle","view.circle",C.view.circle,
    function(v) C.view.circle=v end)
colorControl(aimSection,"Circle Color","view.circleColor",C.view.circleColor,
    function(v) C.view.circleColor=v end)

toggleControl(rageSection,"Ragebot","rage.enabled",C.rage.enabled,
    function(v) C.rage.enabled=v; if not v then releaseRageInput() end end)
toggleControl(rageSection,"Auto Fire","rage.autoFire",C.rage.autoFire,
    function(v) C.rage.autoFire=v; if not v then releaseRageInput() end end)
sliderControl(rageSection,"Rage FOV","rage.fov",20,600,C.rage.fov," px",
    function(v) C.rage.fov=v end)
sliderControl(rageSection,"Fire Delay","rage.fireDelay",70,350,C.rage.fireDelay," ms",
    function(v) C.rage.fireDelay=v end)
local rageStatusLabel=rageSection:Label({Name="Auto Fire: waiting"})
local rageStatusClock=0
listen(RunService.Heartbeat,function(dt)
    rageStatusClock=(rageStatusClock or 0)+dt
    if rageStatusClock<0.5 then return end
    rageStatusClock=0
    if rageStatusLabel then rageStatusLabel:SetText("Auto Fire: "..tostring(state.rageAutoStatus or "idle").." | shots "..tostring(state.weaponFires or 0)) end
end)
rageSection:Label({Name="Requires executor input support. Shots counter shows actual WeaponFire packets."})

for _,spec in ipairs({
    {"No Recoil","combat.noRecoil","noRecoil"},
    {"No Spread","combat.noSpread","noSpread"},
}) do
    toggleControl(weaponSection,spec[1],spec[2],C.combat[spec[3]],
        function(v) C.combat[spec[3]]=v end)
end
for _,spec in ipairs({
    {"Players","target.players","players"},
    {"Bots","target.bots","bots"},
    {"Team Check","target.teamCheck","teamCheck"},
    {"Wall Check","target.wallCheck","wallCheck"},
}) do
    toggleControl(targetSection,spec[1],spec[2],C.target[spec[3]],
        function(v) C.target[spec[3]]=v end)
end
toggleControl(targetSection,"TPP ADS Only","third.rightMouse",C.third.rightMouse,
    function(v) C.third.rightMouse=v end)

toggleControl(hitSection,"On-screen Hit Logs","hitlogs.enabled",C.hitlogs.enabled,
    function(v) C.hitlogs.enabled=v end)
toggleControl(hitSection,"Console Hit Logs","hitlogs.console",C.hitlogs.console,
    function(v) C.hitlogs.console=v end)
hitSection:Button({Name="Clear Hit History",Callback=function()
    table.clear(hitHistory)
    for _,toast in ipairs(visibleHitLabels) do if toast then toast:Destroy() end end
    table.clear(visibleHitLabels)
end})

local visualPage=Window:Page({Name="Visuals"})
local chamsSection=visualPage:Section({Name="Character Chams",Side=2})
local miscPage=Window:Page({Name="Misc"})
local tracerSection=miscPage:Section({Name="Bullet Tracers",Side=1})
local worldSection=miscPage:Section({Name="World Visuals",Side=2})
-- Short-lived UI locals inside block keep main chunk below Luau's local register limit.
do
    local antiAimSection=miscPage:Section({Name="Anti Aim",Side=1})
    toggleControl(antiAimSection,"Enabled","spin.enabled",C.spin.enabled,
        function(v) C.spin.enabled=v; if v then syncSpin() else stopSpin() end end)
    dropdownControl(antiAimSection,"Yaw Mode","spin.mode",{"Spin","Yaw Jitter","Sway","Random"},C.spin.mode,
        function(v) C.spin.mode=v; syncSpin() end)
    sliderControl(antiAimSection,"Spin Speed","spin.speed",1,100,C.spin.speed," rad/s",
        function(v) C.spin.speed=v; syncSpin() end)
    sliderControl(antiAimSection,"Jitter Strength","spin.jitterStrength",1,100,C.spin.jitterStrength," rad/s",
        function(v) C.spin.jitterStrength=v end)
    sliderControl(antiAimSection,"Jitter Rate","spin.jitterRate",1,25,C.spin.jitterRate," Hz",
        function(v) C.spin.jitterRate=v end)
    toggleControl(antiAimSection,"Pause in First Person","spin.pauseFirstPerson",C.spin.pauseFirstPerson,
        function(v) C.spin.pauseFirstPerson=v; syncSpin() end)
    local effectsSection=miscPage:Section({Name="Cham Effects",Side=2})
    sliderControl(effectsSection,"Animation Speed","chams.animationSpeed",0.1,4,C.chamAnimationSpeed," x",
        function(v) C.chamAnimationSpeed=v end,1)
    sliderControl(effectsSection,"Transparency","chams.transparency",0,90,C.chamTransparency*100,"%",
        function(v) C.chamTransparency=v/100; if C.esp then C.esp.chamOpacity=v/100 end end)
    effectsSection:Label({Name="Texture-preserving chams; equipped gear stays visible in first person."})
end

toggleControl(tracerSection,"Bullet Tracers","tracer.enabled",C.tracer.enabled,
    function(v) C.tracer.enabled=v end)
colorControl(tracerSection,"Tracer Color","tracer.color",C.tracer.color,
    function(v)
        C.tracer.color=v
        for _,t in ipairs(activeTracers) do updateTracerLook(t) end
    end)
dropdownControl(tracerSection,"Style","tracer.style",{"Plain","Beam","Lightning","Trail","Zigzag","Heartrate","Chain","Glitch","Swirl"},C.tracer.style,
    function(v)
        C.tracer.style=v
        for _,t in ipairs(activeTracers) do updateTracerLook(t) end
    end)
sliderControl(tracerSection,"Width","tracer.width",1,40,8," /100",function(v) C.tracer.width=v/100 end)
sliderControl(tracerSection,"Lifetime","tracer.life",1,20,6," /10s",function(v) C.tracer.life=v/10 end)
sliderControl(tracerSection,"Fade Time","tracer.fade",1,15,3," /10s",function(v) C.tracer.fade=v/10 end)
toggleControl(tracerSection,"Expand on Fade","tracer.expand",C.tracer.expand,function(v) C.tracer.expand=v end)
tracerSection:Label({Name="Rivals Beam tracers. Starts at the muzzle; matches projectile segments when available."})

local groupMap={Players="players",Bots="bots",["Self"]="localBody",FPHands="viewmodel",Gear="gear"}
local groupNames={"Players","Bots","Self","FPHands","Gear"}
local currentGroup="players"
local changingGroup=false
local chamControls={}
local function currentCham() return C.chams[currentGroup] end
local function groupCallback(fn)
    return function(value)
        if not changingGroup then fn(currentCham(), value) end
    end
end
local function refreshChamUI()
    local conf=currentCham()
    changingGroup=true
    for _,key in ipairs({"enabled","walls","outlines","style"}) do
        chamControls[key]:Set(conf[key],true)
    end
    for _,key in ipairs({"primary","secondary","outline"}) do
        chamControls[key]:Set(conf[key],true)
    end
    changingGroup=false
end
dropdownControl(chamsSection,"Category","chams.category",groupNames,"Players",
    function(name)
        currentGroup=groupMap[name] or "players"
        if chamControls.style then refreshChamUI() end
    end)
chamControls.enabled=toggleControl(chamsSection,"Enabled","chams.current.enabled",currentCham().enabled,
    groupCallback(function(conf,v) conf.enabled=v; rescanChams() end))
chamControls.style=dropdownControl(chamsSection,"Noctro Shader","chams.current.style",
    {"Flow","Galaxy","Plasma","Aurora","Lava","Matrix","Grid","Vapor"},currentCham().style,
    groupCallback(function(conf,v) conf.style=v end))
chamControls.outlines=toggleControl(chamsSection,"Outline","chams.current.outlines",currentCham().outlines,
    groupCallback(function(conf,v) conf.outlines=v end))
chamControls.walls=toggleControl(chamsSection,"Through Walls","chams.current.walls",currentCham().walls,
    groupCallback(function(conf,v) conf.walls=v end))
chamControls.primary=colorControl(chamsSection,"Primary","chams.current.primary",currentCham().primary,
    groupCallback(function(conf,v) conf.primary=v end))
chamControls.secondary=colorControl(chamsSection,"Secondary","chams.current.secondary",currentCham().secondary,
    groupCallback(function(conf,v) conf.secondary=v end))
chamControls.outline=colorControl(chamsSection,"Outline Color","chams.current.outline",currentCham().outline,
    groupCallback(function(conf,v) conf.outline=v end))
refreshChamUI()
chamsSection:Label({Name="Shaders stay loaded between camera modes. No auto-enabled bot chams."})
chamsSection:Label({Name="Gear replicas stay visible in first person; original Tool handles remain functional."})

-- World controls, using the real LarpSense control types.
toggleControl(worldSection,"World Visuals","world.enabled",C.world.enabled,
    function(v) C.world.enabled=v; applyWorld() end)
toggleControl(worldSection,"Fullbright","world.fullbright",C.world.fullbright,
    function(v) C.world.fullbright=v; if C.world.enabled then applyWorld() end end)
sliderControl(worldSection,"Time of Day","world.clockTime",0,24,C.world.clockTime," h",
    function(v) C.world.clockTime=v; if C.world.enabled then applyWorld() end end,1)
sliderControl(worldSection,"Brightness","world.brightness",0,8,C.world.brightness,"",
    function(v) C.world.brightness=v; if C.world.enabled then applyWorld() end end,1)
colorControl(worldSection,"Ambient","world.ambient",C.world.ambient,
    function(v) C.world.ambient=v; if C.world.enabled then applyWorld() end end)
colorControl(worldSection,"Outdoor Ambient","world.outdoorAmbient",C.world.outdoorAmbient,
    function(v) C.world.outdoorAmbient=v; if C.world.enabled then applyWorld() end end)
toggleControl(worldSection,"Fog","world.fog",C.world.fog,
    function(v) C.world.fog=v; if C.world.enabled then applyWorld() end end)
sliderControl(worldSection,"Fog Distance","world.fogEnd",30,2000,C.world.fogEnd," studs",
    function(v) C.world.fogEnd=v; if C.world.enabled then applyWorld() end end)
colorControl(worldSection,"Fog Color","world.fogColor",C.world.fogColor,
    function(v) C.world.fogColor=v; if C.world.enabled then applyWorld() end end)
sliderControl(worldSection,"Saturation","world.saturation",-100,100,C.world.saturation*100,"%",
    function(v) C.world.saturation=v/100; if C.world.enabled then applyWorld() end end)
sliderControl(worldSection,"Contrast","world.contrast",-100,100,C.world.contrast*100,"%",
    function(v) C.world.contrast=v/100; if C.world.enabled then applyWorld() end end)
toggleControl(worldSection,"Bloom","world.bloom",C.world.bloom,
    function(v) C.world.bloom=v; if C.world.enabled then applyWorld() end end)
dropdownControl(worldSection,"Weather","world.weather",{"Off","Rain","Snow"},C.world.weather,
    function(v) C.world.weather=v; updateWeather() end)
sliderControl(worldSection,"Weather Density","world.weatherDensity",5,250,C.world.weatherDensity," /s",
    function(v) C.world.weatherDensity=v; updateWeather() end)

-- ESP port: screen-space boxes, health bars and chams from the uploaded ESP
-- visual design; targets are Models in workspace.Live, never Player.Character.
C.esp = {
    players = {enabled = true, box = true, fill = false, corners = true,
        name = true, health = true, distance = true, weapon = false, chams = false,
        color = Color3.fromRGB(216,126,157), fillColor=Color3.fromRGB(216,126,157)},
    bots = {enabled = true, box = true, fill = false, corners = true,
        name = true, health = true, distance = true, weapon = false, chams = false,
        color = Color3.fromRGB(253,190,94), fillColor=Color3.fromRGB(253,190,94)},
    maxDistance = 1600,
    updateRate = 30,
    visibleChamColor = Color3.fromRGB(55,242,244),
    occludedChamColor = Color3.fromRGB(255,74,89),
    chamOpacity = C.chamTransparency,
}
local espPage = visualPage
local espTabs=espPage:MultiSection({Name="Targets",Side=1,Sections={"Players","Bots"}})
local espShared=espPage:Section({Name="Appearance",Side=2})
local espFolder=Instance.new("ScreenGui")
espFolder.Name="LarpSenseLiveESP"
espFolder.IgnoreGuiInset=true
espFolder.ResetOnSpawn=false
espFolder.DisplayOrder=900
espFolder.Parent=playerGui
local espObjects={}
local espActive=true
local function espPart(parent,class,name,props)
    local obj=Instance.new(class)
    obj.Name=name
    for key,value in pairs(props) do obj[key]=value end
    obj.Parent=parent
    return obj
end
local function espEntry(model)
    local box=espPart(espFolder,"Frame","ESP_"..model.Name,{
        BackgroundTransparency=1,BorderSizePixel=0,Visible=false,Size=UDim2.fromOffset(80,160)})
    local boxStroke=espPart(box,"UIStroke","BoxBorder",{
        Thickness=1.2,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
        Color=Color3.fromRGB(216,126,157)})
    local fill=espPart(box,"Frame","Fill",{BorderSizePixel=0,BackgroundTransparency=0.86,
        Size=UDim2.fromScale(1,1),ZIndex=0})
    local glow=espPart(box,"UIStroke","Glow",{Thickness=4,
        Transparency=0.90,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
    local name=espPart(box,"TextLabel","Name",{
        BackgroundTransparency=1,Font=Enum.Font.Code,TextSize=13,
        TextColor3=Color3.new(1,1,1),TextStrokeColor3=Color3.new(0,0,0),
        TextStrokeTransparency=0.35,TextXAlignment=Enum.TextXAlignment.Center,
        Position=UDim2.new(0,-35,0,-23),Size=UDim2.new(1,70,0,18)})
    local distance=espPart(box,"TextLabel","Distance",{
        BackgroundTransparency=1,Font=Enum.Font.Code,TextSize=12,
        TextColor3=Color3.new(1,1,1),TextStrokeTransparency=0.32,
        Position=UDim2.new(0,-25,1,6),Size=UDim2.new(1,50,0,15)})
    local weapon=espPart(box,"TextLabel","Weapon",{
        BackgroundTransparency=1,Font=Enum.Font.Code,TextSize=11,
        TextColor3=Color3.fromRGB(215,215,222),TextStrokeTransparency=0.35,
        Position=UDim2.new(0,-25,1,22),Size=UDim2.new(1,50,0,13)})
    local healthBG=espPart(box,"Frame","HealthBorder",{
        BorderSizePixel=0,BackgroundColor3=Color3.fromRGB(7,9,13),
        Position=UDim2.new(0,-7,0,0),Size=UDim2.new(0,4,1,0)})
    local healthFill=espPart(healthBG,"Frame","HealthFill",{
        BorderSizePixel=0,BackgroundColor3=Color3.fromRGB(74,235,90),
        AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),
        Size=UDim2.fromScale(1,1)})
    local healthText=espPart(box,"TextLabel","HealthText",{
        BackgroundTransparency=1,Font=Enum.Font.Code,TextSize=10,
        TextColor3=Color3.new(1,1,1),TextStrokeTransparency=0.15,
        Position=UDim2.fromOffset(-36,0),Size=UDim2.fromOffset(27,13)})
    local corners={}
    for i=1,8 do
        corners[i]=espPart(box,"Frame","Corner"..i,{
            BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,
            Visible=false,ZIndex=3})
    end
    return {box=box,stroke=boxStroke,glow=glow,fill=fill,name=name,distance=distance,
        weapon=weapon,healthBG=healthBG,healthFill=healthFill,healthText=healthText,
        corners=corners}
end
local function removeESP(model)
    local e=espObjects[model]
    if not e then return end
    if e.box then e.box:Destroy() end
    espObjects[model]=nil
end
local espScanClock=0
local espPlayerCount,espBotCount=0,0
local function scanLiveESP()
    local live=workspace:FindFirstChild("Live")
    local seen={}
    espPlayerCount,espBotCount=0,0
    if live then
        local count=0
        for _,model in ipairs(live:GetChildren()) do
            if model:IsA("Model") and model:FindFirstChildOfClass("Humanoid")
                and model.Name~=LocalPlayer.Name and model~=LocalPlayer.Character then
                count += 1
                if count>140 then break end
                seen[model]=true
                if playerForLiveModel(model) then espPlayerCount+=1 else espBotCount+=1 end
                if not espObjects[model] then espObjects[model]=espEntry(model) end
            end
        end
    end
    for model in pairs(espObjects) do
        if not seen[model] or not model.Parent then removeESP(model) end
    end
end
local function espBounds(model,camera)
    local root=model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
    if not root or not root:IsA("BasePart") then return nil end
    local center,visible=camera:WorldToViewportPoint(root.Position)
    if not visible or center.Z<=0 then return nil end
    local minX,minY,maxX,maxY=math.huge,math.huge,-math.huge,-math.huge
    local valid=0
    for _,part in ipairs(model:GetChildren()) do
        if part:IsA("BasePart") and part.Name~="HumanoidRootPart"
            and part.Transparency<0.99 and valid<24 then
            valid+=1
            local half=part.Size*0.5
            for xi=-1,1,2 do for yi=-1,1,2 do for zi=-1,1,2 do
                local v=camera:WorldToViewportPoint(part.CFrame*Vector3.new(half.X*xi,half.Y*yi,half.Z*zi))
                if v.Z>0 then
                    minX,minY=math.min(minX,v.X),math.min(minY,v.Y)
                    maxX,maxY=math.max(maxX,v.X),math.max(maxY,v.Y)
                end
            end end end
        end
    end
    if valid==0 or minX==math.huge then
        local ratio=math.clamp(230 / center.Z,8,130)
        minX,maxX=center.X-ratio,center.X+ratio
        minY,maxY=center.Y-ratio*2,center.Y+ratio*2
    end
    local w,h=maxX-minX,maxY-minY
    if w<3 or h<5 or w>camera.ViewportSize.X*1.6 or h>camera.ViewportSize.Y*1.6 then return nil end
    return minX,minY,w,h,root
end
local function drawCorners(e,w,h,c)
    local lw,lh=math.max(5,w*0.3),math.max(5,h*0.2)
    local corners=e.corners
    local rects={
        {0,0,lw,1.5},{0,0,1.5,lh},
        {w-lw,0,lw,1.5},{w-1.5,0,1.5,lh},
        {0,h-1.5,lw,1.5},{0,h-lh,1.5,lh},
        {w-lw,h-1.5,lw,1.5},{w-1.5,h-lh,1.5,lh},
    }
    for i,rect in ipairs(rects) do
        local v=corners[i]
        v.Visible=true
        v.Position=UDim2.fromOffset(rect[1],rect[2])
        v.Size=UDim2.fromOffset(rect[3],rect[4])
        v.BackgroundColor3=c
    end
end
-- Occlusion coloring is handled by ghostSystem on the ghost model itself.
local espFrameClock=0
listen(RunService.RenderStepped,function(dt)
    if not state.active then return end
    espScanClock+=dt
    if espScanClock>=0.6 then espScanClock=0;scanLiveESP() end
    espFrameClock+=dt
    if espFrameClock<1/math.max(10,C.esp.updateRate) then return end
    espFrameClock=0
    local camera=workspace.CurrentCamera
    if not camera then return end
    for model,e in pairs(espObjects) do
        local isPlayer=playerForLiveModel(model)~=nil
        local cfg=isPlayer and C.esp.players or C.esp.bots
        local hum=model:FindFirstChildOfClass("Humanoid")
        local x,y,w,h,root=espBounds(model,camera)
        local distance=root and (camera.CFrame.Position-root.Position).Magnitude or math.huge
        local show=cfg.enabled and hum and hum.Health>0 and model:GetAttribute("Eliminated")~=true
            and x and distance<=C.esp.maxDistance
        e.box.Visible=show and true or false
        if show then
            local c=cfg.color
            e.box.Position=UDim2.fromOffset(x,y)
            e.box.Size=UDim2.fromOffset(w,h)
            e.stroke.Enabled=cfg.box and not cfg.corners
            e.stroke.Color=c
            e.glow.Enabled=cfg.box and not cfg.corners
            e.glow.Color=c
            e.fill.Visible=cfg.fill
            e.fill.BackgroundColor3=cfg.fillColor
            e.name.Visible=cfg.name
            e.name.Text=model.Name .. (isPlayer and "" or " [BOT]")
            e.distance.Visible=cfg.distance
            e.distance.Text=string.format("%d st",math.floor(distance))
            e.healthBG.Visible=cfg.health
            e.healthText.Visible=cfg.health and hum.Health<hum.MaxHealth
            local ratio=math.clamp(hum.Health/math.max(hum.MaxHealth,1),0,1)
            e.healthFill.Size=UDim2.fromScale(1,ratio)
            e.healthFill.BackgroundColor3=Color3.fromRGB(252,71,77):Lerp(Color3.fromRGB(131,245,78),ratio)
            e.healthText.Text=tostring(math.floor(hum.Health))
            e.healthText.Position=UDim2.fromOffset(-36,h*(1-ratio)-7)
            e.weapon.Visible=cfg.weapon
            if cfg.weapon then
                local tool=model:FindFirstChildOfClass("Tool")
                e.weapon.Text=tool and tool.Name or tostring(model:GetAttribute("WeaponId") or "")
            end
            for _,f in ipairs(e.corners) do f.Visible=false end
            if cfg.box and cfg.corners then drawCorners(e,w,h,c) end
        end
    end
end)
scanLiveESP()
for _,spec in ipairs({
    {"Players","players"},{"Bots","bots"}
}) do
    local sec=espTabs.Sections[spec[1]=="Players" and 1 or 2]
    local cfg=C.esp[spec[2]]
    for _,param in ipairs({
        {"Enabled","enabled"},{"Bounding Box","box"},
        {"Box Fill","fill"},{"Name","name"},{"Health Bar","health"},
        {"Distance","distance"},{"Weapon","weapon"}
    }) do
        local key=param[2]
        toggleControl(sec,param[1],"esp."..spec[2].."."..key,cfg[key],function(v) cfg[key]=v end)
    end
    dropdownControl(sec,"Box Style","esp."..spec[2]..".boxStyle",{"Corner","Full"},cfg.corners and "Corner" or "Full",
        function(v) cfg.corners=(v=="Corner") end)
    colorControl(sec,"Box Color","esp."..spec[2]..".color",cfg.color,function(v) cfg.color=v end)
    colorControl(sec,"Fill Color","esp."..spec[2]..".fillColor",cfg.fillColor,function(v) cfg.fillColor=v end)
end
colorControl(espShared,"Behind Wall Chams","esp.occludedChamColor",C.esp.occludedChamColor,
    function(v) C.esp.occludedChamColor=v end)
sliderControl(espShared,"Max Distance","esp.maxDistance",100,3000,C.esp.maxDistance," st",
    function(v) C.esp.maxDistance=v end)
sliderControl(espShared,"Refresh Rate","esp.updateRate",10,60,C.esp.updateRate," Hz",
    function(v) C.esp.updateRate=v end)
espShared:Label({Name="Players = current Players roster names found in workspace.Live. All other living models = bots."})
local espCountLabel=espShared:Label({Name="Scanning live models..."})
local espCountUpdateClock=0
listen(RunService.Heartbeat,function(dt)
    espCountUpdateClock=(espCountUpdateClock or 0)+dt
    if espCountUpdateClock < 0.65 then return end
    espCountUpdateClock=0
    if state.active then
        espCountLabel:SetText(string.format("Live: %d players / %d bots",espPlayerCount,espBotCount))
    end
end)


-- Own the full Spotify subsystem in a separate local-register frame.
-- In Luau a single function/chunk is limited to 200 locals. The V18 script
-- exhausted those registers when the HUD and lyric state was added at top level.
local function setupSpotify()
-- Spotify HUD + world lyrics: ported faithfully from user-provided Larpsense-Visuals-v8.
-- Source uses a local bridge; no Spotify credentials are present here.
local HttpService=game:GetService("HttpService")
local requestFn=(syn and syn.request) or request or http_request
C.spotify={
    enabled=true, hud=true, lyrics=true, lyricMode="Line", waves=true, progress=true, offset=0,
    gain=2.2, sky=false, skyAnchor="Per line", skyRadius=25,
    skyDistance=35, skyHeight=18, skySize=24, fade=0.4,
    skyColor=Color3.fromRGB(235,228,228), accent=Color3.fromRGB(181,32,55), skyStyle="Neon",
}
local spotifyData,spotifyReceivedAt,spotifyStatus=nil,0,"Not connected"
local spectrum,spectrumAvailable={},false
local spotifyControlsBusy,spotifyControlMessage,spotifyMessageUntil=false,"",0
local spotifyFiles={}
-- A live UI accent frame is recolored by LarpSense when the user changes themes.
local function currentMenuAccent()
    local node=Window.Gui and Window.Gui:FindFirstChild("AccentLine",true)
    if node and node:IsA("Frame") then return node.BackgroundColor3 end
    return Color3.fromRGB(181,32,55)
end
C.spotify.accent=currentMenuAccent()
local spotifyPage=Window:Page({Name="Spotify"})
local spotifyNow=spotifyPage:Section({Name="Now Playing",Side=1})
local spotifyTrackLabel=spotifyNow:Label({Name="Track: Waiting for Spotify"})
local spotifyArtistLabel=spotifyNow:Label({Name="Artist: -"})
local spotifyAlbumLabel=spotifyNow:Label({Name="Album: -"})
local spotifyStatusLabel=spotifyNow:Label({Name="Status: Not connected"})
local spotifyProgressLabel=spotifyNow:Label({Name="Progress: --:-- / --:--"})
local spotifyLyricLabel=spotifyNow:Label({Name="Lyrics: -"})
local spotifyFollowingLabel=spotifyNow:Label({Name="Next: -"})
local spotifyTimingLabel=spotifyNow:Label({Name="Timing: off"})
local spotifyDisplay=spotifyPage:Section({Name="Player Overlay",Side=1})
local spotifyWorld=spotifyPage:Section({Name="World Lyrics",Side=2})
local spotifySetup=spotifyPage:Section({Name="Music Bridge",Side=2})
spotifySetup:Label({Name="Connect the Python Spotify bridge at 127.0.0.1:8787."})
spotifySetup:Label({Name="The HUD uses track info, cover artwork, player controls and audio bands."})
spotifySetup:Label({Name="World lyrics require synced timestamps from the bridge."})

local spotifyGui=Instance.new("ScreenGui")
spotifyGui.Name="LarpSenseRivalsSpotifyHUD"
spotifyGui.ResetOnSpawn=false
spotifyGui.IgnoreGuiInset=true
spotifyGui.DisplayOrder=910
spotifyGui.Parent=playerGui
local function spotifyFrame(parent,name,size,position,color)
    local f=Instance.new("Frame")
    f.Name=name;f.Size=size;f.Position=position;f.BorderSizePixel=0
    f.BackgroundColor3=color;f.Parent=parent
    return f
end
local function spotifyLabel(parent,name,value,size,position,fontSize,color,font)
    local t=Instance.new("TextLabel")
    t.Name=name;t.Text=value;t.Size=size;t.Position=position
    t.BackgroundTransparency=1;t.BorderSizePixel=0;t.Font=font or Enum.Font.Gotham
    t.TextSize=fontSize;t.TextColor3=color;t.TextXAlignment=Enum.TextXAlignment.Left
    t.TextYAlignment=Enum.TextYAlignment.Center;t.TextTruncate=Enum.TextTruncate.AtEnd
    t.Parent=parent
    return t
end
local spotifyDark=Color3.fromRGB(8,7,11)
local spotifyPanel=Color3.fromRGB(18,15,24)
local spotifyDim=Color3.fromRGB(120,110,110)
local spotifyText=Color3.fromRGB(188,178,178)
-- Original Rivals layout: 236x134 at the bottom center.
local hud=spotifyFrame(spotifyGui,"SpotifyMusicHUD",UDim2.fromOffset(236,134),UDim2.new(0.5,-118,1,-154),spotifyDark)
hud.Visible=false
local hudStroke=Instance.new("UIStroke")
hudStroke.Color=Color3.fromRGB(56,50,51);hudStroke.Thickness=1;hudStroke.Parent=hud
local header=spotifyFrame(hud,"Header",UDim2.new(1,0,0,22),UDim2.fromOffset(0,0),spotifyPanel)
header.Active=true
local heading=spotifyLabel(header,"Heading","Spotify",UDim2.fromScale(1,1),UDim2.fromOffset(0,0),11,spotifyText)
heading.TextXAlignment=Enum.TextXAlignment.Center
local accentLine=spotifyFrame(header,"Accent",UDim2.new(1,0,0,1),UDim2.new(0,0,1,-1),C.spotify.accent)
local artwork=spotifyFrame(hud,"ArtworkPlaceholder",UDim2.fromOffset(36,36),UDim2.fromOffset(8,29),spotifyPanel)
local artStroke=Instance.new("UIStroke")
artStroke.Color=Color3.fromRGB(56,50,51);artStroke.Parent=artwork
local artworkImage=Instance.new("ImageLabel")
artworkImage.Name="AlbumCover";artworkImage.Size=UDim2.fromScale(1,1)
artworkImage.BackgroundTransparency=1;artworkImage.Visible=false;artworkImage.Parent=artwork
local musicIcon=spotifyLabel(artwork,"MusicNote","♫",UDim2.fromScale(1,1),UDim2.fromOffset(0,0),24,spotifyText)
musicIcon.TextXAlignment=Enum.TextXAlignment.Center
local title=spotifyLabel(hud,"Track","Waiting for Spotify",UDim2.fromOffset(178,16),UDim2.fromOffset(50,27),11,spotifyText,Enum.Font.GothamMedium)
local artistText=spotifyLabel(hud,"Artist","Start the local bridge",UDim2.fromOffset(178,14),UDim2.fromOffset(50,42),10,spotifyDim)
local waveform=spotifyFrame(hud,"Visualizer",UDim2.fromOffset(176,28),UDim2.fromOffset(50,55),spotifyDark)
local bars,displayedBands={},{}
for i=1,24 do
    bars[i]=spotifyFrame(waveform,"Band"..i,UDim2.fromOffset(5,2),UDim2.fromOffset((i-1)*7,20),C.spotify.accent)
    displayedBands[i]=0
end
local timeLabel=spotifyLabel(hud,"Time","--:-- / --:--",UDim2.fromOffset(86,14),UDim2.fromOffset(8,84),9,spotifyDim)
local function spotifyButton(parent,name,textValue,position,width)
    local btn=Instance.new("TextButton")
    btn.Name=name;btn.Text=textValue;btn.Size=UDim2.fromOffset(width,18)
    btn.Position=position;btn.BackgroundColor3=spotifyPanel;btn.BorderSizePixel=0
    btn.TextColor3=spotifyText;btn.Font=Enum.Font.GothamMedium;btn.TextSize=11
    btn.AutoButtonColor=false;btn.Parent=parent
    return btn
end
local playButton=spotifyButton(hud,"PlayPause","Play",UDim2.fromOffset(150,83),38)
local nextButton=spotifyButton(hud,"Next","Next",UDim2.fromOffset(194,83),34)
local hudStatus=spotifyLabel(hud,"Status","Not connected",UDim2.fromOffset(220,20),UDim2.fromOffset(8,104),9,spotifyDim)
hudStatus.TextWrapped=true;hudStatus.ClipsDescendants=true
local progressTrack=spotifyFrame(hud,"ProgressTrack",UDim2.new(1,-16,0,4),UDim2.new(0,8,1,-6),Color3.fromRGB(56,50,51))
local progressFill=spotifyFrame(progressTrack,"ProgressFill",UDim2.fromScale(0,1),UDim2.fromOffset(0,0),C.spotify.accent)
-- Move player from the header exactly as in the Rivals source.
local dragging,dragStart,startPosition=false,nil,nil
listen(header.InputBegan,function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
        dragging=true;dragStart=input.Position;startPosition=hud.Position
    end
end)
listen(UserInputService.InputChanged,function(input)
    if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
        local delta=input.Position-dragStart
        hud.Position=UDim2.new(startPosition.X.Scale,startPosition.X.Offset+delta.X,startPosition.Y.Scale,startPosition.Y.Offset+delta.Y)
    end
end)
listen(UserInputService.InputEnded,function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then dragging=false end
end)

-- Original world lyrics: one 700x90 BillboardGui, two cross-fading lines.
local lyricsPart=Instance.new("Part")
lyricsPart.Name="SpotifySkyLyrics";lyricsPart.Transparency=1;lyricsPart.Anchored=true
lyricsPart.CanCollide=false;lyricsPart.CanTouch=false;lyricsPart.CanQuery=false
lyricsPart.Size=Vector3.new(1,1,1);lyricsPart.Parent=workspace
local skyGui=Instance.new("BillboardGui")
skyGui.Name="Lyrics";skyGui.Adornee=lyricsPart;skyGui.AlwaysOnTop=true
skyGui.Size=UDim2.fromOffset(760,120);skyGui.MaxDistance=600;skyGui.Enabled=false;skyGui.Parent=lyricsPart
local skyOld=spotifyLabel(skyGui,"OldLyric","",UDim2.fromScale(1,1),UDim2.fromOffset(0,0),24,C.spotify.skyColor)
local skyNew=spotifyLabel(skyGui,"CurrentLyric","",UDim2.fromScale(1,1),UDim2.fromOffset(0,0),24,C.spotify.skyColor)
-- Echo text sits behind the primary lyric; fades and slides rather than covering the world.
local skyEcho=spotifyLabel(skyGui,"LyricGlow","",UDim2.fromScale(1,1),UDim2.fromOffset(0,2),28,C.spotify.accent,Enum.Font.GothamBold)
skyEcho.ZIndex=1;skyOld.ZIndex=2;skyNew.ZIndex=3
skyEcho.TextXAlignment=Enum.TextXAlignment.Center
skyEcho.TextWrapped=true;skyEcho.TextTransparency=1;skyEcho.TextStrokeTransparency=1
skyEcho.TextStrokeColor3=C.spotify.accent
for _,item in ipairs({skyOld,skyNew}) do
    item.TextXAlignment=Enum.TextXAlignment.Center;item.TextWrapped=true
    item.TextTruncate=Enum.TextTruncate.None;item.TextTransparency=1
    item.TextStrokeColor3=Color3.new(0,0,0);item.TextStrokeTransparency=1
    item.Font=Enum.Font.GothamBold
end
local skyLine,skyTransition,previousSkyLine="",0,""
local skyOrigin,skyDirection,skyRoot=nil,nil,nil
local skyAnchorKey=""
local function updateSkyAnchor(root,camera)
    local following=C.spotify.skyAnchor~="Per line"
    local source=C.spotify.skyAnchor=="Camera" and camera or root
    if not source then return nil end
    local position=C.spotify.skyAnchor=="Camera" and source.CFrame.Position or source.Position
    local needsAnchor=not skyOrigin or skyRoot~=source
    if following and skyOrigin then
        needsAnchor=needsAnchor or C.spotify.skyRadius==0 or (position-skyOrigin).Magnitude>C.spotify.skyRadius
    end
    if needsAnchor then
        skyRoot,skyOrigin=source,position
        local look=source.CFrame.LookVector
        local flat=Vector3.new(look.X,0,look.Z)
        skyDirection=flat.Magnitude>0.01 and flat.Unit or Vector3.new(0,0,-1)
    end
    return skyOrigin+skyDirection*C.spotify.skyDistance+Vector3.new(0,C.spotify.skyHeight,0)
end
listen(LocalPlayer.CharacterAdded,function()
    skyOrigin=nil;skyRoot=nil
end)

local function bridgeAvailable()
    return spotifyData~=nil and os.clock()-spotifyReceivedAt<=5
end
local function clock(ms)
    local seconds=math.floor(math.max(0,tonumber(ms) or 0)/1000)
    return string.format("%d:%02d",math.floor(seconds/60),seconds%60)
end
local function lyricAt(lines,seconds)
    local low,high,found=1,#lines,0
    while low<=high do
        local mid=math.floor((low+high)/2)
        if (tonumber(lines[mid].time) or 0)<=seconds then
            found=mid;low=mid+1
        else high=mid-1 end
    end
    return found
end
local function joinWords(words,last)
    local result=""
    for i=1,last do
        local word=words[i]
        if word and word~="" then
            result=result..((result~="" and not word:match("^[%.,!?;:]")) and " " or "")..word
        end
    end
    return result
end
local function lyricWord(lines,index,seconds,duration,buildLine)
    local line=lines[index]
    if not line then return "","unavailable" end
    local start=tonumber(line.time)
    local following=lines[index+1] and tonumber(lines[index+1].time) or duration
    if not start or not following or following<=start then return "","unavailable" end
    local tagged=line.words
    if type(tagged)=="table" and #tagged>0 then
        local valid,previous,selected,values=true,start,0,{}
        for _,entry in ipairs(tagged) do
            local at=type(entry)=="table" and tonumber(entry.time) or nil
            local word=type(entry)=="table" and entry.text or nil
            if not at or at<previous or at>=following or type(word)~="string" or word=="" then valid=false;break end
            previous=at;values[#values+1]=word
            if at<=seconds then selected=#values end
        end
        if valid then return buildLine and joinWords(values,selected) or (values[selected] or ""),"tagged" end
    end
    local words={}
    for word in tostring(line.text or ""):gmatch("%S+") do words[#words+1]=word end
    if #words==0 then return "","unavailable" end
    local frac=math.clamp((seconds-start)/(following-start),0,1)
    local selected=math.min(#words,math.floor(frac*#words)+1)
    return buildLine and joinWords(words,selected) or words[selected],"estimated"
end
local function spotifyControl(action)
    if spotifyControlsBusy or not bridgeAvailable() then return end
    if type(requestFn)~="function" or not spotifyData or not spotifyData.controls or not spotifyData.controls[action] then
        spotifyControlMessage="Control unavailable";spotifyMessageUntil=os.clock()+3;return
    end
    spotifyControlsBusy=true
    task.spawn(function()
        local success,response=pcall(requestFn,{
            Url="http://127.0.0.1:8787/control",Method="POST",
            Headers={["Content-Type"]="application/json"},Body=HttpService:JSONEncode({action=action})
        })
        if not state.active then return end
        local decoded,result=false,nil
        if success and type(response)=="table" then
            decoded,result=pcall(function() return HttpService:JSONDecode(response.Body or response.body) end)
        end
        spotifyControlMessage=decoded and result and (result.ok and "Command sent" or result.error) or "Control unavailable"
        spotifyMessageUntil=os.clock()+3
        spotifyControlsBusy=false
    end)
end
listen(playButton.MouseButton1Click,function() spotifyControl("play_pause") end)
listen(nextButton.MouseButton1Click,function() spotifyControl("next") end)

toggleControl(spotifyDisplay,"Enable Spotify","spotify.enabled",C.spotify.enabled,function(v) C.spotify.enabled=v end)
toggleControl(spotifyDisplay,"Show Player","spotify.hud",C.spotify.hud,function(v) C.spotify.hud=v end)
toggleControl(spotifyDisplay,"Show Lyrics","spotify.lyrics",C.spotify.lyrics,function(v) C.spotify.lyrics=v end)
toggleControl(spotifyDisplay,"Audio Spectrum","spotify.waves",C.spotify.waves,function(v) C.spotify.waves=v end)
toggleControl(spotifyDisplay,"Playback Progress","spotify.progress",C.spotify.progress,function(v) C.spotify.progress=v end)
dropdownControl(spotifyDisplay,"Lyric Style","spotify.lyricMode",{"Line","Word","Word line"},C.spotify.lyricMode,function(v) C.spotify.lyricMode=v end)
sliderControl(spotifyDisplay,"Spectrum Sensitivity","spotify.gain",5,50,C.spotify.gain*10," /10",function(v) C.spotify.gain=v/10 end)
spotifyDisplay:Label({Name="The player accent follows the LarpSense menu theme."})
spotifyDisplay:Button({Name="Play / Pause",Callback=function() spotifyControl("play_pause") end})
spotifyDisplay:Button({Name="Next Track",Callback=function() spotifyControl("next") end})
toggleControl(spotifyWorld,"Show Lyrics in World","spotify.sky",C.spotify.sky,function(v)
    C.spotify.sky=v;skyOrigin=nil
    if not v then skyGui.Enabled=false end
end)
dropdownControl(spotifyWorld,"Anchor","spotify.skyAnchor",{"Per line","Player","Camera"},C.spotify.skyAnchor,function(v)
    C.spotify.skyAnchor=v;skyOrigin=nil;skyRoot=nil
end)
sliderControl(spotifyWorld,"Follow Radius","spotify.skyRadius",0,200,C.spotify.skyRadius," st",function(v) C.spotify.skyRadius=v end)
spotifyWorld:Label({Name="0 follows continuously. Per line stays anchored until the next lyric."})
sliderControl(spotifyWorld,"Lyric Offset","spotify.offset",-100,100,C.spotify.offset*10," /10s",function(v) C.spotify.offset=v/10 end)
sliderControl(spotifyWorld,"Fade Time","spotify.fade",1,20,C.spotify.fade*10," /10s",function(v) C.spotify.fade=v/10 end)
sliderControl(spotifyWorld,"Height","spotify.skyHeight",0,100,C.spotify.skyHeight," st",function(v) C.spotify.skyHeight=v end)
sliderControl(spotifyWorld,"Distance","spotify.skyDistance",15,150,C.spotify.skyDistance," st",function(v) C.spotify.skyDistance=v end)
sliderControl(spotifyWorld,"Text Size","spotify.skySize",14,48,C.spotify.skySize," px",function(v) C.spotify.skySize=v end)
dropdownControl(spotifyWorld,"Lyric Effect","spotify.skyStyle",{"Neon","Cinematic","Clean"},C.spotify.skyStyle,
    function(v) C.spotify.skyStyle=v end)
colorControl(spotifyWorld,"Lyric Color","spotify.skyColor",C.spotify.skyColor,function(v) C.spotify.skyColor=v end)
spotifyWorld:Button({Name="Place World Lyrics Here",Callback=function() skyOrigin=nil end})

local spotifyLastValues={}
local function spotifySetText(item,value)
    if spotifyLastValues[item]~=value then item:SetText(value);spotifyLastValues[item]=value end
end
local hudFade=0
local function updateSpotifyDisplay(now)
    if spotifyData and not bridgeAvailable() then spotifyData=nil;spotifyStatus="Not connected" end
    local data=spotifyData
    hud.Visible=C.spotify.enabled and C.spotify.hud and bridgeAvailable()
    local song,artist,album,stateText,progress="Waiting for Spotify"," "," ",spotifyStatus,"--:-- / --:--"
    local line,following,actualLine,shownLyric,fraction,lyricKey=spotifyStatus,"","","",0,""
    local timing=C.spotify.lyricMode~="Line" and "unavailable" or "off"
    local playing=data and data.token_ok and data.playing==true
    if data and not data.token_ok then
        song,stateText,line="Nothing playing","Idle","Waiting for a track"
    elseif data and data.token_ok then
        song=data.song or "Unknown track";artist=data.artist or "Unknown artist";album=data.album or " "
        if album=="" then album=" " end
        stateText=data.source=="window" and "Detected (no timeline)" or (data.playing and "Playing" or "Paused")
        local length=tonumber(data.duration_ms) or 0
        if length>0 and tonumber(data.progress_ms)~=nil then
            local position=tonumber(data.progress_ms) or 0
            if playing then position+=math.max(0,now-spotifyReceivedAt)*1000 end
            position=math.clamp(position,0,length)
            progress=clock(position).." / "..clock(length)
            fraction=position/length
            if type(data.lyrics)=="table" and #data.lyrics>0 then
                local index=lyricAt(data.lyrics,position/1000+C.spotify.offset)
                lyricKey=song.."\0"..artist.."\0"..tostring(index)
                actualLine=index>0 and (data.lyrics[index].text or "") or ""
                line=actualLine~="" and actualLine or "Instrumental"
                following=data.lyrics[index+1] and data.lyrics[index+1].text or ""
                shownLyric=actualLine
                if C.spotify.lyricMode~="Line" and index>0 and actualLine~="" then
                    local word
                    word,timing=lyricWord(data.lyrics,index,position/1000+C.spotify.offset,length/1000,C.spotify.lyricMode=="Word line")
                    shownLyric=timing=="unavailable" and actualLine or ((timing=="estimated" and "~" or "")..(word~="" and word or " "))
                end
            else
                line=data.lyrics_status=="plain" and "Plain lyrics in menu (no timestamps)" or "Lyrics unavailable"
            end
        else line="Timeline unavailable" end
    end
    spotifySetText(spotifyTrackLabel,"Track: "..song)
    spotifySetText(spotifyArtistLabel,"Artist: "..artist)
    spotifySetText(spotifyAlbumLabel,"Album: "..album)
    spotifySetText(spotifyStatusLabel,"Status: "..stateText..(C.spotify.waves and not spectrumAvailable and "   audio unavailable" or ""))
    spotifySetText(spotifyProgressLabel,"Progress: "..progress)
    spotifySetText(spotifyLyricLabel,data and data.lyrics_status=="plain" and "Unsynced lyrics" or line)
    spotifySetText(spotifyFollowingLabel,following~="" and ("Next: "..following) or "Next: -")
    spotifySetText(spotifyTimingLabel,"Timing: "..timing)
    title.Text=song;artistText.Text=artist;timeLabel.Text=progress
    playButton.Text=playing and "Pause" or "Play"
    local caps=data and type(data.controls)=="table" and data.controls or {}
    playButton.TextColor3=caps.play_pause and spotifyText or spotifyDim
    nextButton.TextColor3=caps.next and spotifyText or spotifyDim
    playButton.Active=caps.play_pause==true;nextButton.Active=caps.next==true
    progressFill.Size=UDim2.fromScale(C.spotify.progress and fraction or 0,1)
    local message=now<spotifyMessageUntil and spotifyControlMessage or (C.spotify.lyrics and actualLine~="" and shownLyric or ("♫  "..stateText))
    if hudStatus.Text~=message then
        hudStatus.Text=message
        if C.spotify.lyricMode=="Word line" and actualLine~="" then hudFade=0.35 end
    end
    local newLine=C.spotify.sky and C.spotify.lyrics and shownLyric or ""
    if C.spotify.sky and C.spotify.lyrics and newLine:match("^%s*$") and data and data.token_ok then newLine="♫" end
    if newLine~="" and skyAnchorKey~=lyricKey then
        skyAnchorKey=lyricKey
        if C.spotify.skyAnchor=="Per line" then skyOrigin=nil end
    end
    if skyLine~=newLine and C.spotify.lyricMode~="Line" then
        previousSkyLine,skyLine,skyTransition="",newLine,now-1
        skyOld.Text="";skyNew.Text=newLine
    elseif skyLine~=newLine then
        previousSkyLine,skyLine,skyTransition=skyLine,newLine,now
        skyOld.Text=previousSkyLine;skyNew.Text=skyLine
    end
end
local spotifyLastTextUpdate=0
listen(RunService.RenderStepped,function(dt)
    if not state.active then return end
    local now=os.clock()
    if now-spotifyLastTextUpdate>=0.1 then
        spotifyLastTextUpdate=now
        updateSpotifyDisplay(now)
    end
    musicIcon.Visible=not artworkImage.Visible
    hudStatus.TextTransparency=hudFade
    hudFade=math.max(0,hudFade-math.min(dt,0.25)*2)
    local accent=currentMenuAccent()
    C.spotify.accent=accent
    accentLine.BackgroundColor3=accent;progressFill.BackgroundColor3=accent
    -- Keep the HUD's background and controls linked to theme changes, too.
    local bg=Color3.fromRGB(9,9,11):Lerp(accent,0.09)
    local panelColor=Color3.fromRGB(18,18,21):Lerp(accent,0.12)
    hud.BackgroundColor3=bg;waveform.BackgroundColor3=bg
    header.BackgroundColor3=panelColor;artwork.BackgroundColor3=panelColor
    playButton.BackgroundColor3=panelColor;nextButton.BackgroundColor3=panelColor
    local active=spotifyData and spotifyData.token_ok
        and (spotifyData.source=="window" or (spotifyData.source=="smtc" and spotifyData.playing))
        and spectrumAvailable and C.spotify.waves
    for i,bar in ipairs(bars) do
        local bandIndex=math.max(1,math.ceil(i*#spectrum/#bars))
        local band=active and (tonumber(spectrum[bandIndex]) or 0) or 0
        local target=active and math.clamp(math.max(0,band*C.spotify.gain)^0.8,0,1) or 0
        local rate=target>displayedBands[i] and 26 or 7
        displayedBands[i]+= (target-displayedBands[i])*(1-math.exp(-math.min(dt,0.25)*rate))
        local height=2+math.floor(26*displayedBands[i])
        bar.Size=UDim2.fromOffset(5,height)
        bar.Position=UDim2.fromOffset((i-1)*7,28-height)
        bar.BackgroundColor3=accent
        bar.BackgroundTransparency=0.85-0.7*displayedBands[i]
        bar.Visible=C.spotify.waves
    end
    local character=LocalPlayer.Character
    local root=character and character:FindFirstChild("HumanoidRootPart")
    local position
    if C.spotify.enabled and lyricsPart and C.spotify.sky and C.spotify.lyrics and (skyLine~="" or previousSkyLine~="") then
        position=updateSkyAnchor(root,workspace.CurrentCamera)
    end
    if position then
        lyricsPart.Position=position;skyGui.Enabled=true
        local fade=C.spotify.lyricMode~="Line" and math.min(C.spotify.fade,0.12) or C.spotify.fade
        local alpha=math.clamp((now-skyTransition)/math.max(0.01,fade),0,1)
        skyNew.TextTransparency=skyLine~="" and (1-math.clamp(alpha*2-1,0,1)) or 1
        skyOld.TextTransparency=previousSkyLine~="" and math.clamp(alpha*2,0,1) or 1
        skyNew.TextStrokeTransparency=0.3+0.7*skyNew.TextTransparency
        skyOld.TextStrokeTransparency=0.3+0.7*skyOld.TextTransparency
        local effect=C.spotify.skyStyle
        local neon=effect=="Neon"
        local cinematic=effect=="Cinematic"
        local pulse=0.5+0.5*math.sin(now*2.2)
        local yOffset=(1-alpha)*(cinematic and 8 or 5)+(neon and math.sin(now*1.5)*1.5 or 0)
        skyNew.TextColor3=C.spotify.skyColor:Lerp(accent,neon and 0.18*pulse or 0)
        skyOld.TextColor3=C.spotify.skyColor
        skyNew.TextSize=C.spotify.skySize+(cinematic and 2 or 0)+math.floor((1-alpha)*2)
        skyOld.TextSize=C.spotify.skySize
        skyNew.Position=UDim2.fromOffset(0,math.floor(yOffset))
        skyOld.Position=UDim2.fromOffset(0,math.floor(-6*alpha))
        skyNew.TextStrokeColor3=neon and accent or Color3.fromRGB(0,0,0)
        skyNew.TextStrokeTransparency=neon and 0.35+0.55*skyNew.TextTransparency or 0.52+0.4*skyNew.TextTransparency
        skyEcho.Visible=neon or cinematic
        skyEcho.Text=skyLine
        skyEcho.TextColor3=accent
        skyEcho.TextSize=C.spotify.skySize+(neon and 6 or 3)
        skyEcho.Position=UDim2.fromOffset(0,math.floor(yOffset+3))
        skyEcho.TextTransparency=math.clamp(0.72+0.28*skyNew.TextTransparency,0,1)
        skyEcho.TextStrokeTransparency=1
        if alpha>=1 then previousSkyLine="" end
    else skyGui.Enabled=false;skyEcho.Text="" end
end)

-- Original bridge polling cadence and endpoints.
task.spawn(function()
    if type(requestFn)~="function" then spotifyStatus="Executor HTTP unavailable";return end
    while state.active do
        if C.spotify.enabled then
            local success,response=pcall(requestFn,{Url="http://127.0.0.1:8787/now-playing",Method="GET"})
            if not state.active then break end
            local code=success and type(response)=="table" and (response.StatusCode or response.status_code)
            if success and type(response)=="table" and (not code or code==200) then
                local decoded,value=pcall(function() return HttpService:JSONDecode(response.Body or response.body) end)
                if decoded and type(value)=="table" and type(value.token_ok)=="boolean" then
                    spotifyData=value;spotifyReceivedAt=os.clock();spotifyStatus="Connected"
                else spotifyData=nil;spotifyStatus="Bridge response invalid" end
            else spotifyData=nil;spotifyStatus="Not connected" end
        else spotifyData=nil end
        task.wait(1)
    end
end)
task.spawn(function()
    if type(requestFn)~="function" then return end
    while state.active do
        if C.spotify.enabled and C.spotify.waves and C.spotify.hud then
            local success,response=pcall(requestFn,{Url="http://127.0.0.1:8787/visualizer",Method="GET"})
            if not state.active then break end
            local code=success and type(response)=="table" and (response.StatusCode or response.status_code)
            if success and type(response)=="table" and (not code or code==200) then
                local decoded,value=pcall(function() return HttpService:JSONDecode(response.Body or response.body) end)
                if decoded and type(value)=="table" and value.available and type(value.bands)=="table" then
                    spectrum=value.bands;spectrumAvailable=true
                else spectrum={};spectrumAvailable=false end
            else spectrum={};spectrumAvailable=false end
        else spectrum={};spectrumAvailable=false end
        task.wait(0.12)
    end
end)
-- Same Rivals local-art loading, but create a standalone folder instead of requiring Vitality.
task.spawn(function()
    local loaded,tried,nextAttempt="","",0
    local assetFn=getcustomasset or getsynasset
    if type(requestFn)~="function" or type(assetFn)~="function" or type(writefile)~="function" then return end
    local folder="LarpSenseSpotify"
    if type(isfolder)=="function" and type(makefolder)=="function" then
        if not isfolder(folder) then pcall(makefolder,folder) end
    else return end
    while state.active do
        local path=spotifyData and spotifyData.album_art or ""
        if path~=loaded then artworkImage.Visible=false end
        if path~="" and (path~=tried or (path~=loaded and os.clock()>=nextAttempt))
            and type(path)=="string" and path:match("^/album%-art%?key=%x+$") then
            tried=path;nextAttempt=os.clock()+30
            local success,response=pcall(requestFn,{Url="http://127.0.0.1:8787"..path,Method="GET"})
            if not state.active then break end
            if success and type(response)=="table" and (response.StatusCode or response.status_code)==200 then
                local bytes=response.Body or response.body
                local headers=response.Headers or response.headers or {}
                local mime=headers["Content-Type"] or headers["content-type"] or "image/jpeg"
                local name=folder.."/gs-cover-"..path:match("key=(%x+)")..(mime:find("png",1,true) and ".png" or ".jpg")
                local saved,asset=pcall(function()
                    assert(type(bytes)=="string" and #bytes<=2000000)
                    writefile(name,bytes);return assetFn(name)
                end)
                if saved and spotifyData and spotifyData.album_art==path and state.active then
                    artworkImage.Image=asset;artworkImage.Visible=true;loaded=path
                    spotifyFiles[#spotifyFiles+1]=name
                    if #spotifyFiles>20 and type(delfile)=="function" then pcall(delfile,table.remove(spotifyFiles,1)) end
                end
            end
        elseif path=="" then tried="";loaded="" end
        task.wait(1)
    end
end)


    return {
        gui = spotifyGui,
        lyricsPart = lyricsPart,
        files = spotifyFiles,
        state = function() return spotifyData, spotifyStatus end,
    }
end
local spotifyModule = setupSpotify()

if not Weapon then warn("[LarpSense Combat] WeaponClientService unavailable") end
if not workspace:FindFirstChild("Live") then warn("[LarpSense Combat] workspace.Live missing") end

local api = { Config = C, Stats = state, Window = Window, UI = Library, HitLogs = hitHistory,
    ESP = C.esp, Spotify = C.spotify, SpotifyState = spotifyModule.state, ViewLook = viewLook }
function api:Destroy()
    if not state.active then return end
    state.active = false
    stopSpin()
    restoreWorld()
    if worldCC then worldCC:Destroy() end
    if worldBloom then worldBloom:Destroy() end
    C.combat.silentAim, C.combat.lookSync, C.combat.cameraSync, C.combat.noRecoil, C.combat.noSpread, C.rage.enabled, C.tracer.enabled = false, false, false, false, false, false, false
    pcall(function() RunService:UnbindFromRenderStep(actualCameraRenderName) end)
    viewLook.enabled = false
    viewLook.cameraEnabled = false
    viewLook.cameraAvailable = false
    viewLook.lookAt = nil
    viewLook.expiresAt = 0
    if viewStream and originalAddSample and viewSampleHook
        and viewStream.addSample == viewSampleHook then
        pcall(function() viewStream.addSample = originalAddSample end)
    end
    if env.ViewLookSpoof == viewLook then env.ViewLookSpoof = nil end
    releaseRageInput()
    for _, group in ipairs(CHAM_CATEGORIES) do C.chams[group.key].enabled = false end
    clearChams()
    for model in pairs(espObjects) do removeESP(model) end
    if espFolder then espFolder:Destroy() end
    if spotifyModule.gui then spotifyModule.gui:Destroy() end
    if spotifyModule.lyricsPart then spotifyModule.lyricsPart:Destroy() end
    if type(delfile)=="function" then
        for _,file in ipairs(spotifyModule.files) do pcall(delfile,file) end
    end
    for _, conn in ipairs(connections) do conn:Disconnect() end
    table.clear(connections)
    if fovGui then fovGui:Destroy() end
    if hitGui then hitGui:Destroy() end
    for _,t in ipairs(activeTracers) do removeTracer(t) end
    if tracerFolder then tracerFolder:Destroy() end
    table.clear(shots)
    table.clear(pendingShotHints)
    table.clear(activeTracers)
    for i = #modifications, 1, -1 do
        local m = modifications[i]
        if m.module[m.key] == m.new then
            pcall(function() m.module[m.key] = m.old end)
        end
    end
    table.clear(modifications)
    if Ballistics and originalCone and Ballistics.cone == coneHook then
        pcall(function() Ballistics.cone = originalCone end)
    end
    if originalNamecall and namecallHook and type(getrawmetatable) == "function" then
        local ok, mt = pcall(getrawmetatable, game)
        if ok and mt and mt.__namecall == namecallHook then
            pcall(function() hookmetamethod(game, "__namecall", originalNamecall) end)
        end
    end
    pcall(function() Library:Exit() end)
    if env.FecurityCombat == api then env.FecurityCombat = nil end
    if env.SfixCombat == api then env.SfixCombat = nil end
    if env.ThugsenseCombat == api then env.ThugsenseCombat = nil end
    if env.LarpSenseCombat == api then env.LarpSenseCombat = nil end
end
env.SfixCombat = api
env.LarpSenseCombat = api
env.ThugsenseCombat = api
env.FecurityCombat = api
print("[LarpSense Combat V31] loaded | actual camera + ViewStream look sync | ViewStream: " .. tostring(viewLook.available) .. " | RightShift")

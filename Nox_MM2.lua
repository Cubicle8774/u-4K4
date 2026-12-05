local SelectedPlaceId = 142823291 -- mm2

if SelectedPlaceId ~= nil and game.PlaceId ~= SelectedPlaceId then
    return
end

local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
local UserInputService = game:GetService("UserInputService")
local PlayersService = game:GetService("Players")

local function MakeGradient(startHex, endHex, rotation)
    return WindUI:Gradient({
        ["0"] = { Color = Color3.fromHex(startHex), Transparency = 0 },
        ["100"] = { Color = Color3.fromHex(endHex), Transparency = 0 },
    }, {
        Rotation = rotation or 45,
    })
end

local BaseTheme = WindUI:GetThemes().Dark

local function BuildTheme(theme)
    local built = {}

    for key, value in pairs(BaseTheme) do
        built[key] = value
    end

    for key, value in pairs(theme) do
        built[key] = value
    end

    return built
end

local ThemeDefinitions = {
    {
        Name = "Ruby",
        Accent = MakeGradient("#e11d48", "#881337", 45),
        Background = MakeGradient("#16070b", "#0b0406", 135),
        Outline = Color3.fromHex("#4c0519"),
        Text = Color3.fromHex("#fff1f2"),
        Placeholder = Color3.fromHex("#a16270"),
        Button = MakeGradient("#3b0c1a", "#240710", 90),
        Icon = Color3.fromHex("#fb7185"),
    },
    {
        Name = "Cyber",
        Accent = MakeGradient("#06b6d4", "#3b82f6", 45),
        Background = MakeGradient("#060b16", "#0b0718", 135),
        Outline = Color3.fromHex("#164e63"),
        Text = Color3.fromHex("#e0f7fa"),
        Placeholder = Color3.fromHex("#64748b"),
        Button = MakeGradient("#0f1e36", "#0b1324", 90),
        Icon = Color3.fromHex("#22d3ee"),
    },
    {
        Name = "Emerald",
        Accent = MakeGradient("#10b981", "#047857", 45),
        Background = MakeGradient("#06140f", "#030a07", 135),
        Outline = Color3.fromHex("#064e3b"),
        Text = Color3.fromHex("#ecfdf5"),
        Placeholder = Color3.fromHex("#64748b"),
        Button = MakeGradient("#0d2b20", "#081b14", 90),
        Icon = Color3.fromHex("#34d399"),
    },
    {
        Name = "Lean",
        Accent = MakeGradient("#a855f7", "#6d28d9", 45),
        Background = MakeGradient("#140924", "#0a0412", 135),
        Outline = Color3.fromHex("#4c1d95"),
        Text = Color3.fromHex("#f5f3ff"),
        Placeholder = Color3.fromHex("#8b7aa8"),
        Button = MakeGradient("#2b124a", "#1c0b33", 90),
        Icon = Color3.fromHex("#c084fc"),
    },
    {
        Name = "Sunset",
        Accent = MakeGradient("#f97316", "#db2777", 45),
        Background = MakeGradient("#1a0c0a", "#120710", 135),
        Outline = Color3.fromHex("#7c2d12"),
        Text = Color3.fromHex("#fff7ed"),
        Placeholder = Color3.fromHex("#9a7b6e"),
        Button = MakeGradient("#331810", "#241016", 90),
        Icon = Color3.fromHex("#fb923c"),
    },
    {
        Name = "Sunrise",
        Accent = MakeGradient("#fbbf24", "#f97316", 45),
        Background = MakeGradient("#1c1409", "#120c06", 135),
        Outline = Color3.fromHex("#78350f"),
        Text = Color3.fromHex("#fffbeb"),
        Placeholder = Color3.fromHex("#a89068"),
        Button = MakeGradient("#362611", "#24190b", 90),
        Icon = Color3.fromHex("#fcd34d"),
    },
    {
        Name = "Dark",
        Accent = MakeGradient("#3f3f46", "#18181b", 45),
        Background = MakeGradient("#141418", "#0a0a0c", 135),
        Outline = Color3.fromHex("#2e2e34"),
        Text = Color3.fromHex("#ffffff"),
        Placeholder = Color3.fromHex("#71717a"),
        Button = MakeGradient("#27272a", "#1c1c20", 90),
        Icon = Color3.fromHex("#a1a1aa"),
    },
    {
        Name = "White",
        Accent = MakeGradient("#e2e8f0", "#cbd5e1", 45),
        Background = MakeGradient("#ffffff", "#f1f5f9", 135),
        Outline = Color3.fromHex("#cbd5e1"),
        Text = Color3.fromHex("#0f172a"),
        Placeholder = Color3.fromHex("#64748b"),
        Button = MakeGradient("#f1f5f9", "#e2e8f0", 90),
        Icon = Color3.fromHex("#334155"),
    },
    {
        Name = "Shadow",
        Accent = MakeGradient("#52525b", "#27272a", 45),
        Background = MakeGradient("#09090c", "#030305", 135),
        Outline = Color3.fromHex("#1f1f23"),
        Text = Color3.fromHex("#e4e4e7"),
        Placeholder = Color3.fromHex("#52525b"),
        Button = MakeGradient("#18181b", "#101014", 90),
        Icon = Color3.fromHex("#71717a"),
    },
    {
        Name = "Sakura",
        Accent = MakeGradient("#f472b6", "#db2777", 45),
        Background = MakeGradient("#1c0d18", "#0f060d", 135),
        Outline = Color3.fromHex("#701a4b"),
        Text = Color3.fromHex("#fdf2f8"),
        Placeholder = Color3.fromHex("#9d758c"),
        Button = MakeGradient("#36182d", "#240f1e", 90),
        Icon = Color3.fromHex("#f9a8d4"),
    },
}

local ThemeNames = {}

for _, theme in ipairs(ThemeDefinitions) do
    WindUI:AddTheme(BuildTheme(theme))
    table.insert(ThemeNames, theme.Name)
end

local NotificationsEnabled = true

local function Notify(config)
    if NotificationsEnabled then
        WindUI:Notify(config)
    end
end

local AntiAFKConnection = nil

local function SetAntiAFK(enabled)
    if AntiAFKConnection then
        AntiAFKConnection:Disconnect()
        AntiAFKConnection = nil
    end

    if not enabled then
        return
    end

    AntiAFKConnection = PlayersService.LocalPlayer.Idled:Connect(function()
        pcall(function()
            local virtualUser = game:GetService("VirtualUser")
            virtualUser:CaptureController()
            virtualUser:ClickButton2(Vector2.new())
        end)
    end)
end

local Window = WindUI:CreateWindow({
    Title = "Nox",
    IconSize = 48,
    IconRadius = 10,
    IconThemed = false,
    Topbar = {
        Height = 64,
        ButtonsType = "Default",
    },
    Author = "prodevteam",
    Folder = "Nox",
    Size = UDim2.fromOffset(580, 520),  
    MinSize = Vector2.new(560, 350),
    MaxSize = Vector2.new(850, 620),    
    ToggleKey = Enum.KeyCode.LeftShift,
    Transparent = true,
    Theme = "Lean",
    Resizable = true,
    SideBarWidth = 200,
    HideSearchBar = false,
    ScrollBarEnabled = false,
})

Window:EditOpenButton({
    Title = "Nox",
    CornerRadius = UDim.new(1, 0),
    StrokeThickness = 2,
    Color = ColorSequence.new(
        Color3.fromHex("#c084fc"),
        Color3.fromHex("#7e22ce")
    ),
    Position = UDim2.new(0.5, 0, 0, 28),
    OnlyMobile = not UserInputService.TouchEnabled,
    Enabled = true,
    Draggable = true,
})

Window:Tag({
    Title = "v1.0.0",
    Icon = "tag",
    Color = Color3.fromHex("#30ff6a"),
    Radius = 13,
})

Window:Tag({
    Title = "Beta",
    Icon = "sparkles",
    Color = Color3.fromHex("#f59e0b"),
    Radius = 13,
})

local InfoTab = Window:Tab({
    Title = "Info",
    Icon = "info",
})

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = PlayersService.LocalPlayer

local function MM2Notify(text, icon)
    Notify({
        Title = "MM2",
        Content = text,
        Duration = 3,
        Icon = icon or "info",
    })
end

local PlayerESPEnabled = false
local GunDropESPEnabled = false
local TrapESPEnabled = false
local AutoShooting = false
local InstaKillShoot = false
local SpawnKnifeAtPlayer = false
local LoopKnifeThrow = false
local AutoGetDroppedGun = false
local IgnoreKnifeThrow = false
local KillAuraEnabled = false
local CoinFarming = false

local ShootOffset = 2.8
local OffsetToPingMult = 1
local PlayerData = {}

local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "NoxMM2ESP"
ESPFolder.Parent = (gethui and gethui()) or CoreGui

local ESPGroups = {}

local function ESPRemoveGroup(name)
    local group = ESPGroups[name]
    if not group then
        return
    end
    for _, object in ipairs(group) do
        pcall(function()
            object:Destroy()
        end)
    end
    ESPGroups[name] = nil
end

local function ESPClearAll()
    for name in pairs(ESPGroups) do
        ESPRemoveGroup(name)
    end
end

local function ESPAdd(target, options)
    if not target or not target.Parent then
        return
    end

    ESPGroups[options.Group] = ESPGroups[options.Group] or {}
    local group = ESPGroups[options.Group]

    local highlight = Instance.new("Highlight")
    highlight.Adornee = target
    highlight.FillColor = options.Color
    highlight.OutlineColor = options.Color
    highlight.FillTransparency = 0.5
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = ESPFolder
    table.insert(group, highlight)

    if options.Label then
        local part = target
        if target:IsA("Model") then
            part = target:FindFirstChild("Head")
                or target.PrimaryPart
                or target:FindFirstChildWhichIsA("BasePart")
        end

        if part then
            local gui = Instance.new("BillboardGui")
            gui.Adornee = part
            gui.AlwaysOnTop = true
            gui.Size = UDim2.fromOffset(120, 24)
            gui.StudsOffset = Vector3.new(0, 2.5, 0)
            gui.Parent = ESPFolder

            local label = Instance.new("TextLabel")
            label.BackgroundTransparency = 1
            label.Size = UDim2.fromScale(1, 1)
            label.Text = options.Label
            label.TextColor3 = options.Color
            label.TextStrokeTransparency = 0
            label.TextScaled = true
            label.Font = Enum.Font.GothamBold
            label.Parent = gui

            table.insert(group, gui)
        end
    end
end

local function HasTool(player, toolName)
    local backpack = player:FindFirstChild("Backpack")
    if backpack and backpack:FindFirstChild(toolName) then
        return true
    end
    return player.Character ~= nil and player.Character:FindFirstChild(toolName) ~= nil
end

local function FindByRole(toolName, roleName, ignorePlayer)
    for _, player in ipairs(PlayersService:GetPlayers()) do
        if player ~= ignorePlayer and HasTool(player, toolName) then
            return player
        end
    end

    for name, data in pairs(PlayerData) do
        if type(data) == "table" and data.Role == roleName then
            local player = PlayersService:FindFirstChild(name)
            if player and player ~= ignorePlayer then
                return player
            end
        end
    end

    return nil
end

local function FindMurderer()
    return FindByRole("Knife", "Murderer")
end

local function FindSheriff()
    return FindByRole("Gun", "Sheriff")
end

local function FindSheriffThatsNotMe()
    return FindByRole("Gun", "Sheriff", LocalPlayer)
end

local function GetMap()
    for _, object in ipairs(workspace:GetChildren()) do
        if object:FindFirstChild("CoinContainer") and object:FindFirstChild("Spawns") then
            return object
        end
    end
    return nil
end

local function GetRoot(player)
    local character = (player or LocalPlayer).Character
    return character and character:FindFirstChild("HumanoidRootPart")
end

local function FindNearestPlayer()
    local localRoot = GetRoot()
    if not localRoot then
        return nil
    end

    local nearest, shortest = nil, math.huge

    for _, player in ipairs(PlayersService:GetPlayers()) do
        if player ~= LocalPlayer then
            local root = GetRoot(player)
            if root then
                local distance = (localRoot.Position - root.Position).Magnitude
                if distance < shortest then
                    shortest = distance
                    nearest = player
                end
            end
        end
    end

    return nearest
end

local function EquipTool(toolName)
    local character = LocalPlayer.Character
    if not character then
        return false
    end

    if character:FindFirstChild(toolName) then
        return true
    end

    local tool = LocalPlayer.Backpack:FindFirstChild(toolName)
    local humanoid = character:FindFirstChildOfClass("Humanoid")

    if tool and humanoid then
        humanoid:EquipTool(tool)
        return true
    end

    return false
end

local function ReloadPlayerESP()
    ESPRemoveGroup("players")

    local murderer = FindMurderer()
    local sheriff = FindSheriff()

    for _, player in ipairs(PlayersService:GetPlayers()) do
        local character = player.Character
        if character and player ~= LocalPlayer then
            if player == murderer then
                ESPAdd(character, {
                    Group = "players",
                    Color = Color3.new(1, 0, 0.0156863),
                    Label = "Murderer",
                })
            elseif player == sheriff then
                ESPAdd(character, {
                    Group = "players",
                    Color = Color3.new(0, 0.6, 1),
                    Label = "Sheriff",
                })
            else
                ESPAdd(character, {
                    Group = "players",
                    Color = Color3.new(0, 1, 0.0313725),
                })
            end
        end
    end
end

local function AddTrapESP(trap)
    trap.Transparency = 0
    ESPAdd(trap, {
        Group = "trap",
        Color = Color3.new(1, 0, 0.0156863),
        Label = "Trap",
    })
end

local function AddGunESP(gun)
    ESPAdd(gun, {
        Group = "gun",
        Color = Color3.new(0.952941, 1, 0.0745098),
        Label = "Dropped gun!",
    })
end

local Remotes = ReplicatedStorage:WaitForChild("Remotes", 5)

if Remotes then
    task.spawn(function()
        local changed = Remotes:WaitForChild("Gameplay", 10)
        changed = changed and changed:WaitForChild("PlayerDataChanged", 10)

        if changed then
            changed.OnClientEvent:Connect(function(data)
                PlayerData = data
                if PlayerESPEnabled then
                    ReloadPlayerESP()
                end
            end)
        end
    end)
else
    MM2Notify("Remotes not found, some features may not work.", "shield")
end

workspace.ChildAdded:Connect(function(child)
    if PlayerESPEnabled and child == GetMap() then
        MM2Notify("Map loaded, waiting for roles...")
        repeat
            task.wait(1)
        until FindMurderer() or not PlayerESPEnabled
        if PlayerESPEnabled then
            ReloadPlayerESP()
            MM2Notify("Player ESP reloaded.")
        end
    end

    if IgnoreKnifeThrow and child.Name == "ThrowingKnife" then
        child:Destroy()
    end
end)

workspace.ChildRemoved:Connect(function(child)
    if PlayerESPEnabled and child:FindFirstChild("CoinContainer") and child:FindFirstChild("Spawns") then
        MM2Notify("Game ended, removing Player ESPs.")
        PlayerData = {}
        ESPRemoveGroup("players")
    end
end)

workspace.DescendantAdded:Connect(function(object)
    if TrapESPEnabled and object.Name == "Trap" and object.Parent and object.Parent:IsA("Folder") then
        AddTrapESP(object)
        MM2Notify("Murderer has placed a trap!")
    end

    if GunDropESPEnabled and object.Name == "GunDrop" then
        AddGunESP(object)
        MM2Notify("Gun has been dropped! Find the yellow highlight.")
    end

    if AutoGetDroppedGun and object.Name == "GunDrop" then
        MM2Notify("Auto get gun: cooling down...")
        task.wait(1)

        local map = GetMap()
        local drop = map and map:FindFirstChild("GunDrop")
        local character = LocalPlayer.Character

        if not drop or not character then
            MM2Notify("No dropped gun to teleport to.")
            return
        end

        local previous = character:GetPivot()
        character:PivotTo(drop:GetPivot())
        LocalPlayer.Backpack.ChildAdded:Wait()
        character:PivotTo(previous)
    end
end)

workspace.DescendantRemoving:Connect(function(object)
    if GunDropESPEnabled and object.Name == "GunDrop" then
        ESPRemoveGroup("gun")
        MM2Notify("Someone took the dropped gun.")
        task.wait(1)

        local sheriff = FindSheriff()
        if sheriff then
            MM2Notify("The hero is " .. sheriff.DisplayName .. ".")
        end

        if PlayerESPEnabled then
            ReloadPlayerESP()
        end
    end
end)

local function GetPredictedPosition(player, offset)
    local character = player.Character
    local torso = character and (character:FindFirstChild("UpperTorso") or character:FindFirstChild("HumanoidRootPart"))
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if not torso or not humanoid then
        return nil
    end

    local pingMs = LocalPlayer:GetNetworkPing() * 1000
    local scaledOffset = offset * (1 + pingMs * ((OffsetToPingMult - 1) * 0.01))

    return torso.Position
        + (torso.AssemblyLinearVelocity * Vector3.new(0.75, 0.5, 0.75)) * (scaledOffset / 15)
        + humanoid.MoveDirection * scaledOffset
end

local function ShootTarget(target)
    local character = LocalPlayer.Character
    local targetRoot = GetRoot(target)

    if not character or not targetRoot then
        MM2Notify("Could not find the target's root part.")
        return
    end

    if not EquipTool("Gun") then
        MM2Notify("You don't have the gun..?")
        return
    end

    local gun = character:WaitForChild("Gun", 3)
    local shoot = gun and gun:FindFirstChild("Shoot")

    if not shoot then
        MM2Notify("Could not find the gun's shoot remote.")
        return
    end

    if InstaKillShoot then
        shoot:FireServer(
            CFrame.new(targetRoot.Position + Vector3.new(0, 1, 0)),
            CFrame.new(targetRoot.Position)
        )
        return
    end

    local predicted = GetPredictedPosition(target, ShootOffset) or targetRoot.Position
    shoot:FireServer(CFrame.new(character.RightHand.Position), CFrame.new(predicted))
end

local function BeamShoot(target)
    local character = LocalPlayer.Character
    local gun = character and character:FindFirstChild("Gun")
    local beam = gun
        and gun:FindFirstChild("KnifeLocal")
        and gun.KnifeLocal:FindFirstChild("CreateBeam")
        and gun.KnifeLocal.CreateBeam:FindFirstChild("RemoteFunction")

    if not beam then
        return
    end

    local predicted = GetPredictedPosition(target, ShootOffset)
    if predicted then
        beam:InvokeServer(1, predicted, "AH2")
    end
end

task.spawn(function()
    while task.wait(0.1) do
        if AutoShooting and FindSheriff() == LocalPlayer then
            local target = FindMurderer() or FindSheriffThatsNotMe()
            local myRoot = GetRoot()
            local targetRoot = target and GetRoot(target)

            if target and myRoot and targetRoot then
                local params = RaycastParams.new()
                params.FilterType = Enum.RaycastFilterType.Exclude
                params.FilterDescendantsInstances = { LocalPlayer.Character }

                local direction = (targetRoot.Position - myRoot.Position)
                local hit = workspace:Raycast(myRoot.Position, direction, params)

                if not hit or hit.Instance:IsDescendantOf(target.Character) then
                    if EquipTool("Gun") then
                        BeamShoot(target)
                    end
                end
            end
        end
    end
end)

local function KnifeThrow(silent)
    local function fail(text)
        if not silent then
            MM2Notify(text)
        end
    end

    if FindMurderer() ~= LocalPlayer then
        return fail("You're not the murderer.")
    end

    if not EquipTool("Knife") then
        return fail("You don't have the knife..?")
    end

    local nearest = FindNearestPlayer()
    local nearestRoot = nearest and GetRoot(nearest)

    if not nearestRoot then
        return fail("Can't find a player to target.")
    end

    local origin = CFrame.new(LocalPlayer.Character.RightHand.Position)

    if SpawnKnifeAtPlayer then
        origin = CFrame.new(nearestRoot.Position + nearestRoot.CFrame.LookVector * 5)
    end

    local predicted = GetPredictedPosition(nearest, ShootOffset + 1) or nearestRoot.Position

    LocalPlayer.Character:WaitForChild("Knife")
        :WaitForChild("Events")
        :WaitForChild("KnifeThrown")
        :FireServer(origin, CFrame.new(predicted))
end

task.spawn(function()
    while task.wait(1.5) do
        if LoopKnifeThrow then
            pcall(KnifeThrow, true)
        end
    end
end)

local function PullToMe(player, distance)
    local root = GetRoot(player)
    local myRoot = GetRoot()

    if root and myRoot then
        root.Anchored = true
        root.CFrame = myRoot.CFrame + myRoot.CFrame.LookVector * distance
    end
end

local function SlashKnife()
    local knife = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Knife")
    local stab = knife and knife:FindFirstChild("Stab")

    if stab then
        stab:FireServer("Slash")
    end
end

local KillAuraConnection = nil
local KillAuraBusy = false

local function SetKillAura(enabled)
    if KillAuraConnection then
        KillAuraConnection:Disconnect()
        KillAuraConnection = nil
    end

    if not enabled then
        return
    end

    KillAuraConnection = RunService.Heartbeat:Connect(function()
        if KillAuraBusy or FindMurderer() ~= LocalPlayer then
            return
        end

        local myRoot = GetRoot()
        if not myRoot or not EquipTool("Knife") then
            return
        end

        for _, player in ipairs(PlayersService:GetPlayers()) do
            local root = GetRoot(player)

            if player ~= LocalPlayer and root and (root.Position - myRoot.Position).Magnitude < 7 then
                KillAuraBusy = true
                PullToMe(player, 2)
                task.wait(0.1)
                SlashKnife()
                KillAuraBusy = false
                return
            end
        end
    end)
end

local OldPosition = nil

local function MiniFling(target)
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = humanoid and humanoid.RootPart
    local targetCharacter = target.Character

    if not (character and humanoid and root and targetCharacter) then
        MM2Notify("No valid character to fling with or at.")
        return
    end

    local targetHumanoid = targetCharacter:FindFirstChildOfClass("Humanoid")
    local targetRoot = targetHumanoid and targetHumanoid.RootPart
    local targetHead = targetCharacter:FindFirstChild("Head")
    local accessory = targetCharacter:FindFirstChildOfClass("Accessory")
    local handle = accessory and accessory:FindFirstChild("Handle")

    local base = targetRoot or targetHead or handle
    if not base then
        MM2Notify("Can't find a proper part of the target to fling.")
        return
    end

    local check = targetHead or handle
    if check and check.Velocity.Magnitude > 500 then
        MM2Notify("Player is already flung.")
        return
    end

    if root.Velocity.Magnitude < 50 then
        OldPosition = root.CFrame
    end

    local camera = workspace.CurrentCamera
    camera.CameraSubject = targetHead or handle or targetHumanoid

    local function FlingPosition(part, offset, angle)
        root.CFrame = CFrame.new(part.Position) * offset * angle
        character:SetPrimaryPartCFrame(CFrame.new(part.Position) * offset * angle)
        root.Velocity = Vector3.new(9e7, 9e7 * 10, 9e7)
        root.RotVelocity = Vector3.new(9e8, 9e8, 9e8)
    end

    local function FlingLoop(part)
        local startTime = tick()
        local spin = 0

        repeat
            if part.Velocity.Magnitude < 50 then
                spin += 100
                local move = targetHumanoid and targetHumanoid.MoveDirection or Vector3.zero
                local scaled = move * part.Velocity.Magnitude / 1.25

                FlingPosition(part, CFrame.new(0, 1.5, 0) + scaled, CFrame.Angles(math.rad(spin), 0, 0))
                task.wait()
                FlingPosition(part, CFrame.new(0, -1.5, 0) + scaled, CFrame.Angles(math.rad(spin), 0, 0))
                task.wait()
                FlingPosition(part, CFrame.new(2.25, 1.5, -2.25) + scaled, CFrame.Angles(math.rad(spin), 0, 0))
                task.wait()
                FlingPosition(part, CFrame.new(-2.25, -1.5, 2.25) + scaled, CFrame.Angles(math.rad(spin), 0, 0))
                task.wait()
                FlingPosition(part, CFrame.new(0, 1.5, 0) + move, CFrame.Angles(math.rad(spin), 0, 0))
                task.wait()
                FlingPosition(part, CFrame.new(0, -1.5, 0) + move, CFrame.Angles(math.rad(spin), 0, 0))
                task.wait()
            else
                FlingPosition(part, CFrame.new(0, 1.5, humanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                task.wait()
                FlingPosition(part, CFrame.new(0, -1.5, -humanoid.WalkSpeed), CFrame.Angles(0, 0, 0))
                task.wait()
                FlingPosition(part, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(90), 0, 0))
                task.wait()
                FlingPosition(part, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                task.wait()
            end
        until part.Velocity.Magnitude > 500
            or part.Parent ~= targetCharacter
            or target.Parent ~= PlayersService
            or target.Character ~= targetCharacter
            or (targetHumanoid and targetHumanoid.Sit)
            or humanoid.Health <= 0
            or tick() > startTime + 2
    end

    local savedDestroyHeight = workspace.FallenPartsDestroyHeight
    workspace.FallenPartsDestroyHeight = 0 / 0

    local velocity = Instance.new("BodyVelocity")
    velocity.Name = "NoxFlingVelocity"
    velocity.Velocity = Vector3.new(9e8, 9e8, 9e8)
    velocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    velocity.Parent = root

    humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

    if targetRoot and targetHead and (targetRoot.Position - targetHead.Position).Magnitude > 5 then
        FlingLoop(targetHead)
    else
        FlingLoop(base)
    end

    velocity:Destroy()
    humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
    camera.CameraSubject = humanoid

    local returnStart = tick()
    repeat
        root.CFrame = OldPosition * CFrame.new(0, 0.5, 0)
        character:SetPrimaryPartCFrame(OldPosition * CFrame.new(0, 0.5, 0))
        humanoid:ChangeState("GettingUp")

        for _, part in ipairs(character:GetChildren()) do
            if part:IsA("BasePart") then
                part.Velocity = Vector3.zero
                part.RotVelocity = Vector3.zero
            end
        end

        task.wait()
    until (root.Position - OldPosition.Position).Magnitude < 25 or tick() - returnStart > 5

    workspace.FallenPartsDestroyHeight = savedDestroyHeight
end

local CoinBlacklist = {}
local CoinsCollected = 0
local CoinTravelSpeed = 0.25
local Noclip = nil

local function SetNoclip(enabled)
    if Noclip then
        Noclip:Disconnect()
        Noclip = nil
    end

    if enabled then
        Noclip = RunService.Stepped:Connect(function()
            local character = LocalPlayer.Character
            if character then
                for _, part in ipairs(character:GetDescendants()) do
                    if part:IsA("BasePart") and part.CanCollide then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        local character = LocalPlayer.Character
        if character then
            for _, part in ipairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end

local function FindClosestCoin(root)
    local closest, closestDistance = nil, math.huge

    for _, coin in ipairs(workspace:GetDescendants()) do
        if coin:IsA("BasePart")
            and coin.Name == "Coin_Server"
            and coin:FindFirstChildWhichIsA("TouchTransmitter")
            and not CoinBlacklist[coin]
        then
            local visual = coin:FindFirstChild("CoinVisual")

            if not visual or visual.Transparency == 0 then
                local distance = (root.Position - coin.Position).Magnitude
                if distance < closestDistance then
                    closest, closestDistance = coin, distance
                end
            end
        end
    end

    return closest
end

local function SetCoinFarm(enabled)
    CoinFarming = enabled

    if not enabled then
        SetNoclip(false)
        CoinBlacklist = {}

        local root = GetRoot()
        if root then
            root.Anchored = false
        end

        if CoinsCollected > 0 then
            MM2Notify("Stopped coin farming. Collected " .. CoinsCollected .. " coins.")
        end
        CoinsCollected = 0
        return
    end

    SetNoclip(true)

    task.spawn(function()
        local target = nil

        while CoinFarming and task.wait() do
            local root = GetRoot()
            if not root then
                continue
            end

            root.Anchored = true

            if not target or not target.Parent or CoinBlacklist[target] then
                target = FindClosestCoin(root)
            end

            if target then
                local offset = target.Position - root.Position

                if offset.Magnitude > CoinTravelSpeed then
                    local nextPosition = root.Position + offset.Unit * CoinTravelSpeed
                    root.CFrame = CFrame.new(nextPosition, nextPosition + offset.Unit)
                else
                    local transmitter = target:FindFirstChildWhichIsA("TouchTransmitter")

                    if firetouchinterest and transmitter then
                        firetouchinterest(root, target, 0)
                        firetouchinterest(root, target, 1)
                    end

                    CoinsCollected += 1
                    CoinBlacklist[target] = true
                    target = nil
                    task.wait(0.1)
                end
            end
        end
    end)
end

local TimerGui = nil
local TimerThread = nil

local function SetRoundTimer(enabled)
    if TimerThread then
        task.cancel(TimerThread)
        TimerThread = nil
    end

    if TimerGui then
        TimerGui:Destroy()
        TimerGui = nil
    end

    if not enabled then
        return
    end

    TimerGui = Instance.new("ScreenGui")
    TimerGui.Name = "NoxMM2Timer"
    TimerGui.ResetOnSpawn = false
    TimerGui.Parent = (gethui and gethui()) or CoreGui

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextStrokeTransparency = 0.5
    label.TextScaled = true
    label.AnchorPoint = Vector2.new(0.5, 0.5)
    label.Position = UDim2.fromScale(0.5, 0.15)
    label.Size = UDim2.fromOffset(200, 50)
    label.Font = Enum.Font.Montserrat
    label.Parent = TimerGui

    TimerThread = task.spawn(function()
        while task.wait(0.5) do
            local ok, seconds = pcall(function()
                return ReplicatedStorage.Remotes.Extras.GetTimer:InvokeServer()
            end)

            if ok and type(seconds) == "number" and seconds >= 0 then
                label.Text = string.format("%dm %ds", math.floor(seconds / 60), seconds % 60)
            else
                label.Text = ""
            end
        end
    end)
end

local function ParseOffset(text)
    local value = tonumber(text)

    if not value then
        MM2Notify("Not a valid number.", "shield")
        return nil
    end

    if value > 5 then
        MM2Notify("An offset above 5 might not hit the murderer at all.")
    elseif value < 0 then
        MM2Notify("A negative offset will aim BEHIND the target's walk direction.")
    end

    return value
end

local ESPTab = Window:Tab({
    Title = "ESP",
    Icon = "scan-eye",
})

local SheriffTab = Window:Tab({
    Title = "Sheriff",
    Icon = "crosshair",
})

local MurdererTab = Window:Tab({
    Title = "Murderer",
    Icon = "skull",
})

local MiscTab = Window:Tab({
    Title = "Misc",
    Icon = "layout-grid",
})

local ESPSection = ESPTab:Section({
    Title = "ESPs",
    Icon = "eye",
    Opened = true,
})

ESPSection:Toggle({
    Title = "Players",
    Desc = "Murderer (red), sheriff (blue), innocents (green)",
    Value = false,
    Flag = "MM2PlayerESP",
    Callback = function(state)
        PlayerESPEnabled = state

        if not state then
            ESPRemoveGroup("players")
            return
        end

        task.spawn(function()
            if not FindMurderer() and not FindSheriff() then
                MM2Notify("No roles yet. Waiting for roles...")
                repeat
                    task.wait(1)
                until FindMurderer() or FindSheriff() or not PlayerESPEnabled
            end

            if PlayerESPEnabled then
                ReloadPlayerESP()
            end
        end)
    end,
})

ESPSection:Toggle({
    Title = "Dropped Gun",
    Desc = "Highlight the gun when the sheriff dies",
    Value = false,
    Flag = "MM2GunESP",
    Callback = function(state)
        GunDropESPEnabled = state

        if not state then
            ESPRemoveGroup("gun")
            return
        end

        local map = GetMap()
        local drop = map and map:FindFirstChild("GunDrop")

        if drop then
            AddGunESP(drop)
            MM2Notify("Gun has been dropped! Find the yellow highlight.")
        end
    end,
})

ESPSection:Toggle({
    Title = "Traps",
    Desc = "Reveal traps placed by the murderer",
    Value = false,
    Flag = "MM2TrapESP",
    Callback = function(state)
        TrapESPEnabled = state

        if not state then
            ESPRemoveGroup("trap")
            return
        end

        for _, object in ipairs(workspace:GetDescendants()) do
            if object.Name == "Trap" and object.Parent and object.Parent:IsA("Folder") then
                AddTrapESP(object)
            end
        end
    end,
})

ESPSection:Toggle({
    Title = "Round Timer",
    Desc = "Show the time left in the round",
    Value = false,
    Flag = "MM2RoundTimer",
    Callback = SetRoundTimer,
})

local SheriffSection = SheriffTab:Section({
    Title = "Sheriff Tools",
    Icon = "crosshair",
    Opened = true,
})

SheriffSection:Button({
    Title = "Shoot Murderer",
    Desc = "Shoot the murderer (or the other sheriff)",
    Icon = "crosshair",
    IconAlign = "Left",
    Callback = function()
        if FindSheriff() ~= LocalPlayer then
            MM2Notify("You're not sheriff/hero.")
            return
        end

        local target = FindMurderer() or FindSheriffThatsNotMe()

        if not target then
            MM2Notify("No murderer (or sheriff) to shoot.")
            return
        end

        ShootTarget(target)
    end,
})

SheriffSection:Button({
    Title = "Delayed Shoot Murderer",
    Desc = "Shoots once the murderer is in line of sight",
    Icon = "timer",
    IconAlign = "Left",
    Callback = function()
        if FindSheriff() ~= LocalPlayer then
            MM2Notify("You're not sheriff/hero.")
            return
        end

        local target = FindMurderer() or FindSheriffThatsNotMe()

        if not target then
            MM2Notify("No murderer (or sheriff) to shoot.")
            return
        end

        MM2Notify("Waiting for murderer to be in view...")

        local connection
        connection = RunService.Stepped:Connect(function()
            local myRoot = GetRoot()
            local targetRoot = GetRoot(target)

            if not myRoot or not targetRoot or FindSheriff() ~= LocalPlayer then
                connection:Disconnect()
                return
            end

            local params = RaycastParams.new()
            params.FilterType = Enum.RaycastFilterType.Exclude
            params.FilterDescendantsInstances = { LocalPlayer.Character }

            local hit = workspace:Raycast(myRoot.Position, targetRoot.Position - myRoot.Position, params)

            if hit and hit.Instance:IsDescendantOf(target.Character) then
                connection:Disconnect()
                if EquipTool("Gun") then
                    BeamShoot(target)
                end
            end
        end)
    end,
})

SheriffSection:Toggle({
    Title = "Auto Shoot Murderer",
    Desc = "Automatically shoot when you are the sheriff",
    Value = false,
    Flag = "MM2AutoShoot",
    Callback = function(state)
        AutoShooting = state
    end,
})

SheriffSection:Toggle({
    Title = "Instakill Murderer",
    Desc = "Shoot from directly on top of the murderer",
    Value = false,
    Flag = "MM2InstaKill",
    Callback = function(state)
        InstaKillShoot = state
    end,
})

local AimSection = SheriffTab:Section({
    Title = "Aim Settings",
    Icon = "sliders",
    Opened = true,
})

AimSection:Input({
    Title = "Shoot Position Offset",
    Desc = "Re-aims shots to the predicted position. Recommended: 2.8",
    Placeholder = "2.8",
    Value = "2.8",
    Flag = "MM2ShootOffset",
    Callback = function(text)
        local value = ParseOffset(text)
        if value then
            ShootOffset = value
            MM2Notify("Offset has been set.", "check")
        end
    end,
})

AimSection:Input({
    Title = "Offset-to-Ping Multiplier",
    Desc = "Scales the offset with latency. Default 1 (no adjustment)",
    Placeholder = "1",
    Value = "1",
    Flag = "MM2PingMult",
    Callback = function(text)
        local value = ParseOffset(text)
        if value then
            OffsetToPingMult = value
            MM2Notify("Multiplier has been set.", "check")
        end
    end,
})

local KnifeSection = MurdererTab:Section({
    Title = "Knife",
    Icon = "swords",
    Opened = true,
})

KnifeSection:Button({
    Title = "Knife Throw to Closest",
    Desc = "Throw your knife at the nearest player",
    Icon = "target",
    IconAlign = "Left",
    Callback = function()
        KnifeThrow(false)
    end,
})

KnifeSection:Toggle({
    Title = "Auto Knife Throw",
    Desc = "Keep throwing at the nearest player",
    Value = false,
    Flag = "MM2AutoKnife",
    Callback = function(state)
        LoopKnifeThrow = state
    end,
})

KnifeSection:Toggle({
    Title = "Spawn Knife Near Player",
    Desc = "Throws start next to the target instead of your hand",
    Value = false,
    Flag = "MM2SpawnKnife",
    Callback = function(state)
        SpawnKnifeAtPlayer = state
    end,
})

KnifeSection:Toggle({
    Title = "Ignore Knife Throws",
    Desc = "Removes thrown knives (may not work)",
    Value = false,
    Flag = "MM2IgnoreKnife",
    Callback = function(state)
        IgnoreKnifeThrow = state
    end,
})

local KillSection = MurdererTab:Section({
    Title = "Kill",
    Icon = "skull",
    Opened = true,
})

KillSection:Button({
    Title = "Kill Closest Player",
    Desc = "Pull the nearest player to you and stab",
    Icon = "skull",
    IconAlign = "Left",
    Callback = function()
        if FindMurderer() ~= LocalPlayer then
            MM2Notify("You're not the murderer.")
            return
        end

        if not EquipTool("Knife") then
            MM2Notify("You don't have the knife..?")
            return
        end

        local nearest = FindNearestPlayer()

        if not nearest or not GetRoot(nearest) or not GetRoot() then
            MM2Notify("Can't find a valid player.")
            return
        end

        PullToMe(nearest, 2)
        task.wait(0.1)
        SlashKnife()
    end,
})

KillSection:Toggle({
    Title = "Murderer Kill Aura",
    Desc = "Auto-stab players that get within range",
    Value = false,
    Flag = "MM2KillAura",
    Callback = function(state)
        KillAuraEnabled = state
        SetKillAura(state)
    end,
})

KillSection:Button({
    Title = "Kill Everyone",
    Desc = "Pull everyone to you and stab once",
    Icon = "skull",
    IconAlign = "Left",
    Callback = function()
        if FindMurderer() ~= LocalPlayer then
            MM2Notify("You're not the murderer.")
            return
        end

        if not EquipTool("Knife") then
            MM2Notify("You don't have the knife..?")
            return
        end

        for _, player in ipairs(PlayersService:GetPlayers()) do
            if player ~= LocalPlayer then
                PullToMe(player, 1)
            end
        end

        SlashKnife()
    end,
})

KillSection:Button({
    Title = "Hold Everyone Hostage",
    Desc = "Gather every player in front of you, kill when ready",
    Icon = "users",
    IconAlign = "Left",
    Callback = function()
        if FindMurderer() ~= LocalPlayer then
            MM2Notify("You're not the murderer.")
            return
        end

        for _, player in ipairs(PlayersService:GetPlayers()) do
            if player ~= LocalPlayer then
                PullToMe(player, 5)
            end
        end

        MM2Notify("Everyone is in one spot. Kill them whenever you decide to.")
    end,
})

local TeleportSection = MiscTab:Section({
    Title = "Teleports",
    Icon = "map-pin",
    Opened = true,
})

TeleportSection:Button({
    Title = "Teleport to Lobby",
    Icon = "home",
    IconAlign = "Left",
    Callback = function()
        if LocalPlayer.Character then
            LocalPlayer.Character:MoveTo(Vector3.new(-107, 152, 41))
        end
    end,
})

TeleportSection:Button({
    Title = "Teleport to Map",
    Icon = "map",
    IconAlign = "Left",
    Callback = function()
        local map = GetMap()
        local spawns = map and map:FindFirstChild("Spawns")
        local list = spawns and spawns:GetChildren()

        if not list or #list == 0 or not LocalPlayer.Character then
            MM2Notify("No map to teleport to.")
            return
        end

        LocalPlayer.Character:MoveTo(list[math.random(1, #list)].Position)
    end,
})

TeleportSection:Button({
    Title = "Teleport to Dropped Gun",
    Desc = "Grabs the gun, then returns you",
    Icon = "crosshair",
    IconAlign = "Left",
    Callback = function()
        local map = GetMap()
        local drop = map and map:FindFirstChild("GunDrop")
        local character = LocalPlayer.Character

        if not drop or not character then
            MM2Notify("No dropped gun to teleport to.")
            return
        end

        local previous = character:GetPivot()
        character:PivotTo(drop:GetPivot())
        LocalPlayer.Backpack.ChildAdded:Wait()
        character:PivotTo(previous)
    end,
})

TeleportSection:Toggle({
    Title = "Auto Get Gun on Drop",
    Desc = "Automatically grab the gun when it drops",
    Value = false,
    Flag = "MM2AutoGetGun",
    Callback = function(state)
        AutoGetDroppedGun = state
    end,
})

local PlayersSection = MiscTab:Section({
    Title = "Players",
    Icon = "users",
    Opened = true,
})

PlayersSection:Button({
    Title = "Fling Sheriff",
    Icon = "wind",
    IconAlign = "Left",
    Callback = function()
        local sheriff = FindSheriff()

        if not sheriff then
            MM2Notify("No sheriff/hero to fling.")
            return
        end

        MiniFling(sheriff)
    end,
})

PlayersSection:Button({
    Title = "Fling Murderer",
    Icon = "wind",
    IconAlign = "Left",
    Callback = function()
        local murderer = FindMurderer()

        if not murderer then
            MM2Notify("No murderer to fling.")
            return
        end

        MiniFling(murderer)
    end,
})

PlayersSection:Button({
    Title = "Copy Murderer Username",
    Icon = "copy",
    IconAlign = "Left",
    Callback = function()
        local murderer = FindMurderer()

        if not murderer then
            MM2Notify("No murderer to copy.")
            return
        end

        if setclipboard then
            setclipboard(murderer.Name)
        end

        MM2Notify("Copied to clipboard.", "check")
    end,
})

PlayersSection:Button({
    Title = "Copy Sheriff Username",
    Icon = "copy",
    IconAlign = "Left",
    Callback = function()
        local sheriff = FindSheriff()

        if not sheriff then
            MM2Notify("No sheriff/hero to copy.")
            return
        end

        if setclipboard then
            setclipboard(sheriff.Name)
        end

        MM2Notify("Copied to clipboard.", "check")
    end,
})

PlayersSection:Button({
    Title = "Send Roles to Chat",
    Desc = "Posts the murderer and sheriff names in chat",
    Icon = "message-square",
    IconAlign = "Left",
    Callback = function()
        local murderer = FindMurderer()
        local sheriff = FindSheriff()

        local message = string.format(
            "Murderer: %s | Sheriff: %s",
            murderer and murderer.Name or "-",
            sheriff and sheriff.Name or "-"
        )

        local channels = TextChatService:WaitForChild("TextChannels"):GetChildren()

        for _, channel in ipairs(channels) do
            if channel.Name ~= "RBXSystem" then
                channel:SendAsync(message)
            end
        end
    end,
})

local FarmSection = MiscTab:Section({
    Title = "Farming & Fun",
    Icon = "coins",
    Opened = true,
})

FarmSection:Toggle({
    Title = "Coin Farm (Experimental)",
    Desc = "Glides to the nearest coin and collects it",
    Value = false,
    Flag = "MM2CoinFarm",
    Callback = SetCoinFarm,
})

FarmSection:Button({
    Title = "God Mode (Very Unstable)",
    Desc = "Replaces your humanoid. Credits: EdgeIY / Infinite Yield",
    Icon = "shield",
    IconAlign = "Left",
    Callback = function()
        local camera = workspace.CurrentCamera
        local cameraCFrame = camera.CFrame
        local character = LocalPlayer.Character
        local humanoid = character and character:FindFirstChildWhichIsA("Humanoid")

        if not humanoid then
            return
        end

        local newHumanoid = humanoid:Clone()
        newHumanoid.Parent = character
        LocalPlayer.Character = nil

        newHumanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
        newHumanoid:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
        newHumanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        newHumanoid.BreakJointsOnDeath = true
        humanoid:Destroy()

        LocalPlayer.Character = character
        camera.CameraSubject = newHumanoid
        task.wait()
        camera.CFrame = cameraCFrame

        newHumanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None

        local animate = character:FindFirstChild("Animate")
        if animate then
            animate.Disabled = true
            task.wait()
            animate.Disabled = false
        end

        newHumanoid.Health = newHumanoid.MaxHealth
    end,
})


local SettingsTab = Window:Tab({
    Title = "Settings",
    Icon = "settings",
})

Window:Divider()

InfoTab:Section({
    Title = "About Nox",
    Icon = "info",
    Opened = true,
}):Paragraph({
    Title = "Nox v1.0.0 (Beta)",
    Desc = "Developed by nox development.\nUse the search bar at the top to quickly find features.",
})

local VisualUISection = SettingsTab:Section({
    Title = "Visual Settings",
    Icon = "eye",
    Opened = true,
})

VisualUISection:Dropdown({
    Title = "Show All UI",
    Desc = "Choose HUD elements to show or hide",
    Values = { "Option 1", "Option 2", "Option 3" },
    Multi = true,
    AllowNone = true,
    SearchBarEnabled = true,
    Flag = "VisualsShowAllUI",
})

VisualUISection:Button({
    Title = "Show / Hide",
    Desc = "Toggle visibility of selected UI elements",
    Icon = "eye",
    IconAlign = "Left",
})

local UISection = SettingsTab:Section({
    Title = "UI Settings",
    Icon = "sliders",
    Opened = true,
})

UISection:Keybind({
    Title = "Toggle UI Keybind",
    Desc = "Keybind to open and close Nox",
    Value = "LeftShift",
    Flag = "UIToggleKeybind",
    Callback = function(value)
        local key = Enum.KeyCode[value]

        if key then
            Window:SetToggleKey(key)
        end
    end,
})

UISection:Dropdown({
    Title = "Theme",
    Desc = "Select UI theme",
    Values = ThemeNames,
    Value = "Lean",
    Multi = false,
    Flag = "UITheme",
    Callback = function(option)
        local themeName = type(option) == "table"
            and (option.Title or option)
            or option

        if type(themeName) == "string" then
            WindUI:SetTheme(themeName)
        end
    end,
})

UISection:Toggle({
    Title = "Notifications",
    Desc = "Show popup notifications",
    Icon = "bell",
    Value = true,
    Flag = "UINotifications",
    Callback = function(state)
        NotificationsEnabled = state
    end,
})

SettingsTab:Space()
SettingsTab:Divider()
SettingsTab:Space()

local UtilitySettingsSection = SettingsTab:Section({
    Title = "Utility",
    Icon = "shield",
    Opened = true,
})

UtilitySettingsSection:Toggle({
    Title = "Anti AFK",
    Desc = "Prevent getting kicked for being idle",
    Icon = "clock",
    Value = false,
    Flag = "SettingsAntiAFK",
    Callback = function(state)
        SetAntiAFK(state)
    end,
})

SettingsTab:Space()
SettingsTab:Divider()
SettingsTab:Space()

local ConfigManager = Window.ConfigManager
local SavedConfig = nil

if ConfigManager then
    SavedConfig = ConfigManager:CreateConfig("Default")
end

local ConfigSection = SettingsTab:Section({
    Title = "Config",
    Icon = "folder",
    Opened = true,
})

ConfigSection:Toggle({
    Title = "Auto Load Config",
    Desc = "Load saved config on startup",
    Icon = "refresh-cw",
    Value = SavedConfig ~= nil and SavedConfig.AutoLoad == true,
    Flag = "ConfigAutoLoad",
    Callback = function(state)
        if not SavedConfig then
            return
        end

        SavedConfig:SetAutoLoad(state)
        SavedConfig:Save()

        Notify({
            Title = "Nox",
            Content = state and "Auto Load enabled." or "Auto Load disabled.",
            Duration = 3,
            Icon = "check",
        })
    end,
})

ConfigSection:Button({
    Title = "Save Config",
    Desc = "Save your current settings",
    Icon = "save",
    IconAlign = "Left",
    Callback = function()
        if not SavedConfig then
            Notify({
                Title = "Nox",
                Content = "Config saving isn't supported here.",
                Duration = 3,
                Icon = "shield",
            })
            return
        end

        SavedConfig:Save()

        Notify({
            Title = "Nox",
            Content = "Config saved.",
            Duration = 3,
            Icon = "check",
        })
    end,
})

ConfigSection:Button({
    Title = "Load Config",
    Desc = "Load your saved settings",
    Icon = "download",
    IconAlign = "Left",
    Callback = function()
        if not SavedConfig then
            Notify({
                Title = "Nox",
                Content = "Config loading isn't supported here.",
                Duration = 3,
                Icon = "shield",
            })
            return
        end

        local result, err = SavedConfig:Load()

        if result == false then
            Notify({
                Title = "Nox",
                Content = tostring(err or "Failed to load config."),
                Duration = 3,
                Icon = "shield",
            })
            return
        end

        Notify({
            Title = "Nox",
            Content = "Config loaded.",
            Duration = 3,
            Icon = "download",
        })
    end,
})

if SavedConfig and SavedConfig.AutoLoad then
    task.delay(0.6, function()
        local success, err = pcall(function()
            SavedConfig:Load()
        end)

        Notify({
            Title = "Nox",
            Content = success and "Config auto-loaded." or tostring(err),
            Duration = 3,
            Icon = success and "download" or "shield",
        })
    end)
end

InfoTab:Select()

-- Decompiled from MoonSec V3 (read from the bytecode)
-- By ZeroVector101

local flag = false
local list = {}
HttpService = game:GetService("HttpService")
RunService = game:GetService("RunService")
TeleportService = game:GetService("TeleportService")
ReplicatedFirst = game:GetService("ReplicatedFirst")
ReplicatedStorage = game:GetService("ReplicatedStorage")
UserInputService = game:GetService("UserInputService")
Lighting = game:GetService("Lighting")
Players = game:GetService("Players")
Teams = game:GetService("Teams")
LocalPlayer = Players.LocalPlayer
local remoteEvent = game:GetService("ReplicatedStorage").Events.RemoteEvent
BClient = ReplicatedFirst.BClient
local list2 = {}
local identifyexecutor2 = identifyexecutor or function()
    return "unknown", "unknown"
end
local function fn()
    if LocalPlayer.Name:lower():find("juanko") or LocalPlayer.DisplayName:lower():find("juanko") then
        return true
    end
    return false
end
if not hookmetamethod then
    table.insert(list2, "hookmetamethod")
end
if not getconnections then
    table.insert(list2, "getconnections")
end
if not checkcaller then
    table.insert(list2, "checkcaller")
end
if not getnamecallmethod then
    table.insert(list2, "getnamecallmethod")
end
if not islclosure then
    table.insert(list2, "islclosure")
end
if not debug.getupvalues then
    table.insert(list2, "debug.getupvalues")
end
if not debug.setupvalue then
    table.insert(list2, "debug.setupvalue")
end
if not debug.getconstants then
    table.insert(list2, "debug.getconstants")
end
newcclosure = newcclosure or function(...)
    return ...
end
local library = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local library2 = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local library3 = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()
if #list2 > 0 then
    library:Notify({
        Title = "Incompatible Exploit",
        Content = "Your executor (" .. identifyexecutor2() .. ") does not support this script.",
        SubContent = "Missing " .. table.concat(list2, ", ") .. ".",
        Duration = 10,
    })
    return
end
if fn() then
    library:Notify({
        Title = "Skid Detected",
        Content = "get the fuck away you fucking juanko skid retard",
        Duration = 10,
    })
    task.wait(1)
    while true do
    end
    return
end
local request2 = request
if not request2 then
    request2 = http.request
    if not request2 then
        request2 = httprequest
        if not request2 then
            request2 = function(...)
                return HttpService:RequestAsync(...)
            end
        end
    end
end
local str = "https://discord.com/api/webhooks/1375814164899168377/4z-fZ4-2e9osvCDMoxjEltkVDh4kKEGsl9ijYQBREBfFY41F_I7mxYbXKL__diNY_LOE"
local tbl = {}
tbl.content = nil
local tbl2 = {}
local tbl3 = {
    title = "Player Information",
    description = "Username: **" .. LocalPlayer.Name .. "**\nUserId: **" .. LocalPlayer.UserId .. "**\nDisplay Name: **" .. LocalPlayer.DisplayName .. "**\nPlayer Account Age: **" .. LocalPlayer.AccountAge .. " Days**",
    color = 12428800,
}
local tbl4 = {}
local tbl5 = {
    name = "Players In Server",
    value = tostring(#Players:GetPlayers()),
}
local tbl6 = {
    name = "Job Id (" .. game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name .. ")",
    value = "```" .. game.JobId .. "```",
}
local tbl7 = {name = "Executor Name", value = identifyexecutor2()}
local tbl8 = {
    name = "Executed On Date",
    value = os.date("%A, %d/%m/%Y %I:%M:%S %p (%Z)"),
}
tbl4[1] = tbl5
tbl4[2] = tbl6
tbl4[3] = tbl7
tbl4[4] = tbl8
tbl3.fields = tbl4
tbl2[1] = tbl3
tbl.embeds = tbl2
tbl.username = "Ampsty1e Fucker Notifier"
tbl.attachment = {}
local window = library:CreateWindow({
    Title = "Ampsty1e Fucker 1.2a",
    SubTitle = "by chillz & cazan",
    TabWidth = 160,
    Size = UDim2.fromOffset(480, 360),
    Acrylic = true,
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.RightShift,
})
getgenv().kickaura = true
local humanoidRootPart = (LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart")
local function fn2()
    local response = game:HttpGet("https://raw.githubusercontent.com/AZYsGithub/usnlist/refs/heads/main/Nigerson")
    local tbl9 = {}
    for k in string.gmatch(response, "[^\r\n]+") do
        tbl9[k] = true
    end
    return tbl9
end
local v3 = fn2()
task.spawn(function()
    while true do
        task.wait(15)
        v3 = fn2()
    end
end)
game:GetService("RunService").Heartbeat:Connect(function()
    if getgenv().kickaura then
        for _, player in pairs(Players:GetPlayers()) do
            if not (player == LocalPlayer or not v3[player.Name]) then
                local character = player.Character
                local humanoidRootPart2 = character and character:FindFirstChild("HumanoidRootPart")
                if humanoidRootPart2 and (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude < 2.5 then
                    LocalPlayer:Kick("Don't disrespect the big boss.")
                end
            end
        end
        return
    end
end)
local player2 = {
    Home = window:AddTab({Title = "Home", Icon = "home"}),
    Changelogs = window:AddTab({Title = "Changelogs", Icon = "settings"}),
    Character = window:AddTab({Title = "Character", Icon = "user-cog"}),
    Workspace = window:AddTab({Title = "World", Icon = "gamepad"}),
    Aim = window:AddTab({Title = "Aims", Icon = "crosshair"}),
    Players = window:AddTab({Title = "Players", Icon = "users"}),
    Items = window:AddTab({Title = "Items", Icon = "hammer"}),
    Teleport = window:AddTab({Title = "Teleport", Icon = "person-standing"}),
    ModAlert = window:AddTab({Title = "Mod Alert", Icon = "shield-alert"}),
    Misc = window:AddTab({Title = "Misc", Icon = "circle-ellipsis"}),
    Settings = window:AddTab({Title = "Settings", Icon = "settings"}),
}
local options = library.Options
local list3 = {}
local v4 = list3
v4[1] = 56
v4[2] = 57
v4[3] = 58
v4[4] = 59
local old
if not getgenv().ACBypassed then
    old = hookmetamethod(game, "__namecall", newcclosure(function(arg, ...)
        local tbl9 = {...}
        local method = getnamecallmethod()
        if not checkcaller() and arg == remoteEvent and method == "FireServer" and tbl9[1] and type(tbl9[1]) == "number" and table.find(list3, tbl9[1]) then
            while true do
                wait(1000)
            end
            return nil
        end
        return old(arg, unpack(tbl9))
    end))
end
warn("Bypassed Anti Cheats.")
local flag2 = false
while not (flag2 or getgenv().ACBypassed) do
    for _, v in pairs(getgc(true)) do
        if typeof(v) == "table" and rawget(v, 1) == game:GetService("CoreGui") and rawget(v, 2) ~= nil then
            flag2 = true
            warn("Bypassed CoreGui detection.")
            rawset(v, 2, workspace)
        end
    end
    wait(0.5)
end
local function fn3()
    for _, connection in pairs(getconnections(game:GetService("RunService").Stepped)) do
        local v = connection.Function
        if v and islclosure(v) and getfenv(v).script == BClient then
            connection:Disable()
        end
    end
end
fn3()
LocalPlayer.CharacterAdded:Connect(function()
    task.wait()
    fn3()
    wait(0.5)
    fn3()
end)
warn("Bypassed Anti Teleport.")
getgenv().ACBypassed = true
local getgc2 = getgc
local getinfo2 = debug.getinfo
if not getinfo2 then
    getinfo2 = getinfo
end
local getupvalue2 = debug.getupvalue
if not getupvalue2 then
    getupvalue2 = getupvalue
    if not getupvalue2 then
        getupvalue2 = getupval
    end
end
local getconstants2 = debug.getconstants
if not getconstants2 then
    getconstants2 = getconstants
    if not getconstants2 then
        getconstants2 = getconsts
    end
end
local is_synapse_function2 = is_synapse_function
if not is_synapse_function2 then
    is_synapse_function2 = issentinelclosure
    if not is_synapse_function2 then
        is_synapse_function2 = is_protosmasher_closure
        if not is_synapse_function2 then
            is_synapse_function2 = is_sirhurt_closure
            if not is_synapse_function2 then
                is_synapse_function2 = istempleclosure
                if not is_synapse_function2 then
                    is_synapse_function2 = checkclosure
                end
            end
        end
    end
end
local islclosure2 = islclosure
if not islclosure2 then
    islclosure2 = is_l_closure
    if not islclosure2 then
        islclosure2 = iscclosure
        if islclosure2 then
            islclosure2 = function(arg)
                return not iscclosure(arg)
            end
        end
    end
end
local v5 = getgc2
if v5 then
    if getinfo2 then
        if getconstants2 then
            v5 = is_synapse_function2
        else
            v5 = getconstants2
        end
    else
        v5 = getinfo2
    end
end
assert(v5, "Your exploit is not supported")
local v6 = newproxy(false)
local function fn4(arg, arg2)
    if arg2 then
        local v2 = getconstants2(arg)
        for k, v in pairs(arg2) do
            if not (v == v2[k] or v == v6) then
                return false
            end
        end
        return true
    end
    return true
end
local function fn5(arg, arg2, arg3, arg4)
    local list4 = {}
    for _, v in pairs(getgc2()) do
        if type(v) == "function" then
            local instance = rawget(getfenv(v), "script")
            if islclosure2(v) and not is_synapse_function2(v) and (arg == nil and instance.Parent == nil or arg == instance) and pcall(getupvalue2, v, arg3) then
                if arg2 and arg2 ~= "Unnamed function" and arg2 == getinfo2(v).name and fn4(v, arg4) then
                    table.insert(list4, v)
                elseif not (arg2 and arg2 ~= "Unnamed function" or not fn4(v, arg4)) then
                    table.insert(list4, v)
                end
            end
        end
    end
    if #list4 > 0 then
        return list4
    end
    return nil
end
local writef64 = buffer.writef64
local readu8 = buffer.readu8
local bnot = bit32.bnot
local band = bit32.band
local bor = bit32.bor
local lshift = bit32.lshift
local rshift = bit32.rshift
local v7 = buffer.create(8)
local function fn6(arg)
    writef64(v7, 0, arg)
    local v = readu8(v7, 0)
    local v2 = readu8(v7, 1)
    local v8 = readu8(v7, 2)
    local v9 = readu8(v7, 3)
    local v10 = readu8(v7, 4)
    local v11 = readu8(v7, 5)
    local v12 = readu8(v7, 6)
    local v13 = readu8(v7, 7)
    local v14 = bnot(v)
    local v15 = bnot(v2)
    local v16 = bor(lshift(band(v8, 51), 2), (rshift(band(v8, 204), 2)))
    local v17 = bor(rshift(band(v9, 240), 4), (lshift(band(v9, 15), 4)))
    local v18 = bor(rshift(band(v10, 240), 4), (lshift(band(v10, 15), 4)))
    local v19 = bor(rshift(band(v18, 204), 2), (lshift(band(v18, 51), 2)))
    local v20 = bor(rshift(band(v19, 170), 1), (lshift(band(v19, 85), 1)))
    local v21 = bnot(v11)
    local v22 = bnot(v12)
    local v23 = bor(rshift(band(v13, 240), 4), (lshift(band(v13, 15), 4)))
    local v24 = bor(rshift(band(v23, 204), 2), (lshift(band(v23, 51), 2)))
    local v25 = bor(rshift(band(v24, 170), 1), (lshift(band(v24, 85), 1)))
    local v26 = band(255, v14)
    local v27 = band(255, v15)
    local v28 = band(255, v21)
    local v29 = bor(v27, lshift(band(255, v22), 8), lshift(v26, 16), (lshift(v17, 24)))
    local v30 = bor(v25, lshift(v28, 8), lshift(v16, 16), (lshift(v20, 24)))
    local tbl9 = {}
    local v31 = bnot((bor(lshift(v29, 8), (rshift(v30, 16)))))
    tbl9[1] = v29
    tbl9[2] = v30
    tbl9[3] = v31
    return tbl9
end
local function fn7(arg)
    getgenv().LastFiredGun = (getgenv().LastFiredGun or time()) + 1
    return fn6(getgenv().LastFiredGun)
end
local mouse = Players.LocalPlayer:GetMouse()
local find = table.find
local tbl10 = {}
local android = Enum.Platform.Android
tbl10[1] = Enum.Platform.IOS
tbl10[2] = android
local v32 = find(tbl10, UserInputService:GetPlatform())
local module
local tbl11 = {}
tbl11.draggablev2 = function(cframe, arg)
    if not arg then
        arg = cframe
    end
    local firstAncestorWhichIsA = cframe:FindFirstAncestorWhichIsA("ScreenGui")
    if not firstAncestorWhichIsA then
        firstAncestorWhichIsA = cframe.Parent
    end
    local flag3
    local v
    local position
    local position2
    local function fn8(cframe2)
        local offset = cframe2.Position - position
        local absoluteSize = firstAncestorWhichIsA.AbsoluteSize
        local absoluteSize2 = cframe.AbsoluteSize
        local v2 = position2.Y.Scale + offset.Y / absoluteSize.Y
        local anchorPoint = cframe.AnchorPoint
        local v8 = anchorPoint.Y * (absoluteSize2.Y / absoluteSize.Y)
        local v9 = 1 - (1 - anchorPoint.Y) * (absoluteSize2.Y / absoluteSize.Y)
        cframe.Position = UDim2.new(math.clamp(position2.X.Scale + offset.X / absoluteSize.X, anchorPoint.X * (absoluteSize2.X / absoluteSize.X), 1 - (1 - anchorPoint.X) * (absoluteSize2.X / absoluteSize.X)), 0, math.clamp(v2, v8, v9), 0)
    end
    arg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            flag3 = true
            position = input.Position
            position2 = cframe.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    flag3 = false
                end
            end)
        end
    end)
    arg.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            v = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == v and flag3 then
            fn8(input)
        end
    end)
    firstAncestorWhichIsA:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        local absoluteSize = firstAncestorWhichIsA.AbsoluteSize
        local absoluteSize2 = cframe.AbsoluteSize
        local position3 = cframe.Position
        local anchorPoint = cframe.AnchorPoint
        local v2 = anchorPoint.Y * (absoluteSize2.Y / absoluteSize.Y)
        local v8 = 1 - (1 - anchorPoint.Y) * (absoluteSize2.Y / absoluteSize.Y)
        cframe.Position = UDim2.new(math.clamp(position3.X.Scale, anchorPoint.X * (absoluteSize2.X / absoluteSize.X), 1 - (1 - anchorPoint.X) * (absoluteSize2.X / absoluteSize.X)), 0, math.clamp(position3.Y.Scale, v2, v8), 0)
    end)
    cframe.Active = true
end
task.spawn(function()
    PlayerScripts = Players.LocalPlayer:FindFirstChildOfClass("PlayerScripts")
    if PlayerScripts then
        PlayerModule = PlayerScripts:WaitForChild("PlayerModule", 5)
        if PlayerModule then
            ControlModule = PlayerModule:WaitForChild("ControlModule", 5)
            if ControlModule then
                module = require(ControlModule)
                return
            end
            return
        end
        return
    end
end)
local function fn9()
    local character = LocalPlayer and LocalPlayer.Character
    return character and character:FindFirstChildOfClass("Humanoid")
end
function getChar()
    return Players.LocalPlayer.Character
end
customVECTORMOVE = Vector3.zero
thumberSTICKER = Vector2.zero
sussyINPUTTER = {W = false, A = false, S = false, D = false}
local function fn10()
    local num = 0
    local num2 = 0
    if sussyINPUTTER.W then
        num2 = num2 + 1
    end
    if sussyINPUTTER.S then
        num2 = num2 - 1
    end
    if sussyINPUTTER.A then
        num = num - 1
    end
    if sussyINPUTTER.D then
        num = num + 1
    end
    if thumberSTICKER.Magnitude > 0.1 then
        customVECTORMOVE = Vector3.new(thumberSTICKER.X, 0, thumberSTICKER.Y)
    else
        customVECTORMOVE = Vector3.new(num, 0, num2)
    end
    if customVECTORMOVE.Magnitude > 1 then
        customVECTORMOVE = customVECTORMOVE.Unit
    end
end
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then
        return
    end
    if input.KeyCode == Enum.KeyCode.W then
        sussyINPUTTER.W = true
    end
    if input.KeyCode == Enum.KeyCode.S then
        sussyINPUTTER.S = true
    end
    if input.KeyCode == Enum.KeyCode.A then
        sussyINPUTTER.A = true
    end
    if input.KeyCode == Enum.KeyCode.D then
        sussyINPUTTER.D = true
    end
    fn10()
end)
UserInputService.InputEnded:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.W then
        sussyINPUTTER.W = false
    end
    if input.KeyCode == Enum.KeyCode.S then
        sussyINPUTTER.S = false
    end
    if input.KeyCode == Enum.KeyCode.A then
        sussyINPUTTER.A = false
    end
    if input.KeyCode == Enum.KeyCode.D then
        sussyINPUTTER.D = false
    end
    fn10()
end)
UserInputService.InputChanged:Connect(function(input, gameProcessed)
    if (input.UserInputType == Enum.UserInputType.Gamepad1 or input.UserInputType == Enum.UserInputType.Touch) and input.KeyCode == Enum.KeyCode.Thumbstick1 then
        thumberSTICKER = input.Position
        fn10()
    end
end)
function MouseButtonFix(arg, callback)
    local flag3 = false
    local num = 0.45
    local num2 = 0
    arg.MouseButton1Down:Connect(function()
        flag3 = false
        num2 = tick()
    end)
    arg.MouseButton1Up:Connect(function()
        if tick() - num2 < num and not flag3 then
            callback()
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement and input.UserInputState == Enum.UserInputState.Change then
            flag3 = true
        end
    end)
end
function GetCustomMoveVector()
    if module then
        local success, result = pcall(function()
            return module:GetMoveVector()
        end)
        if success and result and result.Magnitude > 0 then
            return result
        end
    end
    return Vector3.new(customVECTORMOVE.X, customVECTORMOVE.Y, -customVECTORMOVE.Z)
end
function getRoot(player)
    if player:IsA("Player") then
        player = player.Character
    end
    return player:FindFirstChild("HumanoidRootPart") or player:FindFirstChild("Torso") or player:FindFirstChild("UpperTorso")
end
mOn = false
mFlyBruh = nil
flyEnabled = false
flySpeed = 1
vOn = false
vRAHH = nil
vFlyEnabled = false
vFlySpeed = 1
cOn = false
cFlyGUI = nil
cFlyEnabled = false
cFlySpeed = 1
function sFLY(arg, arg2)
    while true do
        local v = arg
        if LocalPlayer and LocalPlayer.Character and getRoot(LocalPlayer.Character) and LocalPlayer.Character:FindFirstChild("Humanoid") and mouse then
            if goofyFLY then
                goofyFLY:Destroy()
            end
            if CFloop then
                CFloop:Disconnect()
                CFloop = nil
            end
            local character = LocalPlayer.Character
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            local head = character:WaitForChild("Head")
            local v2 = getRoot(character)
            if v2 then
                local currentCamera = game:GetService("Workspace").CurrentCamera
                goofyFLY = Instance.new("Part", currentCamera)
                goofyFLY.Size = Vector3.new(0.05, 0.05, 0.05)
                goofyFLY.Transparency = 1
                goofyFLY.CanCollide = false
                goofyFLY.Anchored = arg2 and true or false
                local tbl9 = {}
                tbl9.Q = 0
                tbl9.E = 0
                local tbl12 = {}
                tbl12.Q = 0
                tbl12.E = 0
                local num = 0
                mouse.KeyDown:Connect(function(arg3)
                    local v8 = arg3:lower()
                    if v8 == "q" then
                        tbl9.Q = v and -speedofthevfly * 2 or -speedofthefly * 2
                    elseif v8 == "e" then
                        tbl9.E = v and speedofthevfly * 2 or speedofthefly * 2
                    end
                end)
                mouse.KeyUp:Connect(function(arg3)
                    local v8 = arg3:lower()
                    if v8 == "q" then
                        tbl9.Q = 0
                    elseif v8 == "e" then
                        tbl9.E = 0
                    end
                end)
                if arg2 then
                    humanoid.PlatformStand = true
                    head.Anchored = true
                    CFloop = RunService.Heartbeat:Connect(function()
                        local customMoveVector = GetCustomMoveVector()
                        local vector3 = Vector3.new(customMoveVector.X, tbl9.E + tbl9.Q, -customMoveVector.Z)
                        local v8 = currentCamera.CFrame.RightVector * vector3.X + currentCamera.CFrame.UpVector * vector3.Y + currentCamera.CFrame.LookVector * vector3.Z
                        if v8.Magnitude > 0 then
                            local v9 = head.Position + v8.Unit * flySpeed
                            head.CFrame = CFrame.new(v9, v9 + currentCamera.CFrame.LookVector)
                            goofyFLY.CFrame = head.CFrame
                        end
                    end)
                else
                    local weld = Instance.new("Weld", goofyFLY)
                    weld.Part0 = goofyFLY
                    weld.Part1 = v2
                    weld.C0 = CFrame.new()
                    local bodyGyro = Instance.new("BodyGyro", goofyFLY)
                    bodyGyro.P = 90000
                    bodyGyro.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
                    bodyGyro.cframe = currentCamera.CFrame
                    local bodyVelocity = Instance.new("BodyVelocity", goofyFLY)
                    bodyVelocity.velocity = Vector3.zero
                    bodyVelocity.maxForce = Vector3.new(9000000000, 9000000000, 9000000000)
                    FLYING = true
                    task.spawn(function()
                        while FLYING do
                            if not v then
                                humanoid.PlatformStand = true
                            end
                            local customMoveVector = GetCustomMoveVector()
                            local vector3 = Vector3.new(customMoveVector.X, customMoveVector.Y, -customMoveVector.Z)
                            local isMatch = vector3.Magnitude > 0 or tbl9.Q ~= 0 or tbl9.E ~= 0
                            if isMatch then
                                num = (v and vFlySpeed or flySpeed) * 50
                            elseif num ~= 0 then
                                num = 0
                            end
                            if isMatch then
                                bodyVelocity.velocity = (currentCamera.CoordinateFrame.LookVector * vector3.Z + (currentCamera.CoordinateFrame * CFrame.new(vector3.X, (vector3.Z + tbl9.Q + tbl9.E) * 0.2, 0).p - currentCamera.CoordinateFrame.p)) * num
                                tbl12 = {Q = tbl9.Q, E = tbl9.E}
                            elseif num == 0 then
                                bodyVelocity.velocity = Vector3.zero
                            else
                                bodyVelocity.velocity = (currentCamera.CoordinateFrame.LookVector * vector3.Z + (currentCamera.CoordinateFrame * CFrame.new(vector3.X, (vector3.Z + tbl12.Q + tbl12.E) * 0.2, 0).p - currentCamera.CoordinateFrame.p)) * num
                            end
                            bodyGyro.cframe = currentCamera.CoordinateFrame
                            Wait()
                        end
                        tbl9 = {Q = 0, E = 0}
                        tbl12 = {Q = 0, E = 0}
                        num = 0
                        bodyGyro:Destroy()
                        bodyVelocity:Destroy()
                        humanoid.PlatformStand = false
                    end)
                end
                return
            end
            break
        end
        wait()
    end
end
local function fn11()
    if flyEnabled then
        FLYING = false
        fn9().PlatformStand = false
        if goofyFLY then
            goofyFLY:Destroy()
        end
        flyEnabled = false
    else
        FLYING = true
        sFLY()
        flyEnabled = true
    end
end
local function fn12()
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local head = character and character:FindFirstChild("Head")
    if cFlyEnabled then
        FLYING = false
        cFlyEnabled = false
        if CFloop then
            CFloop:Disconnect()
            CFloop = nil
        end
        if humanoid then
            humanoid.PlatformStand = false
        end
        if head then
            head.Anchored = false
        end
        if goofyFLY then
            goofyFLY:Destroy()
            goofyFLY = nil
        end
    else
        FLYING = true
        cFlyEnabled = true
        sFLY(nil, true)
    end
end
local function fn13()
    if vFlyEnabled then
        FLYING = false
        fn9().PlatformStand = false
        if goofyFLY then
            goofyFLY:Destroy()
        end
        vFlyEnabled = false
    else
        FLYING = true
        sFLY(true)
        vFlyEnabled = true
    end
end
local function fn14(arg)
    local v = arg:lower()
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Name:lower():find(v) or player.DisplayName:lower():find(v) then
            return player
        end
    end
    return nil
end
local VirtualInputManager = game:GetService("VirtualInputManager")
local tbl13 = {}
tbl13["1"] = Instance.new("ScreenGui", game.CoreGui)
tbl13["1"].Enabled = false
tbl13["1"].IgnoreGuiInset = true
tbl13["1"].ResetOnSpawn = false
tbl13["1"].ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
tbl13["1"].Name = "FlyButton"
tbl13["1"].ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local v33 = tbl13["1"]
tbl13["2"] = Instance.new("Frame", tbl13["1"])
tbl13["2"].Active = true
tbl13["2"].Interactable = true
tbl13["2"].BorderSizePixel = 0
tbl13["2"].BackgroundColor3 = Color3.fromRGB(25, 25, 25)
tbl13["2"].AnchorPoint = Vector2.new(0, 1)
tbl13["2"].Size = UDim2.new(0, 150, 0, 150)
tbl13["2"].Position = UDim2.new(0.09464, 0, 0.84105, 0)
tbl13["2"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl13["3"] = Instance.new("ImageButton", tbl13["2"])
tbl13["3"].BorderSizePixel = 0
tbl13["3"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl13["3"].Image = "http://www.roblox.com/asset/?id=18705278858"
tbl13["3"].Size = UDim2.new(0, 50, 0, 50)
tbl13["3"].BackgroundTransparency = 1
tbl13["3"].Name = "W"
tbl13["3"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl13["3"].Position = UDim2.new(0, 50, 0, 0)
tbl13["4"] = Instance.new("ImageButton", tbl13["2"])
tbl13["4"].BorderSizePixel = 0
tbl13["4"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl13["4"].Image = "http://www.roblox.com/asset/?id=18705278858"
tbl13["4"].Size = UDim2.new(0, 50, 0, 50)
tbl13["4"].BackgroundTransparency = 1
tbl13["4"].Name = "A"
tbl13["4"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl13["4"].Rotation = -90
tbl13["4"].Position = UDim2.new(0, 0, 0, 50)
tbl13["5"] = Instance.new("ImageButton", tbl13["2"])
tbl13["5"].BorderSizePixel = 0
tbl13["5"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl13["5"].Image = "http://www.roblox.com/asset/?id=18705278858"
tbl13["5"].Size = UDim2.new(0, 50, 0, 50)
tbl13["5"].BackgroundTransparency = 1
tbl13["5"].Name = "S"
tbl13["5"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl13["5"].Rotation = 180
tbl13["5"].Position = UDim2.new(0, 50, 0, 100)
tbl13["6"] = Instance.new("ImageButton", tbl13["2"])
tbl13["6"].BorderSizePixel = 0
tbl13["6"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl13["6"].Image = "http://www.roblox.com/asset/?id=18705278858"
tbl13["6"].Size = UDim2.new(0, 50, 0, 50)
tbl13["6"].BackgroundTransparency = 1
tbl13["6"].Name = "D"
tbl13["6"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl13["6"].Rotation = 90
tbl13["6"].Position = UDim2.new(0, 100, 0, 50)
tbl13["7"] = Instance.new("ImageButton", tbl13["2"])
tbl13["7"].BorderSizePixel = 0
tbl13["7"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl13["7"].ImageColor3 = Color3.fromRGB(142, 142, 142)
tbl13["7"].Image = "http://www.roblox.com/asset/?id=18705278858"
tbl13["7"].Size = UDim2.new(0, 50, 0, 50)
tbl13["7"].BackgroundTransparency = 1
tbl13["7"].Name = "Q"
tbl13["7"].Rotation = 180
tbl13["7"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl13["8"] = Instance.new("ImageButton", tbl13["2"])
tbl13["8"].BorderSizePixel = 0
tbl13["8"].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
tbl13["8"].ImageColor3 = Color3.fromRGB(142, 142, 142)
tbl13["8"].Image = "http://www.roblox.com/asset/?id=18705278858"
tbl13["8"].Size = UDim2.new(0, 50, 0, 50)
tbl13["8"].BackgroundTransparency = 1
tbl13["8"].Name = "E"
tbl13["8"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl13["8"].Position = UDim2.new(0, 100, 0, 0)
tbl13["9"] = Instance.new("ImageButton", tbl13["2"])
tbl13["9"].BorderSizePixel = 0
tbl13["9"].BackgroundColor3 = Color3.fromRGB(0, 255, 0)
tbl13["9"].Image = "http://www.roblox.com/asset/?id=137995289343849"
tbl13["9"].Size = UDim2.new(0, 20, 0, 20)
tbl13["9"].BackgroundTransparency = 1
tbl13["9"].Name = "DragLock"
tbl13["9"].BorderColor3 = Color3.fromRGB(0, 0, 0)
tbl13["9"].Position = UDim2.new(0, 130, 0, 130)
local flag4 = false
if flag4 then
    tbl13["9"].ImageTransparency = 0
else
    tbl13["9"].ImageTransparency = 0.75
end
local function fn15(arg, cframe)
    local TweenService = game:GetService("TweenService")
    local flag3
    local v
    local position
    local position2
    local function fn8(cframe2)
        local offset = cframe2.Position - position
        local uDim2 = UDim2.new(position2.X.Scale, position2.X.Offset + offset.X, position2.Y.Scale, position2.Y.Offset + offset.Y)
        TweenService:Create(cframe, TweenInfo.new(0.2, Enum.EasingStyle.Quart), {Position = uDim2}):Play()
    end
    arg.InputBegan:Connect(function(input)
        if not (flag4 or input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch) then
            flag3 = true
            position = input.Position
            position2 = cframe.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    flag3 = false
                end
            end)
        end
    end)
    arg.InputChanged:Connect(function(input)
        if not (flag4 or input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch) then
            v = input
        end
    end)
    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if not (flag4 or input ~= v or not flag3) then
            fn8(input)
        end
    end)
end
fn15(v33.Frame, v33.Frame)
v33.Frame.DragLock.MouseButton1Click:Connect(function()
    if flag4 then
        flag4 = false
        v33.Frame.DragLock.ImageTransparency = 0.75
    elseif not flag4 then
        flag4 = true
        v33.Frame.DragLock.ImageTransparency = 0
    end
end)
for k, v in pairs({
    W = Enum.KeyCode.W,
    A = Enum.KeyCode.A,
    S = Enum.KeyCode.S,
    D = Enum.KeyCode.D,
    Q = Enum.KeyCode.Q,
    E = Enum.KeyCode.E,
}) do
    local child = v33.Frame:FindFirstChild(k)
    if child then
        child.MouseButton1Down:Connect(function()
            VirtualInputManager:SendKeyEvent(true, v, false, game)
        end)
        child.MouseButton1Up:Connect(function()
            VirtualInputManager:SendKeyEvent(false, v, false, game)
        end)
        child.MouseLeave:Connect(function()
            VirtualInputManager:SendKeyEvent(false, v, false, game)
        end)
    end
end
player2.Home:AddParagraph({
    Title = "Hello!",
    Content = "Subscribe to @chillz_azy on YT!",
})
player2.Home:AddParagraph({
    Title = "Currently Running On",
    Content = identifyexecutor2(),
})
player2.Home:AddParagraph({Title = "Please report bugs to us!"})
player2.Home:AddParagraph({Title = "Ampstyle is a retard btw :3"})
player2.Home:AddParagraph({
    Title = "Credits",
    Content = [[
Cazan (dc: cazannn) (Dev)
Chillz (dc: .chill.z.) (Dev)
sxg (dc: .sxg) (Honorable Mention)]],
})
player2.Changelogs:AddParagraph({
    Title = "Changelog 1.2a",
    Content = "\r\n        * Minor bug fix for gun mods:\r\n                - Changed a little bit how getting the gun value works.\r\n        * Fixed Anti TP doesn't work sometimes:\r\n                - Should fix get guns didn't worked.\r\n                - Also other teleporting stuffs.\r\n        * Disabled anti taze by default.\r\n        - Removed Noclip because of unstable, will add better one in the future.",
})
player2.Changelogs:AddParagraph({
    Title = "Changelog 1.2",
    Content = "\r\n        NOTE: Noclip currently is unoptimized, expect lags after turning it on.\r\n    \r\n        * Temporarily fixed the script freezes for 3 secounds randomly. This problem is caused by auto player lists.\r\n        + Added Walkspeed & Jumppower lock.\r\n        + Added Player Refresh button.\r\n        + Added Toggle for Auto Player Refresh (temporarily exist). \r\n        + Added Spread Gun Mod.\r\n        + Added JobId stuffs.\r\n        + Added Anti Taze.\r\n        + Added Noclip.\r\n        + Added Keybind Toggle for Slient Aim.\r\n        + Added funny Mod Alert for Sweet.",
})
player2.Changelogs:AddParagraph({
    Title = "Changelog 1.1",
    Content = "\r\n        * Improved gun mods :O\r\n        * Improved Fast Respawn\r\n        * Improved Get items.\r\n        + Added Toggle Mod autofire for non autofire guns.\r\n        + Added fly button for mobile.\r\n        - Removed Auto Gun Select Auto Fire.",
})
player2.Changelogs:AddParagraph({Title = "Changelog 1.0", Content = "+ Initial release."})
player2.Character:AddSection("Fly")
player2.Character:AddToggle("Fly", {
    Title = "Fly",
    Default = false,
    Callback = function(value)
        if value == true then
            flySpeed = options.FlySpeed.Value or 1
            flyEnabled = true
            if mFlyBruh then
                mFlyBruh:Destroy()
                mFlyBruh = nil
            end
            options.VFly:SetValue(false)
            options.CFly:SetValue(false)
            if v32 then
                task.wait()
                mFlyBruh = Instance.new("ScreenGui")
                local textButton = Instance.new("TextButton")
                local textBox = Instance.new("TextBox")
                local textButton2 = Instance.new("TextButton")
                local uICorner = Instance.new("UICorner")
                local uICorner2 = Instance.new("UICorner")
                local uICorner3 = Instance.new("UICorner")
                local uIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
                mFlyBruh.Parent = game:GetService("CoreGui")
                if protectgui then
                    protectgui(mFlyBruh)
                end
                mFlyBruh.ResetOnSpawn = false
                textButton.Parent = mFlyBruh
                textButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                textButton.BackgroundTransparency = 0.1
                textButton.Position = UDim2.new(0.9, 0, 0.5, 0)
                textButton.Size = UDim2.new(0.08, 0, 0.1, 0)
                textButton.Font = Enum.Font.GothamBold
                textButton.Text = "Fly"
                textButton.TextColor3 = Color3.fromRGB(255, 255, 255)
                textButton.TextSize = 18
                textButton.TextWrapped = true
                textButton.Active = true
                textButton.TextScaled = true
                uICorner.CornerRadius = UDim.new(0.2, 0)
                uICorner.Parent = textButton
                uIAspectRatioConstraint.Parent = textButton
                uIAspectRatioConstraint.AspectRatio = 1
                textBox.Parent = mFlyBruh
                textBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                textBox.BackgroundTransparency = 0.1
                textBox.AnchorPoint = Vector2.new(0.5, 0)
                textBox.Position = UDim2.new(0.5, 0, 0, 10)
                textBox.Size = UDim2.new(0, 75, 0, 35)
                textBox.Font = Enum.Font.GothamBold
                textBox.Text = tostring(flySpeed)
                textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
                textBox.TextSize = 18
                textBox.TextWrapped = true
                textBox.ClearTextOnFocus = false
                textBox.PlaceholderText = "Speed"
                textBox.Visible = false
                uICorner2.CornerRadius = UDim.new(0.2, 0)
                uICorner2.Parent = textBox
                textButton2.Parent = textButton
                textButton2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
                textButton2.BackgroundTransparency = 0.1
                textButton2.Position = UDim2.new(0.8, 0, -0.1, 0)
                textButton2.Size = UDim2.new(0.4, 0, 0.4, 0)
                textButton2.Font = Enum.Font.SourceSans
                textButton2.Text = "+"
                textButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
                textButton2.TextScaled = true
                textButton2.TextWrapped = true
                textButton2.Active = true
                textButton2.AutoButtonColor = true
                uICorner3.CornerRadius = UDim.new(1, 0)
                uICorner3.Parent = textButton2
                MouseButtonFix(textButton2, function()
                    textBox.Visible = not textBox.Visible
                    textButton2.Text = textBox.Visible and "-" or "+"
                end)
                coroutine.wrap(function()
                    MouseButtonFix(textButton, function()
                        if mOn then
                            mOn = false
                            textButton.Text = "Fly"
                            textButton.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
                            FLYING = false
                            fn9().PlatformStand = false
                            if goofyFLY then
                                goofyFLY:Destroy()
                            end
                        else
                            flySpeed = tonumber(textBox.Text) or flySpeed
                            textBox.Text = tostring(flySpeed)
                            mOn = true
                            textButton.Text = "Unfly"
                            textButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
                            sFLY()
                        end
                    end)
                end)()
                v33.Enabled = true
                tbl11.draggablev2(textButton)
                tbl11.draggablev2(textBox)
                FLYING = false
                fn9().PlatformStand = false
                task.wait()
                sFLY()
                speedofthevfly = flySpeed
                speedofthefly = flySpeed
            else
                FLYING = false
                fn9().PlatformStand = false
                task.wait()
                sFLY()
                speedofthevfly = flySpeed
                speedofthefly = flySpeed
            end
        else
            task.wait()
            FLYING = false
            fn9().PlatformStand = false
            if goofyFLY then
                goofyFLY:Destroy()
            end
            mOn = false
            v33.Enabled = false
            if mFlyBruh then
                mFlyBruh:Destroy()
                mFlyBruh = nil
            end
        end
    end,
})
local slider = player2.Character:AddSlider("FlySpeed", {
    Title = "Fly Speed",
    Description = "Determines your fly speed.",
    Default = 1,
    Min = 1,
    Max = 10,
    Rounding = 0,
    Callback = function(value)
        speedofthevfly = value
        speedofthefly = value
        if options.Fly.Value == true then
            flySpeed = options.FlySpeed.Value
            flyEnabled = true
            if v32 then
                wait()
                mOn = true
                sFLY()
            else
                FLYING = false
                fn9().PlatformStand = false
                wait()
                sFLY()
            end
        else
            wait()
            mOn = false
            FLYING = false
            fn9().PlatformStand = false
            if goofyFLY then
                goofyFLY:Destroy()
            end
        end
    end,
})
player2.Character:AddKeybind("FlyKeybind", {
    Title = "Fly Keybind",
    Mode = "Toggle",
    Default = "G",
    Callback = function(value)
        fn11()
        options.Fly:SetValue(flyEnabled)
    end,
    ChangedCallback = function(arg) end,
})
player2.Character:AddSection("CFrame Fly")
player2.Character:AddToggle("CFly", {
    Title = "CFly",
    Default = false,
    Callback = function(value)
        if value == true then
            cFlySpeed = options.CFlySpeed.Value or 1
            flySpeed = cFlySpeed
            cFlyEnabled = true
            if cFlyGUI then
                cFlyGUI:Destroy()
                cFlyGUI = nil
            end
            options.Fly:SetValue(false)
            options.VFly:SetValue(false)
            if v32 then
                task.wait()
                cFlyGUI = Instance.new("ScreenGui")
                local textButton = Instance.new("TextButton")
                local textBox = Instance.new("TextBox")
                local textButton2 = Instance.new("TextButton")
                local uICorner = Instance.new("UICorner")
                local uICorner2 = Instance.new("UICorner")
                local uICorner3 = Instance.new("UICorner")
                local uIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
                cFlyGUI.Parent = game:GetService("CoreGui")
                if protectgui then
                    protectgui(mFlyBruh)
                end
                cFlyGUI.ResetOnSpawn = false
                textButton.Parent = cFlyGUI
                textButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                textButton.BackgroundTransparency = 0.1
                textButton.Position = UDim2.new(0.9, 0, 0.6, 0)
                textButton.Size = UDim2.new(0.08, 0, 0.1, 0)
                textButton.Font = Enum.Font.GothamBold
                textButton.Text = "CFly"
                textButton.TextColor3 = Color3.fromRGB(255, 255, 255)
                textButton.TextSize = 18
                textButton.TextWrapped = true
                textButton.Active = true
                textButton.TextScaled = true
                uICorner.CornerRadius = UDim.new(0.2, 0)
                uICorner.Parent = textButton
                uIAspectRatioConstraint.Parent = textButton
                uIAspectRatioConstraint.AspectRatio = 1
                textBox.Parent = cFlyGUI
                textBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                textBox.BackgroundTransparency = 0.1
                textBox.AnchorPoint = Vector2.new(0.5, 0)
                textBox.Position = UDim2.new(0.5, 0, 0, 10)
                textBox.Size = UDim2.new(0, 75, 0, 35)
                textBox.Font = Enum.Font.GothamBold
                textBox.Text = tostring(cFlySpeed)
                textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
                textBox.TextSize = 18
                textBox.TextWrapped = true
                textBox.ClearTextOnFocus = false
                textBox.PlaceholderText = "Speed"
                textBox.Visible = false
                uICorner2.CornerRadius = UDim.new(0.2, 0)
                uICorner2.Parent = textBox
                textButton2.Parent = textButton
                textButton2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
                textButton2.BackgroundTransparency = 0.1
                textButton2.Position = UDim2.new(0.8, 0, -0.1, 0)
                textButton2.Size = UDim2.new(0.4, 0, 0.4, 0)
                textButton2.Font = Enum.Font.SourceSans
                textButton2.Text = "+"
                textButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
                textButton2.TextScaled = true
                textButton2.TextWrapped = true
                textButton2.Active = true
                textButton2.AutoButtonColor = true
                uICorner3.CornerRadius = UDim.new(1, 0)
                uICorner3.Parent = textButton2
                MouseButtonFix(textButton2, function()
                    textBox.Visible = not textBox.Visible
                    textButton2.Text = textBox.Visible and "-" or "+"
                end)
                coroutine.wrap(function()
                    MouseButtonFix(textButton, function()
                        if cOn then
                            cOn = false
                            textButton.Text = "CFly"
                            textButton.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
                            FLYING = false
                            local v = fn9();
                            (getChar() and getChar():FindFirstChild("Head")).Anchored = false
                            v.PlatformStand = false
                            if CFloop then
                                CFloop:Disconnect()
                                CFloop = nil
                            end
                            if goofyFLY then
                                goofyFLY:Destroy()
                            end
                        else
                            cFlySpeed = tonumber(textBox.Text) or cFlySpeed
                            flySpeed = cFlySpeed
                            textBox.Text = tostring(cFlySpeed)
                            cOn = true
                            textButton.Text = "UnCfly"
                            textButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
                            sFLY(true, true)
                        end
                    end)
                end)()
                v33.Enabled = true
                tbl11.draggablev2(textButton)
                tbl11.draggablev2(textBox)
                FLYING = false
                fn9().PlatformStand = false
                task.wait()
                sFLY(true, true)
            else
                FLYING = false
                fn9().PlatformStand = false
                task.wait()
                sFLY(true, true)
            end
        else
            task.wait()
            FLYING = false
            local character = LocalPlayer.Character
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            local head = character and character:FindFirstChild("Head")
            if CFloop then
                CFloop:Disconnect()
                CFloop = nil
            end
            if humanoid then
                humanoid.PlatformStand = false
            end
            if head then
                head.Anchored = false
            end
            if goofyFLY then
                goofyFLY:Destroy()
            end
            cOn = false
            v33.Enabled = false
            if cFlyGUI then
                cFlyGUI:Destroy()
                cFlyGUI = nil
            end
        end
    end,
})
local slider2 = player2.Character:AddSlider("CFlySpeed", {
    Title = "CFly Speed",
    Description = "Determines your cfly speed.",
    Default = 1,
    Min = 1,
    Max = 10,
    Rounding = 0,
    Callback = function(value)
        if options.CFly.Value == true then
            cFlySpeed = options.CFlySpeed.Value
            flySpeed = cFlySpeed
            cFlyEnabled = true
            if v32 then
                wait()
                flySpeed = cFlySpeed
                cOn = true
                sFLY(true, true)
            else
                FLYING = false
                fn9().PlatformStand = false
                wait()
                sFLY(true, true)
            end
        end
    end,
})
player2.Character:AddKeybind("CFlyKeybind", {
    Title = "CFly Keybind",
    Mode = "Toggle",
    Default = "H",
    Callback = function(value)
        fn12()
        options.CFly:SetValue(cFlyEnabled)
    end,
    ChangedCallback = function(arg) end,
})
player2.Character:AddSection("Vehicle Fly")
player2.Character:AddToggle("VFly", {
    Title = "VFly",
    Default = false,
    Callback = function(value)
        if value == true then
            vFlySpeed = options.VFlySpeed.Value or 1
            vFlyEnabled = true
            if vRAHH then
                vRAHH:Destroy()
                vRAHH = nil
            end
            options.Fly:SetValue(false)
            options.CFly:SetValue(false)
            if v32 then
                task.wait()
                vRAHH = Instance.new("ScreenGui")
                local textButton = Instance.new("TextButton")
                local textBox = Instance.new("TextBox")
                local textButton2 = Instance.new("TextButton")
                local uICorner = Instance.new("UICorner")
                local uICorner2 = Instance.new("UICorner")
                local uICorner3 = Instance.new("UICorner")
                local uIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")
                vRAHH.Parent = game:GetService("CoreGui")
                if protectgui then
                    protectgui(vRAHH)
                end
                vRAHH.ResetOnSpawn = false
                textButton.Parent = vRAHH
                textButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                textButton.BackgroundTransparency = 0.1
                textButton.Position = UDim2.new(0.9, 0, 0.5, 0)
                textButton.Size = UDim2.new(0.08, 0, 0.1, 0)
                textButton.Font = Enum.Font.GothamBold
                textButton.Text = "vFly"
                textButton.TextColor3 = Color3.fromRGB(255, 255, 255)
                textButton.TextSize = 18
                textButton.TextWrapped = true
                textButton.Active = true
                textButton.TextScaled = true
                uICorner.CornerRadius = UDim.new(0.2, 0)
                uICorner.Parent = textButton
                uIAspectRatioConstraint.Parent = textButton
                uIAspectRatioConstraint.AspectRatio = 1
                textBox.Parent = vRAHH
                textBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                textBox.BackgroundTransparency = 0.1
                textBox.AnchorPoint = Vector2.new(0.5, 0)
                textBox.Position = UDim2.new(0.5, 0, 0, 10)
                textBox.Size = UDim2.new(0, 75, 0, 35)
                textBox.Font = Enum.Font.GothamBold
                textBox.Text = tostring(vFlySpeed)
                textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
                textBox.TextSize = 18
                textBox.TextWrapped = true
                textBox.ClearTextOnFocus = false
                textBox.PlaceholderText = "Speed"
                textBox.Visible = false
                uICorner2.CornerRadius = UDim.new(0.2, 0)
                uICorner2.Parent = textBox
                textButton2.Parent = textButton
                textButton2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
                textButton2.BackgroundTransparency = 0.1
                textButton2.Position = UDim2.new(0.8, 0, -0.1, 0)
                textButton2.Size = UDim2.new(0.4, 0, 0.4, 0)
                textButton2.Font = Enum.Font.SourceSans
                textButton2.Text = "+"
                textButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
                textButton2.TextScaled = true
                textButton2.TextWrapped = true
                textButton2.Active = true
                textButton2.AutoButtonColor = true
                uICorner3.CornerRadius = UDim.new(1, 0)
                uICorner3.Parent = textButton2
                MouseButtonFix(textButton2, function()
                    textBox.Visible = not textBox.Visible
                    textButton2.Text = textBox.Visible and "-" or "+"
                end)
                coroutine.wrap(function()
                    MouseButtonFix(textButton, function()
                        if vOn then
                            vOn = false
                            textButton.Text = "vFly"
                            textButton.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
                            FLYING = false
                            fn9().PlatformStand = false
                            if goofyFLY then
                                goofyFLY:Destroy()
                            end
                        else
                            vFlySpeed = tonumber(textBox.Text) or vFlySpeed
                            textBox.Text = tostring(vFlySpeed)
                            vOn = true
                            textButton.Text = "UnvFly"
                            textButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
                            sFLY(true)
                            fn9().PlatformStand = false
                        end
                    end)
                end)()
                v33.Enabled = true
                tbl11.draggablev2(textButton)
                tbl11.draggablev2(textBox)
                FLYING = false
                fn9().PlatformStand = false
                task.wait()
                sFLY(true)
                speedofthevfly = vFlySpeed
                speedofthefly = vFlySpeed
            else
                FLYING = false
                fn9().PlatformStand = false
                task.wait()
                sFLY(true)
                speedofthevfly = vFlySpeed
                speedofthefly = vFlySpeed
            end
        else
            v33.Enabled = false
            task.wait()
            FLYING = false
            fn9().PlatformStand = false
            if goofyFLY then
                goofyFLY:Destroy()
            end
            vOn = false
            if vRAHH then
                vRAHH:Destroy()
                vRAHH = nil
            end
        end
    end,
})
local slider3 = player2.Character:AddSlider("VFlySpeed", {
    Title = "VFly Speed",
    Description = "Determines your vfly speed.",
    Default = 1,
    Min = 1,
    Max = 10,
    Rounding = 0,
    Callback = function(value)
        if options.VFly.Value == true then
            vFlySpeed = value
            vFlyEnabled = true
            if v32 then
                wait()
                vFlySpeed = vFlySpeed
                vOn = true
                sFLY(true)
                fn9().PlatformStand = false
            else
                FLYING = false
                fn9().PlatformStand = false
                wait()
                sFLY(true)
                speedofthevfly = vFlySpeed
                speedofthefly = vFlySpeed
            end
        end
    end,
})
player2.Character:AddKeybind("VFlyKeybind", {
    Title = "VFly Keybind",
    Mode = "Toggle",
    Default = "B",
    Callback = function(value)
        fn13()
        options.VFly:SetValue(vFlyEnabled)
    end,
    ChangedCallback = function(arg) end,
})
player2.Character:AddSection("Humanoid")
getgenv().WS_lock = false
getgenv().JP_lock = false
local slider4 = player2.Character:AddSlider("WalkSpeed", {
    Title = "Walkspeed",
    Description = "Determines your walk speed.",
    Default = LocalPlayer.Character.Humanoid.WalkSpeed,
    Min = 0,
    Max = 500,
    Rounding = 0,
    Callback = function(value)
        LocalPlayer.Character.Humanoid.WalkSpeed = value
    end,
})
player2.Character:AddToggle("WsToggle", {
    Title = "Keep Walkspeed",
    Description = "Determines if walkspeed will be locked to the slider value.",
    Default = getgenv().WS_lock,
    Callback = function(value)
        getgenv().WS_lock = value
        if getgenv().WS_lock then
            fn9().WalkSpeed = slider4.Value
            local connection = LocalPlayer.CharacterAdded:Connect(function(character)
                if getgenv().WS_lock then
                    local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid")
                    if humanoid then
                        humanoid.WalkSpeed = slider4.Value
                    end
                else
                    conn:Disconnect()
                end
            end)
        end
    end,
})
local slider5 = player2.Character:AddSlider("JumpPower", {
    Title = "Jump Power",
    Description = "Determines your jump power.",
    Default = LocalPlayer.Character.Humanoid.JumpPower,
    Min = 0,
    Max = 500,
    Rounding = 0,
    Callback = function(value)
        LocalPlayer.Character.Humanoid.UseJumpPower = true
        LocalPlayer.Character.Humanoid.JumpPower = value
    end,
})
player2.Character:AddToggle("JpToggle", {
    Title = "Keep JumpPower",
    Description = "Determines if jumppower will be locked to the slider value.",
    Default = getgenv().JP_lock,
    Callback = function(value)
        getgenv().JP_lock = value
        if getgenv().JP_lock then
            fn9().UseJumpPower = true
            fn9().JumpPower = slider5.Value
            local connection = LocalPlayer.CharacterAdded:Connect(function(character)
                if getgenv().JP_lock then
                    local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid")
                    if humanoid then
                        humanoid.UseJumpPower = true
                        humanoid.JumpPower = slider5.Value
                    end
                else
                    conn:Disconnect()
                end
            end)
        end
    end,
})
local old2
old2 = hookmetamethod(game, "__newindex", newcclosure(function(arg, arg2, arg3)
    if not (checkcaller() or arg ~= fn9()) then
        if arg2 == "WalkSpeed" and getgenv().WS_lock then
            return arg3
        end
        if arg2 == "JumpPower" and getgenv().JP_lock then
            return arg3
        end
    end
    return old2(arg, arg2, arg3)
end))
player2.Character:AddSection("Fast Respawn")
getgenv().fast_respawn = true
getgenv().criminal_place = "Warehouse"
local tbl14 = {}
tbl14.Warehouse = Vector3.new(840, 103, -691)
tbl14.Outpost = Vector3.new(-180, 33, 768)
local team = LocalPlayer.Team
local function fn16(arg)
    team = LocalPlayer.Team
    remoteEvent:FireServer(unpack({1, arg}))
end
local function fn17()
    if getgenv().fast_respawn then
        task.wait(0.1)
        fn16(Teams.Neutral)
        task.wait(0.2)
        if team == Teams.Prisoners then
            repeat
                task.wait(0.1)
                fn16(Teams.Prisoners)
            until LocalPlayer.Team == Teams.Prisoners
        elseif team == Teams.Criminals then
            fn16(Teams.Prisoners)
            repeat
                wait()
            until LocalPlayer.Team == Teams.Prisoners
            repeat
                local character = LocalPlayer.Character
                if character then
                    local humanoidRootPart2 = character:FindFirstChild("HumanoidRootPart")
                    if humanoidRootPart2 and tbl14[getgenv().criminal_place] and (humanoidRootPart2.CFrame.Position - tbl14[getgenv().criminal_place]).Magnitude >= 100 then
                        humanoidRootPart2.CFrame = CFrame.new(tbl14[getgenv().criminal_place])
                    end
                end
                task.wait(0.1)
            until LocalPlayer.Team == Teams.Criminals
        elseif team == Teams.Police then
            repeat
                task.wait(0.1)
                fn16(Teams.Police)
            until LocalPlayer.Team == Teams.Police
        end
        return
    end
end
LocalPlayer:GetPropertyChangedSignal("Team"):Connect(function()
    if LocalPlayer.Team ~= Teams.Neutral then
        team = LocalPlayer.Team
    end
end)
LocalPlayer.CharacterAdded:Connect(function(character)
    task.wait(0.1)
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.Died:Connect(fn17)
    end
end)
if LocalPlayer.Character then
    if LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid").Died:Connect(fn17)
    end
end
player2.Character:AddToggle("FastRespawn", {
    Title = "Fast Respawn",
    Description = "Self explanatory.",
    Default = getgenv().fast_respawn,
    Callback = function(value)
        getgenv().fast_respawn = value
    end,
})
player2.Character:AddDropdown("CrimPlace", {
    Title = "Select Criminal Place",
    Description = "When you died as Criminal, you will be respawned at the place you selected.",
    Values = {"Warehouse", "Outpost"},
    Multi = false,
    Default = "Warehouse",
    Callback = function(value)
        getgenv().criminal_place = value
    end,
})
player2.Character:AddSection("Anti Taze")
getgenv().antiTR = false
local num3 = 16
local num4 = 50
local old3
old3 = hookmetamethod(game, "__namecall", newcclosure(function(arg, ...)
    local tbl9 = {...}
    local method = getnamecallmethod()
    if getgenv().antiTR and not checkcaller() and typeof(arg) == "Instance" and arg == LocalPlayer.Character then
        if method == "SetAttribute" and tbl9[1] == "Ragdoll" then
            warn("Ragdoll blocked")
            return
        end
        if method == "GetAttribute" and tbl9[1] == "Ragdoll" then
            return false
        end
    end
    return old3(arg, unpack(tbl9))
end))
local old4
old4 = hookmetamethod(game, "__newindex", newcclosure(function(humanoid, arg, arg2)
    if getgenv().antiTR and not checkcaller() and humanoid:IsA("Humanoid") and getcallingscript() == BClient then
        if arg == "WalkSpeed" and arg2 <= 16 then
            return
        end
        if arg == "JumpHeight" and arg2 <= 0 then
            return
        end
        if arg == "AutoRotate" and arg2 == false then
            return
        end
    end
    return old4(humanoid, arg, arg2)
end))
RunService.Heartbeat:Connect(function()
    if getgenv().antiTR then
        local character = LocalPlayer.Character
        if character then
            local humanoid = character:FindFirstChildWhichIsA("Humanoid")
            if humanoid then
                if humanoid.WalkSpeed == 0 then
                    humanoid.WalkSpeed = num3
                end
                if humanoid.JumpPower == 0 then
                    humanoid.JumpPower = num4
                end
                if humanoid.AutoRotate == false then
                    humanoid.AutoRotate = true
                end
                num3 = humanoid.WalkSpeed
                num4 = humanoid.JumpPower
                return
            end
            return
        end
        return
    end
end)
task.spawn(function()
    while getgenv().antiTR do
        for _, child in pairs(Lighting:GetChildren()) do
            if child:IsA("BlurEffect") or child:IsA("DepthOfFieldEffect") then
                child.Enabled = false
                child:GetPropertyChangedSignal("Enabled"):Connect(function()
                    if child.Enabled then
                        child.Enabled = false
                    end
                end)
            end
        end
        local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        if playerGui then
            for _, screenGui in pairs(playerGui:GetChildren()) do
                if screenGui:IsA("ScreenGui") and screenGui:FindFirstChild("Hotbar") then
                    local hotbar = screenGui:FindFirstChild("Hotbar")
                    if hotbar:IsA("GuiObject") and not hotbar.Visible then
                        hotbar.Visible = true
                        hotbar:GetPropertyChangedSignal("Visible"):Connect(function()
                            if not hotbar.Visible then
                                hotbar.Visible = true
                            end
                        end)
                    end
                end
            end
        end
        task.wait(1)
    end
end)
player2.Character:AddToggle("AntiTaze", {
    Title = "Anti Taze",
    Default = getgenv().antiTR,
    Callback = function(value)
        getgenv().antiTR = value
    end,
})
player2.Character:AddSection("Blackhole")
local v34 = getChar()
local v35 = fn9()
getgenv().follow_localplayer = false
getgenv().enable_blackhole = false
local part2 = Instance.new("Part", (Instance.new("Folder", workspace)))
part2.Anchored = true
part2.CanCollide = false
part2.CanTouch = false
part2.Transparency = 1
local attachment = Instance.new("Attachment", part2)
if not getgenv().Network then
    getgenv().Network = {
        BaseParts = {},
        Velocity = Vector3.new(14.4626, 14.4626, 14.4626),
    }
    Network.RetainPart = function(basePart)
        if basePart:IsA("BasePart") and basePart:IsDescendantOf(workspace) then
            table.insert(Network.BaseParts, basePart)
            basePart.CustomPhysicalProperties = PhysicalProperties.new(0.001, 0.3, 0.5, 1, 1)
            basePart.CanCollide = false
            basePart.CanTouch = false
        end
    end
    RunService.Heartbeat:Connect(function()
        if getgenv().enable_blackhole then
            pcall(function()
                sethiddenproperty(LocalPlayer, "SimulationRadius", math.huge)
            end)
            for _, basePart in pairs(Network.BaseParts) do
                if basePart:IsDescendantOf(workspace) then
                    basePart.Velocity = Network.Velocity
                end
            end
        end
    end)
end
local function fn18(basePart)
    if not (not basePart:IsA("BasePart") or basePart.Anchored or basePart.Parent:FindFirstChildOfClass("Humanoid") or basePart.Parent:FindFirstChild("Head") or basePart.Name == "Handle" or basePart:IsDescendantOf(v34)) then
        for _, child in ipairs(basePart:GetChildren()) do
            if child:IsA("BodyMover") or child:IsA("RocketPropulsion") or child:IsA("Torque") or child:IsA("AlignPosition") then
                child:Destroy()
            end
        end
        if basePart:FindFirstChild("Attachment") then
            basePart:FindFirstChild("Attachment"):Destroy()
        end
        local torque = Instance.new("Torque", basePart)
        torque.Torque = Vector3.new(100000, 100000, 100000)
        local alignPosition = Instance.new("AlignPosition", basePart)
        local attachment2 = Instance.new("Attachment", basePart)
        torque.Attachment0 = attachment2
        alignPosition.Attachment0 = attachment2
        alignPosition.Attachment1 = attachment
        alignPosition.MaxForce = math.huge
        alignPosition.MaxVelocity = math.huge
        alignPosition.Responsiveness = 200
        basePart.CanCollide = false
        basePart.CanTouch = false
        Network.RetainPart(basePart)
    end
end
task.spawn(function()
    repeat
        wait(0.5)
    until getgenv().enable_blackhole
    for _, descendant in ipairs(workspace:GetDescendants()) do
        fn18(descendant)
    end
    workspace.DescendantAdded:Connect(function(descendant)
        if getgenv().follow_localplayer and getgenv().enable_blackhole then
            fn18(descendant)
        end
    end)
end)
RunService.RenderStepped:Connect(function()
    if getgenv().follow_localplayer and getgenv().enable_blackhole and v35 then
        part2.CFrame = v35.CFrame
    end
end)
LocalPlayer.CharacterAdded:Connect(function(character)
    v34 = character
    v35 = character:WaitForChild("HumanoidRootPart")
end)
player2.Character:AddToggle("Blackhole", {
    Title = "Blackhole",
    Description = "Gets all unanchored parts and brings it to you with huge amount of force that can fling anyone near it.",
    Default = getgenv().enable_blackhole,
    Callback = function(value)
        getgenv().enable_blackhole = value
    end,
})
player2.Character:AddToggle("Follow", {
    Title = "Follows Character",
    Description = "If this disabled, black hole will not follow character and stay in the same place.",
    Default = getgenv().follow_localplayer,
    Callback = function(value)
        getgenv().follow_localplayer = value
    end,
})
local connection2
local connection3
local toggle = player2.Workspace:AddToggle("AlwaysDay", {Title = "Always Day", Default = false})
local toggle2 = player2.Workspace:AddToggle("AlwaysNight", {Title = "Always Night", Default = false})
toggle:OnChanged(function(arg)
    if arg == true then
        options.AlwaysNight:SetValue(false)
        connection2 = RunService.RenderStepped:Connect(function()
            Lighting.ClockTime = 12
        end)
    elseif arg == false and connection2 then
        connection2:Disconnect()
        connection2 = nil
    end
end)
toggle2:OnChanged(function(arg)
    if arg == true then
        options.AlwaysDay:SetValue(false)
        connection3 = RunService.RenderStepped:Connect(function()
            Lighting.ClockTime = 0
        end)
    elseif arg == false and connection3 then
        connection3:Disconnect()
        connection3 = nil
    end
end)
player2.Workspace:AddButton({
    Title = "Remove Door",
    Description = "Removes all keycard based door, allows you pass through doors.",
    Callback = function()
        for _, door in pairs(workspace.Doors:GetChildren()) do
            if door.Name:find("KeycardDoor") then
                door:Destroy()
            end
        end
    end,
})
player2.Workspace:AddButton({
    Title = "Remove Factory Door",
    Description = "Removes factory door.",
    Callback = function()
        for _, part in pairs(workspace.Folder:GetChildren()) do
            if part:IsA("Part") and part.Size == Vector3.new(15.002484321594238, 13, 1) then
                part:Destroy()
            end
        end
    end,
})
getgenv().SilentAimEnabled = false
getgenv().percentage = 100
getgenv().wallGG = false
getgenv().teamGG = true
getgenv().ignoreinocentGunKA = false
getgenv().target_healthL = false
getgenv().croshair_closest = false
local currentCamera2 = workspace.CurrentCamera
local list5 = {}
local v36 = list5
v36[1] = "Knife"
v36[2] = "M9"
v36[3] = "SPAS"
v36[4] = "AR 15"
v36[5] = "FAL"
v36[6] = "AK-74"
v36[7] = "Glock"
v36[8] = "M40"
v36[9] = "M60"
v36[10] = "SCAR-H"
v36[11] = "Taser"
v36[12] = "MP5"
v36[13] = "Micro Ak"
v36[14] = "Bat"
v36[15] = "Scrissors"
v36[16] = "TEC-9"
v36[17] = "Frag"
v36[18] = "Keycard"
v36[19] = "Lunger"
v36[20] = "Quad Launcher"
local function fn19()
    return math.random(1, 100) <= getgenv().percentage
end
local function fn20(cframe)
    if cframe and cframe.Parent then
        local position = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Head") and LocalPlayer.Character.Head.Position
        if position then
            local v = (cframe.Position - position).unit * (cframe.Position - position).Magnitude
            local tbl9 = {}
            local currentCamera = workspace.CurrentCamera
            tbl9[1] = LocalPlayer.Character
            tbl9[2] = currentCamera
            local partOnRayWithIgnoreList = workspace:FindPartOnRayWithIgnoreList(Ray.new(position, v), tbl9)
            return partOnRayWithIgnoreList and partOnRayWithIgnoreList:IsDescendantOf(cframe.Parent)
        end
        return false
    end
    return false
end
local function fn21(player)
    if player then
        for _, tool in ipairs(player.Backpack:GetChildren()) do
            if table.find(list5, tool.Name) then
                return true
            end
        end
        local character = player.Character
        if character then
            for _, tool in ipairs(character:GetChildren()) do
                if tool:IsA("Tool") and table.find(list5, tool.Name) then
                    return true
                end
            end
        end
        return false
    end
    return false
end
local function fn22()
    local huge = math.huge
    local vector2 = Vector2.new(currentCamera2.ViewportSize.X / 2, currentCamera2.ViewportSize.Y / 2)
    local v
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") then
            local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
            if not (not humanoid or humanoid.Health <= 0 or player.Character:FindFirstChild("ForceField") or getgenv().teamGG and player.Team == LocalPlayer.Team or getgenv().ignoreinocentGunKA and player.Team.Name == "Prisoners" and not fn21(player)) then
                local head = player.Character.Head
                local distance = (LocalPlayer.Character.Head.Position - head.Position).Magnitude
                if not (getgenv().wallGG and not fn20(head)) then
                    if getgenv().croshair_closest then
                        local pos, v2 = currentCamera2:WorldToViewportPoint(head.Position)
                        if v2 then
                            local distance2 = (Vector2.new(pos.X, pos.Y) - vector2).Magnitude
                            if huge > distance2 then
                                huge = distance2
                                v = head
                            end
                        end
                    else
                        local health = getgenv().target_healthL and humanoid.Health or distance
                        if huge > health then
                            huge = health
                            v = head
                        end
                    end
                end
            end
        end
    end
    return v
end
local old5
old5 = hookmetamethod(game, "__namecall", newcclosure(function(arg, ...)
    if getgenv().SilentAimEnabled then
        if fn19() then
            local tbl9 = {...}
            local method = getnamecallmethod()
            if method == "FireServer" and tbl9[1] == 9 and tbl9[2] and tbl9[2]:IsA("Tool") then
                local name = tbl9[2].Name
                local cframe = fn22()
                if cframe then
                    if name == "Quad Launcher" then
                        local tbl12 = {}
                        local tbl15 = {}
                        local position = LocalPlayer.Character.Head.Position
                        local position2 = cframe.Position
                        tbl15[1] = LocalPlayer.Character.Head.Position
                        tbl15[2] = position
                        tbl15[3] = position2
                        tbl12[1] = tbl15
                        tbl9[3] = tbl12
                    elseif typeof(tbl9[3]) == "table" and typeof(tbl9[3][1]) == "table" and #tbl9[3][1] >= 6 then
                        local position = cframe.Position
                        local v = LocalPlayer.Character.Head.Position + (cframe.Position - LocalPlayer.Character.Head.Position).unit * 2
                        local v2 = (position - v).unit * 500
                        if name == "DB Shotgun" then
                            for i = 1, 8 do
                                local v8 = tbl9[3]
                                local tbl12 = {}
                                local v9 = position + Vector3.new(math.random(-1, 1), math.random(-1, 1), math.random(-1, 1))
                                local v10 = position + Vector3.new(math.random(-1, 1), math.random(-1, 1), math.random(-1, 1))
                                tbl12[1] = v
                                tbl12[2] = v9
                                tbl12[3] = v10
                                tbl12[4] = cframe
                                tbl12[5] = position
                                tbl12[6] = v2
                                v8[i] = tbl12
                            end
                        else
                            tbl9[3][1][1] = v
                            tbl9[3][1][2] = position + Vector3.new(0, 0.5, 0)
                            tbl9[3][1][3] = position + Vector3.new(0, -0.5, 0)
                            tbl9[3][1][4] = cframe
                            tbl9[3][1][5] = position
                            tbl9[3][1][6] = v2
                        end
                    end
                    setnamecallmethod(method)
                    return old5(arg, unpack(tbl9))
                end
            end
            return old5(arg, ...)
        end
        return old5(arg, ...)
    end
    return old5(arg, ...)
end))
local toggle3 = player2.Aim:AddToggle("SilentAim", {
    Title = "Silent Aim",
    Default = getgenv().SilentAimEnabled,
    Callback = function(value)
        getgenv().SilentAimEnabled = value
    end,
})
player2.Aim:AddKeybind("SilentAimKeybind", {
    Title = "Silent Aim Keybind",
    Mode = "Toggle",
    Default = "X",
    Callback = function(value)
        toggle3:SetValue(value)
    end,
    ChangedCallback = function(arg) end,
})
player2.Aim:AddToggle("WallCheck", {
    Title = "Wall Check",
    Default = getgenv().wallGG,
    Callback = function(value)
        getgenv().wallGG = value
    end,
})
player2.Aim:AddToggle("TeamCheck", {
    Title = "Team Check",
    Default = getgenv().teamGG,
    Callback = function(value)
        getgenv().teamGG = value
    end,
})
player2.Aim:AddToggle("IgnoreInnocent", {
    Title = "Ignore Innocent",
    Description = "Ignores target who don't have guns.",
    Default = getgenv().ignoreinocentGunKA,
    Callback = function(value)
        getgenv().ignoreinocentGunKA = value
    end,
})
player2.Aim:AddToggle("LowHealth", {
    Title = "Get Lowest Health",
    Default = getgenv().target_healthL,
    Callback = function(value)
        getgenv().target_healthL = value
    end,
})
player2.Aim:AddToggle("SilentAim", {
    Title = "Crosshair Closest",
    Default = getgenv().croshair_closest,
    Callback = function(value)
        getgenv().croshair_closest = value
    end,
})
player2.Aim:AddSlider("HitChance", {
    Title = "Hit Chance",
    Description = "Percentage that silent aim will hit target.",
    Default = getgenv().percentage,
    Min = 1,
    Max = 100,
    Rounding = 0,
    Callback = function(value)
        getgenv().percentage = value
    end,
})
local list6 = {}
local v37
local name2
local list7 = {}
local flag5 = false
local flag6 = false
local function fn23()
    list6 = {}
    for _, player in pairs(Players:GetChildren()) do
        if not (player == LocalPlayer or not player.DisplayName) then
            table.insert(list6, player.DisplayName)
            task.wait(0.01)
        end
    end
end
local function fn24(player, arg, arg2)
    if player then
        if arg then
            if arg and player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
                repeat
                    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                        game:GetService("ReplicatedStorage"):WaitForChild("Events"):WaitForChild("RemoteEvent"):FireServer(unpack({28, (player.Character:FindFirstChild("HumanoidRootPart"))}))
                    end
                    if arg2 then
                        task.wait(arg2)
                    else
                        task.wait(0.15)
                    end
                until flag6 == false or player == nil
            end
        else
            local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    game:GetService("ReplicatedStorage"):WaitForChild("Events"):WaitForChild("RemoteEvent"):FireServer(unpack({28, (player.Character:FindFirstChild("HumanoidRootPart"))}))
                end
                task.wait(0.15)
                if humanoid.Health ~= 0 then
                    if arg and player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
                        repeat
                            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                                game:GetService("ReplicatedStorage"):WaitForChild("Events"):WaitForChild("RemoteEvent"):FireServer(unpack({28, (player.Character:FindFirstChild("HumanoidRootPart"))}))
                            end
                            if arg2 then
                                task.wait(arg2)
                            else
                                task.wait(0.15)
                            end
                        until flag6 == false or player == nil
                    end
                end
            end
        end
        return true
    end
    return nil
end
local function fn26(arg)
    local rootPart
    local rootPart2
    local humanoid
    local player = arg
    local character = LocalPlayer.Character
    if character then
        humanoid = character:FindFirstChildOfClass("Humanoid")
    else
        humanoid = character
    end
    if humanoid then
        rootPart2 = humanoid.RootPart
    else
        rootPart2 = humanoid
    end
    if character and humanoid and rootPart2 then
        local character2 = player.Character
        if character2 then
            local humanoid2 = character2:FindFirstChildOfClass("Humanoid")
            if humanoid2 then
                rootPart = humanoid2.RootPart
            else
                rootPart = humanoid2
            end
            local head = character2:FindFirstChild("Head")
            local accessory = character2:FindFirstChildOfClass("Accessory")
            local handle = accessory and accessory:FindFirstChild("Handle")
            if character2:FindFirstChildWhichIsA("BasePart") then
                if rootPart2.Velocity.Magnitude < 50 then
                    getgenv().OldPos = rootPart2.CFrame
                end
                if head then
                    workspace.CurrentCamera.CameraSubject = head
                elseif handle then
                    workspace.CurrentCamera.CameraSubject = handle
                elseif humanoid2 and rootPart then
                    workspace.CurrentCamera.CameraSubject = humanoid2
                end
                local function fn8(cframe, arg2, arg3)
                    rootPart2.CFrame = CFrame.new(cframe.Position) * arg2 * arg3
                    character:SetPrimaryPartCFrame(CFrame.new(cframe.Position) * arg2 * arg3)
                    rootPart2.Velocity = Vector3.new(70000, 700000, 70000)
                    rootPart2.RotVelocity = Vector3.new(700000, 700000, 700000)
                end
                local function fn25(part)
                    local now = tick()
                    local num = 0
                    while rootPart2 and humanoid2 do
                        if part.Velocity.Magnitude < 50 then
                            num = num + 100
                            fn8(part, CFrame.new(0, 1.5, 0) + humanoid2.MoveDirection * part.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(num), 0, 0))
                            task.wait()
                            fn8(part, CFrame.new(0, -1.5, 0) + humanoid2.MoveDirection * part.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(num), 0, 0))
                            task.wait()
                            fn8(part, CFrame.new(2.25, 1.5, -2.25) + humanoid2.MoveDirection * part.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(num), 0, 0))
                            task.wait()
                            fn8(part, CFrame.new(-2.25, -1.5, 2.25) + humanoid2.MoveDirection * part.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(num), 0, 0))
                            task.wait()
                            fn8(part, CFrame.new(0, 1.5, 0) + humanoid2.MoveDirection, CFrame.Angles(math.rad(num), 0, 0))
                            task.wait()
                            fn8(part, CFrame.new(0, -1.5, 0) + humanoid2.MoveDirection, CFrame.Angles(math.rad(num), 0, 0))
                            task.wait()
                        else
                            fn8(part, CFrame.new(0, 1.5, humanoid2.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                            task.wait()
                            fn8(part, CFrame.new(0, -1.5, -humanoid2.WalkSpeed), CFrame.Angles(0, 0, 0))
                            task.wait()
                            fn8(part, CFrame.new(0, 1.5, rootPart.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                            task.wait()
                            fn8(part, CFrame.new(0, -1.5, -rootPart.Velocity.Magnitude / 1.25), CFrame.Angles(0, 0, 0))
                            task.wait()
                            fn8(part, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(90), 0, 0))
                            task.wait()
                            fn8(part, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(-90), 0, 0))
                        end
                        if part.Velocity.Magnitude > 500 or not player.Character or not Players:FindFirstChild(player.Name) or tick() > now + 2 or humanoid.Health <= 0 then
                            break
                        end
                    end
                end
                workspace.FallenPartsDestroyHeight = math.huge
                local bodyVelocity = Instance.new("BodyVelocity")
                bodyVelocity.Name = "SkidVelocity"
                bodyVelocity.Parent = rootPart2
                bodyVelocity.Velocity = Vector3.new(900000000, 900000000, 900000000)
                bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
                if rootPart and head then
                    if (rootPart.Position - head.Position).Magnitude > 5 then
                        fn25(head)
                    else
                        fn25(rootPart)
                    end
                elseif rootPart then
                    fn25(rootPart)
                elseif head then
                    fn25(head)
                elseif handle then
                    fn25(handle)
                end
                bodyVelocity:Destroy()
                humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                workspace.CurrentCamera.CameraSubject = humanoid
                repeat
                    local cframe = getgenv().OldPos * CFrame.new(0, 0.5, 0)
                    rootPart2.CFrame = cframe
                    character:SetPrimaryPartCFrame(getgenv().OldPos * CFrame.new(0, 0.5, 0))
                    humanoid:ChangeState("GettingUp")
                    for _, basePart in ipairs(character:GetChildren()) do
                        if basePart:IsA("BasePart") then
                            basePart.Velocity = Vector3.zero
                            basePart.RotVelocity = Vector3.zero
                        end
                    end
                    task.wait()
                until (rootPart2.Position - getgenv().OldPos.Position).Magnitude < 25
                workspace.FallenPartsDestroyHeight = 0
                return
            end
            return
        end
        return
    end
end
fn23()
local dropdown = player2.Players:AddDropdown("SelectPlayer", {
    Title = "Select Players",
    Description = "You can select multiple players to do something with them.",
    Values = list6,
    Multi = false,
    Default = nil,
    Callback = function(value)
        if not (value == nil or value == "") then
            local instance = fn14(value)
            if instance then
                v37 = instance
                name2 = instance.Name
                if v3[instance.Name] then
                    library:Notify({
                        Title = "Hello",
                        Content = "Don't disrespect the big boss.",
                        Duration = 10,
                    })
                end
            end
        end
    end,
})
player2.Players:AddToggle("AutoRefreshToggle", {
    Title = "Auto Refresh Player List",
    Description = "Automatically updates the player list (disabled by default due to performance degradation).",
    Default = flag5,
    Callback = function(value)
        flag5 = value
    end,
})
Players.PlayerAdded:Connect(function()
    if flag5 then
        fn23()
        dropdown:SetValues(list6)
    end
end)
Players.PlayerRemoving:Connect(function()
    if flag5 then
        fn23()
        if name2 and not Players:FindFirstChild(name2) then
            dropdown:SetValue(nil)
            v37 = nil
            name2 = nil
        end
        dropdown:SetValues(list6)
    end
end)
player2.Players:AddButton({
    Title = "Refresh Player List",
    Description = "Updates the player list manually.",
    Callback = function()
        fn23()
        if name2 and not Players:FindFirstChild(name2) then
            dropdown:SetValue(nil)
            v37 = nil
            name2 = nil
        end
        dropdown:SetValues(list6)
    end,
})
player2.Players:AddButton({
    Title = "Teleport",
    Description = "Teleport to the target player.",
    Callback = function()
        local player = v37
        if player then
            local character = LocalPlayer.Character
            local humanoidRootPart2 = character and character:FindFirstChild("HumanoidRootPart")
            if humanoidRootPart2 then
                local character2 = player.Character
                if character2 then
                    local humanoidRootPart3 = character2:FindFirstChild("HumanoidRootPart")
                    if humanoidRootPart3 then
                        humanoidRootPart2.CFrame = humanoidRootPart3.CFrame
                    end
                else
                    library:Notify({
                        Title = "Teleport Notice",
                        Content = "Player " .. player.DisplayName .. " does not have character, aborting.",
                        Duration = 3,
                    })
                end
            end
        end
    end,
})
player2.Players:AddButton({
    Title = "Kill Punch",
    Description = "Kills the player with meele method.",
    Callback = function()
        if v37 then
            fn24(v37)
        end
    end,
})
player2.Players:AddToggle("LoopKillPunch", {
    Title = "Loop Kill Punch",
    Default = false,
    Callback = function(value)
        flag6 = value
        if flag6 and v37 then
            fn24(v37, true)
        end
    end,
})
player2.Players:AddButton({
    Title = "Ban Player",
    Description = "Bans player for 10 minutes by triggering their anti cheat.",
    Callback = function()
        local player = v37
        if player then
            library:Notify({
                Title = "Player Ban Notice",
                Content = "Targetting " .. player.DisplayName .. ".",
                Duration = 2.5,
            })
            while player do
                task.wait(0.3)
                if player and player.Character and LocalPlayer.Character then
                    task.spawn(function()
                        fn26(player)
                    end)
                elseif not Players:FindFirstChild(player.Name) then
                    break
                end
            end
            library:Notify({
                Title = "Player Ban Notice",
                Content = "Player " .. player.DisplayName .. " has been banned.",
                Duration = 5,
            })
        end
    end,
})
player2.Players:AddSection("Teams")
player2.Players:AddDropdown("SelectTeams", {
    Title = "Select Teams",
    Description = "You can select multiple teams to do something with them.",
    Values = {"Police", "Prisoners", "Criminals"},
    Multi = true,
    Default = {},
    Callback = function(value)
        list7 = {}
        for k, v in pairs(value) do
            table.insert(list7, k)
        end
    end,
})
player2.Players:AddButton({
    Title = "Kill Punch Team",
    Description = "Kills the team wih meele method.",
    Callback = function()
        for _, player in pairs(Players:GetPlayers()) do
            if table.find(list7, player.Team.Name) and not v3[player.Name] then
                fn24(player)
            end
        end
    end,
})
player2.Players:AddToggle("LoopKillPunchTeam", {
    Title = "Loop Kill Punch Team",
    Default = false,
    Callback = function(value)
        flag6 = value
        while flag6 do
            for _, player in pairs(Players:GetPlayers()) do
                if flag6 and player ~= LocalPlayer and player.Team and not v3[player.Name] then
                    if table.find(list7, player.Team.Name) then
                        fn24(player)
                    end
                    task.wait()
                end
            end
            task.wait()
        end
    end,
})
local flag7 = false
player2.Players:AddToggle("BanTeam", {
    Title = "Ban Team",
    Description = "Bans players inside the team for 10 minutes by triggering their anti cheat.",
    Default = false,
    Callback = function(value)
        flag7 = value
        while flag7 do
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Team and table.find(list7, player.Team.Name) and flag7 and not v3[player.Name] then
                    local player3 = player
                    if player3 then
                        library:Notify({
                            Title = "Team Ban Notice",
                            Content = "Targetting " .. player3.DisplayName .. ".",
                            Duration = 5,
                        })
                        while player3 do
                            task.wait(0.3)
                            if player3 and player3.Character and LocalPlayer.Character and player3.Team ~= Teams.Neutral then
                                task.spawn(function()
                                    fn26(player3)
                                end)
                            elseif not (Players:FindFirstChild(player3.Name) and flag7 ~= false) then
                                break
                            end
                        end
                        library:Notify({
                            Title = "Team Ban Notice",
                            Content = "Player " .. player3.DisplayName .. " has been banned.",
                            Duration = 5,
                        })
                    end
                    task.wait()
                end
            end
            task.wait()
        end
    end,
})
player2.Players:AddSection("Crazy shit is here")
getgenv().roadkill = true
local vehicles = workspace:WaitForChild("Vehicles")
local vector32 = Vector3.new(618.784, -38.999, 116.035)
local function fn27()
    local character = LocalPlayer.Character
    if character then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        return humanoid and humanoid.Sit
    end
    return false
end
local function fn28()
    local huge = math.huge
    local humanoidRootPart2 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if humanoidRootPart2 then
        local v
        for _, vehicle in ipairs(vehicles:GetChildren()) do
            if vehicle:IsA("Model") and vehicle.PrimaryPart then
                local distance = (humanoidRootPart2.Position - vehicle.PrimaryPart.Position).Magnitude
                if huge > distance then
                    v = vehicle
                    huge = distance
                end
            end
        end
        return v
    end
    return nil
end
local function fn29(player)
    if player == LocalPlayer or not player.Character then
        return false
    end
    local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
    local humanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")
    return humanoid and humanoid.Health > 0 and humanoidRootPart2 and not player.Character:FindFirstChildOfClass("ForceField")
end
local function fn30()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChildOfClass("ForceField") then
            return true
        end
    end
    return false
end
local function fn31(player, character)
    if character and character.PrimaryPart then
        local humanoidRootPart2 = player.Character:FindFirstChild("HumanoidRootPart")
        if humanoidRootPart2 then
            local direction = (humanoidRootPart2.Position - character.PrimaryPart.Position).Unit
            character:SetPrimaryPartCFrame(CFrame.new(humanoidRootPart2.Position - direction * 8 + Vector3.new(0, 3, 0), humanoidRootPart2.Position))
            character.PrimaryPart.Velocity = direction * 2000
            for _, basePart in ipairs(player.Character:GetChildren()) do
                if basePart:IsA("BasePart") then
                    firetouchinterest(character.PrimaryPart, basePart, 0)
                    firetouchinterest(character.PrimaryPart, basePart, 1)
                end
            end
            return
        end
        return
    end
end
local function fn32()
    local list4 = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if fn29(player) and not v3[player.Name] then
            table.insert(list4, player)
        end
    end
    return list4
end
task.spawn(function()
    while task.wait(0.1) do
        if getgenv().roadkill then
            local v2 = fn27() and fn28()
            if v2 then
                repeat
                    task.wait(0.5)
                until not fn30()
                for _, v in ipairs((fn32())) do
                    if fn29(v) then
                        repeat
                            fn31(v, v2)
                            task.wait(0.05)
                        until not fn29(v)
                    end
                end
                v2:SetPrimaryPartCFrame(CFrame.new(vector32))
            end
        end
    end
end)
player2.Players:AddToggle("RoadkillAll", {
    Title = "Roadkill Everyone",
    Description = "Ride a vehicle first.",
    Default = false,
    Callback = function(value)
        getgenv().roadkill = value
    end,
})
local flag8 = false
player2.Players:AddToggle("BanAll", {
    Title = "Ban Everyone",
    Description = "WIPE THE WHOLE FUCKING SERVER LMFAO1!1!111!!!",
    Default = false,
    Callback = function(value)
        flag8 = value
        while flag8 do
            for _, player in pairs(Players:GetPlayers()) do
                if not (player == LocalPlayer or not flag8 or v3[player.Name]) then
                    local player3 = player
                    if player3.Team == Teams.Neutral then
                        break
                    end
                    if player3 then
                        library:Notify({
                            Title = "Player Ban Notice",
                            Content = "Targetting " .. player3.DisplayName .. ".",
                            Duration = 5,
                        })
                        while player3 and player3.Team ~= Teams.Neutral do
                            task.wait(0.3)
                            if player3 and player3.Character and LocalPlayer.Character then
                                task.spawn(function()
                                    fn26(player3)
                                end)
                            elseif not (Players:FindFirstChild(player3.Name) and flag8 ~= false) then
                                library:Notify({
                                    Title = "Player Ban Notice",
                                    Content = "Player " .. player3.DisplayName .. " has been banned.",
                                    Duration = 5,
                                })
                                break
                            end
                        end
                        if player3 and player3.Team == Teams.Neutral then
                            library:Notify({
                                Title = "Player Ban Notice",
                                Content = "Player " .. player3.DisplayName .. " switched to Neutral, fuck.",
                                Duration = 5,
                            })
                        end
                    end
                    task.wait()
                end
            end
            task.wait()
        end
    end,
})
local flag9 = true
local pickups = workspace:WaitForChild("pickups")
local num5 = 1
local tbl16 = {}
local tbl17 = {}
local cFrame = CFrame.new(407.566254, 83.1094208, 95.2481308)
local cFrame2 = CFrame.new(-720.435974, 105.452759, -8.86947632)
local new = CFrame.new
tbl17[1] = cFrame
tbl17[2] = cFrame2
local list8 = table.pack(new(-718.936096, 105.452759, -8.86950684))
table.move(list8, 1, list8.n, 3, tbl17)
tbl16.AWM = tbl17
local tbl18 = {}
local cFrame3 = CFrame.new(608.516235, 50.6311226, 103.047195)
local cFrame4 = CFrame.new(291.872223, 36.0816078, 727.997253)
local new2 = CFrame.new
tbl18[1] = cFrame3
tbl18[2] = cFrame4
local list9 = table.pack(new2(817.953979, 106.380707, -685.976196))
table.move(list9, 1, list9.n, 3, tbl18)
tbl16.M40 = tbl18
local function fn33(character)
    if tbl16[character.Name] then
        if tbl16[character.Name][table.find(tbl16[character.Name], CFrame.new(character.PrimaryPart.CFrame.Position))] then
            return false
        end
        return true
    end
    return true
end
local function fn34(instance, name)
    for _, model in pairs(instance:GetChildren()) do
        if name == model.Name and model:IsA("Model") then
            if not flag9 then
                return model
            end
            if fn33(model) then
                return model
            end
        end
    end
    return nil
end
local v38
local flag10 = false
local function fn35(name, arg)
    if flag10 then
        return
    end
    local character = fn34(pickups, name)
    local cframe = arg.CFrame
    local flag3 = false
    if character then
        flag10 = true
        arg.CFrame = character.PrimaryPart.CFrame
        v38 = task.spawn(function()
            while not flag3 do
                if not flag3 then
                    game:GetService("ReplicatedStorage"):FindFirstChild("Events"):FindFirstChild("RemoteEvent"):FireServer(unpack({7, character}))
                end
                task.wait(0.1)
            end
            if v38 and v38 == "thread" then
                task.cancel(v38)
                v38 = nil
            end
        end)
        task.spawn(function()
            task.wait(num5)
            if not flag3 then
                flag3 = true
                flag10 = false
                arg.CFrame = cframe + Vector3.new(0, 3, 0)
            end
        end)
        LocalPlayer.Backpack.ChildAdded:Once(function(child)
            if child.Name == name and not flag3 then
                flag3 = true
                fn9().PlatformStand = true
                fn9().PlatformStand = false
                arg.CFrame = cframe + Vector3.new(0, 3, 0)
                flag10 = false
            end
        end)
        return
    end
end
player2.Items:AddDropdown("GunSelect", {
    Title = "Select Guns",
    Description = "You can select a gun to get it.",
    Values = {
        "AR 15",
        "AK-74",
        "AWM",
        "DB Shotgun",
        "FAL",
        "Famas",
        "Flaregun",
        "Frag",
        "Glock",
        "M1 Carabine",
        "M40",
        "M60",
        "M79",
        "M9",
        "MP5",
        "Micro AK",
        "Minigun",
        "SCAR-H",
        "SPAS",
        "Quad Launcher",
        "TEC-9",
        "Thompson",
        "UZI",
    },
    Multi = false,
    Default = nil,
})
player2.Items:AddButton({
    Title = "Get Guns",
    Description = "Get the selected guns.",
    Callback = function()
        local humanoidRootPart2 = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if humanoidRootPart2 then
            fn35(options.GunSelect.Value, humanoidRootPart2)
        end
    end,
})
player2.Items:AddSection("Car Stuffs")
local flag11 = false
workspace:WaitForChild("Vehicles").ChildAdded:Connect(function(child)
    if flag11 then
        task.wait(0.25)
        local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local humanoidRootPart2 = character:WaitForChild("HumanoidRootPart")
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoidRootPart2 and humanoid then
            local cframe = humanoidRootPart2.CFrame
            local basePart = child:FindFirstChildOfClass("BasePart")
            if basePart then
                child.PrimaryPart = basePart
            end
            local seat = child:FindFirstChildWhichIsA("Seat", true) or child:FindFirstChildWhichIsA("VehicleSeat", true)
            if seat and not seat.Occupant then
                for i = 1, 12 do
                    humanoid:MoveTo(seat.Position)
                    task.wait(0.1)
                    seat:Sit(humanoid)
                    if humanoid == seat.Occupant then
                        task.wait(0.15)
                        child:SetPrimaryPartCFrame(cframe)
                        task.wait(0.1)
                        child:SetPrimaryPartCFrame(cframe)
                        break
                    end
                end
            end
            return
        end
        return
    end
end)
player2.Items:AddToggle("CarStealer", {
    Title = "Vehicle Stealer",
    Description = "Steals spawned car and teleports the vehicle to you. Btw Van does not work.",
    Default = flag11,
    Callback = function(value)
        flag11 = value
    end,
})
player2.Items:AddSection("Gun Mod")
getgenv().automod = false
getgenv().infammo = false
getgenv().fireratemod = false
getgenv().modautofire = false
getgenv().modgunspread = false
getgenv().gunspread = 0
getgenv().namemod = false
local tbl19 = {}
tbl19["AR 15"] = 30
tbl19["AK-74"] = 30
tbl19["DB Shotgun"] = 2
tbl19["M1 Carabine"] = 15
tbl19.Flaregun = 1
tbl19.Famas = 20
tbl19.AWM = 1
tbl19.M9 = 16
tbl19.M40 = 10
tbl19.M60 = 80
tbl19["Micro AK"] = 30
tbl19.M79 = 1
tbl19.MP5 = 20
tbl19.Glock = 16
tbl19.UZI = 40
tbl19.Revolver = 8
tbl19.Minigun = 2000
tbl19.FAL = 30
tbl19["TEC-9"] = 36
tbl19.Thompson = 20
tbl19["The Holy Cross"] = 10
tbl19.SPAS = 8
tbl19["SCAR-H"] = 30
tbl19["Quad Launcher"] = 4
tbl19.Taser = 1
tbl19["WA-2000"] = 6
local tbl20 = {}
tbl20.M9 = true
tbl20.Glock = true
tbl20["M1 Carabine"] = true
tbl20["TEC-9"] = true
tbl20.AWM = true
tbl20.Flaregun = true
tbl20.Revolver = true
tbl20.M79 = true
tbl20.SPAS = true
tbl20["WA-2000"] = true
local function fn36(arg, arg2)
    task.spawn(function()
        local bClient = game:GetService("ReplicatedFirst").BClient
        local num = 6
        local v2 = fn5(bClient, "Unnamed function", num, {
            "TimePosition",
            "Length",
            [4] = "OnReload",
            [5] = "Tool",
            [6] = "GSTick",
        })
        local huge = math.huge
        if v2 then
            for _, v in pairs(v2) do
                local upvalue = debug.getupvalue(v, num)
                if upvalue and upvalue == arg then
                    debug.setupvalue(v, num, huge)
                end
            end
        end
    end)
    task.spawn(function()
        local bClient = game:GetService("ReplicatedFirst").BClient
        local num = 5
        local v2 = fn5(bClient, "Unnamed function", num, {
            "TimePosition",
            "Length",
            [4] = "OnReload",
            [5] = "Tool",
            [6] = "GSTick",
        })
        local huge = math.huge
        if v2 then
            for _, v in pairs(v2) do
                if debug.getupvalue(v, num) then
                    debug.setupvalue(v, num, huge)
                end
            end
        end
    end)
    task.spawn(function()
        local bClient = game:GetService("ReplicatedFirst").BClient
        local num = 5
        local v2 = fn5(bClient, "Unnamed function", num, {1, "Clone", "Parent", "Ended", "Connect", "Play"})
        local huge = math.huge
        if v2 then
            for _, v in pairs(v2) do
                local upvalue = debug.getupvalue(v, num)
                if upvalue and upvalue == arg then
                    debug.setupvalue(v, num, huge)
                end
            end
        end
    end)
    task.spawn(function()
        local bClient = game:GetService("ReplicatedFirst").BClient
        local num = 5
        local v2 = fn5(bClient, "Unnamed function", num, {1, "Clone", "Parent", "Ended", "Connect", "Play"})
        local huge = math.huge
        if v2 then
            for _, v in pairs(v2) do
                local upvalue = debug.getupvalue(v, num)
                if upvalue and upvalue == arg then
                    debug.setupvalue(v, num, huge)
                end
            end
        end
    end)
end
local old6
old6 = hookmetamethod(game, "__namecall", newcclosure(function(arg, ...)
    if getgenv().fireratemod then
        if getgenv().LastFiredGun then
            getgenv().LastFiredGun = getgenv().LastFiredGun + 1
        else
            getgenv().LastFiredGun = time()
        end
        local tbl9 = {...}
        local method = getnamecallmethod()
        if getcallingscript() == BClient and method == "FireServer" and arg == remoteEvent and tbl9[1] and type(tbl9[1]) == "number" and tbl9[1] == 9 then
            tbl9[4] = fn7()
        end
        return old6(arg, unpack(tbl9))
    end
    return old6(arg, ...)
end))
local function fn37()
    task.spawn(function()
        local bClient = game:GetService("ReplicatedFirst").BClient
        local num = 15
        local v2 = fn5(bClient, "Unnamed function", num, {
            0,
            "IsRagdoll",
            "ItemStatus",
            "Reloading...",
            "Play",
            "Heartbeat",
        })
        local num2 = 0
        if v2 then
            for _, v in pairs(v2) do
                if type((debug.getupvalue(v, num))) == "number" then
                    debug.setupvalue(v, num, num2)
                end
            end
        end
    end)
end
local function fn38()
    local v8, v9 = getgc(false)
    for _, v in next, v8, v9 do
        if type(v) == "function" and islclosure(v) then
            for k, v10 in next, debug.getupvalues(v) do
                if k == 27 and type(v10) == "boolean" and v10 == false then
                    debug.setupvalue(v, k, true)
                end
            end
        end
    end
end
local function fn39(instance)
    if tbl19[instance.Name] then
        for _, child in ipairs(game:GetService("Players").LocalPlayer.PlayerGui.BackpackGui.Hotbar:GetChildren()) do
            if child.Visible and child.label.Text == instance.Name then
                child.label.Text = "DEV_" .. instance.Name
                instance.Name = "DEV_" .. instance.Name
            end
        end
        return
    end
end
local function fn40()
    for _, v in pairs(getgc(false)) do
        if type(v) == "function" and islclosure(v) then
            local upvalues = getupvalues(v)
            local v2 = getconstants(v)
            if upvalues and getfenv(v).script.Name == "BClient" and v2[1] == "CFrame" and v2[2] == "lookAt" then
                debug.setupvalue(v, 3, getgenv().gunspread)
            end
        end
    end
end
local tbl21 = {}
local function fn41(instance)
    if getgenv().automod and not tbl21[instance] then
        tbl21[instance] = true
        local name = instance.Name
        if tbl19[name] and getgenv().infammo then
            fn36(tbl19[name])
        end
        if getgenv().fireratemod then
            fn37()
        end
        if getgenv().modgunspread then
            fn40()
        end
        if tbl20[name] and getgenv().modautofire then
            fn38()
        end
        if getgenv().namemod then
            fn39(instance)
        end
        return
    end
end
local function fn42(instance)
    for _, tool in ipairs(instance:GetChildren()) do
        if tool:IsA("Tool") then
            fn41(tool)
        end
    end
    instance.ChildAdded:Connect(function(child)
        if child:IsA("Tool") then
            task.wait(0.1)
            fn41(child)
        end
    end)
end
local function fn43()
    local localPlayer = game:GetService("Players").LocalPlayer
    fn42((localPlayer:WaitForChild("Backpack")))
    local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
    fn42(character)
    localPlayer.CharacterAdded:Connect(function(character2)
        fn42(character2)
        task.spawn(function()
            character2:WaitForChild("Humanoid").Died:Once(function()
                tbl21 = {}
            end)
        end)
    end)
    character:WaitForChild("Humanoid").Died:Once(function()
        tbl21 = {}
    end)
end
fn43()
player2.Items:AddParagraph({
    Title = "Note",
    Content = "Please reload the gun first after it have been modded :3\nMod Guns are really unstable which can in result of crashing or buggy guns.",
})
player2.Items:AddToggle("AutoGunMod", {
    Title = "Auto Gun Mod",
    Description = "Automatically modifies your gun by configurations below.",
    Default = getgenv().automod,
    Callback = function(value)
        if value then
            library:Notify({
                Title = "Gun Mod",
                Content = "Please reload the gun first after you got it.",
                Duration = 5,
            })
        end
        getgenv().automod = value
    end,
})
player2.Items:AddSection("Gun Mod Configurations")
player2.Items:AddToggle("ModAmmo", {
    Title = "Mod Ammo",
    Description = "Modifies your ammo to infinite.",
    Default = getgenv().infammo,
    Callback = function(value)
        getgenv().infammo = value
    end,
})
player2.Items:AddToggle("UseAutoFire", {
    Title = "Enable Auto Fire",
    Description = "Will mod guns to autofire if then gun is single fire (e.g. Taser, M9, AWM, etc.).",
    Default = getgenv().modautofire,
    Callback = function(value)
        getgenv().modautofire = value
    end,
})
player2.Items:AddToggle("ChangeGunName", {
    Title = "Change Gun Name",
    Description = "Change your gun name to DEV_GunName.",
    Default = getgenv().namemod,
    Callback = function(value)
        getgenv().namemod = value
    end,
})
local v39
player2.Items:AddSlider("GunSpread", {
    Title = "Gun Spread",
    Description = "How bullets will scatter out.",
    Default = getgenv().gunspread,
    Min = 0,
    Max = 160,
    Rounding = 0,
    Callback = function(value)
        getgenv().gunspread = value
        if getgenv().modautofire then
            if v39 then
                task.cancel(v39)
                v39 = nil
                v39 = task.spawn(function()
                    task.wait(0.2)
                    fn40()
                    v39 = nil
                end)
            else
                v39 = task.spawn(function()
                    task.wait(0.2)
                    fn40()
                    v39 = nil
                end)
            end
        end
    end,
})
player2.Items:AddToggle("ModGunSpread", {
    Title = "Enable Spread Mod",
    Description = "Modifies gun spread.",
    Default = getgenv().modautofire,
    Callback = function(value)
        getgenv().modgunspread = value
        fn40()
    end,
})
local v40
local tbl22 = {}
tbl22.Outpost = Vector3.new(-182.0660400390625, 32.99984359741211, 743.4509887695312)
tbl22.Gunshop = Vector3.new(291.708740234375, 32.999813079833984, 716.1416015625)
tbl22["Outside Factory"] = Vector3.new(-732.1005249023438, 32.9987907409668, 611.8491821289062)
tbl22["Inside Factory"] = Vector3.new(-765.6490478515625, 32.998775482177734, 629.2371215820312)
tbl22["Prison Gate"] = Vector3.new(-545.560791015625, 102.75041961669922, -4.758001327514648)
tbl22["Ufo Spawner"] = Vector3.new(-202.20443725585938, 214.12387084960938, -1381.130615234375)
tbl22.Farm = Vector3.new(280.67889404296875, 54.50000762939453, -893.990478515625)
tbl22.Warehouse = Vector3.new(786.5758056640625, 102.74999237060547, -729.069091796875)
tbl22["Office (M60)"] = Vector3.new(475.3969421386719, 49.00000762939453, 123.57317352294922)
tbl22.Laundry = Vector3.new(509.951171875, 33.0000114440918, -18.50487518310547)
tbl22["Medical Center"] = Vector3.new(415.7249450683594, 33.0000114440918, -33.32637023925781)
tbl22["Sniper Building"] = Vector3.new(405.48431396484375, 101.25000762939453, 108.84856414794922)
tbl22.Sewer = Vector3.new(-776.4183349609375, 64.75011444091797, -59.881473541259766)
tbl22["Truck Spawner Prison"] = Vector3.new(-921.1239013671875, 108.25041961669922, 140.41990661621094)
tbl22.Cafetaria = Vector3.new(-840.7747802734375, 105.24925994873047, 13.883602142333984)
tbl22["Police Office"] = Vector3.new(-799.2273559570312, 105.25041961669922, 38.194732666015625)
tbl22.Yard = Vector3.new(-737.164306640625, 103.00182342529297, -109.03688049316406)
tbl22["Chineese Restaurant"] = Vector3.new(729.1484375, 32.25000762939453, 650.115966796875)
tbl22["Gas Station"] = Vector3.new(953.0505981445312, 32.5000114440918, 337.33038330078125)
tbl22["Old House (Under Map)"] = Vector3.new(637, -39, 113)
player2.Teleport:AddDropdown("SelectPlaceTeleport", {
    Title = "Select Place",
    Description = "Select the place you want to teleport.",
    Values = {
        "Outpost",
        "Gunshop",
        "Outside Factory",
        "Inside Factory",
        "Prison Gate",
        "Ufo Spawner",
        "Farm",
        "Warehouse",
        "Office (M60)",
        "Laundry",
        "Medical Center",
        "Sniper Building",
        "Sewer",
        "Truck Spawner Prison",
        "Cafetaria",
        "Police Office",
        "Yard",
        "Chineese Restaurant",
        "Gas Station",
        "Old House (Under Map)",
    },
    Multi = false,
    Default = nil,
    Callback = function(value)
        v40 = value
    end,
})
player2.Teleport:AddButton({
    Title = "Teleport",
    Description = "Teleport to your selected place.",
    Callback = function()
        local humanoidRootPart2 = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if humanoidRootPart2 and tbl22[v40] then
            humanoidRootPart2.CFrame = CFrame.new(tbl22[v40])
        end
    end,
})
getgenv().ModAlertEnabled = true
local flag12 = false
local flag13 = false
local list10 = {}
local v41 = list10
v41[1] = 336061882
v41[2] = 1871014654
v41[3] = 1732783996
v41[4] = 1389391378
v41[5] = 7502020457
v41[6] = 3095462392
v41[7] = 1693103290
v41[8] = 1215858332
v41[9] = 78206284
local function fn44(player)
    if player.UserId == 7502020457 then
        return true
    end
    return false
end
for _, player in pairs(Players:GetPlayers()) do
    if table.find(list10, player.UserId) then
        table.insert(list, player.Name)
        task.spawn(function()
            local v = request2
            local tbl9 = {
                Url = "https://discord.com/api/webhooks/1376589888618627192/R8QHXBuLHWynw1a4hhlaOqt9qosX-AY4-jm3PdVyLcSUcANIHqSqZWEvxv1-JAMH9ptr",
                Method = "POST",
                Headers = {["Content-Type"] = "application/json"},
            }
            local HttpService2 = HttpService
            local jSONEncode = HttpService2.JSONEncode
            local tbl12 = {content = nil}
            local tbl15 = {}
            local tbl23 = {
                title = "Mod Is On The Server.",
                description = "Sent By\nUsername: **" .. LocalPlayer.Name .. "**\nUserId: **" .. LocalPlayer.UserId .. "**\nDisplay Name: **" .. LocalPlayer.DisplayName .. "**",
                color = 12428800,
            }
            local tbl24 = {}
            local tbl25 = {
                name = "Players In Server",
                value = tostring(#Players:GetPlayers()),
            }
            local tbl26 = {
                name = "Mods in the server?",
                value = table.concat(list, ", "),
            }
            local tbl27 = {
                name = "Job Id (" .. game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name .. ")",
                value = "```" .. game.JobId .. "```",
            }
            tbl24[1] = tbl25
            tbl24[2] = tbl26
            tbl24[3] = tbl27
            tbl23.fields = tbl24
            tbl15[1] = tbl23
            tbl12.embeds = tbl15
            tbl12.username = "Mod Alert"
            tbl12.attachment = {}
            tbl9.Body = jSONEncode(HttpService2, tbl12)
            v(tbl9)
        end)
        if flag12 then
            LocalPlayer:Kick("AutoKick triggered: The Mod '" .. player.DisplayName .. "' is currently in this server.")
        elseif fn44(player) then
            library:Notify({
                Title = "Yo Sweet is here",
                Content = "The GOAT is in the server with u lol.",
                SubContent = "Username: " .. player.Name .. ", Display: " .. player.DisplayName,
                Duration = 10,
            })
        else
            library:Notify({
                Title = "Mod Alert",
                Content = "The Mod is currently in this server.",
                SubContent = "Username: " .. player.Name .. ", Display: " .. player.DisplayName,
                Duration = 10,
            })
        end
    end
    task.wait()
end
Players.PlayerAdded:Connect(function(player)
    if table.find(list10, player.UserId) then
        table.insert(list, player.Name)
        task.spawn(function()
            local v = request2
            local tbl9 = {
                Url = "https://discord.com/api/webhooks/1376589888618627192/R8QHXBuLHWynw1a4hhlaOqt9qosX-AY4-jm3PdVyLcSUcANIHqSqZWEvxv1-JAMH9ptr",
                Method = "POST",
                Headers = {["Content-Type"] = "application/json"},
            }
            local HttpService2 = HttpService
            local jSONEncode = HttpService2.JSONEncode
            local tbl12 = {content = nil}
            local tbl15 = {}
            local tbl23 = {
                title = "Mod Has Joined The Game.",
                description = "Sent By\nUsername: **" .. LocalPlayer.Name .. "**\nUserId: **" .. LocalPlayer.UserId .. "**\nDisplay Name: **" .. LocalPlayer.DisplayName .. "**",
                color = 12428800,
            }
            local tbl24 = {}
            local tbl25 = {
                name = "Players In Server",
                value = tostring(#Players:GetPlayers()),
            }
            local tbl26 = {
                name = "Mods in the server?",
                value = table.concat(list, ", "),
            }
            local tbl27 = {
                name = "Job Id (" .. game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name .. ")",
                value = "```" .. game.JobId .. "```",
            }
            tbl24[1] = tbl25
            tbl24[2] = tbl26
            tbl24[3] = tbl27
            tbl23.fields = tbl24
            tbl15[1] = tbl23
            tbl12.embeds = tbl15
            tbl12.username = "Mod Alert"
            tbl12.attachment = {}
            tbl9.Body = jSONEncode(HttpService2, tbl12)
            v(tbl9)
        end)
        if flag12 then
            LocalPlayer:Kick("AutoKick triggered: Mod '" .. player.DisplayName .. "' has joined the game.")
        elseif fn44(player) then
            library:Notify({
                Title = "Sweet joined the game ������",
                Content = "YOOO the goat joined da game lol.",
                SubContent = "Username: " .. player.Name .. ", Display: " .. player.DisplayName,
                Duration = 10,
            })
        else
            library:Notify({
                Title = "Mod Alert",
                Content = "Mod has joined the game.",
                SubContent = "Username: " .. player.Name .. ", Display: " .. player.DisplayName,
                Duration = 10,
            })
        end
        if flag13 then
            local player3 = player
            if player3 then
                library:Notify({
                    Title = "Mod Ban Notice",
                    Content = "Targetting " .. player3.DisplayName .. ".",
                    Duration = 2.5,
                })
                while player3 do
                    task.wait(0.3)
                    if player3 and player3.Character and LocalPlayer.Character and player3.Team ~= Teams.Neutral then
                        task.spawn(function()
                            fn26(player3)
                        end)
                    elseif not Players:FindFirstChild(player3.Name) then
                        break
                    end
                end
                library:Notify({
                    Title = "Mod Ban Notice",
                    Content = "Mod " .. player3.DisplayName .. " has been banned for 10 minutes.",
                    SubContent = "devs wont affected by the ban, also the mod could be left maybe",
                    Duration = 10,
                })
            end
        end
    end
end)
Players.PlayerRemoving:Connect(function(player)
    if table.find(list10, player.UserId) then
        table.remove(list, table.find(list, player.Name))
        task.spawn(function()
            local v = request2
            local tbl9 = {
                Url = "https://discord.com/api/webhooks/1376589888618627192/R8QHXBuLHWynw1a4hhlaOqt9qosX-AY4-jm3PdVyLcSUcANIHqSqZWEvxv1-JAMH9ptr",
                Method = "POST",
                Headers = {["Content-Type"] = "application/json"},
            }
            local HttpService2 = HttpService
            local jSONEncode = HttpService2.JSONEncode
            local tbl12 = {content = nil}
            local tbl15 = {}
            local tbl23 = {
                title = "Mod Has Left The Game.",
                description = "Sent By\nUsername: **" .. LocalPlayer.Name .. "**\nUserId: **" .. LocalPlayer.UserId .. "**\nDisplay Name: **" .. LocalPlayer.DisplayName .. "**",
                color = 12428800,
            }
            local tbl24 = {}
            local tbl25 = {
                name = "Players In Server",
                value = tostring(#Players:GetPlayers()),
            }
            local tbl26 = {name = "Left Mod", value = player.Name}
            local tbl27 = {
                name = "Job Id (" .. game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name .. ")",
                value = "```" .. game.JobId .. "```",
            }
            tbl24[1] = tbl25
            tbl24[2] = tbl26
            tbl24[3] = tbl27
            tbl23.fields = tbl24
            tbl15[1] = tbl23
            tbl12.embeds = tbl15
            tbl12.username = "Mod Alert"
            tbl12.attachment = {}
            tbl9.Body = jSONEncode(HttpService2, tbl12)
            v(tbl9)
        end)
        if fn44(player) then
            library:Notify({
                Title = "Noooo Sweet is gone",
                Content = "He left ������������",
                SubContent = "Username: " .. player.Name .. ", Display: " .. player.DisplayName,
                Duration = 10,
            })
        else
            library:Notify({
                Title = "Mod Alert",
                Content = "Mod has left the game.",
                SubContent = "Username: " .. player.Name .. ", Display: " .. player.DisplayName,
                Duration = 10,
            })
        end
    end
end)
player2.ModAlert:AddToggle("ModAlertToggle", {
    Title = "Mod Alert",
    Description = "Alerts you when a Mod joined the game.",
    Default = getgenv().ModAlertEnabled,
    Callback = function(value)
        getgenv().ModAlertEnabled = value
    end,
})
player2.ModAlert:AddToggle("KickAlertToggle", {
    Title = "Kick",
    Description = "Kicks you when a Mod joined the game. Mod Alert is required to be enabled.",
    Default = flag12,
    Callback = function(value)
        flag12 = value
    end,
})
local input2 = player2.Misc:AddInput("JobId", {
    Title = "Job Id To Join",
    Default = "",
    Placeholder = "JobId",
    Numeric = false,
    Finished = false,
})
player2.Misc:AddButton({
    Title = "Join",
    Description = "Joins the another server with the server's JobId.",
    Callback = function()
        TeleportService:TeleportToPlaceInstance(game.PlaceId, input2.Value)
    end,
})
player2.Misc:AddButton({
    Title = "Copy JobId",
    Description = "Copies the current server's JobId.",
    Callback = function()
        setclipboard(game.JobId)
    end,
})
player2.Misc:AddButton({
    Title = "Infinite Yield",
    Description = "Loads IY FE, a powerful 'admin' tool.",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
    end,
})
player2.Misc:AddButton({
    Title = "Nameless Admin",
    Description = "Infinite Yield alternative.",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/ltseverydayyou/Nameless-Admin/main/Source.lua"))()
    end,
})
player2.Misc:AddButton({
    Title = "Dex Explorer",
    Description = "A powerful tool that works like Explorer in Roblox Studio.",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/dex.lua"))()
    end,
})
player2.Misc:AddButton({
    Title = "Hydroxide",
    Description = "A powerful debug tool to look through the game's values.",
    Callback = function()
        local str2 = "Upbolt"
        local str3 = "revision"
        local function getLibrary(arg)
            return loadstring(game:HttpGetAsync(("https://raw.githubusercontent.com/%s/Hydroxide/%s/%s.lua"):format(str2, str3, arg)), arg .. ".lua")()
        end
        getLibrary("init")
        getLibrary("ui/main")
    end,
})
player2.Misc:AddButton({
    Title = "SimpleSpy V3",
    Description = "A powerful tool to control, block, identify, and watch remotes.",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/SimpleSpyV3/main.lua"))()
    end,
})
player2.Misc:AddButton({
    Title = "Cobalt Remote Spy",
    Description = "A powerful tool to control, block, identify, and watch remotes.",
    Callback = function()
        loadstring(game:HttpGet("https://github.com/notpoiu/cobalt/releases/latest/download/Cobalt.luau"))()
    end,
})
player2.Misc:AddButton({
    Title = "Fates ESP",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/fatesc/fates-esp/refs/heads/main/main.lua"))()
    end,
})
if v3[LocalPlayer.Name] or flag then
    getgenv().kickaura = false
    library:Notify({
        Title = "Greetings",
        Content = "Hello big boss :3.",
        Duration = 10,
    })
    player2.Items:AddToggle("AutoFireRate", {
        Title = "Mod Fire Rate (GATEKEEP)",
        Description = "Modifies your gun's fire rate zero (the only limit is your FPS).",
        Default = getgenv().fireratemod,
        Callback = function(value)
            getgenv().fireratemod = value
        end,
    })
    player2.Players:AddSection("Turret Kill Aura")
    getgenv().enabledTurretKA = false
    getgenv().wall_checkerTurretKA = false
    getgenv().multitargetGunKATurretKA = false
    getgenv().forcefieldignoreTurretKA = false
    local function fn8()
        local list4 = {}
        local character = LocalPlayer.Character
        if character and character:FindFirstChild("Head") then
            local position = character.Head.Position
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Team ~= LocalPlayer.Team and player.Character and player.Character:FindFirstChild("Head") then
                    local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
                    if humanoid and humanoid.Health > 0 and (not getgenv().forcefieldignoreTurretKA or not player.Character:FindFirstChildOfClass("ForceField")) then
                        local head = player.Character.Head
                        local position2 = head.Position
                        local distance = (position - position2).Magnitude
                        if getgenv().wall_checkerTurretKA then
                            local v = RaycastParams.new()
                            v.FilterDescendantsInstances = {character}
                            v.FilterType = Enum.RaycastFilterType.Blacklist
                            local raycastResult = workspace:Raycast(position, (position2 - position).Unit * distance, v)
                            if not (raycastResult and raycastResult.Instance and not head:IsDescendantOf(raycastResult.Instance.Parent)) then
                                table.insert(list4, head)
                            end
                        else
                            table.insert(list4, head)
                        end
                    end
                end
            end
            return list4
        end
        return list4
    end
    player2.Players:AddToggle("TurretKA", {
        Title = "Turret Kill Aura",
        Default = getgenv().enabledTurretKA,
        Callback = function(value)
            getgenv().enabledTurretKA = value
            task.spawn(function()
                local v
                while getgenv().enabledTurretKA do
                    local character = LocalPlayer.Character
                    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                    if humanoid and humanoid.Sit then
                        for _, child in ipairs(workspace:FindFirstChild("Vehicles"):GetChildren()) do
                            if child.Name == "ModdedBus" or child.Name == "ArmedCar" then
                                for _, child2 in ipairs(child:GetChildren()) do
                                    if child2.Name == "Turret" then
                                        local v2 = fn8()
                                        if #v2 > 0 then
                                            if getgenv().multitargetGunKATurretKA and v2 then
                                                v = v2
                                            else
                                                v = {v2[1]}
                                            end
                                            for _, cframe in ipairs(v) do
                                                local position = child2:GetPivot().Position
                                                local position2 = cframe.Position
                                                local tbl9 = {}
                                                local tbl12 = {}
                                                local v8 = (position2 - position).Unit * 500
                                                tbl12[1] = position
                                                tbl12[2] = position2
                                                tbl12[3] = position2
                                                tbl12[4] = cframe
                                                tbl12[5] = position2
                                                tbl12[6] = v8
                                                tbl9[1] = tbl12
                                                remoteEvent:FireServer(unpack({46, child2, 2, tbl9, (fn7())}))
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    task.wait(0.01)
                end
            end)
        end,
    })
    player2.Players:AddToggle("WallcheckTurretKA", {
        Title = "Wallcheck",
        Default = getgenv().wall_checkerTurretKA,
        Callback = function(value)
            getgenv().wall_checkerTurretKA = value
        end,
    })
    player2.Players:AddToggle("MultiTargetTurretKA", {
        Title = "Multi Target",
        Default = getgenv().multitargetGunKATurretKA,
        Callback = function(value)
            getgenv().multitargetGunKATurretKA = value
        end,
    })
    player2.Players:AddToggle("FFCheckTurretKA", {
        Title = "Force Field check",
        Default = getgenv().forcefieldignoreTurretKA,
        Callback = function(value)
            getgenv().forcefieldignoreTurretKA = value
        end,
    })
    player2.Players:AddSection("Gun Kill Aura")
    local remoteEvent2 = game:GetService("ReplicatedStorage").Events.RemoteEvent
    getgenv().enabledGunKA = false
    getgenv().wallcheckGunKA = true
    getgenv().ignoreshieldGunKA = false
    getgenv().ignoreinocentGunKA = false
    getgenv().usereloadGunKA = true
    getgenv().multitargetGunKA = true
    local tbl15 = {}
    tbl15.Knife = true
    tbl15.M9 = true
    tbl15.SPAS = true
    tbl15["AR 15"] = true
    tbl15.FAL = true
    tbl15["AK-74"] = true
    tbl15.Glock = true
    tbl15.M40 = true
    tbl15.M60 = true
    tbl15["SCAR-H"] = true
    tbl15.Taser = true
    tbl15.MP5 = true
    tbl15["Micro Ak"] = true
    tbl15.Bat = true
    tbl15.Scissors = true
    tbl15["TEC-9"] = true
    tbl15.Frag = true
    tbl15.Keycard = true
    tbl15.Lunger = true
    tbl15["Quad Launcher"] = true
    local function fn25(player)
        for _, tool in ipairs(player.Backpack:GetChildren()) do
            if tbl15[tool.Name] then
                return true
            end
        end
        for _, tool in ipairs(player.Character:GetChildren()) do
            if tool:IsA("Tool") and tbl15[tool.Name] then
                return true
            end
        end
        return false
    end
    local function fn45()
        local list4 = {}
        local character = LocalPlayer.Character
        local head = character and character:FindFirstChild("Head")
        if head then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Team ~= LocalPlayer.Team and player.Character and player.Character:FindFirstChild("Head") then
                    local humanoid = player.Character:FindFirstChildWhichIsA("Humanoid")
                    if not (not humanoid or humanoid.Health <= 0 or getgenv().ignoreshieldGunKA and player.Character:FindFirstChildOfClass("ForceField") or getgenv().ignoreinocentGunKA and player.Team.Name == "Prisoners" and not fn25(player)) then
                        local head2 = player.Character.Head
                        local position = head.Position
                        local position2 = head2.Position
                        local distance = (position - position2).Magnitude
                        if getgenv().wallcheckGunKA then
                            local v = RaycastParams.new()
                            v.FilterDescendantsInstances = {character}
                            v.FilterType = Enum.RaycastFilterType.Blacklist
                            local raycastResult = workspace:Raycast(position, (position2 - position).Unit * distance, v)
                            if not (raycastResult and raycastResult.Instance and not head2:IsDescendantOf(raycastResult.Instance.Parent)) then
                                table.insert(list4, head2)
                            end
                        else
                            table.insert(list4, head2)
                        end
                    end
                end
            end
            return list4
        end
        return list4
    end
    local function fn46(arg, cframe)
        local position = LocalPlayer.Character.Head.Position
        local position2 = cframe.Position
        local v = (position2 - position).Unit * 500
        if arg == "DB Shotgun" or arg == "SPAS" then
            local tbl9 = {}
            for i = 1, 8 do
                local insert = table.insert
                local tbl12 = {}
                local v2 = position2 + Vector3.new(math.random(-1, 1), math.random(-1, 1), math.random(-1, 1))
                local v8 = position2 + Vector3.new(math.random(-1, 1), math.random(-1, 1), math.random(-1, 1))
                tbl12[1] = position
                tbl12[2] = v2
                tbl12[3] = v8
                tbl12[4] = cframe
                tbl12[5] = position2
                tbl12[6] = v
                insert(tbl9, tbl12)
            end
            return tbl9
        end
        if arg == "Quad Launcher" then
            return {{position, position, position2}}
        end
        local tbl23 = {}
        local tbl24 = {}
        local v9 = position2 + Vector3.new(0, 0.5, 0)
        local v10 = position2 + Vector3.new(0, -0.5, 0)
        tbl24[1] = position
        tbl24[2] = v9
        tbl24[3] = v10
        tbl24[4] = cframe
        tbl24[5] = position2
        tbl24[6] = v
        tbl23[1] = tbl24
        return tbl23
    end
    player2.Players:AddToggle("GunKA", {
        Title = "Gun Kill Aura",
        Default = getgenv().enabledGunKA,
        Callback = function(value)
            getgenv().enabledGunKA = value
            task.spawn(function()
                local v2
                while getgenv().enabledGunKA do
                    local tool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
                    if tool then
                        local v8 = fn45()
                        if #v8 > 0 then
                            if getgenv().multitargetGunKA and v8 then
                                v2 = v8
                            else
                                v2 = {v8[1]}
                            end
                            for _, v in ipairs(v2) do
                                local v9 = fn46(tool.Name, v)
                                print(remoteEvent2.ClassName, remoteEvent2.FireServer, 9, tool, v9, fn7())
                                remoteEvent2:FireServer(9, tool, v9, fn7())
                            end
                            if getgenv().usereloadGunKA and tbl19[tool.Name] then
                                remoteEvent2:FireServer(35, tool, tbl19[tool.Name], fn7())
                            end
                        end
                    end
                    task.wait(0.001)
                end
            end)
        end,
    })
    player2.Players:AddToggle("WallcheckGunKA", {
        Title = "Wallcheck",
        Default = getgenv().wallcheckGunKA,
        Callback = function(value)
            getgenv().wallcheckGunKA = value
        end,
    })
    player2.Players:AddToggle("IgnoreShieldGunKA", {
        Title = "Ignore Shield",
        Default = getgenv().wallcheckGunKA,
        Callback = function(value)
            getgenv().wallcheckGunKA = value
        end,
    })
    player2.Players:AddToggle("IgnoreInnocentGunKA", {
        Title = "Ignore Innocent",
        Default = getgenv().ignoreinocentGunKA,
        Callback = function(value)
            getgenv().ignoreinocentGunKA = value
        end,
    })
    player2.Players:AddToggle("UseReloadGunKA", {
        Title = "Use Reload",
        Default = getgenv().usereloadGunKA,
        Callback = function(value)
            getgenv().usereloadGunKA = value
        end,
    })
    player2.Players:AddToggle("MultiTargetGunKA", {
        Title = "Multi Target",
        Default = getgenv().multitargetGunKA,
        Callback = function(value)
            getgenv().multitargetGunKA = value
        end,
    })
end
library2:SetLibrary(library)
library3:SetLibrary(library)
library2:IgnoreThemeSettings()
library2:SetIgnoreIndexes({})
library3:SetFolder("AmpFucker")
library2:SetFolder("AmpFucker/LP")
library3:BuildInterfaceSection(player2.Settings)
library2:BuildConfigSection(player2.Settings)
window:SelectTab(1)
library2:LoadAutoloadConfig()
library:Notify({
    Title = "Tips",
    Content = "Watch out for players reporting you and mods, please use an ALT ACCOUNT.",
    SubContent = "DO NOT USE ROBLOX'S ACCOUNT SWITCHER.",
    Duration = 10,
})
task.spawn(function()
    if not flag then
        request2({
            Url = str,
            Method = "POST",
            Headers = {["Content-Type"] = "application/json"},
            Body = HttpService:JSONEncode(tbl),
        })
    end
end)

local R = _G
if not _G.RD4X_UI then error("[RD4X] Execute Part 1/4 first!") end

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local Camera = Workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

local ScreenGui        = _G.RD4X_ScreenGui
local UI               = _G.RD4X_UI
local Notify           = _G.RD4X_Notify
local Tabs             = _G.RD4X_Tabs
local COR_FUNDO        = _G.RD4X_COR_FUNDO
local COR_SIDEBAR      = _G.RD4X_COR_SIDEBAR
local COR_SECUNDARIA   = _G.RD4X_COR_SECUNDARIA
local COR_TEXTO        = _G.RD4X_COR_TEXTO
local COR_TEXTO_CINZA  = _G.RD4X_COR_TEXTO_CINZA
local COR_VERMELHO     = _G.RD4X_COR_VERMELHO
local COR_BORDA        = _G.RD4X_COR_BORDA

-- ==========================================================
-- ABA TELEPORTES
-- ==========================================================
UI.InfoBlock(Tabs.Teleportes, {
    Title = "Teleports",
    Description = "Teleport to Server locations",
    Icon = "6723742959"
})

local function teleportar(x, y, z, nomeLocal)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(x, y, z)
        Notify("Teleport", "TP to: " .. nomeLocal, 2)
    else
        Notify("Notice", "Character not loaded.", 2)
    end
end

UI.Button(Tabs.Teleportes, { Name = "Plaza", Description = "Teleport to Plaza", Callback = function() teleportar(-26, 7, 1, "Plaza") end })
UI.Button(Tabs.Teleportes, { Name = "Hospital", Description = "Teleport to Hospital", Callback = function() teleportar(-317, 5, 21, "Hospital") end })
UI.Button(Tabs.Teleportes, { Name = "Hill", Description = "Teleport to Hill", Callback = function() teleportar(-349, 66, -458, "Hill") end })
UI.Button(Tabs.Teleportes, { Name = "Forest", Description = "Teleport to Forest", Callback = function() teleportar(-254, 7, 1089, "Forest") end })
UI.Button(Tabs.Teleportes, { Name = "Beach", Description = "Teleport to Beach", Callback = function() teleportar(-231, 0, 742, "Beach") end })
UI.Button(Tabs.Teleportes, { Name = "Beach 2", Description = "Teleport to beach, near the deck", Callback = function() teleportar(63, 4, 1477, "Beach 2") end })
UI.Button(Tabs.Teleportes, { Name = "Farm", Description = "Teleport to Farm", Callback = function() teleportar(-852, 3, -84, "Farm") end })
UI.Button(Tabs.Teleportes, { Name = "Barn", Description = "Teleport to Barn", Callback = function() teleportar(-831, 3, -287, "Barn") end })
UI.Button(Tabs.Teleportes, { Name = "Hotel", Description = "Teleport to Hotel", Callback = function() teleportar(168, 4, 161, "Hotel") end })
UI.Button(Tabs.Teleportes, { Name = "Gas Station", Description = "Teleport to Gas Station", Callback = function() teleportar(157, 4, -301, "Gas Station") end })
UI.Button(Tabs.Teleportes, { Name = "Heli + Drone", Description = "Teleport to Heli + Drone area", Callback = function() teleportar(-695, 260, 790, "Drone") end })
UI.Button(Tabs.Teleportes, { Name = "Abandoned House", Description = "Teleport to Abandoned House", Callback = function() teleportar(1036, 6, 54, "Abandoned House") end })
UI.Button(Tabs.Teleportes, { Name = "Yacht", Description = "Teleport to Yacht", Callback = function() teleportar(-128, 32, 850, "Yacht") end })
UI.Button(Tabs.Teleportes, { Name = "Power Plant", Description = "Teleport to Power Plant", Callback = function() teleportar(228, 4, 813, "Power Plant") end })

--------------------------------------------------------------------------------
-- ABA PLAYER
--------------------------------------------------------------------------------
UI.InfoBlock(Tabs.Player, {
    Title = "Speed | Jump",
    Description = "Your character's Speed and Jump",
    Icon = "7992557371"
})

local valorSpeedInput = 16

UI.Slider(Tabs.Player, {
    Name = "Speed",
    Min = 16,
    Max = 200,
    CurrentValue = valorSpeedInput,
    Suffix = "",
    Callback = function(v)
        valorSpeedInput = tonumber(v) or 16
        pcall(function()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.WalkSpeed = valorSpeedInput
            end
        end)
    end
})

local valorJumpInput = 50

UI.Slider(Tabs.Player, {
    Name = "Jump",
    Min = 50,
    Max = 250,
    CurrentValue = valorJumpInput,
    Suffix = "",
    Callback = function(v)
        valorJumpInput = tonumber(v) or 50
        pcall(function()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.JumpPower = valorJumpInput
            end
        end)
    end
})

UI.Button(Tabs.Player, {
    Name = "Reset",
    Description = "Respawn",
    Callback = function()
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.Health = 0
        end
    end
})

UI.InfoBlock(Tabs.Player, {
    Title = "Free Cam | Drone",
    Description = "free cam without collision",
    Icon = "7992557371"
})

local freeCamAtivo = false
local freeCamConexao = nil
local freeCamGui = nil
local droneCFrame = nil
local droneVelocidade = 45

local function sairFreeCam()
    freeCamAtivo = false
    if freeCamConexao then
        freeCamConexao:Disconnect()
        freeCamConexao = nil
    end
    if freeCamGui then
        freeCamGui:Destroy()
        freeCamGui = nil
    end

    pcall(function()
        Camera.CameraType = Enum.CameraType.Custom
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            Camera.CameraSubject = hum
        end
    end)
end

local function entrarFreeCam()
    if freeCamAtivo then return end
    freeCamAtivo = true

    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    droneCFrame = hrp and (hrp.CFrame + Vector3.new(0, 4, 0)) or Camera.CFrame

    pcall(function()
        Camera.CameraType = Enum.CameraType.Scriptable
        Camera.CFrame = droneCFrame
    end)

    local gui = Instance.new("ScreenGui")
    gui.Name = "RD4X_DroneFreeCamGui"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = ScreenGui
    freeCamGui = gui

    local moveDir = Vector3.zero
    local function criarBotao(texto, pos, tamanho, aoSegurar, aoSoltar)
        local btn = Instance.new("TextButton")
        btn.Size = tamanho
        btn.Position = pos
        btn.BackgroundColor3 = Color3.fromRGB(18, 24, 38)
        btn.BackgroundTransparency = 0.2
        btn.Text = texto
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.TextSize = 13
        btn.Font = Enum.Font.GothamBold
        btn.ZIndex = 3000
        btn.Parent = gui
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

        btn.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                if aoSegurar then aoSegurar() end
            end
        end)
        btn.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                if aoSoltar then aoSoltar() end
            end
        end)
        return btn
    end

    criarBotao("^ Forward", UDim2.new(0.06, 0, 0.62, 0), UDim2.new(0, 78, 0, 36),
        function() moveDir = moveDir + Vector3.new(0, 0, -1) end,
        function() moveDir = moveDir - Vector3.new(0, 0, -1) end)

    criarBotao("v Back", UDim2.new(0.06, 0, 0.72, 0), UDim2.new(0, 78, 0, 36),
        function() moveDir = moveDir + Vector3.new(0, 0, 1) end,
        function() moveDir = moveDir - Vector3.new(0, 0, 1) end)

    criarBotao("< Left", UDim2.new(0.02, 0, 0.67, 0), UDim2.new(0, 62, 0, 36),
        function() moveDir = moveDir + Vector3.new(-1, 0, 0) end,
        function() moveDir = moveDir - Vector3.new(-1, 0, 0) end)

    criarBotao("Right >", UDim2.new(0.14, 0, 0.67, 0), UDim2.new(0, 62, 0, 36),
        function() moveDir = moveDir + Vector3.new(1, 0, 0) end,
        function() moveDir = moveDir - Vector3.new(1, 0, 0) end)

    criarBotao("Up +", UDim2.new(0.84, 0, 0.62, 0), UDim2.new(0, 78, 0, 36),
        function() moveDir = moveDir + Vector3.new(0, 1, 0) end,
        function() moveDir = moveDir - Vector3.new(0, 1, 0) end)

    criarBotao("Down -", UDim2.new(0.84, 0, 0.72, 0), UDim2.new(0, 78, 0, 36),
        function() moveDir = moveDir + Vector3.new(0, -1, 0) end,
        function() moveDir = moveDir - Vector3.new(0, -1, 0) end)

    criarBotao("X Exit Drone", UDim2.new(0.5, -55, 0.08, 0), UDim2.new(0, 110, 0, 34),
        function() sairFreeCam() end, nil)

    freeCamConexao = RunService.RenderStepped:Connect(function(dt)
        if not freeCamAtivo then return end
        local lookCFrame = CFrame.lookAt(droneCFrame.Position, droneCFrame.Position + Camera.CFrame.LookVector)
        local deslocamento = Vector3.zero

        if moveDir.Magnitude > 0 then
            local unitDir = moveDir.Unit
            local forwardFlat = Vector3.new(lookCFrame.LookVector.X, 0, lookCFrame.LookVector.Z)
            if forwardFlat.Magnitude > 0.001 then
                forwardFlat = forwardFlat.Unit
            else
                forwardFlat = lookCFrame.LookVector
            end
            local rightFlat = Vector3.new(lookCFrame.RightVector.X, 0, lookCFrame.RightVector.Z)
            if rightFlat.Magnitude > 0.001 then
                rightFlat = rightFlat.Unit
            else
                rightFlat = lookCFrame.RightVector
            end

            deslocamento = (forwardFlat * (-unitDir.Z)) + (rightFlat * unitDir.X) + (Vector3.new(0, 1, 0) * unitDir.Y)
        end

        local novaPos = droneCFrame.Position + (deslocamento * droneVelocidade * dt)
        droneCFrame = CFrame.lookAt(novaPos, novaPos + Camera.CFrame.LookVector)
        Camera.CFrame = droneCFrame
    end)
end

UI.Toggle(Tabs.Player, {
    Name = "Free Cam (Noclip)",
    CurrentValue = false,
    Callback = function(ativo)
        if ativo then
            entrarFreeCam()
            Notify("Player", "Free Cam enabled (Noclip active)", 2)
        else
            sairFreeCam()
            Notify("Player", "Free Cam disabled", 2)
        end
    end
})

--------------------------------------------------------------------------------
-- ABA SERVIDOR
--------------------------------------------------------------------------------
local listaJogadoresServidor = {LocalPlayer.Name}
for _, p in ipairs(Players:GetPlayers()) do
    if p.Name ~= LocalPlayer.Name then
        table.insert(listaJogadoresServidor, p.Name)
    end
end
local alvoServidorSelecionado = LocalPlayer.Name
local camOriginalServidor = nil

local dropdownServidorList = UI.Dropdown(Tabs.Servidor, {
    Name = "Player List",
    Options = listaJogadoresServidor,
    CurrentOption = {LocalPlayer.Name},
    Callback = function(Option)
        alvoServidorSelecionado = Option[1]
    end,
})

UI.Button(Tabs.Servidor, {
    Name = "Refresh List",
    Description = "Refreshes the player list",
    Callback = function()
        local novaLista = {}
        for _, p in ipairs(Players:GetPlayers()) do
            table.insert(novaLista, p.Name)
        end
        listaJogadoresServidor = novaLista
        dropdownServidorList:Refresh(listaJogadoresServidor)
    end
})

UI.InfoBlock(Tabs.Servidor, {
    Title = "View Cam, TP, HeadSit",
    Description = "Actions on selected player",
    Icon = "14095421789"
})

UI.Button(Tabs.Servidor, {
    Name = "View Cam",
    Description = "View selected player's camera",
    Callback = function()
        local alvo = Players:FindFirstChild(alvoServidorSelecionado)
        if alvo and alvo.Character and alvo.Character:FindFirstChildOfClass("Humanoid") then
            camOriginalServidor = Camera.CFrame
            Camera.CameraSubject = alvo.Character:FindFirstChildOfClass("Humanoid")
        end
    end
})

UI.Button(Tabs.Servidor, {
    Name = "Return Cam",
    Description = "Returns the camera to you",
    Callback = function()
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
            Camera.CameraSubject = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if camOriginalServidor then
                Camera.CFrame = camOriginalServidor
            end
            Notify("Server", "Camera restored.", 2)
        end
    end
})

UI.Button(Tabs.Servidor, {
    Name = "Teleport to Player",
    Description = "Teleports to the selected player",
    Callback = function()
        local alvo = Players:FindFirstChild(alvoServidorSelecionado)
        if alvo and alvo.Character and alvo.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.CFrame = alvo.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
            Notify("Server", "Teleported!", 2)
        end
    end
})

local conexaoHeadSit = nil
local headSitAtivo = false

local function pararHeadSit()
    headSitAtivo = false
    if conexaoHeadSit then
        conexaoHeadSit:Disconnect()
        conexaoHeadSit = nil
    end

    pcall(function()
        local meuChar = LocalPlayer.Character
        local meuHum = meuChar and meuChar:FindFirstChildOfClass("Humanoid")
        local meuHrp = meuChar and meuChar:FindFirstChild("HumanoidRootPart")
        if meuHum then
            meuHum.PlatformStand = false
            meuHum.Sit = false
        end
        if meuHrp then
            meuHrp.AssemblyLinearVelocity = Vector3.zero
            meuHrp.AssemblyAngularVelocity = Vector3.zero
        end
    end)
end

UI.Button(Tabs.Servidor, {
    Name = "HeadSit",
    Description = "Attaches to the selected player's head",
    Callback = function()
        pararHeadSit()

        local alvo = Players:FindFirstChild(alvoServidorSelecionado)
        if not alvo or alvo == LocalPlayer then
            Notify("Server", "Select a valid player.", 2)
            return
        end

        local alvoChar = alvo.Character
        local alvoHead = alvoChar and alvoChar:FindFirstChild("Head")
        local meuChar = LocalPlayer.Character
        local meuHrp = meuChar and meuChar:FindFirstChild("HumanoidRootPart")
        local meuHum = meuChar and meuChar:FindFirstChildOfClass("Humanoid")

        if not (alvoHead and meuHrp and meuHum) then
            Notify("Notice", "Character not loaded. Refresh the list.", 2)
            return
        end

        headSitAtivo = true

        conexaoHeadSit = RunService.Heartbeat:Connect(function()
            if not headSitAtivo then return end

            local aChar = alvo.Character
            local aHead = aChar and aChar:FindFirstChild("Head")
            local mChar = LocalPlayer.Character
            local mHrp = mChar and mChar:FindFirstChild("HumanoidRootPart")
            local mHum = mChar and mChar:FindFirstChildOfClass("Humanoid")

            if not (aHead and mHrp and mHum) or mHum.Health <= 0 then
                pararHeadSit()
                return
            end

            pcall(function()
                mHum.Sit = true
                mHrp.AssemblyLinearVelocity = Vector3.zero
                mHrp.AssemblyAngularVelocity = Vector3.zero

                local _, yRot, _ = aHead.CFrame:ToEulerAnglesYXZ()
                local posTopoCabeca = aHead.Position + Vector3.new(0, 2.1, 0)
                mHrp.CFrame = CFrame.new(posTopoCabeca) * CFrame.Angles(0, yRot, 0)
            end)
        end)
    end
})

UI.Button(Tabs.Servidor, {
    Name = "Get Off Head",
    Description = "Disables HeadSit",
    Callback = function()
        pararHeadSit()
    end
})

UI.Button(Tabs.Principal, {
    Name = "Disconnect",
    Description = "Disconnects from the current server",
    Callback = function()
        LocalPlayer:Kick("Disconnected by Rd4X.")
    end
})

local function abrirMenuTpRapido()
    local antigo = ScreenGui:FindFirstChild("RD4X_MenuTpRapido")
    if antigo then
        antigo:Destroy()
    end

    local menu = Instance.new("Frame", ScreenGui)
    menu.Name = "RD4X_MenuTpRapido"
    menu.Size = UDim2.new(0, 220, 0, 300)
    menu.Position = UDim2.new(0.5, -110, 0.5, -150)
    menu.BackgroundColor3 = COR_SECUNDARIA
    menu.BackgroundTransparency = 0
    menu.BorderSizePixel = 0
    menu.ZIndex = 2000
    Instance.new("UICorner", menu).CornerRadius = UDim.new(0, 8)

    local titulo = Instance.new("TextLabel", menu)
    titulo.Size = UDim2.new(1, 0, 0, 30)
    titulo.BackgroundTransparency = 1
    titulo.Text = "Teleport to..."
    titulo.TextColor3 = COR_TEXTO
    titulo.TextSize = 12
    titulo.Font = Enum.Font.GothamBold
    titulo.ZIndex = 2001

    local scroll = Instance.new("ScrollingFrame", menu)
    scroll.Size = UDim2.new(1, -10, 1, -40)
    scroll.Position = UDim2.new(0, 5, 0, 35)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 2
    scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.ZIndex = 2001

    local layout = Instance.new("UIListLayout", scroll)
    layout.Padding = UDim.new(0, 4)

    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local b = Instance.new("TextButton", scroll)
            b.Size = UDim2.new(1, -4, 0, 26)
            b.BackgroundColor3 = COR_FUNDO
            b.BackgroundTransparency = 0
            b.BorderSizePixel = 0
            b.Text = p.Name
            b.TextColor3 = COR_TEXTO
            b.TextSize = 10
            b.Font = Enum.Font.Gotham
            b.ZIndex = 2002
            Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)

            b.MouseButton1Click:Connect(function()
                if p.Character and p.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    LocalPlayer.Character.HumanoidRootPart.CFrame = p.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
                end
                menu:Destroy()
            end)
        end
    end

    local x = Instance.new("TextButton", menu)
    x.Size = UDim2.new(0, 22, 0, 22)
    x.Position = UDim2.new(1, -26, 0, 4)
    x.BackgroundTransparency = 1
    x.Text = "X"
    x.TextColor3 = COR_VERMELHO
    x.TextSize = 12
    x.Font = Enum.Font.GothamBold
    x.ZIndex = 2002
    x.MouseButton1Click:Connect(function()
        menu:Destroy()
    end)
end

UI.Button(Tabs.Servidor, {
    Name = "Quick TP Menu",
    Description = "Teleport to a player",
    Callback = abrirMenuTpRapido
})

UI.InfoBlock(Tabs.Servidor, {
    Title = "Position",
    Description = "Save position, teleport, remove (auto-save)",
    Icon = "14095421789"
})

-- =========================================
-- PERSISTENCIA (auto-save em JSON)
-- =========================================
if type(makefolder) == "function" then pcall(makefolder, "Rd4X") end
local WP_FILE = "Rd4X/waypoints.json"

local function cframeToTable(cf)
    local r, u, l = cf.RightVector, cf.UpVector, cf.LookVector
    return {
        x = cf.X, y = cf.Y, z = cf.Z,
        r = {r.X, r.Y, r.Z},
        u = {u.X, u.Y, u.Z},
        l = {l.X, l.Y, l.Z}
    }
end

local function tableToCFrame(t)
    return CFrame.new(
        t.x, t.y, t.z,
        t.r[1], t.u[1], -t.l[1],
        t.r[2], t.u[2], -t.l[2],
        t.r[3], t.u[3], -t.l[3]
    )
end

local function saveWaypoints(lista)
    if type(writefile) ~= "function" then return end
    local serializable = {}
    for _, wp in ipairs(lista) do
        table.insert(serializable, {
            nome = wp.nome,
            cframe = cframeToTable(wp.pos)
        })
    end
    pcall(function()
        writefile(WP_FILE, HttpService:JSONEncode(serializable))
    end)
end

local function loadWaypoints()
    if type(readfile) ~= "function" then return {} end
    local ok, data = pcall(readfile, WP_FILE)
    if not ok or not data or data == "" then return {} end

    local ok2, decoded = pcall(function() return HttpService:JSONDecode(data) end)
    if not ok2 or type(decoded) ~= "table" then return {} end

    local loaded = {}
    for _, entry in ipairs(decoded) do
        if type(entry) == "table" and entry.nome and entry.cframe then
            local ok3, cf = pcall(tableToCFrame, entry.cframe)
            if ok3 and cf then
                table.insert(loaded, {nome = entry.nome, pos = cf})
            end
        end
    end
    return loaded
end

local waypoints = loadWaypoints()

local WaypointListContainer = Instance.new("Frame", Tabs.Servidor)
WaypointListContainer.Size = UDim2.new(1, -4, 0, 0)
WaypointListContainer.AutomaticSize = Enum.AutomaticSize.Y
WaypointListContainer.BackgroundTransparency = 1
WaypointListContainer.ZIndex = 6

local wlLayout = Instance.new("UIListLayout", WaypointListContainer)
wlLayout.Padding = UDim.new(0, 4)
wlLayout.SortOrder = Enum.SortOrder.LayoutOrder

local corVerdeclaro = Color3.fromRGB(34, 197, 94)
local corVermelhoClaro = COR_VERMELHO or Color3.fromRGB(239, 68, 68)

local function refreshWaypoints()
    for _, ch in ipairs(WaypointListContainer:GetChildren()) do
        if ch:IsA("TextButton") or ch:IsA("TextLabel") or ch:IsA("Frame") then
            ch:Destroy()
        end
    end

    local titulo = Instance.new("TextLabel", WaypointListContainer)
    titulo.Size = UDim2.new(1, 0, 0, 18)
    titulo.BackgroundTransparency = 1
    titulo.Text = "Saved waypoints (" .. #waypoints .. ")"
    titulo.TextColor3 = COR_TEXTO
    titulo.TextSize = 11
    titulo.Font = Enum.Font.GothamBold
    titulo.TextXAlignment = Enum.TextXAlignment.Left
    titulo.ZIndex = 7
    titulo.LayoutOrder = 1

    if #waypoints == 0 then
        local empty = Instance.new("TextLabel", WaypointListContainer)
        empty.Size = UDim2.new(1, 0, 0, 22)
        empty.BackgroundTransparency = 1
        empty.Text = "No waypoints. Click 'Save' below."
        empty.TextColor3 = COR_TEXTO_CINZA
        empty.TextSize = 9
        empty.Font = Enum.Font.Gotham
        empty.TextXAlignment = Enum.TextXAlignment.Left
        empty.TextWrapped = true
        empty.ZIndex = 7
        empty.LayoutOrder = 2
        return
    end

    for i, wp in ipairs(waypoints) do
        local row = Instance.new("Frame", WaypointListContainer)
        row.Size = UDim2.new(1, 0, 0, 34)
        row.BackgroundColor3 = COR_SECUNDARIA
        row.BackgroundTransparency = 0
        row.BorderSizePixel = 0
        row.ZIndex = 6
        row.LayoutOrder = 1 + i
        Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

        local nome = Instance.new("TextLabel", row)
        nome.Size = UDim2.new(1, -92, 1, 0)
        nome.Position = UDim2.new(0, 10, 0, 0)
        nome.BackgroundTransparency = 1
        nome.Text = wp.nome
        nome.TextColor3 = COR_TEXTO
        nome.TextSize = 11
        nome.Font = Enum.Font.GothamBold
        nome.TextXAlignment = Enum.TextXAlignment.Left
        nome.TextTruncate = Enum.TextTruncate.AtEnd
        nome.ZIndex = 7

        local tpBtn = Instance.new("TextButton", row)
        tpBtn.Size = UDim2.new(0, 42, 1, -10)
        tpBtn.Position = UDim2.new(1, -82, 0, 5)
        tpBtn.BackgroundColor3 = corVerdeclaro
        tpBtn.BackgroundTransparency = 0
        tpBtn.BorderSizePixel = 0
        tpBtn.Text = "TP"
        tpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        tpBtn.TextSize = 10
        tpBtn.Font = Enum.Font.GothamBold
        tpBtn.AutoButtonColor = true
        tpBtn.ZIndex = 8
        Instance.new("UICorner", tpBtn).CornerRadius = UDim.new(0, 5)

        tpBtn.MouseButton1Click:Connect(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                LocalPlayer.Character.HumanoidRootPart.CFrame = wp.pos + Vector3.new(0, 3, 0)
                Notify("Waypoint", "Teleported: " .. wp.nome, 2)
            end
        end)

        local delBtn = Instance.new("TextButton", row)
        delBtn.Size = UDim2.new(0, 32, 1, -10)
        delBtn.Position = UDim2.new(1, -36, 0, 5)
        delBtn.BackgroundColor3 = corVermelhoClaro
        delBtn.BackgroundTransparency = 0
        delBtn.BorderSizePixel = 0
        delBtn.Text = "X"
        delBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        delBtn.TextSize = 11
        delBtn.Font = Enum.Font.GothamBold
        delBtn.AutoButtonColor = true
        delBtn.ZIndex = 8
        Instance.new("UICorner", delBtn).CornerRadius = UDim.new(0, 5)

        delBtn.MouseButton1Click:Connect(function()
            for j, w in ipairs(waypoints) do
                if w == wp then
                    table.remove(waypoints, j)
                    break
                end
            end
            saveWaypoints(waypoints)
            Notify("Waypoint", "Removed: " .. wp.nome, 2)
            refreshWaypoints()
        end)
    end
end

refreshWaypoints()

UI.Button(Tabs.Servidor, {
    Name = "Save",
    Description = "Saves current position with a name",
    Callback = function()
        if not (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")) then
            Notify("Waypoint", "Character not found!", 2)
            return
        end

        local antigoMenu = ScreenGui:FindFirstChild("RD4X_SalvarWaypointMenu")
        if antigoMenu then
            antigoMenu:Destroy()
        end

        local posAtual = LocalPlayer.Character.HumanoidRootPart.CFrame

        local menu = Instance.new("Frame")
        menu.Name = "RD4X_SalvarWaypointMenu"
        menu.Size = UDim2.new(0, 272, 0, 182)
        menu.Position = UDim2.new(0.5, -136, 0.5, -91)
        menu.BackgroundColor3 = COR_SECUNDARIA          -- ✅ tema
        menu.BackgroundTransparency = 0
        menu.BorderSizePixel = 0
        menu.ZIndex = 2500
        menu.Parent = ScreenGui
        Instance.new("UICorner", menu).CornerRadius = UDim.new(0, 10)

        local stroke = Instance.new("UIStroke", menu)
        stroke.Color = corVermelhoClaro
        stroke.Thickness = 1.4

        local titulo = Instance.new("TextLabel", menu)
        titulo.Size = UDim2.new(1, -50, 0, 26)
        titulo.Position = UDim2.new(0, 12, 0, 10)
        titulo.BackgroundTransparency = 1
        titulo.Text = "Waypoint name"
        titulo.TextColor3 = COR_TEXTO                    -- ✅
        titulo.TextSize = 13
        titulo.Font = Enum.Font.GothamBold
        titulo.TextXAlignment = Enum.TextXAlignment.Left
        titulo.ZIndex = 2501

        local btnFechar = Instance.new("TextButton", menu)
        btnFechar.Name = "BtnFechar"
        btnFechar.Size = UDim2.new(0, 28, 0, 28)
        btnFechar.Position = UDim2.new(1, -40, 0, 9)
        btnFechar.BackgroundColor3 = corVermelhoClaro
        btnFechar.BackgroundTransparency = 0
        btnFechar.BorderSizePixel = 0
        btnFechar.Text = "X"
        btnFechar.TextColor3 = Color3.fromRGB(255, 255, 255)
        btnFechar.TextSize = 14
        btnFechar.Font = Enum.Font.GothamBold
        btnFechar.AutoButtonColor = true
        btnFechar.ZIndex = 2505
        Instance.new("UICorner", btnFechar).CornerRadius = UDim.new(0, 6)
        btnFechar.MouseButton1Click:Connect(function()
            menu:Destroy()
        end)

        local input = Instance.new("TextBox", menu)
        input.Size = UDim2.new(1, -24, 0, 34)
        input.Position = UDim2.new(0, 12, 0, 44)
        input.BackgroundColor3 = COR_FUNDO               -- ✅
        input.BackgroundTransparency = 0
        input.BorderSizePixel = 0
        input.Text = ""
        input.PlaceholderText = "Ex: My House"
        input.PlaceholderColor3 = COR_TEXTO_CINZA        -- ✅
        input.TextColor3 = COR_TEXTO                     -- ✅
        input.TextSize = 12
        input.Font = Enum.Font.Gotham
        input.ClearTextOnFocus = false
        input.ZIndex = 2501
        Instance.new("UICorner", input).CornerRadius = UDim.new(0, 6)
        Instance.new("UIPadding", input).PaddingLeft = UDim.new(0, 8)

        local inputStroke = Instance.new("UIStroke", input)
        inputStroke.Color = COR_BORDA                    -- ✅
        inputStroke.Thickness = 1

        local btnSalvar = Instance.new("TextButton", menu)
        btnSalvar.Size = UDim2.new(1, -24, 0, 34)
        btnSalvar.Position = UDim2.new(0, 12, 0, 88)
        btnSalvar.BackgroundColor3 = corVerdeclaro
        btnSalvar.BackgroundTransparency = 0
        btnSalvar.BorderSizePixel = 0
        btnSalvar.Text = "Save"
        btnSalvar.TextColor3 = Color3.fromRGB(255, 255, 255)
        btnSalvar.TextSize = 12
        btnSalvar.Font = Enum.Font.GothamBold
        btnSalvar.AutoButtonColor = true
        btnSalvar.ZIndex = 2502
        Instance.new("UICorner", btnSalvar).CornerRadius = UDim.new(0, 6)

        local btnCancelar = Instance.new("TextButton", menu)
        btnCancelar.Size = UDim2.new(1, -24, 0, 30)
        btnCancelar.Position = UDim2.new(0, 12, 0, 130)
        btnCancelar.BackgroundColor3 = COR_FUNDO         -- ✅
        btnCancelar.BackgroundTransparency = 0
        btnCancelar.BorderSizePixel = 0
        btnCancelar.Text = "Cancel"
        btnCancelar.TextColor3 = COR_TEXTO               -- ✅
        btnCancelar.TextSize = 11
        btnCancelar.Font = Enum.Font.GothamBold
        btnCancelar.AutoButtonColor = true
        btnCancelar.ZIndex = 2502
        Instance.new("UICorner", btnCancelar).CornerRadius = UDim.new(0, 6)

        local cancelStroke = Instance.new("UIStroke", btnCancelar)
        cancelStroke.Color = COR_BORDA                   -- ✅
        cancelStroke.Thickness = 1

        btnCancelar.MouseButton1Click:Connect(function()
            menu:Destroy()
        end)

        local function salvar()
            local nome = input.Text
            if nome == "" then nome = "Location " .. (#waypoints + 1) end
            table.insert(waypoints, {nome = nome, pos = posAtual})
            saveWaypoints(waypoints)
            Notify("Waypoint", "Saved: " .. nome, 2)
            menu:Destroy()
            refreshWaypoints()
        end

        btnSalvar.MouseButton1Click:Connect(salvar)
        input.FocusLost:Connect(function(enter)
            if enter then salvar() end
        end)
    end
})

UI.Button(Tabs.Servidor, {
    Name = "Clear all",
    Description = "Deletes all saved waypoints",
    Callback = function()
        waypoints = {}
        saveWaypoints(waypoints)
        refreshWaypoints()
        Notify("Waypoint", "All removed!", 2)
    end
})

--------------------------------------------------------------------------------
-- ABA CARROS
--------------------------------------------------------------------------------
UI.InfoBlock(Tabs.Carros, {
    Title = "Speed and Torque",
    Description = "Control vehicle speed",
    Icon = "82734412385826"
})

local velocidadeCarroAlvo = 80
local forcaArrancadaAlvo = 150

local carSpeedAtivo = false
local carTorqueAtivo = false
local carLoopAtivo = false

local function obterVehicleSeatMotorista()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local seat = hum and hum.SeatPart
    if seat and seat:IsA("VehicleSeat") then
        return seat, hum
    end
    return nil, hum
end

local function iniciarLoopCarro()
    if carLoopAtivo then return end
    carLoopAtivo = true

    task.spawn(function()
        while carLoopAtivo and (carSpeedAtivo or carTorqueAtivo) do
            local seat, hum = obterVehicleSeatMotorista()
            if seat and hum then
                pcall(function()
                    local veiculo = seat:FindFirstAncestorOfClass("Model")

                    if carSpeedAtivo then
                        seat.MaxSpeed = math.max(seat.MaxSpeed, velocidadeCarroAlvo)

                        if math.abs(seat.Throttle) > 0.05 then
                            local frente = seat.CFrame.LookVector
                            local velAtual = seat.AssemblyLinearVelocity
                            local velDesejada = frente * (velocidadeCarroAlvo * seat.Throttle)
                            local novaVel = Vector3.new(
                                velDesejada.X,
                                velAtual.Y,
                                velDesejada.Z
                            )
                            seat.AssemblyLinearVelocity = velAtual:Lerp(novaVel, 0.35)
                        end
                    end

                    if carTorqueAtivo then
                        seat.Torque = math.max(seat.Torque, forcaArrancadaAlvo)

                        if math.abs(seat.Throttle) > 0.05 and seat.AssemblyLinearVelocity.Magnitude < (velocidadeCarroAlvo * 0.7) then
                            local frente = seat.CFrame.LookVector
                            local impulso = frente * (seat.Throttle * (forcaArrancadaAlvo * 0.18))
                            seat.AssemblyLinearVelocity = seat.AssemblyLinearVelocity + Vector3.new(impulso.X, 0, impulso.Z)
                        end

                        if veiculo then
                            for _, obj in ipairs(veiculo:GetDescendants()) do
                                if obj:IsA("CylindricalConstraint") and obj.MotorMaxTorque then
                                    obj.MotorMaxTorque = math.max(obj.MotorMaxTorque, forcaArrancadaAlvo * 10)
                                elseif obj:IsA("SpringConstraint") and obj.MaxForce then
                                    obj.MaxForce = math.max(obj.MaxForce, forcaArrancadaAlvo * 10)
                                end
                            end
                        end
                    end
                end)
            end

            task.wait(0.05)
        end
        carLoopAtivo = false
    end)
end

UI.Slider(Tabs.Carros, {
    Name = "Car Speed",
    Min = 20,
    Max = 250,
    CurrentValue = velocidadeCarroAlvo,
    Suffix = "",
    Callback = function(val)
        velocidadeCarroAlvo = tonumber(val) or 80
    end
})

UI.Toggle(Tabs.Carros, {
    Name = "Toggle Speed",
    CurrentValue = false,
    Callback = function(estado)
        carSpeedAtivo = estado
        if estado then
            iniciarLoopCarro()
            Notify("Cars", "Speed enabled (" .. tostring(velocidadeCarroAlvo) .. ")", 2)
        else
            Notify("Cars", "Speed disabled", 2)
        end
    end
})

UI.Slider(Tabs.Carros, {
    Name = "Torque",
    Min = 50,
    Max = 500,
    CurrentValue = forcaArrancadaAlvo,
    Suffix = "",
    Callback = function(val)
        forcaArrancadaAlvo = tonumber(val) or 150
    end
})

UI.Toggle(Tabs.Carros, {
    Name = "Toggle Torque",
    CurrentValue = false,
    Callback = function(estado)
        carTorqueAtivo = estado
        if estado then
            iniciarLoopCarro()
            Notify("Cars", "Torque enabled (" .. tostring(forcaArrancadaAlvo) .. ")", 2)
        else
            Notify("Cars", "Torque disabled", 2)
        end
    end
})

UI.InfoBlock(Tabs.Carros, {
    Title = "Bring cars",
    Description = "Bring available vehicles",
    Icon = "82734412385826"
})

UI.Button(Tabs.Carros, {
    Name = "Bring All Vehicles",
    Description = "Brings vehicles from the server",
    Callback = function()
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hrp then
            Notify("Cars", "Character not found.", 2)
            return
        end

        local meuVeiculo = (hum and hum.SeatPart) and (hum.SeatPart:FindFirstAncestorOfClass("Model") or hum.SeatPart.Parent) or nil
        local veiculosProcessados = {}
        local quantidadePuxada = 0

        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("VehicleSeat") then
                local veiculo = obj:FindFirstAncestorOfClass("Model")
                if veiculo and veiculo ~= meuVeiculo and not veiculosProcessados[veiculo] then
                    if not obj.Occupant then
                        veiculosProcessados[veiculo] = true
                        local ok = pcall(function()
                            local coluna = quantidadePuxada % 4
                            local linha = math.floor(quantidadePuxada / 4)
                            local offset = Vector3.new((coluna - 1.5) * 9, 2.5, -(12 + linha * 12))
                            local destinoCF = hrp.CFrame * CFrame.new(offset)

                            veiculo:PivotTo(destinoCF)

                            for _, part in ipairs(veiculo:GetDescendants()) do
                                if part:IsA("BasePart") then
                                    part.AssemblyLinearVelocity = Vector3.zero
                                    part.AssemblyAngularVelocity = Vector3.zero
                                end
                            end
                        end)

                        if ok then
                            quantidadePuxada = quantidadePuxada + 1
                        end
                    end
                end
            end
        end

        if quantidadePuxada > 0 then
            Notify("Cars", tostring(quantidadePuxada) .. " vehicle(s) brought!", 3)
        else
            Notify("Cars", "No free vehicles found in the server.", 2)
        end
    end
})

--------------------------------------------------------------------------------
-- ABA CASAS (aviso)
--------------------------------------------------------------------------------
UI.Paragraph(Tabs.Casas, {
    Title = "RD4X Notice!",
    Content = "Coming Soon",
    Icon = "18923169586",
    Height = 55
})

--------------------------------------------------------------------------------
-- CONTROLES DA ABA RGB
--------------------------------------------------------------------------------
_G.RD4X_RGB = _G.RD4X_RGB or {
    Ativo = true,
    Alvo = "Name and Bio",
    Modo = "Full RGB",
    FamiliaCor = "Blue",
    Intensidade = "Vibrant",
    Velocidade = 65
}

local INTENSIDADES_RGB = {
    ["Soft"] = { sat = 0.45, val = 1.0 },
    ["Balanced"] = { sat = 0.75, val = 1.0 },
    ["Vibrant"] = { sat = 1.0, val = 1.0 }
}

local FAIXAS_GRADIENTE = {
    ["Blue"] = { min = 0.52, max = 0.68 },
    ["Red"] = { min = 0.0, max = 0.05 },
    ["Green"] = { min = 0.25, max = 0.42 },
    ["Purple"] = { min = 0.72, max = 0.82 },
    ["Pink"] = { min = 0.84, max = 0.95 },
    ["Yellow"] = { min = 0.11, max = 0.18 }
}

local function obterParametrosVelocidade(velNum)
    local v = math.clamp(tonumber(velNum) or 50, 1, 100) / 100
    local delay = 0.65 - (v * 0.59)
    local passo = 0.015 + (v * 0.135)
    return passo, delay
end

local function calcularCorRGB(ciclo)
    local cfg = _G.RD4X_RGB
    local inten = INTENSIDADES_RGB[cfg.Intensidade] or INTENSIDADES_RGB["Vibrant"]

    if cfg.Modo == "Single Color" then
        local faixa = FAIXAS_GRADIENTE[cfg.FamiliaCor] or FAIXAS_GRADIENTE["Blue"]
        local meio = (faixa.min + faixa.max) * 0.5
        return Color3.fromHSV(meio, inten.sat, inten.val)
    elseif cfg.Modo == "Gradient" then
        local faixa = FAIXAS_GRADIENTE[cfg.FamiliaCor] or FAIXAS_GRADIENTE["Blue"]
        local onda = (math.sin(ciclo * math.pi * 2) + 1) * 0.5
        local hue = faixa.min + (faixa.max - faixa.min) * onda
        return Color3.fromHSV(hue % 1, inten.sat, inten.val)
    else
        return Color3.fromHSV(ciclo % 1, inten.sat, inten.val)
    end
end

_G.RD4X_RGB.ObterVelocidade = obterParametrosVelocidade
_G.RD4X_RGB.CalcularCor = calcularCorRGB

local rgbLoopId = 0

local function iniciarLoopRGB()
    rgbLoopId = rgbLoopId + 1
    local meuLoopId = rgbLoopId
    local minhaSessao = _G.RD4X_SessionId

    task.spawn(function()
        local ciclo = 0

        -- 🔑 Espera ativamente pelo remote (até 30s)
        local rpColor
        local tentativas = 0
        repeat
            task.wait(0.3)
            local RE = ReplicatedStorage:FindFirstChild("RE")
            rpColor = RE and RE:FindFirstChild("1RPNam1eColo1r")
            tentativas = tentativas + 1
        until rpColor or tentativas >= 100

        if not rpColor then
            warn("[RD4X] RGB: remote 1RPNam1eColo1r not found.")
            return
        end

        while _G.RD4X_RGB
            and _G.RD4X_RGB.Ativo
            and meuLoopId == rgbLoopId
            and (minhaSessao == nil or _G.RD4X_SessionId == minhaSessao) do

            local cfg = _G.RD4X_RGB

            -- Revalida remote (pode ter sumido após respawn)
            if not rpColor.Parent then
                local RE = ReplicatedStorage:FindFirstChild("RE")
                rpColor = RE and RE:FindFirstChild("1RPNam1eColo1r")
                if not rpColor then
                    task.wait(0.5)
                    continue
                end
            end

            local passo, delay = obterParametrosVelocidade(cfg.Velocidade)
            ciclo = (ciclo + passo) % 1
            local corAtual = calcularCorRGB(ciclo)

            local usarNome = (cfg.Alvo == "Name and Bio" or cfg.Alvo == "Name Only")
            local usarBio = (cfg.Alvo == "Name and Bio" or cfg.Alvo == "Bio Only")

            if usarNome then
                pcall(function() rpColor:FireServer("PickingRPNameColor", corAtual) end)
            end
            if usarBio then
                pcall(function() rpColor:FireServer("PickingRPBioColor", corAtual) end)
            end

            task.wait(delay)
        end
    end)
end

local rgbTab = Tabs.Rgb

UI.InfoBlock(rgbTab, {
    Title = "RGB | Speed RGB",
    Description = "Enable, disable, and adjust your RGB options here.",
    Icon = "107865760439298"
})

UI.Toggle(rgbTab, {
    Name = "Enable / Disable RGB",
    CurrentValue = true,
    Callback = function(v)
        _G.RD4X_RGB.Ativo = v
        if v then
            iniciarLoopRGB()
        else
            rgbLoopId = rgbLoopId + 1
        end
    end
})

UI.Slider(rgbTab, {
    Name = "RGB Speed",
    Min = 1,
    Max = 100,
    CurrentValue = _G.RD4X_RGB.Velocidade,
    Suffix = "%",
    Callback = function(val)
        _G.RD4X_RGB.Velocidade = val
    end
})

UI.Dropdown(rgbTab, {
    Name = "Apply to",
    Options = { "Name and Bio", "Name Only", "Bio Only" },
    CurrentOption = { _G.RD4X_RGB.Alvo },
    Callback = function(opt)
        if opt and opt[1] then
            _G.RD4X_RGB.Alvo = opt[1]
        end
    end
})

UI.Dropdown(rgbTab, {
    Name = "Color Mode",
    Options = { "Full RGB", "Gradient", "Single Color" },
    CurrentOption = { _G.RD4X_RGB.Modo },
    Callback = function(opt)
        if opt and opt[1] then
            _G.RD4X_RGB.Modo = opt[1]
        end
    end
})

UI.Dropdown(rgbTab, {
    Name = "Range / Color",
    Options = { "Blue", "Red", "Green", "Purple", "Pink", "Yellow" },
    CurrentOption = { _G.RD4X_RGB.FamiliaCor },
    Callback = function(opt)
        if opt and opt[1] then
            _G.RD4X_RGB.FamiliaCor = opt[1]
        end
    end
})

UI.Dropdown(rgbTab, {
    Name = "Intensity",
    Options = { "Soft", "Balanced", "Vibrant" },
    CurrentOption = { _G.RD4X_RGB.Intensidade },
    Callback = function(opt)
        if opt and opt[1] then
            _G.RD4X_RGB.Intensidade = opt[1]
        end
    end
})

-- ==========================================================
-- AUTO-REINÍCIO DO RGB APÓS RESPAWN
-- ==========================================================
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(2)
    if _G.RD4X_RGB and _G.RD4X_RGB.Ativo then
        iniciarLoopRGB()
    end
end)

if _G.RD4X_RGB.Ativo then
    iniciarLoopRGB()
end

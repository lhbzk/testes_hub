local R = _G
if not _G.RD4X_UI then error("[RD4X] Execute a Parte 1/4 primeiro!") end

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

local valorSpeedInput = tonumber(valorSpeedInput) or 16
local valorJumpInput = tonumber(valorJumpInput) or 50

local function pedirConfirmacao(opts, acao)
    if UI and type(UI.Confirm) == "function" then
        UI.Confirm({
            Title = opts.Title,
            Content = opts.Content,
            ConfirmText = opts.ConfirmText or "Confirmar",
            CancelText = opts.CancelText or "Cancelar",
            Callback = acao
        })
    else
        pcall(acao)
    end
end

-- ==========================================================
-- ABA TELEPORTES
-- ==========================================================
UI.Separator(Tabs.Teleportes, {
    Icon = "6723742959"
})
UI.InfoBlock(Tabs.Teleportes, {
    Title = "Teleportes",
    Description = "Teleporta para locais do Servidor",
    Icon = "6723742959"
})

local function teleportar(x, y, z, nomeLocal)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(x, y, z)
        Notify("Teleporte", "Tp para: " .. nomeLocal, 2)
    else
        Notify("Aviso", "Personagem nao carregado.", 2)
    end
end

UI.Button(Tabs.Teleportes, { Name = "Praca", Description = "Teleporta para a Praca", Callback = function() teleportar(-26, 7, 1, "Praca") end })
UI.Button(Tabs.Teleportes, { Name = "Hospital", Description = "Teleporta para o Hospital", Callback = function() teleportar(-317, 5, 21, "Hospital") end })
UI.Button(Tabs.Teleportes, { Name = "Morro", Description = "Teleporta para o Morro", Callback = function() teleportar(-349, 66, -458, "Morro") end })
UI.Button(Tabs.Teleportes, { Name = "Floresta", Description = "Teleporta para a Floresta", Callback = function() teleportar(-254, 7, 1089, "Floresta") end })
UI.Button(Tabs.Teleportes, { Name = "Praia", Description = "Teleporta para a Praia", Callback = function() teleportar(-231, 0, 742, "Praia") end })
UI.Button(Tabs.Teleportes, { Name = "Praia 2", Description = "Teleporta para a praia, perto do deck", Callback = function() teleportar(63, 4, 1477, "Praia 2") end })
UI.Button(Tabs.Teleportes, { Name = "Fazenda", Description = "Teleporta para a Fazenda", Callback = function() teleportar(-852, 3, -84, "Fazenda") end })
UI.Button(Tabs.Teleportes, { Name = "Celeiro", Description = "Teleporta para o Celeiro", Callback = function() teleportar(-831, 3, -287, "Celeiro") end })
UI.Button(Tabs.Teleportes, { Name = "Hotel", Description = "Teleporta para o Hotel", Callback = function() teleportar(168, 4, 161, "Hotel") end })
UI.Button(Tabs.Teleportes, { Name = "Posto", Description = "Teleporta para o Posto de Gasolina", Callback = function() teleportar(157, 4, -301, "Posto") end })
UI.Button(Tabs.Teleportes, { Name = "Heli + Drone", Description = "Teleporta para a area do Heli + Drone", Callback = function() teleportar(-695, 260, 790, "Drone") end })
UI.Button(Tabs.Teleportes, { Name = "Casa Abandonada", Description = "Teleporta para a Casa Abandonada", Callback = function() teleportar(1036, 6, 54, "Casa Abandonada") end })
UI.Button(Tabs.Teleportes, { Name = "Iate", Description = "Teleporta para o Iate", Callback = function() teleportar(-128, 32, 850, "Iate") end })
UI.Button(Tabs.Teleportes, { Name = "Energia", Description = "Teleporta para a Usina de Energia", Callback = function() teleportar(228, 4, 813, "Energia") end })


--------------------------------------------------------------------------------
-- ABA PLAYER
--------------------------------------------------------------------------------
UI.Separator(Tabs.Player, {
    Icon = "7992557371"
})
UI.InfoBlock(Tabs.Player, {
    Title = "Speed | Jump",
    Description = "Velocidade e Pulo do seu personagem",
    Icon = "7992557371"
})

local sliderSpeed = UI.Slider(Tabs.Player, {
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

local sliderJump = UI.Slider(Tabs.Player, {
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
    Name = "Reset Speed & Jump",
    Description = "Volta velocidade para 16 e pulo para 50",
    Callback = function()
        valorSpeedInput = 16
        valorJumpInput = 50

        if sliderSpeed and type(sliderSpeed.Set) == "function" then
            sliderSpeed.Set(16)
        end
        if sliderJump and type(sliderJump.Set) == "function" then
            sliderJump.Set(50)
        end

        pcall(function()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.WalkSpeed = 16
                hum.JumpPower = 50
            end
        end)

        Notify("Player", "Speed (16) e Jump (50) resetados!", 2)
    end
})

UI.Separator(Tabs.Player)

UI.Button(Tabs.Player, {
    Name = "Reset",
    Description = "Respawn",
    Callback = function()
        pedirConfirmacao({
            Title = "Resetar Personagem",
            Content = "Deseja mesmo dar respawn no seu personagem?",
            ConfirmText = "Resetar",
            CancelText = "Cancelar"
        }, function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid.Health = 0
            end
        end)
    end
})

UI.Separator(Tabs.Player)

UI.InfoBlock(Tabs.Player, {
    Title = "Free Cam | Drone",
    Description = "free cam sem colisão",
    Icon = "7992557371"
})


local freeCamAtivo = false
local freeCamConexao = nil
local freeCamInputChangedConn = nil
local freeCamInputEndedConn = nil
local freeCamInputBeganConn = nil
local dronePosicao = nil
local droneVelocidade = 45
local droneYaw = 0
local dronePitch = 0
local ultimoToqueCam = nil
local hrpTravado = nil
local hrpAnchoredAnterior = nil
local platformStandAnterior = nil
local autoRotateAnterior = nil

local function sairFreeCam()
    freeCamAtivo = false
    ultimoToqueCam = nil

    if freeCamConexao then
        freeCamConexao:Disconnect()
        freeCamConexao = nil
    end
    if freeCamInputChangedConn then
        freeCamInputChangedConn:Disconnect()
        freeCamInputChangedConn = nil
    end
    if freeCamInputEndedConn then
        freeCamInputEndedConn:Disconnect()
        freeCamInputEndedConn = nil
    end
    if freeCamInputBeganConn then
        freeCamInputBeganConn:Disconnect()
        freeCamInputBeganConn = nil
    end

    local antigoGui = ScreenGui and ScreenGui:FindFirstChild("RD4X_DroneFreeCamGui")
    if antigoGui then
        antigoGui:Destroy()
    end

    pcall(function()
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local hrp = (hrpTravado and hrpTravado.Parent) and hrpTravado or (char and char:FindFirstChild("HumanoidRootPart"))

        if hrp then
            hrp.Anchored = (hrpAnchoredAnterior == true)
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
        end

        if hum then
            hum.PlatformStand = (platformStandAnterior == true)
        end
        if hum then
            hum.AutoRotate = (autoRotateAnterior ~= false)
        end

        Camera.CameraType = Enum.CameraType.Custom
        if hum then
            Camera.CameraSubject = hum
        end
    end)

    hrpTravado = nil
    hrpAnchoredAnterior = nil
    platformStandAnterior = nil
    dronePosicao = nil
    autoRotateAnterior = nil
end

local function entrarFreeCam()
    if freeCamAtivo then return end
    freeCamAtivo = true

    local UserInputService = game:GetService("UserInputService")
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local hrp = char and char:FindFirstChild("HumanoidRootPart")

    hrpTravado = hrp
    hrpAnchoredAnterior = hrp and hrp.Anchored or false
    platformStandAnterior = hum and hum.PlatformStand or false
    autoRotateAnterior = hum and hum.AutoRotate

    if hrp then
        pcall(function()
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
            hrp.Anchored = true
        end)
    end

    if hum then
        pcall(function()
            hum.PlatformStand = false
            hum.AutoRotate = false
        end)
    end

    local camInicial = Workspace.CurrentCamera or Camera
    dronePosicao = (hrp and (hrp.Position + Vector3.new(0, 4, 0))) or camInicial.CFrame.Position

    local lookInicial = camInicial.CFrame.LookVector
    droneYaw = math.atan2(-lookInicial.X, -lookInicial.Z)
    dronePitch = math.asin(math.clamp(lookInicial.Y, -1, 1))
    ultimoToqueCam = nil

    local sensibilidadeX = 0.0045
    local sensibilidadeY = 0.0045
    local limitePitch = math.rad(82)

    local function rotacaoDroneCFrame()
        return CFrame.fromOrientation(dronePitch, droneYaw, 0)
    end

    pcall(function()
        camInicial.CameraType = Enum.CameraType.Scriptable
        camInicial.CFrame = CFrame.new(dronePosicao) * rotacaoDroneCFrame()
    end)

    freeCamInputBeganConn = UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if not freeCamAtivo then return end

        if input.UserInputType == Enum.UserInputType.Touch then
            local vp = (Workspace.CurrentCamera or Camera).ViewportSize

            local ehAreaAnalogico =
                input.Position.X < vp.X * 0.42
                and input.Position.Y > vp.Y * 0.48

            if not ehAreaAnalogico then
                ultimoToqueCam = {
                    input = input,
                    pos = input.Position
                }
            end
        end
    end)

    freeCamInputChangedConn = UserInputService.InputChanged:Connect(function(input, gameProcessed)
        if not freeCamAtivo then return end

        if input.UserInputType == Enum.UserInputType.Touch then
            if ultimoToqueCam and ultimoToqueCam.input == input then
                local delta = input.Position - ultimoToqueCam.pos

                droneYaw = droneYaw - (delta.X * sensibilidadeX)
                dronePitch = math.clamp(
                    dronePitch - (delta.Y * sensibilidadeY),
                    -limitePitch,
                    limitePitch
                )

                ultimoToqueCam.pos = input.Position
            end

        elseif input.UserInputType == Enum.UserInputType.MouseMovement then
            local direitaSegurado =
                UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)

            local esquerdoSegurado =
                UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)

            if direitaSegurado or esquerdoSegurado or
                UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then

                droneYaw = droneYaw - (input.Delta.X * sensibilidadeX)
                dronePitch = math.clamp(
                    dronePitch - (input.Delta.Y * sensibilidadeY),
                    -limitePitch,
                    limitePitch
                )
            end
        end
    end)

    freeCamInputEndedConn = UserInputService.InputEnded:Connect(function(input)
        if ultimoToqueCam and input == ultimoToqueCam.input then
            ultimoToqueCam = nil
        end
    end)

    freeCamConexao = RunService.RenderStepped:Connect(function(dt)
        if not freeCamAtivo then return end

        local camAtual = Workspace.CurrentCamera or Camera
        if not camAtual then return end

        if hrpTravado and hrpTravado.Parent then
            hrpTravado.Anchored = true
            hrpTravado.AssemblyLinearVelocity = Vector3.zero
            hrpTravado.AssemblyAngularVelocity = Vector3.zero
        end

        local charAtual = LocalPlayer.Character
        local humAtual = charAtual and charAtual:FindFirstChildOfClass("Humanoid")
        local moveDirMundo = humAtual and humAtual.MoveDirection or Vector3.zero

        local rotCF = rotacaoDroneCFrame()
        local deslocamento = Vector3.zero

        if moveDirMundo.Magnitude > 0.01 then
            local lookFlat = Vector3.new(rotCF.LookVector.X, 0, rotCF.LookVector.Z)

            if lookFlat.Magnitude > 0.001 then
                lookFlat = lookFlat.Unit
            else
                lookFlat = Vector3.new(0, 0, -1)
            end

            local rightFlat = Vector3.new(rotCF.RightVector.X, 0, rotCF.RightVector.Z)

            if rightFlat.Magnitude > 0.001 then
                rightFlat = rightFlat.Unit
            else
                rightFlat = Vector3.new(1, 0, 0)
            end

            local frenteInput = moveDirMundo:Dot(lookFlat)
            local direitaInput = moveDirMundo:Dot(rightFlat)

            local direcaoFrente3D =
                (rotCF.LookVector * frenteInput) +
                (rightFlat * direitaInput)

            if direcaoFrente3D.Magnitude > 1 then
                direcaoFrente3D = direcaoFrente3D.Unit
            end

            deslocamento = direcaoFrente3D
        end

        dronePosicao = (dronePosicao or camAtual.CFrame.Position)
            + (deslocamento * droneVelocidade * dt)

        camAtual.CameraType = Enum.CameraType.Scriptable
        camAtual.CFrame = CFrame.new(dronePosicao) * rotCF
    end)
end

UI.Toggle(Tabs.Player, {
    Name = "Free Cam (Noclip)",
    CurrentValue = false,
    Callback = function(ativo)
        if ativo then
            entrarFreeCam()
            Notify("Player", "Drone ativado (personagem travado)", 2)
        else
            sairFreeCam()
            Notify("Player", "Drone desativado", 2)
        end
    end
})




--------------------------------------------------------------------------------
-- ABA SERVIDOR
--------------------------------------------------------------------------------
UI.Separator(Tabs.Servidor, {
    Icon = "14095421789"
})

local listaJogadoresServidor = {LocalPlayer.Name}
for _, p in ipairs(Players:GetPlayers()) do
    if p.Name ~= LocalPlayer.Name then
        table.insert(listaJogadoresServidor, p.Name)
    end
end
local alvoServidorSelecionado = LocalPlayer.Name
local camOriginalServidor = nil

local dropdownServidorList = UI.Dropdown(Tabs.Servidor, {
    Name = "Lista de Jogadores",
    Options = listaJogadoresServidor,
    CurrentOption = {LocalPlayer.Name},
    Callback = function(Option)
        alvoServidorSelecionado = Option[1]
    end,
})

UI.Button(Tabs.Servidor, {
    Name = "Atualizar Lista",
    Description = "Atualiza a lista de jogadores",
    Callback = function()
        local novaLista = {}
        for _, p in ipairs(Players:GetPlayers()) do
            table.insert(novaLista, p.Name)
        end
        listaJogadoresServidor = novaLista
        dropdownServidorList:Refresh(listaJogadoresServidor)
    end
})

UI.Separator(Tabs.Servidor)

UI.InfoBlock(Tabs.Servidor, {
    Title = "View Cam, TP, HeadSit",
    Description = "Ações no jogador selecionado",
    Icon = "14095421789"
})

UI.Button(Tabs.Servidor, {
    Name = "View Cam",
    Description = "Ver camera do jogador selecionado",
    Callback = function()
        local alvo = Players:FindFirstChild(alvoServidorSelecionado)
        if alvo and alvo.Character and alvo.Character:FindFirstChildOfClass("Humanoid") then
            camOriginalServidor = Camera.CFrame
            Camera.CameraSubject = alvo.Character:FindFirstChildOfClass("Humanoid")
        end
    end
})

UI.Button(Tabs.Servidor, {
    Name = "Voltar Cam",
    Description = "Volta a camera para você",
    Callback = function()
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
            Camera.CameraSubject = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if camOriginalServidor then
                Camera.CFrame = camOriginalServidor
            end
            Notify("Servidor", "Camera restaurada.", 2)
        end
    end
})

UI.Button(Tabs.Servidor, {
    Name = "Teleportar para Jogador",
    Description = "Teleporta ate o jogador selecionado",
    Callback = function()
        local alvo = Players:FindFirstChild(alvoServidorSelecionado)
        if alvo and alvo.Character and alvo.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.CFrame = alvo.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
            Notify("Servidor", "Teleportado!", 2)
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
    Description = "Se prende na cabeca do player selecionado",
    Callback = function()
        pararHeadSit()

        local alvo = Players:FindFirstChild(alvoServidorSelecionado)
        if not alvo or alvo == LocalPlayer then
            Notify("Servidor", "Selecione um jogador valido.", 2)
            return
        end

        local alvoChar = alvo.Character
        local alvoHead = alvoChar and alvoChar:FindFirstChild("Head")
        local meuChar = LocalPlayer.Character
        local meuHrp = meuChar and meuChar:FindFirstChild("HumanoidRootPart")
        local meuHum = meuChar and meuChar:FindFirstChildOfClass("Humanoid")

        if not (alvoHead and meuHrp and meuHum) then
            Notify("Aviso", "Personagem não carregado. Atualize a lista.", 2)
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
    Name = "Sair da cabeca",
    Description = "Desativa o HeadSit",
    Callback = function()
        pararHeadSit()
    end
})

UI.Separator(Tabs.Servidor)

UI.Button(Tabs.Principal, {
    Name = "Disconnect",
    Description = "Desconecta do servidor atual",
    Callback = function()
        pedirConfirmacao({
            Title = "Desconectar",
            Content = "Deseja realmente sair do servidor atual?",
            ConfirmText = "Desconectar",
            CancelText = "Cancelar"
        }, function()
            LocalPlayer:Kick("Disconnected by Rd4X.")
        end)
    end
})

UI.Separator(Tabs.Servidor)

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
    titulo.Text = "Teleportar para..."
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
    Name = "Menu TP rapido",
    Description = "Teleportar para um jogador",
    Callback = abrirMenuTpRapido
})

UI.Separator(Tabs.Servidor)

UI.InfoBlock(Tabs.Servidor, {
    Title = "Posição",
    Description = "Salvar posição, teleportar, remover (auto-save)",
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
    titulo.Text = "Waypoints salvos (" .. #waypoints .. ")"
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
        empty.Text = "Nenhum waypoint. Clique em 'Salvar' abaixo."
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
                Notify("Waypoint", "Teleportado: " .. wp.nome, 2)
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
            Notify("Waypoint", "Removido: " .. wp.nome, 2)
            refreshWaypoints()
        end)
    end
end

refreshWaypoints()

UI.Button(Tabs.Servidor, {
    Name = "Salvar",
    Description = "Salva a posição atual com um nome",
    Callback = function()
        if not (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")) then
            Notify("Waypoint", "Personagem nao encontrado!", 2)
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
        menu.BackgroundColor3 = COR_SECUNDARIA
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
        titulo.Text = "Nome do waypoint"
        titulo.TextColor3 = COR_TEXTO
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
        input.BackgroundColor3 = COR_FUNDO
        input.BackgroundTransparency = 0
        input.BorderSizePixel = 0
        input.Text = ""
        input.PlaceholderText = "Ex: Minha Casa"
        input.PlaceholderColor3 = COR_TEXTO_CINZA
        input.TextColor3 = COR_TEXTO
        input.TextSize = 12
        input.Font = Enum.Font.Gotham
        input.ClearTextOnFocus = false
        input.ZIndex = 2501
        Instance.new("UICorner", input).CornerRadius = UDim.new(0, 6)
        Instance.new("UIPadding", input).PaddingLeft = UDim.new(0, 8)

        local inputStroke = Instance.new("UIStroke", input)
        inputStroke.Color = COR_BORDA
        inputStroke.Thickness = 1

        local btnSalvar = Instance.new("TextButton", menu)
        btnSalvar.Size = UDim2.new(1, -24, 0, 34)
        btnSalvar.Position = UDim2.new(0, 12, 0, 88)
        btnSalvar.BackgroundColor3 = corVerdeclaro
        btnSalvar.BackgroundTransparency = 0
        btnSalvar.BorderSizePixel = 0
        btnSalvar.Text = "Salvar"
        btnSalvar.TextColor3 = Color3.fromRGB(255, 255, 255)
        btnSalvar.TextSize = 12
        btnSalvar.Font = Enum.Font.GothamBold
        btnSalvar.AutoButtonColor = true
        btnSalvar.ZIndex = 2502
        Instance.new("UICorner", btnSalvar).CornerRadius = UDim.new(0, 6)

        local btnCancelar = Instance.new("TextButton", menu)
        btnCancelar.Size = UDim2.new(1, -24, 0, 30)
        btnCancelar.Position = UDim2.new(0, 12, 0, 130)
        btnCancelar.BackgroundColor3 = COR_FUNDO
        btnCancelar.BackgroundTransparency = 0
        btnCancelar.BorderSizePixel = 0
        btnCancelar.Text = "Cancelar"
        btnCancelar.TextColor3 = COR_TEXTO
        btnCancelar.TextSize = 11
        btnCancelar.Font = Enum.Font.GothamBold
        btnCancelar.AutoButtonColor = true
        btnCancelar.ZIndex = 2502
        Instance.new("UICorner", btnCancelar).CornerRadius = UDim.new(0, 6)

        local cancelStroke = Instance.new("UIStroke", btnCancelar)
        cancelStroke.Color = COR_BORDA
        cancelStroke.Thickness = 1

        btnCancelar.MouseButton1Click:Connect(function()
            menu:Destroy()
        end)

        local function salvar()
            local nome = input.Text
            if nome == "" then nome = "Local " .. (#waypoints + 1) end
            table.insert(waypoints, {nome = nome, pos = posAtual})
            saveWaypoints(waypoints)
            Notify("Waypoint", "Salvo: " .. nome, 2)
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
    Name = "Limpar todos",
    Description = "Apaga todos os waypoints salvos",
    Callback = function()
        pedirConfirmacao({
            Title = "Limpar Waypoints",
            Content = "Tem certeza que deseja apagar todos os waypoints salvos?",
            ConfirmText = "Limpar tudo",
            CancelText = "Cancelar"
        }, function()
            waypoints = {}
            saveWaypoints(waypoints)
            refreshWaypoints()
            Notify("Waypoint", "Todos removidos!", 2)
        end)
    end
})

--------------------------------------------------------------------------------
-- ABA CARROS
--------------------------------------------------------------------------------
UI.Separator(Tabs.Carros, {
    Icon = "82734412385826"
})
UI.InfoBlock(Tabs.Carros, {
    Title = "Velocidade e Arrancada",
    Description = "Controle velocidade do veículo",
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
    Name = "Velocidade do Carro",
    Min = 20,
    Max = 250,
    CurrentValue = velocidadeCarroAlvo,
    Suffix = "",
    Callback = function(val)
        velocidadeCarroAlvo = tonumber(val) or 80
    end
})

UI.Toggle(Tabs.Carros, {
    Name = "Ligar / Desligar Velocidade",
    CurrentValue = false,
    Callback = function(estado)
        carSpeedAtivo = estado
        if estado then
            iniciarLoopCarro()
            Notify("Carros", "Velocidade ativada (" .. tostring(velocidadeCarroAlvo) .. ")", 2)
        else
            Notify("Carros", "Velocidade desativada", 2)
        end
    end
})

UI.Slider(Tabs.Carros, {
    Name = "Arrancada",
    Min = 50,
    Max = 500,
    CurrentValue = forcaArrancadaAlvo,
    Suffix = "",
    Callback = function(val)
        forcaArrancadaAlvo = tonumber(val) or 150
    end
})

UI.Toggle(Tabs.Carros, {
    Name = "Ligar / Desligar Arrancada",
    CurrentValue = false,
    Callback = function(estado)
        carTorqueAtivo = estado
        if estado then
            iniciarLoopCarro()
            Notify("Carros", "Arrancada ativada (" .. tostring(forcaArrancadaAlvo) .. ")", 2)
        else
            Notify("Carros", "Arrancada desativada", 2)
        end
    end
})

UI.Separator(Tabs.Carros)

UI.InfoBlock(Tabs.Carros, {
    Title = "Bring carros",
    Description = "Puxar veiculos disponiveis",
    Icon = "82734412385826"
})

UI.Button(Tabs.Carros, {
    Name = "Bring All Vehicles",
    Description = "Puxa os veiculos do servidor",
    Callback = function()
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hrp then
            Notify("Carros", "Personagem nao encontrado.", 2)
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
            Notify("Carros", tostring(quantidadePuxada) .. " veiculo(s) puxado(s)!", 3)
        else
            Notify("Carros", "Nenhum veiculo livre encontrado no servidor.", 2)
        end
    end
})

--------------------------------------------------------------------------------
-- ABA CASAS (aviso)
--------------------------------------------------------------------------------
UI.Separator(Tabs.Casas, {
    Icon = "18923169586"
})
UI.Paragraph(Tabs.Casas, {
    Title = "Aviso do RD4X!",
    Content = "Em Breve",
    Icon = "18923169586",
    Height = 55
})

--------------------------------------------------------------------------------
-- CONTROLES DA ABA RGB
--------------------------------------------------------------------------------
UI.Separator(Tabs.Rgb, {
    Icon = "107865760439298"
})
_G.RD4X_RGB = _G.RD4X_RGB or {
    Ativo = true,
    Alvo = "Nome e Bio",
    Modo = "RGB Completo",
    FamiliaCor = "Azul",
    Intensidade = "Vibrante",
    Velocidade = 65
}

local INTENSIDADES_RGB = {
    ["Suave"] = { sat = 0.45, val = 1.0 },
    ["Equilibrada"] = { sat = 0.75, val = 1.0 },
    ["Vibrante"] = { sat = 1.0, val = 1.0 }
}

local FAIXAS_GRADIENTE = {
    ["Azul"] = { min = 0.52, max = 0.68 },
    ["Vermelho"] = { min = 0.0, max = 0.05 },
    ["Verde"] = { min = 0.25, max = 0.42 },
    ["Roxo"] = { min = 0.72, max = 0.82 },
    ["Rosa"] = { min = 0.84, max = 0.95 },
    ["Amarelo"] = { min = 0.11, max = 0.18 }
}

local function obterParametrosVelocidade(velNum)
    local v = math.clamp(tonumber(velNum) or 50, 1, 100) / 100
    local delay = 0.65 - (v * 0.59)
    local passo = 0.015 + (v * 0.135)
    return passo, delay
end

local function calcularCorRGB(ciclo)
    local cfg = _G.RD4X_RGB
    local inten = INTENSIDADES_RGB[cfg.Intensidade] or INTENSIDADES_RGB["Vibrante"]

    if cfg.Modo == "Cor Unica" then
        local faixa = FAIXAS_GRADIENTE[cfg.FamiliaCor] or FAIXAS_GRADIENTE["Azul"]
        local meio = (faixa.min + faixa.max) * 0.5
        return Color3.fromHSV(meio, inten.sat, inten.val)
    elseif cfg.Modo == "Gradiente" then
        local faixa = FAIXAS_GRADIENTE[cfg.FamiliaCor] or FAIXAS_GRADIENTE["Azul"]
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

        local rpColor
        local tentativas = 0
        repeat
            task.wait(0.3)
            local RE = ReplicatedStorage:FindFirstChild("RE")
            rpColor = RE and RE:FindFirstChild("1RPNam1eColo1r")
            tentativas = tentativas + 1
        until rpColor or tentativas >= 100

        if not rpColor then
            warn("[RD4X] RGB: remote 1RPNam1eColo1r não encontrado.")
            return
        end

        while _G.RD4X_RGB
            and _G.RD4X_RGB.Ativo
            and meuLoopId == rgbLoopId
            and (minhaSessao == nil or _G.RD4X_SessionId == minhaSessao) do

            local cfg = _G.RD4X_RGB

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

            local usarNome = (cfg.Alvo == "Nome e Bio" or cfg.Alvo == "Apenas Nome")
            local usarBio = (cfg.Alvo == "Nome e Bio" or cfg.Alvo == "Apenas Bio")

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
    Description = "Ative, desative e ajuste aqui suas opcoes de RGB.",
    Icon = "107865760439298"
})

UI.Toggle(rgbTab, {
    Name = "Ativar / Desativar RGB",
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
    Name = "Velocidade do RGB",
    Min = 1,
    Max = 100,
    CurrentValue = _G.RD4X_RGB.Velocidade,
    Suffix = "%",
    Callback = function(val)
        _G.RD4X_RGB.Velocidade = val
    end
})

UI.Dropdown(rgbTab, {
    Name = "Aplicar em",
    Options = { "Nome e Bio", "Apenas Nome", "Apenas Bio" },
    CurrentOption = { _G.RD4X_RGB.Alvo },
    Callback = function(opt)
        if opt and opt[1] then
            _G.RD4X_RGB.Alvo = opt[1]
        end
    end
})

UI.Dropdown(rgbTab, {
    Name = "Modo de Cor",
    Options = { "RGB Completo", "Gradiente", "Cor Unica" },
    CurrentOption = { _G.RD4X_RGB.Modo },
    Callback = function(opt)
        if opt and opt[1] then
            _G.RD4X_RGB.Modo = opt[1]
        end
    end
})

UI.Dropdown(rgbTab, {
    Name = "Faixa / Cor",
    Options = { "Azul", "Vermelho", "Verde", "Roxo", "Rosa", "Amarelo" },
    CurrentOption = { _G.RD4X_RGB.FamiliaCor },
    Callback = function(opt)
        if opt and opt[1] then
            _G.RD4X_RGB.FamiliaCor = opt[1]
        end
    end
})

UI.Dropdown(rgbTab, {
    Name = "Intensidade",
    Options = { "Suave", "Equilibrada", "Vibrante" },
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

if not _G.RD4X_UI then error("[RD4X] Execute a Parte 1/4 primeiro!") end

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local UI        = _G.RD4X_UI
local Notify    = _G.RD4X_Notify
local Tabs      = _G.RD4X_Tabs

-- MÚSICAS
local PlayerToolEvent = nil
local function atualizarToolRemote()
    local RE = ReplicatedStorage:FindFirstChild("RE")
    PlayerToolEvent = RE and RE:FindFirstChild("PlayerToolEvent")
end
atualizarToolRemote()
UI.InfoBlock(Tabs.Musicas, {
Title = "Ids Músicas",
Description = "Ids d músicas",
Icon = "105472378838470"
})
local idMusicaCustom = ""
UI.Input(Tabs.Musicas, { Name = "Ids De Áudios", CurrentValue = "", PlaceholderText = "Ex: 9048375035", Callback = function(t) idMusicaCustom = t end })
UI.Button(Tabs.Musicas, {
    Name = "Tocar Audio ID Personalizado",
    Description = "Toca a música pelo ID inserido acima",
    Callback = function()
        atualizarToolRemote()
        if PlayerToolEvent and idMusicaCustom ~= "" then
            PlayerToolEvent:FireServer("ToolMusicText", idMusicaCustom)
        end
    end
})

local LISTA_FUNK = {
    ["piranha"]               = "103811087853875",
    ["os menor"]              = "126719632721905",
    ["vai caindo com a bct"]  = "74967642581893",
    ["facada"]                = "81730477878065",
    ["Tipo nino"]             = "140336018782383",
    ["lacs"]                  = "121544291272731",
    ["Funk"]                  = "74206017407052",
    ["onda do birimbau"]      = "90728144562197",
    ["piseiro bahiano"]       = "111425053457342",
    ["cheiro"]                = "102430799050444",
    ["afrozada"]              = "116257708415048",
    ["sequência de papapey"]  = "127060465281063",
    ["lampada da sorte"]  = "71393805905055",
    ["bem louca"]  = "94365050554101",
    ["jantar em familia"]  = "103043727188319",
    ["místico 2"]  = "112182302553336",
    ["koala"]  = "136574160308808",
    ["tufitufi"]  = "132901244600312",
    ["madley"]  = "81928219376467",
    ["mágica 2"]  = "81733205826673",
    ["desestressabb"]  = "131777662810651",
    ["mtg jogador raro BH"]  = "94678954269340",
    ["joga joga"]  = "109330943148950",
    ["tak"]  = "128417229744862",
    ["ta nervoso d+"]  = "92999059792601",
    ["m4"]  = "76707483030355",
    ["antares"]  = "73461924431293",
    ["azul piscina"]  = "80512054525157",
    ["jssr"]  = "99857365723549",
}
local LISTA_FORRO = {
    ["uma botadinha"]         = "84624301411909",
    ["eu me apaixonei"]       = "139414982330352",
    ["Pisada xl"]             = "70508008395270",
    ["notificação preferida"] = "90137280531474",
    ["só fé"]                 = "139128878060651",
    ["desça daí seu corno"]   = "1197388789221996",
    ["até o fim"]  = "139777248910220",
    ["apaixonei na sua botada"]  = "132901244600372",
}
local LISTA_PHONK = {
    ["Phonk"]              = "COLE_O_ID_AQUI",
    ["Phonk"]              = "COLE_O_ID_AQUI",
}

local function tocarMusicaPorNome(lista, nome)
    atualizarToolRemote()
    local id = lista[nome]
    if PlayerToolEvent and id and id ~= "COLE_O_ID_AQUI" then
        PlayerToolEvent:FireServer("ToolMusicText", id)
    end
end
local function obterNomes(lista)
    local nomes = {}
    for nome, _ in pairs(lista) do table.insert(nomes, nome) end
    table.sort(nomes)
    return nomes
end

UI.Dropdown(Tabs.Musicas, {
    Name = "Funk", Options = obterNomes(LISTA_FUNK),
    CurrentOption = {"Selecione um Funk..."},
    Callback = function(opt) if opt and opt[1] then tocarMusicaPorNome(LISTA_FUNK, opt[1]) end end
})
UI.Dropdown(Tabs.Musicas, {
    Name = "Forró", Options = obterNomes(LISTA_FORRO),
    CurrentOption = {"Selecione um Forró..."},
    Callback = function(opt) if opt and opt[1] then tocarMusicaPorNome(LISTA_FORRO, opt[1]) end end
})
UI.Dropdown(Tabs.Musicas, {
    Name = "Phonk", Options = obterNomes(LISTA_PHONK),
    CurrentOption = {"Selecione um Phonk..."},
    Callback = function(opt) if opt and opt[1] then tocarMusicaPorNome(LISTA_PHONK, opt[1]) end end
})

--------------------------------------------------------------------------------
-- TROLL
--------------------------------------------------------------------------------
local alvoTrollSelecionado = LocalPlayer.Name
local function obterListaJogadoresTroll()
    local lista = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(lista, p.Name) end
    end
    if #lista == 0 then table.insert(lista, LocalPlayer.Name) end
    return lista
end

UI.InfoBlock(Tabs.Troll, {
    Title = "Bus Kill (void)",
    Description = "Mata o alvo jogando ele no void",
    Icon = "14436167217"
})

local dropdownAlvoTroll = UI.Dropdown(Tabs.Troll, {
    Name = "Selecionar alvo",
    Options = obterListaJogadoresTroll(),
    CurrentOption = {obterListaJogadoresTroll()[1]},
    Callback = function(opt)
        if opt and opt[1] then
            alvoTrollSelecionado = opt[1]
            Notify("Troll", "Alvo selecionado: " .. alvoTrollSelecionado, 2)
        end
    end,
})

UI.Button(Tabs.Troll, {
    Name = "Atualizar Lista",
    Description = "Atualiza a lista de jogadores",
    Callback = function()
        dropdownAlvoTroll:Refresh(obterListaJogadoresTroll())
        Notify("Troll", "Lista de jogadores atualizada.", 2)
    end,
})

-- BUS KILL
local busAtivo = false

UI.Button(Tabs.Troll, {
    Name = "Iniciar Bus Kill (Void)",
    Description = "Joga o player selecionado para o void",
    Callback = function()
        if busAtivo then Notify("Troll", "Já possui um ônibus em perseguição", 2); return end

        local RE = ReplicatedStorage:FindFirstChild("RE")
        local CarRemote = RE and RE:FindFirstChild("1Ca1r")
        if not CarRemote then Notify("Erro", "Tente Novamente", 3); return end

        local alvo = Players:FindFirstChild(alvoTrollSelecionado)
        if not alvo or not alvo.Character then Notify("Troll", "Selecione um player na lista", 3); return end

        local rootAlvo = alvo.Character:FindFirstChild("HumanoidRootPart")
        local humanoidAlvo = alvo.Character:FindFirstChildOfClass("Humanoid")
        if not rootAlvo or not humanoidAlvo then Notify("Troll", "...!", 3); return end

        busAtivo = true
        CarRemote:FireServer("PickingCar", "SchoolBus")
        Notify("Bus Kill", "Gerando ônibus, aguarde...", 3)

        task.spawn(function()
            local function encontrarNovoOnibus()
                local tInicio = tick()
                local ultimoOnibus = nil
                local ultimoSeat = nil
                while tick() - tInicio < 4 do
                    for _, obj in ipairs(workspace:GetDescendants()) do
                        if obj:IsA("Model") then
                            local nomeUpper = obj.Name:upper()
                            local playerUpper = LocalPlayer.Name:upper()
                            if (nomeUpper:find("BUS") or nomeUpper:find("SCHOOL") or nomeUpper:find(playerUpper)) then
                                local seat = obj:FindFirstChildOfClass("VehicleSeat") or obj:FindFirstChild("VehicleSeat", true)
                                if seat and seat.Position.Y > -50 then
                                    ultimoOnibus = obj
                                    ultimoSeat = seat
                                end
                            end
                        end
                    end
                    if ultimoOnibus and ultimoSeat then return ultimoOnibus, ultimoSeat end
                    task.wait(0.2)
                end
                return nil, nil
            end

            local onibus, seatMotorista = encontrarNovoOnibus()
            local myChar = LocalPlayer.Character
            local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
            local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")

            if onibus and seatMotorista and myHum then
                pcall(function() seatMotorista:Sit(myHum) end)
                task.wait(0.1)

                local girando = true
                local conexaoRender
                conexaoRender = RunService.RenderStepped:Connect(function()
                    if girando and rootAlvo and rootAlvo.Parent and onibus and onibus.Parent then
                        local tempo = tick() * 25
                        local rotX = math.rad(tempo * 50 % 360)
                        local rotY = math.rad(tempo * 80 % 360)
                        local rotZ = math.rad(tempo * 30 % 360)
                        local posicaoAlvo = rootAlvo.CFrame
                        onibus:PivotTo(posicaoAlvo * CFrame.Angles(rotX, rotY, rotZ))
                    else
                        if conexaoRender then conexaoRender:Disconnect() end
                    end
                end)

                local conexaoSentouBus
                conexaoSentouBus = humanoidAlvo.Seated:Connect(function(isSeated, seat)
                    if isSeated and seat and seat:IsDescendantOf(onibus) then
                        girando = false
                        if conexaoRender then conexaoRender:Disconnect() end
                        onibus:PivotTo(CFrame.new(rootAlvo.Position.X, -300, rootAlvo.Position.Z))
                        task.wait(0.2)
                        pcall(function()
                            if myHum then myHum.Sit = false end
                            if myHrp then myHrp.CFrame = CFrame.new(-26, 7, 1) end
                        end)
                        Notify("Bus Kill", "return: 'praça'", 3)
                        if conexaoSentouBus then conexaoSentouBus:Disconnect() end
                        busAtivo = false
                    end
                end)

                task.delay(30, function()
                    girando = false
                    busAtivo = false
                    if conexaoRender then conexaoRender:Disconnect() end
                    if conexaoSentouBus then conexaoSentouBus:Disconnect() end
                end)
            else
                Notify("Erro", "Falha ao gerar novo ônibus. Tente novamente.", 3)
                busAtivo = false
            end
        end)
    end,
})

UI.Button(Tabs.Troll, {
    Name = "Stop Bus",
    Description = "Cancela a perseguição",
    Callback = function() busAtivo = false; Notify("Troll", "Bus Kill desativado", 2) end,
})

-- HEAD SIT / DOG MODE

--[[
local conexaoHeadSit = nil
UI.Toggle(Tabs.Troll, {
    Name = "Head Sit (Sentar na Cabeça do Alvo)",
    CurrentValue = false,
    Callback = function(state)
        if state then
            local alvo = Players:FindFirstChild(alvoTrollSelecionado)
            if not alvo or not alvo.Character then
                Notify("Troll", "Selecione uma vítima!", 2)
                return
            end
            Notify("Troll", "Sentado na cabeça de: " .. alvo.Name, 2)
            if conexaoHeadSit then conexaoHeadSit:Disconnect() end
            conexaoHeadSit = RunService.RenderStepped:Connect(function()
                pcall(function()
                    local meuChar = LocalPlayer.Character
                    local meuHrp = meuChar and meuChar:FindFirstChild("HumanoidRootPart")
                    local meuHum = meuChar and meuChar:FindFirstChildOfClass("Humanoid")
                    local cabecaAlvo = alvo.Character and alvo.Character:FindFirstChild("Head")
                    if meuHrp and meuHum and cabecaAlvo then
                        meuHum.Sit = true
                        meuHrp.CFrame = cabecaAlvo.CFrame * CFrame.new(0, 1.6, 0)
                    else
                        if conexaoHeadSit then conexaoHeadSit:Disconnect() end
                    end
                end)
            end)
        else
            if conexaoHeadSit then conexaoHeadSit:Disconnect(); conexaoHeadSit = nil end
            pcall(function()
                if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
                    LocalPlayer.Character:FindFirstChildOfClass("Humanoid").Sit = false
                end
            end)
            Notify("Troll", "Saiu da cabeça do alvo", 2)
        end
    end
})

local conexaoAttach = nil
UI.Toggle(Tabs.Troll, {
    Name = "Mochila (Grudar nas Costas do Alvo)",
    CurrentValue = false,
    Callback = function(state)
        if state then
            local alvo = Players:FindFirstChild(alvoTrollSelecionado)
            if not alvo or not alvo.Character then
                Notify("Troll", "Selecione uma vítima válida!", 2)
                return
            end
            Notify("Troll", "Grudado nas costas de: " .. alvo.Name, 2)
            if conexaoAttach then conexaoAttach:Disconnect() end
            conexaoAttach = RunService.RenderStepped:Connect(function()
                pcall(function()
                    local meuHrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    local hrpAlvo = alvo.Character and alvo.Character:FindFirstChild("HumanoidRootPart")
                    if meuHrp and hrpAlvo then
                        meuHrp.CFrame = hrpAlvo.CFrame * CFrame.new(0, 0, 1.5)
                    else
                        if conexaoAttach then conexaoAttach:Disconnect() end
                    end
                end)
            end)
        else
            if conexaoAttach then conexaoAttach:Disconnect(); conexaoAttach = nil end
            Notify("Troll", "Soltou do alvo", 2)
        end
    end
})
--]]
-- PROPS
local PROP_KILL_Y      = -300
local PROP_MOVE_SPEED  = 6
local PROP_MOVE_RANGE  = 3
local TEMPO_MAX_SIT    = 10
local PROP_TIPO        = "FurnitureBleachers"
local PROP_CATEGORIA   = "Furniture"
local alvoPropSelecionado = LocalPlayer.Name

local function obterListaProp()
    local lista = {}
    for _, p in ipairs(Players:GetPlayers()) do table.insert(lista, p.Name) end
    if #lista == 0 then table.insert(lista, LocalPlayer.Name) end
    return lista
end
UI.InfoBlock(Tabs.Troll, {
Title = "Prop Kill | Bring",
Description = "Mata ou traz o alvo selecionado até vc.",
Icon = "14436167217"
})
local dropdownProp = UI.Dropdown(Tabs.Troll, {
    Name = "Alvo (Props)",
    Options = obterListaProp(),
    CurrentOption = {LocalPlayer.Name},
    Callback = function(opt) if opt and opt[1] then alvoPropSelecionado = opt[1] end end
})

UI.Button(Tabs.Troll, {
    Name = "Atualizar Lista (Props)",
    Description = "Atualiza a lista de jogadores",
    Callback = function()
        local novaLista = obterListaProp()
        dropdownProp:Refresh(novaLista)
        Notify("Props", "Lista atualizada!", 2)
    end,
})

local function pegarPropMaker()
    local RE = ReplicatedStorage:FindFirstChild("RE")
    if not RE then return nil end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChild("Humanoid")
    if not char or not hum then return nil end
    local propMaker = char:FindFirstChild("PropMaker")
    if propMaker then return propMaker end
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    propMaker = backpack and backpack:FindFirstChild("PropMaker")
    if not propMaker then
        local toolRemote = RE:FindFirstChild("1Too1l")
        if toolRemote then pcall(function() toolRemote:InvokeServer("PickingTools", "PropMaker") end) end
        task.wait(0.4)
        propMaker = char:FindFirstChild("PropMaker") or (backpack and backpack:FindFirstChild("PropMaker"))
    end
    if propMaker and propMaker.Parent ~= char then
        pcall(function() hum:EquipTool(propMaker) end)
        task.wait(0.3)
    end
    return char:FindFirstChild("PropMaker")
end

local function selecionarProp(nome, categoria)
    local RE = ReplicatedStorage:FindFirstChild("RE")
    if not RE then return end
    local clearRemote = RE:FindFirstChild("1Clea1rTool1s")
    if not clearRemote then return end
    task.wait(0.2)
    pcall(function() clearRemote:FireServer("OpenPropMenu") end)
    task.wait(0.3)
    pcall(function() clearRemote:FireServer("RequestingPropName", nome or PROP_TIPO, categoria or PROP_CATEGORIA) end)
    task.wait(0.3)
end

local function spawnarProp(posicao)
    local char = LocalPlayer.Character
    if not char then return false end
    local propMaker = char:FindFirstChild("PropMaker")
    if not propMaker then return false end
    local toolProp = propMaker:FindFirstChild("Tool_PropMake") or propMaker:FindFirstChildOfClass("RemoteEvent")
    local chao = Workspace:FindFirstChild("Model")
        and Workspace.Model:FindFirstChild("Street")
        and Workspace.Model.Street:FindFirstChild("Street")
        or Workspace
    if toolProp then pcall(function() toolProp:FireServer(chao, posicao) end) end
    pcall(function()
        local camera = Workspace.CurrentCamera
        local posTela, naTela = camera:WorldToViewportPoint(posicao)
        if naTela then
            local vu = game:GetService("VirtualUser")
            vu:CaptureController()
            vu:ClickButton1(Vector2.new(posTela.X, posTela.Y))
        end
    end)
    return true
end

local function encontrarMeusProps()
    local WorkspaceCom = Workspace:FindFirstChild("WorkspaceCom")
    if not WorkspaceCom then return {} end
    local props = {}
    local meuNome = LocalPlayer.Name
    for _, container in ipairs(WorkspaceCom:GetChildren()) do
        for _, prop in ipairs(container:GetChildren()) do
            if prop.Name:find(meuNome, 1, true) then
                if prop:FindFirstChild("SetCurrentCFrame") or prop:IsA("Model") then
                    table.insert(props, prop)
                end
            end
        end
    end
    return props
end

local function moverProp(prop, cf)
    if not prop or not prop.Parent then return end
    local remote = prop:FindFirstChild("SetCurrentCFrame")
    if remote then pcall(function() remote:InvokeServer(cf) end)
    elseif prop:IsA("Model") then pcall(function() prop:PivotTo(cf) end) end
end

local function deletarTodosProps()
    local RE = ReplicatedStorage:FindFirstChild("RE")
    if not RE then return end
    local clearRemote = RE:FindFirstChild("1Clea1rTool1s")
    if clearRemote then pcall(function() clearRemote:FireServer("ClearAllProps") end) end
end

local function executarKillProp(nomeAlvo)
    local alvo = Players:FindFirstChild(nomeAlvo)
    if not alvo or not alvo.Character then return false end
    local hum = alvo.Character:FindFirstChildOfClass("Humanoid")
    local hrp = alvo.Character:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp then return false end
    local antes = #encontrarMeusProps()
    spawnarProp(hrp.Position)
    task.wait(0.5)
    local agora = encontrarMeusProps()
    local prop = agora[#agora]
    if not prop then
        Notify("Props", "Clique 1x no chão para liberar o prop", 3)
        local t0 = tick()
        while tick() - t0 < 6 do
            task.wait(0.3)
            agora = encontrarMeusProps()
            if #agora > antes then prop = agora[#agora]; break end
        end
    end
    if not prop then Notify("Props", "Prop não foi criado.", 2); return false end
    local sentou = false
    local tInicio = tick()
    local conexao
    conexao = RunService.Heartbeat:Connect(function()
        if sentou or (tick() - tInicio > TEMPO_MAX_SIT) then
            if conexao then conexao:Disconnect() end
            return
        end
        if not alvo.Character or not alvo.Character:FindFirstChild("HumanoidRootPart") then return end
        local hrpAtual = alvo.Character.HumanoidRootPart
        local t = tick() * PROP_MOVE_SPEED
        local offsetY = math.sin(t) * PROP_MOVE_RANGE
        local posPerseguicao = hrpAtual.Position + Vector3.new(0, offsetY, 0)
        moverProp(prop, CFrame.new(posPerseguicao))
        if hum.Sit then
            sentou = true
            if conexao then conexao:Disconnect() end
            task.wait(0.1)
            moverProp(prop, CFrame.new(hrpAtual.Position.X, PROP_KILL_Y, hrpAtual.Position.Z))
            task.wait(0.8)
            deletarTodosProps()
        end
    end)
    return true
end

local function executarBringProp(nomeAlvo)
    local alvo = Players:FindFirstChild(nomeAlvo)
    if not alvo or not alvo.Character then return false end
    local hum = alvo.Character:FindFirstChildOfClass("Humanoid")
    local hrp = alvo.Character:FindFirstChild("HumanoidRootPart")
    local meuHrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp or not meuHrp then return false end
    local antes = #encontrarMeusProps()
    spawnarProp(meuHrp.Position + (meuHrp.CFrame.LookVector * 4))
    task.wait(0.5)
    local agora = encontrarMeusProps()
    local prop = agora[#agora]
    if not prop then
        Notify("Props", "Clique 1x no chão para liberar o Prop", 3)
        local t0 = tick()
        while tick() - t0 < 6 do
            task.wait(0.3)
            agora = encontrarMeusProps()
            if #agora > antes then prop = agora[#agora]; break end
        end
    end
    if not prop then Notify("Props", "Prop não foi criado.", 2); return false end
    local sentou = false
    local tInicio = tick()
    local conexao
    conexao = RunService.Heartbeat:Connect(function()
        if sentou or (tick() - tInicio > TEMPO_MAX_SIT) then
            if conexao then conexao:Disconnect() end
            return
        end
        if not alvo.Character or not alvo.Character:FindFirstChild("HumanoidRootPart") then return end
        local hrpAtual = alvo.Character.HumanoidRootPart
        local t = tick() * PROP_MOVE_SPEED
        local offsetY = math.sin(t) * PROP_MOVE_RANGE
        moverProp(prop, CFrame.new(hrpAtual.Position + Vector3.new(0, offsetY, 0)))
        if hum.Sit then
            sentou = true
            if conexao then conexao:Disconnect() end
            task.wait(0.1)
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                moverProp(prop, LocalPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(2, 0, 0))
            end
            task.wait(0.8)
            deletarTodosProps()
        end
    end)
    return true
end

UI.Button(Tabs.Troll, {
    Name = "Kill Prop",
    Description = "TP prop: Void",
    Callback = function()
        if not alvoPropSelecionado then Notify("Props", "Selecione um alvo", 2); return end
        if not pegarPropMaker() then Notify("Props", "Falha ao equipar 'caixa de props'.", 2); return end
        selecionarProp()
        Notify("Props", "Iniciando Kill Prop...", 2)
        task.spawn(function() executarKillProp(alvoPropSelecionado) end)
    end,
})

UI.Button(Tabs.Troll, {
    Name = "Bring Prop (Trazer Alvo)",
    Description = "Traz o player selecionado até vc",
    Callback = function()
        if not alvoPropSelecionado then Notify("Props", "Selecione um alvo", 2); return end
        if not pegarPropMaker() then Notify("Props", "Falha ao equipar 'caixa de props'", 2); return end
        selecionarProp()
        Notify("Props", "Iniciando Bring Prop...", 2)
        task.spawn(function() executarBringProp(alvoPropSelecionado) end)
    end,
})

UI.Button(Tabs.Troll, {
    Name = "Limpar TODOS os Props",
    Description = "Apaga todos os props do mapa",
    Callback = function() deletarTodosProps(); Notify("Props", "Props deletados", 2) end,
})

--------------------------------------------------------------------------------
-- PAINEL DE PROPS (BANCADA / PRIVADA + KILL / BRING + ALL / PLAYER)
--------------------------------------------------------------------------------
UI.InfoBlock(Tabs.Troll, {
    Title = "🚽🪑 Props Avançados (All / Player)",
    Description = "Escolha o prop, a função (Kill/Bring) e o modo (all ou player).",
    Icon = "14436167217"
})

local CONFIG_PROPS_AVANCADO = {
    Bancada = { nome = "FurnitureBleachers", categoria = "Furniture" }, --[span_2](start_span)[span_2](end_span)
    Privada = { nome = "Toilet", categoria = "Furniture" }
}

local equipamentoSelecionado = "Privada"
local funcaoPropSelecionada    = "Bring All"
local modoAlvoProp           = "all" -- "all" ou "player"
local propAvancadoAtivo      = false

local function selecionarEquipamentoProp(chave)
    local info = CONFIG_PROPS_AVANCADO[chave] or CONFIG_PROPS_AVANCADO.Bancada
    local RE = ReplicatedStorage:FindFirstChild("RE")
    local clearRemote = RE and RE:FindFirstChild("1Clea1rTool1s")
    if not clearRemote then return end
    task.wait(0.2)
    pcall(function() clearRemote:FireServer("OpenPropMenu") end)
    task.wait(0.3)
    pcall(function() clearRemote:FireServer("RequestingPropName", info.nome, info.categoria) end)
    task.wait(0.3)
end

local function obterListaAlvosAvancado()
    local lista = {}
    local modoEfetivo = modoAlvoProp
    if funcaoPropSelecionada == "Kill All" or funcaoPropSelecionada == "Bring All" then
        modoEfetivo = "all"
    elseif funcaoPropSelecionada == "Kill (Player)" or funcaoPropSelecionada == "Bring (Player)" then
        modoEfetivo = "player"
    end

    if modoEfetivo == "all" then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local hum = p.Character:FindFirstChildOfClass("Humanoid")
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                if hum and hrp and hum.Health > 0 then
                    table.insert(lista, p)
                end
            end
        end
    else
        local alvo = alvoPropSelecionado and Players:FindFirstChild(alvoPropSelecionado) --[span_3](start_span)[span_3](end_span)
        if alvo and alvo ~= LocalPlayer and alvo.Character then
            local hum = alvo.Character:FindFirstChildOfClass("Humanoid")
            local hrp = alvo.Character:FindFirstChild("HumanoidRootPart")
            if hum and hrp and hum.Health > 0 then
                table.insert(lista, alvo)
            end
        end
    end

    return lista
end

local function criarPropParaJogador(alvo)
    if not alvo or not alvo.Character then return nil end
    local hrp = alvo.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end

    local antes = #encontrarMeusProps() --[span_4](start_span)[span_4](end_span)
    spawnarProp(hrp.Position) --[span_5](start_span)[span_5](end_span)
    task.wait(0.45)

    local agora = encontrarMeusProps() --[span_6](start_span)[span_6](end_span)
    local prop = agora[#agora]
    if not prop then
        local t0 = tick()
        while tick() - t0 < 4 and propAvancadoAtivo do
            task.wait(0.25)
            agora = encontrarMeusProps() --[span_7](start_span)[span_7](end_span)
            if #agora > antes then
                prop = agora[#agora]
                break
            end
        end
    end
    return prop
end

local function aplicarAcaoEmAlvo(alvo, prop, acao)
    if not alvo or not alvo.Character or not prop or not prop.Parent then return end
    local hum = alvo.Character:FindFirstChildOfClass("Humanoid")
    local hrp = alvo.Character:FindFirstChild("HumanoidRootPart")
    if not hum or not hrp or hum.Health <= 0 then return end

    local tInicio = tick()
    while propAvancadoAtivo and prop.Parent and alvo.Parent and hum.Health > 0 and (tick() - tInicio < TEMPO_MAX_SIT) do --[span_8](start_span)[span_8](end_span)
        local charAtual = alvo.Character
        local hrpAtual = charAtual and charAtual:FindFirstChild("HumanoidRootPart")
        local humAtual = charAtual and charAtual:FindFirstChildOfClass("Humanoid")
        if not hrpAtual or not humAtual or humAtual.Health <= 0 then break end

        local t = tick() * PROP_MOVE_SPEED --[span_9](start_span)[span_9](end_span)
        local offsetY = math.sin(t) * PROP_MOVE_RANGE --[span_10](start_span)[span_10](end_span)
        moverProp(prop, CFrame.new(hrpAtual.Position + Vector3.new(0, offsetY, 0))) --[span_11](start_span)[span_11](end_span)

        if humAtual.Sit then
            task.wait(0.1)
            if acao == "KILL" then
                moverProp(prop, CFrame.new(hrpAtual.Position.X, PROP_KILL_Y, hrpAtual.Position.Z)) --[span_12](start_span)[span_12](end_span)
            elseif acao == "BRING" then
                local meuHrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if meuHrp then
                    moverProp(prop, meuHrp.CFrame * CFrame.new(2, 0, 0))
                end
            end
            task.wait(0.5)
            break
        end

        task.wait(0.05)
    end
end

-- 1. Lista de equipamentos disponíveis
UI.Dropdown(Tabs.Troll, {
    Name = "Equipamento (Prop)",
    Options = { "Privada", "Bancada" },
    CurrentOption = { "Privada" },
    Callback = function(opt)
        if opt and opt[1] then
            equipamentoSelecionado = opt[1]
        end
    end
})

-- 2. Lista de funções
UI.Dropdown(Tabs.Troll, {
    Name = "Função do Prop",
    Options = { "Kill All", "Kill (Player)", "Bring All", "Bring (Player)" },
    CurrentOption = { "Bring All" },
    Callback = function(opt)
        if opt and opt[1] then
            funcaoPropSelecionada = opt[1]
            if opt[1]:find("All") then
                modoAlvoProp = "all"
            else
                modoAlvoProp = "player"
            end
        end
    end
})

-- 3. Lista de seleção de escopo (all ou player)
UI.Dropdown(Tabs.Troll, {
    Name = "Alvo (all / player)",
    Options = { "all", "player" },
    CurrentOption = { "all" },
    Callback = function(opt)
        if opt and opt[1] then
            modoAlvoProp = opt[1]
        end
    end
})

-- Interruptor para executar a configuração escolhida
UI.Toggle(Tabs.Troll, {
    Name = "Executar Prop Selecionado",
    Description = "Liga/desliga conforme Equipamento, Função e Alvo (all/player)",
    CurrentValue = false,
    Callback = function(ativo)
        propAvancadoAtivo = ativo
        if not ativo then
            deletarTodosProps() --[span_13](start_span)[span_13](end_span)
            Notify("Props", "Execução desligada.", 2)
            return
        end

        if not pegarPropMaker() then --[span_14](start_span)[span_14](end_span)
            propAvancadoAtivo = false
            Notify("Props", "Falha ao equipar 'caixa de props'.", 2)
            return
        end

        selecionarEquipamentoProp(equipamentoSelecionado)

        local acao = funcaoPropSelecionada:find("Kill") and "KILL" or "BRING"

        task.spawn(function()
            while propAvancadoAtivo do
                local alvos = obterListaAlvosAvancado()
                if #alvos == 0 then
                    if modoAlvoProp == "player" then
                        Notify("Props", "Selecione um alvo válido na lista de players!", 3)
                        propAvancadoAtivo = false
                        break
                    end
                    task.wait(0.8)
                    continue
                end

                for _, alvo in ipairs(alvos) do
                    if not propAvancadoAtivo then break end
                    local prop = criarPropParaJogador(alvo)
                    if prop then
                        aplicarAcaoEmAlvo(alvo, prop, acao)
                    end
                    task.wait(0.15)
                end

                deletarTodosProps() --[span_15](start_span)[span_15](end_span)
                if modoAlvoProp == "player" and not funcaoPropSelecionada:find("All") then
                    propAvancadoAtivo = false
                    break
                end
                task.wait(0.5)
            end

            deletarTodosProps() --[span_16](start_span)[span_16](end_span)
        end)
    end
})

--------------------------------------------------------------------------------
-- TROLL AÉREO (CHINOOK VIP)
--------------------------------------------------------------------------------
UI.InfoBlock(Tabs.Troll, {
    Title = "Funções | Gamepass VIP/PREMIUM",
    Description = "Apenas quem tem Gamepass VIP ou Premium consegue usar.",
    Icon = "5197571759"
})

local prisaoHelicopteroAtiva = false
local alvoPrisao = nil

local function encontrarMeuChinook()
    local pastaVeiculos = Workspace:FindFirstChild("Vehicles") or Workspace
    for _, obj in ipairs(pastaVeiculos:GetDescendants()) do
        if obj:IsA("Model") and obj.Name:find("Chinook") then
            local owner = obj:FindFirstChild("Owner") or obj:FindFirstChild("Player")
            if (owner and tostring(owner.Value) == LocalPlayer.Name) or obj.Name:find(LocalPlayer.Name) then
                return obj
            end
        end
    end
    return nil
end

local function iniciarPrisaoAerea(playerAlvo)
    prisaoHelicopteroAtiva = true
    alvoPrisao = playerAlvo

    task.spawn(function()
        local charLocal = LocalPlayer.Character
        local hrpLocal = charLocal and charLocal:FindFirstChild("HumanoidRootPart")
        local humLocal = charLocal and charLocal:FindFirstChildOfClass("Humanoid")
        if not hrpLocal or not humLocal then
            prisaoHelicopteroAtiva = false
            return
        end

        local spawner = Workspace:FindFirstChild("AirVehicleSpawner")
        if spawner and spawner:IsA("BasePart") then
            hrpLocal.CFrame = spawner.CFrame + Vector3.new(0, 5, 0)
        elseif spawner and spawner:IsA("Model") and spawner.PrimaryPart then
            hrpLocal.CFrame = spawner.PrimaryPart.CFrame + Vector3.new(0, 5, 0)
        end
        task.wait(0.4)

        local ok = pcall(function()
            local remote = spawner and spawner:FindFirstChild("SpawnVehicle")
            if remote then
                remote:InvokeServer("ChinookAgency")
            end
        end)

        task.wait(1.2)
        local heli = encontrarMeuChinook()

        if not ok or not heli then
            prisaoHelicopteroAtiva = false
            Notify("Erro VIP", "Não foi possível spawnar. Apenas quem tem Gamepass VIP consegue!", 4)
            return
        end

        local assentoPiloto = heli:FindFirstChildWhichIsA("VehicleSeat", true)
        local assentosPassageiros = {}
        for _, d in ipairs(heli:GetDescendants()) do
            if d:IsA("Seat") and not d:IsA("VehicleSeat") then
                table.insert(assentosPassageiros, d)
            end
        end

        if assentoPiloto and #assentosPassageiros > 0 then
            assentoPiloto:Sit(humLocal)
            task.wait(0.3)
        else
            prisaoHelicopteroAtiva = false
            return
        end

        local alturaPrisao = 180
        local pontoBaseCFrame = nil

        while prisaoHelicopteroAtiva and heli and heli.Parent and alvoPrisao and alvoPrisao.Parent do
            local charAlvo = alvoPrisao.Character
            local hrpAlvo = charAlvo and charAlvo:FindFirstChild("HumanoidRootPart")
            local humAlvo = charAlvo and charAlvo:FindFirstChildOfClass("Humanoid")

            if not hrpAlvo or not humAlvo or humAlvo.Health <= 0 then
                task.wait(0.5)
                continue
            end

            local alvoSentado = false
            for _, seat in ipairs(assentosPassageiros) do
                if seat.Occupant == humAlvo then
                    alvoSentado = true
                    break
                end
            end

            for _, part in ipairs(heli:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.AssemblyLinearVelocity = Vector3.zero
                    part.AssemblyAngularVelocity = Vector3.zero
                end
            end

            if alvoSentado then
                if not pontoBaseCFrame then
                    pontoBaseCFrame = CFrame.new(hrpAlvo.Position + Vector3.new(0, alturaPrisao, 0))
                end
                heli:PivotTo(pontoBaseCFrame)
            else
                local assentoLivre = nil
                for _, seat in ipairs(assentosPassageiros) do
                    if seat.Occupant == nil then
                        assentoLivre = seat
                        break
                    end
                end

                if assentoLivre then
                    local offsetAssento = heli:GetPivot():ToObjectSpace(assentoLivre.CFrame)
                    local alvoCFrame = hrpAlvo.CFrame * offsetAssento:Inverse()
                    heli:PivotTo(alvoCFrame)
                end
            end

            task.wait(0.05)
        end

        pontoBaseCFrame = nil
    end)
end

UI.Toggle(Tabs.Troll, {
    Name = "Jail Helicóptero VIP",
    Description = "Apenas quem tem Gamepass VIP consegue usar.",
    CurrentValue = false,
    Callback = function(ativo)
        if ativo then
            Notify("AVISO VIP", "Apenas quem tem Gamepass VIP consegue usar!", 4)
            local nomeAlvo = AlvoTrollSelecionado
            local alvo = nomeAlvo and Players:FindFirstChild(nomeAlvo)
            if not alvo then
                prisaoHelicopteroAtiva = false
                Notify("Prisão Aérea", "Selecione um alvo válido!", 3)
                return
            end
            iniciarPrisaoAerea(alvo)
        else
            prisaoHelicopteroAtiva = false
            alvoPrisao = nil
            Notify("Prisão Aérea", "Desligado.", 2)
        end
    end
})
--------------------------------------------------------------------------------
-- JAIL PREMIUM (HELICOPTER POLICE)
--------------------------------------------------------------------------------
UI.InfoBlock(Tabs.Troll, {
    Title = "Jail Premium",
    Description = "Escolha o alvo, spawna HelicopterPolice e prende no alto",
    Icon = "14436167217"
})

local function obterListaAlvosJailPremium()
    local lista = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            table.insert(lista, p.Name)
        end
    end
    if #lista == 0 then
        table.insert(lista, LocalPlayer.Name)
    end
    return lista
end

local listaJailPremium = obterListaAlvosJailPremium()
local alvoJailPremiumSelecionado = listaJailPremium[1]

local dropdownJailPremium = UI.Dropdown(Tabs.Troll, {
    Name = "Alvo (Jail Premium)",
    Options = listaJailPremium,
    CurrentOption = { alvoJailPremiumSelecionado },
    Callback = function(opt)
        if opt and opt[1] then
            alvoJailPremiumSelecionado = opt[1]
            Notify("Jail Premium", "Alvo: " .. alvoJailPremiumSelecionado, 2)
        end
    end
})

UI.Button(Tabs.Troll, {
    Name = "Atualizar Lista (Jail Premium)",
    Description = "Atualiza os jogadores disponíveis para o Jail Premium",
    Callback = function()
        listaJailPremium = obterListaAlvosJailPremium()
        dropdownJailPremium:Refresh(listaJailPremium)
        if not table.find(listaJailPremium, alvoJailPremiumSelecionado) then
            alvoJailPremiumSelecionado = listaJailPremium[1]
            dropdownJailPremium:Set(alvoJailPremiumSelecionado)
        end
        Notify("Jail Premium", "Lista atualizada!", 2)
    end
})

local jailPremiumAtivo = false
local jailPremiumTask = nil
local ALTURA_JAIL_SEGURA = 145

local function pararJailPremium(silencioso)
    jailPremiumAtivo = false
    if jailPremiumTask then
        pcall(function() task.cancel(jailPremiumTask) end)
        jailPremiumTask = nil
    end
    if not silencioso then
        Notify("Jail Premium", "Desativado.", 2)
    end
end

local function encontrarMeuHelicoptero()
    local melhorModelo = nil
    local melhorDistancia = math.huge
    local meuHrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local refPos = meuHrp and meuHrp.Position or Vector3.new(-210, 48, -117)

    local pastas = { Workspace:FindFirstChild("Vehicles"), Workspace:FindFirstChild("WorkspaceCom"), Workspace }
    for _, pasta in ipairs(pastas) do
        if pasta then
            for _, obj in ipairs(pasta:GetDescendants()) do
                if obj:IsA("Model") then
                    local nomeUpper = obj.Name:upper()
                    local temAssento = obj:FindFirstChildWhichIsA("VehicleSeat", true) or obj:FindFirstChildWhichIsA("Seat", true)
                    if temAssento and (nomeUpper:find("HELI") or nomeUpper:find("POLICE") or nomeUpper:find("AIR") or nomeUpper:find(LocalPlayer.Name:upper())) then
                        local pivotPos = obj:GetPivot().Position
                        local dist = (pivotPos - refPos).Magnitude
                        if dist < melhorDistancia then
                            melhorDistancia = dist
                            melhorModelo = obj
                        end
                    end
                end
            end
        end
    end

    return melhorModelo
end

local function obterAssentosHeli(heli)
    local piloto = nil
    local passageiros = {}

    for _, d in ipairs(heli:GetDescendants()) do
        if d:IsA("VehicleSeat") and not piloto then
            piloto = d
        elseif d:IsA("Seat") and not d:IsA("VehicleSeat") then
            table.insert(passageiros, d)
        end
    end

    if not piloto and #passageiros > 0 then
        piloto = table.remove(passageiros, 1)
    end

    return piloto, passageiros
end

local function alvoEstaNoHeli(humAlvo, heli, passageiros)
    if not humAlvo or not heli or not heli.Parent then return false end
    local seatPart = humAlvo.SeatPart
    if seatPart and seatPart:IsDescendantOf(heli) then
        return true
    end
    for _, seat in ipairs(passageiros) do
        if seat.Occupant == humAlvo then
            return true
        end
    end
    return false
end

local function zerarVelocidadeHeli(heli)
    for _, part in ipairs(heli:GetDescendants()) do
        if part:IsA("BasePart") then
            part.AssemblyLinearVelocity = Vector3.zero
            part.AssemblyAngularVelocity = Vector3.zero
        end
    end
end

UI.Toggle(Tabs.Troll, {
    Name = "Jail Premium",
    Description = "Prende o alvo selecionado na lista usando HelicopterPolice",
    CurrentValue = false,
    Callback = function(ativo)
        if not ativo then
            pararJailPremium(false)
            return
        end

        pararJailPremium(true)

        local alvo = Players:FindFirstChild(alvoJailPremiumSelecionado)
        if not alvo or alvo == LocalPlayer then
            Notify("Jail Premium", "Selecione um alvo válido na lista!", 3)
            return
        end

        jailPremiumAtivo = true
        Notify("Jail Premium", "Iniciando em " .. alvo.Name .. "...", 2)

        jailPremiumTask = task.spawn(function()
            local meuChar = LocalPlayer.Character
            local meuHrp = meuChar and meuChar:FindFirstChild("HumanoidRootPart")
            local meuHum = meuChar and meuChar:FindFirstChildOfClass("Humanoid")

            if not meuHrp or not meuHum then
                Notify("Jail Premium", "Seu personagem não foi encontrado.", 3)
                jailPremiumAtivo = false
                return
            end

            -- 1. Teleporta para X: -210 | Y: 48 | Z: -117
            meuHrp.CFrame = CFrame.new(-210, 48, -117)
            task.wait(0.25)

            -- 2. Abre a lista de helicópteros
            pcall(function()
                ReplicatedStorage.Remotes.TelemetryClientInteraction:FireServer("uiInteraction", {
                    buttonName = "Popout",
                    inVehicle = false
                })
            end)
            task.wait(0.35)

            -- 3. Spawna o HelicopterPolice
            local spawnedOk = pcall(function()
                Workspace.AirVehicleSpawner.SpawnVehicle:InvokeServer("HelicopterPolice")
            end)

            if not spawnedOk then
                Notify("Jail Premium", "Falha ao invocar HelicopterPolice.", 3)
                jailPremiumAtivo = false
                return
            end

            local heli = nil
            local tSpawn = os.clock()
            repeat
                task.wait(0.2)
                heli = encontrarMeuHelicoptero()
            until heli or (os.clock() - tSpawn) > 5

            if not heli then
                Notify("Jail Premium", "Helicóptero não encontrado após spawnar.", 3)
                jailPremiumAtivo = false
                return
            end

            local assentoPiloto, assentosPassageiros = obterAssentosHeli(heli)
            meuChar = LocalPlayer.Character
            meuHum = meuChar and meuChar:FindFirstChildOfClass("Humanoid")
            if assentoPiloto and meuHum then
                pcall(function() assentoPiloto:Sit(meuHum) end)
                task.wait(0.25)
            end

            local baseJailCF = nil
            local ultimoPuloDetectado = 0

            while jailPremiumAtivo and heli and heli.Parent and alvo and alvo.Parent do
                local charAlvo = alvo.Character
                local hrpAlvo = charAlvo and charAlvo:FindFirstChild("HumanoidRootPart")
                local humAlvo = charAlvo and charAlvo:FindFirstChildOfClass("Humanoid")

                if not hrpAlvo or not humAlvo or humAlvo.Health <= 0 then
                    baseJailCF = nil
                    task.wait(0.25)
                    continue
                end

                zerarVelocidadeHeli(heli)

                local sentadoNoHeli = alvoEstaNoHeli(humAlvo, heli, assentosPassageiros)
                local estadoHum = humAlvo:GetState()
                local pulouOuCaiu = (estadoHum == Enum.HumanoidStateType.Jumping) or (not sentadoNoHeli and humAlvo.Sit == false and hrpAlvo.AssemblyLinearVelocity.Y > 8)

                if sentadoNoHeli then
                    if not baseJailCF then
                        local posAlta = Vector3.new(hrpAlvo.Position.X, hrpAlvo.Position.Y + ALTURA_JAIL_SEGURA, hrpAlvo.Position.Z)
                        baseJailCF = CFrame.new(posAlta)
                    end
                    heli:PivotTo(baseJailCF)
                else
                    if pulouOuCaiu and (os.clock() - ultimoPuloDetectado) > 0.25 then
                        ultimoPuloDetectado = os.clock()
                        baseJailCF = nil
                    end

                    local assentoAlvo = nil
                    for _, seat in ipairs(assentosPassageiros) do
                        if seat.Occupant == nil then
                            assentoAlvo = seat
                            break
                        end
                    end
                    assentoAlvo = assentoAlvo or assentoPiloto

                    if assentoAlvo then
                        local offsetSeat = heli:GetPivot():ToObjectSpace(assentoAlvo.CFrame)
                        local destinoHeli = hrpAlvo.CFrame * offsetSeat:Inverse()
                        heli:PivotTo(destinoHeli)
                    else
                        heli:PivotTo(CFrame.new(hrpAlvo.Position + Vector3.new(0, 2, 0)))
                    end
                end

                task.wait(0.05)
            end

            jailPremiumAtivo = false
        end)
    end
})

--------------------------------------------------------------------------------
-- BOAT TROLL (PIRATEFREE)
--------------------------------------------------------------------------------
UI.InfoBlock(Tabs.Troll, {
    Title = "Boat Troll",
    Description = "Spawna PirateFree, gira 360° nos lados e passa rápido pelos players",
    Icon = "14436167217"
})

local boatTrollModoTodos = "Todos os Players"

local function obterListaAlvosBoatTroll()
    local lista = { boatTrollModoTodos }
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            table.insert(lista, p.Name)
        end
    end
    return lista
end

local listaBoatTroll = obterListaAlvosBoatTroll()
local alvoBoatTrollSelecionado = boatTrollModoTodos

local dropdownBoatTroll = UI.Dropdown(Tabs.Troll, {
    Name = "Alvo (Boat Troll)",
    Options = listaBoatTroll,
    CurrentOption = { alvoBoatTrollSelecionado },
    Callback = function(opt)
        if opt and opt[1] then
            alvoBoatTrollSelecionado = opt[1]
            Notify("Boat Troll", "Alvo: " .. alvoBoatTrollSelecionado, 2)
        end
    end
})

UI.Button(Tabs.Troll, {
    Name = "Atualizar Lista (Boat Troll)",
    Description = "Atualiza os jogadores disponíveis para o Boat Troll",
    Callback = function()
        listaBoatTroll = obterListaAlvosBoatTroll()
        dropdownBoatTroll:Refresh(listaBoatTroll)
        if not table.find(listaBoatTroll, alvoBoatTrollSelecionado) then
            alvoBoatTrollSelecionado = boatTrollModoTodos
            dropdownBoatTroll:Set(boatTrollModoTodos)
        end
        Notify("Boat Troll", "Lista atualizada!", 2)
    end
})

local boatTrollAtivo = false
local boatTrollTask = nil
local VELOCIDADE_GIRO_BOAT = 45 -- Radianos por segundo (giro horizontal rápido em 360°)

local function pararBoatTroll(silencioso)
    boatTrollAtivo = false
    if boatTrollTask then
        pcall(function() task.cancel(boatTrollTask) end)
        boatTrollTask = nil
    end
    if not silencioso then
        Notify("Boat Troll", "Desativado.", 2)
    end
end

local function encontrarMeuBarco()
    local melhorModelo = nil
    local melhorDistancia = math.huge
    local meuHrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    local refPos = meuHrp and meuHrp.Position or Vector3.new(-1769, -4, 375)

    local pastas = { Workspace:FindFirstChild("Vehicles"), Workspace:FindFirstChild("WorkspaceCom"), Workspace }
    for _, pasta in ipairs(pastas) do
        if pasta then
            for _, obj in ipairs(pasta:GetDescendants()) do
                if obj:IsA("Model") then
                    local nomeUpper = obj.Name:upper()
                    local temAssento = obj:FindFirstChildWhichIsA("VehicleSeat", true) or obj:FindFirstChildWhichIsA("Seat", true)
                    if temAssento and (nomeUpper:find("PIRATE") or nomeUpper:find("BOAT") or nomeUpper:find(LocalPlayer.Name:upper())) then
                        local pivotPos = obj:GetPivot().Position
                        local dist = (pivotPos - refPos).Magnitude
                        if dist < melhorDistancia then
                            melhorDistancia = dist
                            melhorModelo = obj
                        end
                    end
                end
            end
        end
    end

    return melhorModelo
end

local function obterFilaAlvosBoatTroll()
    local fila = {}
    if alvoBoatTrollSelecionado == boatTrollModoTodos then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then
                table.insert(fila, p)
            end
        end
    else
        local escolhido = Players:FindFirstChild(alvoBoatTrollSelecionado)
        if escolhido and escolhido ~= LocalPlayer then
            table.insert(fila, escolhido)
        end
    end
    return fila
end

UI.Toggle(Tabs.Troll, {
    Name = "Boat Troll",
    Description = "Vai para (-1769, -4, 375), spawna o barco e passa rápido girando 360°",
    CurrentValue = false,
    Callback = function(ativo)
        if not ativo then
            pararBoatTroll(false)
            return
        end

        pararBoatTroll(true)
        boatTrollAtivo = true
        Notify("Boat Troll", "Iniciando...", 2)

        boatTrollTask = task.spawn(function()
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then
                Notify("Boat Troll", "Personagem não encontrado.", 3)
                boatTrollAtivo = false
                return
            end

            -- 1. Vai para X: -1769 | Y: -4 | Z: 375
            hrp.CFrame = CFrame.new(-1769, -4, 375)
            task.wait(0.25)

            -- 2. Executa os remotes de seleção e spawn do PirateFree
            pcall(function()
                ReplicatedStorage.Remotes.TelemetryClientInteraction:FireServer("uiInteraction", {
                    buttonName = "VehicleHudButton",
                    inVehicle = false
                })
            end)
            task.wait(0.15)

            pcall(function()
                ReplicatedStorage.Remotes.TelemetryClientInteraction:FireServer("filterClick", {
                    name = "PirateFree",
                    itemType = "Vehicles",
                    filter = "Boat"
                })
            end)
            task.wait(0.15)

            pcall(function()
                ReplicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer("PickingBoat", "PirateFree", "Boat")
            end)
            task.wait(0.2)

            pcall(function()
                ReplicatedStorage.Remotes.ClientProfiling.SendData:FireServer({
                    avgCPURenderTime = 0.017,
                    identifier = "MainVehicleMenu",
                    avgGPURenderTime = 0.0155,
                    avgFrameTime = 0.033,
                    memoryStability = {
                        min = 1625.8125,
                        p1Low = 1625.8125,
                        mean = 1633.8012,
                        max = 1643.832,
                        stdDev = 6.2916,
                        p01Low = 1625.8125
                    },
                    duration = 8.9202,
                    avgTotalMemory = 1633.8012,
                    frameTimeStability = {
                        min = 0.0169,
                        p1Low = 0.0169,
                        mean = 0.033,
                        max = 0.084,
                        stdDev = 0.02,
                        p01Low = 0.0169
                    }
                })
            end)

            -- Aguarda o barco spawnar
            local barco = nil
            local tSpawn = os.clock()
            repeat
                task.wait(0.2)
                barco = encontrarMeuBarco()
            until barco or (os.clock() - tSpawn) > 5

            local anguloAtual = 0

            while boatTrollAtivo do
                local fila = obterFilaAlvosBoatTroll()
                if #fila == 0 then
                    task.wait(0.15)
                    continue
                end

                for _, alvo in ipairs(fila) do
                    if not boatTrollAtivo then break end
                    if alvo and alvo.Parent and alvo ~= LocalPlayer then
                        local charAlvo = alvo.Character
                        local hrpAlvo = charAlvo and charAlvo:FindFirstChild("HumanoidRootPart")
                        local humAlvo = charAlvo and charAlvo:FindFirstChildOfClass("Humanoid")

                        if hrpAlvo and humAlvo and humAlvo.Health > 0 then
                            local tPasso = os.clock()
                            -- Passagem rápida por cada alvo com rotação apenas no eixo Y (lados)
                            while boatTrollAtivo and (os.clock() - tPasso) < 0.14 do
                                local charAtual = alvo.Character
                                local hrpAtual = charAtual and charAtual:FindFirstChild("HumanoidRootPart")
                                if not hrpAtual then break end

                                anguloAtual = (anguloAtual + VELOCIDADE_GIRO_BOAT * 0.03) % (math.pi * 2)
                                local giroHorizontal = CFrame.Angles(0, anguloAtual, 0)
                                local posAlvo = hrpAtual.Position

                                if barco and barco.Parent then
                                    for _, p in ipairs(barco:GetDescendants()) do
                                        if p:IsA("BasePart") then
                                            p.AssemblyLinearVelocity = Vector3.zero
                                            p.AssemblyAngularVelocity = Vector3.zero
                                        end
                                    end
                                    barco:PivotTo(CFrame.new(posAlvo) * giroHorizontal)
                                end

                                char = LocalPlayer.Character
                                hrp = char and char:FindFirstChild("HumanoidRootPart")
                                if hrp then
                                    hrp.AssemblyLinearVelocity = Vector3.zero
                                    hrp.AssemblyAngularVelocity = Vector3.zero
                                    hrp.CFrame = CFrame.new(posAlvo) * giroHorizontal
                                end

                                task.wait(0.03)
                            end
                        end
                    end
                end

                task.wait(0.02)
            end

            boatTrollAtivo = false
        end)
    end
})

--------------------------------------------------------------------------------
-- BOMB LAG (TOGGLE + SLIDER ATE 3500 BOMBAS/SEGUNDO)
--------------------------------------------------------------------------------
UI.InfoBlock(Tabs.Troll, {
    Title = "Bomb Lag",
    Description = "TP (-139, -28, 242) e dispara os remotes conforme o slider",
    Icon = "14436167217"
})

local POSICAO_BOMB_LAG = Vector3.new(-139, -28, 242)
local ALVO_BOMB_LAG = "NeymarJr_1087"
local MIN_BOMBAS_LAG = 1
local MAX_BOMBAS_LAG = 3500

local bombasPorSegundoLag = 3
local bombLagAtivo = false
local bombLagLoopTask = nil

local function teleportarBombLag(pos)
    local char = LocalPlayer.Character
    local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso"))
    if not root then return end

    pcall(function()
        if char and char:IsA("Model") and char.PrimaryPart then
            char:PivotTo(CFrame.new(pos))
        else
            root.CFrame = CFrame.new(pos)
        end
    end)
end

local function acharRemoteBcc7BombLag(nomeAlvo)
    local pastaAlvo = Workspace:FindFirstChild(nomeAlvo)
    if pastaAlvo then
        local bomb = pastaAlvo:FindFirstChild("Bomb", true)
        if bomb then
            local bcc7 = bomb:FindFirstChild("BCC7", true)
            if bcc7 then
                return bcc7
            end
        end
    end

    for _, desc in ipairs(Workspace:GetDescendants()) do
        if desc.Name == "BCC7" and desc.Parent and desc.Parent.Name == "Bomb" then
            return desc
        end
    end

    return nil
end

local function dispararUmaVezBombLag(reFolder, bcc7Cached)
    local clearTool = reFolder and reFolder:FindFirstChild("1Clea1rTool1s")
    if clearTool and clearTool:IsA("RemoteEvent") then
        pcall(function()
            clearTool:FireServer("TurnOnGreenCheckMark", "Bomb")
        end)
    end

    local bcc7 = bcc7Cached
    if not bcc7 or not bcc7.Parent then
        bcc7 = acharRemoteBcc7BombLag(ALVO_BOMB_LAG)
    end
    if bcc7 and bcc7:IsA("RemoteEvent") then
        pcall(function()
            bcc7:FireServer("BombOnGround")
        end)
    end

    local blowServer = reFolder and reFolder:FindFirstChild("1Blo1wBomb1sServe1r")
    if blowServer and blowServer:IsA("RemoteEvent") then
        pcall(function()
            blowServer:FireServer("Bomb" .. ALVO_BOMB_LAG)
        end)
    end
end

local function executarCicloBombLag(quantidade)
    local reFolder = ReplicatedStorage:FindFirstChild("RE")
    if not reFolder then return end

    teleportarBombLag(POSICAO_BOMB_LAG)
    local bcc7 = acharRemoteBcc7BombLag(ALVO_BOMB_LAG)

    local total = math.clamp(math.floor(tonumber(quantidade) or MIN_BOMBAS_LAG), MIN_BOMBAS_LAG, MAX_BOMBAS_LAG)
    local lote = 50

    for i = 1, total do
        if not bombLagAtivo then break end
        dispararUmaVezBombLag(reFolder, bcc7)
        if i % lote == 0 then
            task.wait()
        end
    end
end

UI.Slider(Tabs.Troll, {
    Name = "Bomb Lag (Bombas/seg)",
    Min = MIN_BOMBAS_LAG,
    Max = MAX_BOMBAS_LAG,
    CurrentValue = bombasPorSegundoLag,
    Suffix = "/s",
    Callback = function(v)
        bombasPorSegundoLag = math.clamp(math.floor(tonumber(v) or MIN_BOMBAS_LAG), MIN_BOMBAS_LAG, MAX_BOMBAS_LAG)
    end
})

UI.Toggle(Tabs.Troll, {
    Name = "Bomb Lag",
    CurrentValue = false,
    Callback = function(ativo)
        bombLagAtivo = ativo == true

        if not bombLagAtivo then
            if bombLagLoopTask then
                pcall(function() task.cancel(bombLagLoopTask) end)
                bombLagLoopTask = nil
            end
            Notify("Bomb Lag", "Desativado.", 2)
            return
        end

        Notify("Bomb Lag", "Ativado (" .. tostring(bombasPorSegundoLag) .. "/s).", 2)

        bombLagLoopTask = task.spawn(function()
            while bombLagAtivo do
                local inicio = os.clock()
                executarCicloBombLag(bombasPorSegundoLag)
                local decorrido = os.clock() - inicio
                local restante = 1 - decorrido
                if restante > 0 and bombLagAtivo then
                    task.wait(restante)
                else
                    task.wait()
                end
            end
            bombLagLoopTask = nil
        end)
    end
})

--------------------------------------------------------------------------------
-- ABA BIOS
--------------------------------------------------------------------------------
local bioTab = Tabs.Bio or Tabs.Player

local RPNameText = nil
local function atualizarBioRemote()
    local RE = ReplicatedStorage:FindFirstChild("RE")
    RPNameText = RE and RE:FindFirstChild("1RPNam1eTex1t")
end
atualizarBioRemote()

local function aplicarBio(texto, aviso)
    atualizarBioRemote()
    if RPNameText then
        pcall(function()
            RPNameText:FireServer("RolePlayBio", texto)
        end)
        if aviso then
            Notify("Bio", aviso, 2)
        end
    else
        Notify("Aviso", "Erro.", 2)
    end
end

UI.InfoBlock(bioTab, {
    Title = "Bios Personalizadas",
    Description = "Clique para aplicar uma bio automática",
    Icon = "128809752302807"
})

local biosAutomaticas = {
    { Nome = "Bio: Rd4X Admin", Texto = "Rd4X Admin" },
    { Nome = "Bio: Admin", Texto = "Admin" },
    { Nome = "Bio: Rd4X VIP", Texto = "Rd4X VIP" },
    { Nome = "Bio: Rd4X User", Texto = "Rd4X User" },
    { Nome = "Bio: $ Scripter $", Texto = "$ Scripter $" },
}

for _, item in ipairs(biosAutomaticas) do
    UI.Button(bioTab, {
        Name = item.Nome,
        Description = "Aplicar: " .. item.Texto,
        Callback = function()
            aplicarBio(item.Texto, "Bio aplicada: " .. item.Texto)
        end
    })
end

UI.InfoBlock(bioTab, {
    Title = "Bio Personalizada",
    Description = "Escreva o que quiser e aplique ou limpe",
    Icon = "7992557371"
})

local bioPersonalizadaTexto = ""

UI.Input(bioTab, {
    Name = "Escrever Bio",
    CurrentValue = "",
    PlaceholderText = "Digite sua bio aqui...",
    Callback = function(texto)
        bioPersonalizadaTexto = tostring(texto or "")
    end
})

UI.Button(bioTab, {
    Name = "Aplicar Bio Escrita",
    Description = "Define a bio com o texto digitado acima",
    Callback = function()
        if bioPersonalizadaTexto == "" then
            Notify("Aviso", "Digite algum texto primeiro!", 2)
            return
        end
        aplicarBio(bioPersonalizadaTexto, "Bio personalizada aplicada!")
    end
})

UI.Button(bioTab, {
    Name = "Limpar Bio",
    Description = "Remove a bio atual do personagem",
    Callback = function()
        aplicarBio("", "Bio removida.")
    end
})

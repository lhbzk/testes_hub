local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local SoundService = game:GetService("SoundService")
local Camera = Workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

--COMPATIBILIDADE BROOKHAVEN
local BROOKHAVEN_PLACE_ID = 4924922222
local BROOKHAVEN_UNIVERSE_ID = 1686885941

local jogoCompativel =
    game.PlaceId == BROOKHAVEN_PLACE_ID
    or game.GameId == BROOKHAVEN_UNIVERSE_ID

if not jogoCompativel then
    _G.RD4X_Incompativel = true -- Avisa o loader para não carregar as outras partes

    -- RD4X | Tela de incompatibilidade minimalista
    local incompatGui = Instance.new("ScreenGui")
    incompatGui.Name = "RD4X_Incompatible"
    incompatGui.IgnoreGuiInset = true
    incompatGui.ResetOnSpawn = false
    incompatGui.DisplayOrder = 999999

    local parentGui
    pcall(function()
        parentGui = (gethui and gethui()) or CoreGui
        incompatGui.Parent = parentGui
    end)

    if not incompatGui.Parent then
        incompatGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end

    local function criar(class, props, target)
        local obj = Instance.new(class)
        for k, v in pairs(props or {}) do
            obj[k] = v
        end
        obj.Parent = target
        return obj
    end

    local function animar(obj, tempo, props)
        local t = TweenService:Create(
            obj,
            TweenInfo.new(tempo, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            props
        )
        t:Play()
        return t
    end

    local FUNDO = Color3.fromRGB(13, 13, 17)
    local CARD = Color3.fromRGB(23, 23, 29)
    local BORDA = Color3.fromRGB(48, 46, 53)
    local TEXTO = Color3.fromRGB(238, 236, 239)
    local CINZA = Color3.fromRGB(151, 148, 157)
    local VINHO = Color3.fromRGB(126, 42, 61)

    local bg = criar("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = FUNDO,
        BackgroundTransparency = 1,
        BorderSizePixel = 0
    }, incompatGui)

    local card = criar("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.53),
        Size = UDim2.fromOffset(340, 250),
        BackgroundColor3 = CARD,
        BackgroundTransparency = 1,
        BorderSizePixel = 0
    }, bg)
    criar("UICorner", {CornerRadius = UDim.new(0, 13)}, card)
    criar("UIStroke", {
        Color = BORDA,
        Thickness = 1,
        Transparency = 0.15
    }, card)

    local logo = criar("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 25),
        Size = UDim2.fromOffset(48, 48),
        BackgroundTransparency = 1,
        Image = "rbxassetid://109276734890323",
        ScaleType = Enum.ScaleType.Crop
    }, card)
    criar("UICorner", {CornerRadius = UDim.new(1, 0)}, logo)

    criar("TextLabel", {
        Position = UDim2.new(0, 20, 0, 83),
        Size = UDim2.new(1, -40, 0, 25),
        BackgroundTransparency = 1,
        Text = "RD4X HUB",
        TextColor3 = TEXTO,
        TextSize = 17,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Center
    }, card)

    criar("Frame", {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 119),
        Size = UDim2.fromOffset(34, 2),
        BackgroundColor3 = VINHO,
        BorderSizePixel = 0
    }, card)

    criar("TextLabel", {
        Position = UDim2.new(0, 20, 0, 135),
        Size = UDim2.new(1, -40, 0, 22),
        BackgroundTransparency = 1,
        Text = "Jogo não suportado",
        TextColor3 = TEXTO,
        TextSize = 14,
        Font = Enum.Font.GothamSemibold,
        TextXAlignment = Enum.TextXAlignment.Center
    }, card)

    criar("TextLabel", {
        Position = UDim2.new(0, 27, 0, 163),
        Size = UDim2.new(1, -54, 0, 39),
        BackgroundTransparency = 1,
        Text = "O RD4X não suporta\nesta experiência",
        TextColor3 = CINZA,
        TextSize = 11,
        Font = Enum.Font.Gotham,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Center
    }, card)

    local button = criar("TextButton", {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 211),
        Size = UDim2.fromOffset(112, 27),
        BackgroundColor3 = Color3.fromRGB(37, 35, 41),
        BorderSizePixel = 0,
        Text = "Ok",
        TextColor3 = TEXTO,
        TextSize = 11,
        Font = Enum.Font.GothamSemibold,
        AutoButtonColor = false
    }, card)
    criar("UICorner", {CornerRadius = UDim.new(0, 7)}, button)
    criar("UIStroke", {
        Color = BORDA,
        Thickness = 1,
        Transparency = 0.25
    }, button)

    button.MouseEnter:Connect(function()
        animar(button, 0.15, {BackgroundColor3 = Color3.fromRGB(48, 44, 51)})
    end)
    button.MouseLeave:Connect(function()
        animar(button, 0.15, {BackgroundColor3 = Color3.fromRGB(37, 35, 41)})
    end)

    bg.BackgroundTransparency = 1
    card.Position = UDim2.fromScale(0.5, 0.55)

    animar(bg, 0.25, {BackgroundTransparency = 0})
    animar(card, 0.3, {
        BackgroundTransparency = 0,
        Position = UDim2.fromScale(0.5, 0.5)
    })

    local fechando = false
    local function fechar()
        if fechando then return end
        fechando = true
        animar(card, 0.2, {
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(0.5, 0.53)
        })
        animar(bg, 0.2, {BackgroundTransparency = 1})
        task.wait(0.23)
        if incompatGui.Parent then
            incompatGui:Destroy()
        end
    end

    button.MouseButton1Click:Connect(fechar)

    return
end

-- PARENT DA INTERFACE | COMPATIBILIDADE COM EXECUTORES
local function DefinirParentGui(gui)
    local pais = {}

    if type(gethui) == "function" then
        local sucesso, hui = pcall(gethui)
        if sucesso and hui then
            table.insert(pais, hui)
        end
    end

    table.insert(pais, CoreGui)
    table.insert(pais, LocalPlayer:WaitForChild("PlayerGui"))

    for _, parent in ipairs(pais) do
        local sucesso = pcall(function()
            gui.Parent = parent
        end)

        if sucesso and gui.Parent == parent then
            return parent
        end
    end

    error("[RD4X] Não foi possível definir o parent da interface")
end

local MEU_ID_CREATOR = 4200878493
local API_URL = "https://utfmsursyd.apps.bot-hosting.cloud"
_G.RD4X_API_URL = API_URL
_G.RD4X_CREATOR_ID = MEU_ID_CREATOR
_G.RD4X_Plano = _G.RD4X_Plano or "FREE"

local function fazerHttpGlobal(opcoes)
    local reqFn = (syn and syn.request)
        or (http and http.request)
        or http_request
        or request

    if reqFn then
        local ok, resp = pcall(reqFn, opcoes)
        if ok and resp then
            return true, resp.Body, resp.StatusCode
        end
        return false, nil, nil
    end

    if opcoes.Method == "GET" then
        local ok, body = pcall(function()
            return game:HttpGet(opcoes.Url)
        end)
        if ok and body then
            return true, body, 200
        end
    end

    return false, nil, nil
end

local function obterHWID()
    local funcoes = {
        gethwid,
        get_hwid,
        syn and syn.get_hwid
    }

    for _, fn in ipairs(funcoes) do
        if type(fn) == "function" then
            local ok, res = pcall(function()
                return fn()
            end)
            if ok and res ~= nil then
                local hwidStr = type(res) == "table" and HttpService:JSONEncode(res) or tostring(res)
                hwidStr = hwidStr:gsub("^%s+", ""):gsub("%s+$", "")
                if hwidStr ~= "" then
                    return hwidStr
                end
            end
        end
    end

    local clientId = ""
    pcall(function()
        clientId = tostring(game:GetService("RbxAnalyticsService"):GetClientId())
    end)

    return "HWID_FALLBACK_" .. tostring(LocalPlayer.UserId) .. "_" .. clientId
end

local HWID_ATUAL = obterHWID()
_G.RD4X_HWID = HWID_ATUAL

local function normalizarPlano(valor)
    local p = tostring(valor or ""):upper():gsub("%s+", "")
    if p == "VIP" or p == "PREMIUM" or p == "FREE" or p == "BOOSTER" then
        return p
    end
    return nil
end

local function gerarNonceCliente()
    local ok, nonce = pcall(function()
        return HttpService:GenerateGUID(false)
    end)
    if ok and type(nonce) == "string" and nonce ~= "" then
        return nonce:gsub("%-", "")
    end
    return tostring(math.floor(os.clock() * 1000000)) .. tostring(math.random(100000, 999999))
end

local function limparSessaoCliente()
    _G.RD4X_SessionToken = nil
    _G.RD4X_SessaoRenovarEm = 0
    _G.RD4X_SessaoValida = false
end

local function VerificarWhitelist()
    _G.RD4X_Manutencao = false
    _G.RD4X_Blacklisted = false

    local hwidAtual = obterHWID()
    _G.RD4X_HWID = hwidAtual

    limparSessaoCliente()

    local nonce = gerarNonceCliente()
    local userId = tostring(LocalPlayer.UserId)
    local nick = tostring(LocalPlayer.Name)

    local sucesso, resposta = pcall(function()
        local payload = {
            nick = nick,
            userId = userId,
            hwid = tostring(hwidAtual),
            nonce = nonce
        }

        local ok, body, status = fazerHttpGlobal({
            Url = API_URL .. "/api/v2/whitelist",
            Method = "POST",
            Headers = {
                ["Accept"] = "application/json",
                ["Content-Type"] = "application/json",
                ["x-roblox-userid"] = userId,
                ["x-roblox-nick"] = nick,
                ["x-hwid"] = tostring(hwidAtual),
                ["x-client-nonce"] = nonce
            },
            Body = HttpService:JSONEncode(payload)
        })

        if not ok or not body or body == "" then
            return nil
        end
        if status and (status < 200 or status >= 300) then
            return nil
        end

        return HttpService:JSONDecode(body)
    end)

    if sucesso and type(resposta) == "table" then
        -- Guarda os estados especiais retornados pela API antes da validação de acesso.
        _G.RD4X_Manutencao = resposta.maintenance == true
        _G.RD4X_Blacklisted = resposta.blacklisted == true

        local respostaUserId = tostring(resposta.userId or "")
        local respostaHwid = tostring(resposta.hwid or "")
        local respostaNonce = tostring(resposta.nonce or "")
        local respostaTs = tonumber(resposta.ts)
        local assinatura = tostring(resposta.sig or "")
        local token = tostring(resposta.sessionToken or "")

        -- Confere identidade, nonce, formato e frescor da resposta.
        -- O HMAC da resposta não é validado localmente: o segredo não pode
        -- ser distribuído no cliente. O servidor valida o sessionToken nas rotas protegidas.
        local agoraMs = DateTime.now().UnixTimestampMillis
        local respostaRecente = respostaTs ~= nil and math.abs(agoraMs - respostaTs) <= 300000
        local assinaturaBemFormada = #assinatura == 64 and assinatura:match("^[A-Fa-f0-9]+$") ~= nil
        local tokenBemFormado = #token <= 4096 and token:match("^[A-Za-z0-9_-]+%.[A-Fa-f0-9]+$") ~= nil

        local respostaValida =
            resposta.success == true
            and resposta.whitelisted == true
            and respostaUserId == userId
            and respostaHwid == tostring(hwidAtual)
            and respostaNonce == nonce
            and respostaRecente
            and assinaturaBemFormada
            and tokenBemFormado

        if respostaValida then
            local planoDetectado = normalizarPlano(
                resposta.plan or resposta.tier or resposta.plano or resposta.role
            ) or "VIP"

            _G.RD4X_SessionToken = token
            _G.RD4X_SessaoRenovarEm = os.clock() + (10 * 60)
            _G.RD4X_SessaoValida = true
            _G.RD4X_Plano = planoDetectado

            if _G.RD4X_SetPlano then
                _G.RD4X_SetPlano(planoDetectado)
            end
            return true
        end
    end

    limparSessaoCliente()
    _G.RD4X_Plano = "FREE"
    if _G.RD4X_SetPlano then
        _G.RD4X_SetPlano("FREE")
    end
    return false
end

local UsuarioAutorizado = VerificarWhitelist()
_G.RD4X_Autorizado = UsuarioAutorizado

local execucaoRegistrada = false

local function RegistrarExecucao()
    local sessionToken = tostring(_G.RD4X_SessionToken or "")
    if execucaoRegistrada or not _G.RD4X_Autorizado or sessionToken == "" then
        return false
    end

    local ok, _, status = fazerHttpGlobal({
        Url = API_URL .. "/api/v2/execucoes",
        Method = "POST",
        Headers = {
            ["Content-Type"] = "application/json",
            ["x-session-token"] = sessionToken
        },
        Body = HttpService:JSONEncode({
            jogo = "Brookhaven",
            placeId = game.PlaceId
        })
    })

    local registrado = ok and (not status or (status >= 200 and status < 300))
    if registrado then
        execucaoRegistrada = true
    end
    return registrado
end

if UsuarioAutorizado then
    task.spawn(RegistrarExecucao)
end

local function EnviarComandoRemoto(alvoPlayerOrNick, action, params)
    local targetUserId = nil
    local targetNick = nil

    if typeof(alvoPlayerOrNick) == "Instance" and alvoPlayerOrNick:IsA("Player") then
        targetUserId = alvoPlayerOrNick.UserId
        targetNick = alvoPlayerOrNick.Name
    elseif type(alvoPlayerOrNick) == "string" and alvoPlayerOrNick ~= "" then
        targetNick = alvoPlayerOrNick
        local plr = Players:FindFirstChild(alvoPlayerOrNick)
        if plr then
            targetUserId = plr.UserId
        end
    end

    if not targetUserId and not targetNick then
        return false
    end

    local sessionToken = tostring(_G.RD4X_SessionToken or "")
    if sessionToken == "" then
        return false
    end

    local payload = {
        targetUserId = targetUserId,
        targetNick = targetNick,
        action = tostring(action or ""),
        params = params or {}
    }

    local ok, _, status = fazerHttpGlobal({
        Url = API_URL .. "/api/v2/commands",
        Method = "POST",
        Headers = {
            ["Content-Type"] = "application/json",
            ["x-session-token"] = sessionToken
        },
        Body = HttpService:JSONEncode(payload)
    })

    return ok and (not status or (status >= 200 and status < 300))
end
_G.RD4X_EnviarComando = EnviarComandoRemoto

local TabFrames = {}
local TabButtons = {}
local TabIcons = {}
_G.RD4X_TabIcons = TabIcons
_G.RD4X_AbaAtual = _G.RD4X_AbaAtual or "Informações"
_G.RD4X_AbaAtualIcon = _G.RD4X_AbaAtualIcon or "10941503192"

_G.RD4X_NotifAtivas       = true
_G.RD4X_SomAtivo          = true
_G.RD4X_Loading_Completo  = false
_G.RD4X_BolhasAtivas      = false
_G.RD4X_BordaPulsando     = false

local COR_FUNDO      = Color3.fromRGB(13, 13, 17)
local COR_SIDEBAR    = Color3.fromRGB(18, 18, 22)
local COR_SECUNDARIA = Color3.fromRGB(23, 23, 29)
local COR_TEXTO      = Color3.fromRGB(238, 236, 239)
local COR_TEXTO_CINZA= Color3.fromRGB(151, 148, 157)
local COR_VERDE      = Color3.fromRGB(46, 204, 113)
local COR_BORDA      = Color3.fromRGB(48, 46, 53)
local COR_VERMELHO   = Color3.fromRGB(126, 42, 61)
local TRANSP_FUNDO       = 0
local TRANSP_SIDEBAR     = 0
local TRANSP_CARDS       = 0
local TRANSP_INPUT       = 0
local TRANSP_BOTAO_VERDE = 0

_G.RD4X_COR_FUNDO = COR_FUNDO
_G.RD4X_COR_SIDEBAR = COR_SIDEBAR
_G.RD4X_COR_SECUNDARIA = COR_SECUNDARIA
_G.RD4X_COR_TEXTO = COR_TEXTO
_G.RD4X_COR_TEXTO_CINZA = COR_TEXTO_CINZA
_G.RD4X_COR_VERDE = COR_VERDE
_G.RD4X_COR_BORDA = COR_BORDA
_G.RD4X_COR_VERMELHO = COR_VERMELHO
_G.RD4X_TRANSP_FUNDO = TRANSP_FUNDO
_G.RD4X_TRANSP_SIDEBAR = TRANSP_SIDEBAR
_G.RD4X_TRANSP_CARDS = TRANSP_CARDS
_G.RD4X_TRANSP_INPUT = TRANSP_INPUT
_G.RD4X_TRANSP_BOTAO_VERDE = TRANSP_BOTAO_VERDE

_G.RD4X_SessionId = (_G.RD4X_SessionId or 0) + 1
local sessaoAtual = _G.RD4X_SessionId

local nomesAntigos = {
    "Rd4XHubOficial",
    "RD4X_Loading",
    "RD4X_LoadingPreview",
    "RD4X_Incompatible"
}

local locaisBusca = { CoreGui }

if type(gethui) == "function" then
    local ok, hui = pcall(gethui)
    if ok and hui then
        table.insert(locaisBusca, hui)
    end
end

local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
if playerGui then
    table.insert(locaisBusca, playerGui)
end

for _, localAlvo in ipairs(locaisBusca) do
    for _, nomeGui in ipairs(nomesAntigos) do
        local guiAntiga = localAlvo:FindFirstChild(nomeGui)
        if guiAntiga then
            pcall(function()
                guiAntiga:Destroy()
            end)
        end
    end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Rd4XHubOficial"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999
ScreenGui.IgnoreGuiInset = true

DefinirParentGui(ScreenGui)

_G.RD4X_ScreenGui = ScreenGui

--Botão flutuante

local BotaoFlutuante = Instance.new("ImageButton", ScreenGui)
BotaoFlutuante.Name = "BotaoFlutuanteRD4X"
BotaoFlutuante.Size = UDim2.new(0, 46, 0, 46)
BotaoFlutuante.Position = UDim2.new(0, 20, 0.5, -23)
BotaoFlutuante.BackgroundColor3 = COR_SECUNDARIA
BotaoFlutuante.BackgroundTransparency = 0.15
BotaoFlutuante.BorderSizePixel = 0
BotaoFlutuante.Image = "rbxassetid://109276734890323"
BotaoFlutuante.AutoButtonColor = false
BotaoFlutuante.Visible = false
BotaoFlutuante.ZIndex = 1000

local cBF = Instance.new("UICorner", BotaoFlutuante)
cBF.CornerRadius = UDim.new(1, 0)

local sBF = Instance.new("UIStroke", BotaoFlutuante)
sBF.Color = COR_VERMELHO
sBF.Thickness = 1.5

local pulsando = true
local tamanhoNormal = UDim2.new(0, 46, 0, 46)
local tamanhoPulsado = UDim2.new(0, 54, 0, 54)

task.spawn(function()
    while pulsando and BotaoFlutuante.Parent do
        TweenService:Create(BotaoFlutuante, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Size = tamanhoPulsado,
            Position = BotaoFlutuante.Position - UDim2.new(0, 4, 0, 4)
        }):Play()
        TweenService:Create(sBF, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Transparency = 0,
            Thickness = 2.5
        }):Play()
        task.wait(0.6)
        TweenService:Create(BotaoFlutuante, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Size = tamanhoNormal,
            Position = BotaoFlutuante.Position + UDim2.new(0, 4, 0, 4)
        }):Play()
        TweenService:Create(sBF, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Transparency = 0.5,
            Thickness = 1.5
        }):Play()
        task.wait(0.6)
    end
end)

BotaoFlutuante.MouseEnter:Connect(function() pulsando = false end)

local bfDragging, bfDragStart, bfStartPos
BotaoFlutuante.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        bfDragging = true
        bfDragStart = input.Position
        bfStartPos = BotaoFlutuante.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then bfDragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if bfDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - bfDragStart
        BotaoFlutuante.Position = UDim2.new(bfStartPos.X.Scale, bfStartPos.X.Offset + delta.X, bfStartPos.Y.Scale, bfStartPos.Y.Offset + delta.Y)
    end
end)

BotaoFlutuante.MouseEnter:Connect(function()
    TweenService:Create(BotaoFlutuante, TweenInfo.new(0.15), {BackgroundTransparency = 0, Size = UDim2.new(0, 50, 0, 50), Position = BotaoFlutuante.Position - UDim2.new(0, 2, 0, 2)}):Play()
end)
BotaoFlutuante.MouseLeave:Connect(function()
    TweenService:Create(BotaoFlutuante, TweenInfo.new(0.15), {BackgroundTransparency = 0, Size = UDim2.new(0, 46, 0, 46)}):Play()
end)

-- Janela Principal

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 560, 0, 400)
MainFrame.Position = UDim2.new(0.5, -280, 0.5, -200)
MainFrame.BackgroundColor3 = COR_FUNDO
MainFrame.BackgroundTransparency = TRANSP_FUNDO
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.ZIndex = 1
MainFrame.Visible = false
_G.RD4X_MainFrame = MainFrame
local cMain = Instance.new("UICorner", MainFrame)
cMain.CornerRadius = UDim.new(0, 10)
-- ============================================================================
-- AJUSTE DE TAMANHO DA INTERFACE (MÁXIMO 100% DA TELA)
-- ============================================================================
local TAMANHO_BASE_X = 560
local TAMANHO_BASE_Y = 400
local EscalaInterface = Instance.new("UIScale")
EscalaInterface.Name = "RD4X_InterfaceScale"
EscalaInterface.Scale = 1
EscalaInterface.Parent = MainFrame
_G.RD4X_InterfaceScale = EscalaInterface

local function calcularEscalaMaxima(escalaDesejada)
    local cam = Workspace.CurrentCamera or Camera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)

    local maxEscalaX = vp.X / math.max(TAMANHO_BASE_X, 1)
    local maxEscalaY = vp.Y / math.max(TAMANHO_BASE_Y, 1)
    local limite100Porcento = math.min(maxEscalaX, maxEscalaY, 1)

    local desejada = tonumber(escalaDesejada) or 1
    return math.clamp(desejada, 0.35, limite100Porcento)
end

local function aplicarTamanhoInterface(escalaDesejada)
    local escalaFinal = calcularEscalaMaxima(escalaDesejada)
    _G.RD4X_EscalaInterface = escalaFinal

    -- Mantém MainFrame sempre centralizado e com tamanho base estável para o UIScale
    MainFrame.Size = UDim2.fromOffset(TAMANHO_BASE_X, TAMANHO_BASE_Y)
    MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    MainFrame.Position = UDim2.fromScale(0.5, 0.5)

    if isMinimized then
        MainFrame.Size = UDim2.fromOffset(TAMANHO_BASE_X, alturaMinimizada)
    end

    EscalaInterface.Scale = escalaFinal
    return escalaFinal
end
_G.RD4X_SetEscalaInterface = aplicarTamanhoInterface

-- Reaplica automaticamente se a resolução/orientação da tela mudar (ex: girar celular)
do
    local camAtual = Workspace.CurrentCamera or Camera
    if camAtual then
        camAtual:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            aplicarTamanhoInterface(_G.RD4X_EscalaInterface or 1)
        end)
    end
end


-- TELA DE CARREGAMENTO | RD4X minimalista
local player = Players.LocalPlayer

pcall(function()
    local parentAntigo = gethui and gethui() or CoreGui
    local antiga = parentAntigo:FindFirstChild("RD4X_LoadingPreview")
    if antiga then antiga:Destroy() end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "RD4X_LoadingPreview"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 999999

DefinirParentGui(gui)

local function create(class, props, parentObject)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do
        obj[k] = v
    end
    obj.Parent = parentObject
    return obj
end

local function tween(obj, tempo, props)
    local t = TweenService:Create(
        obj,
        TweenInfo.new(tempo, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        props
    )
    t:Play()
    return t
end

local FUNDO = Color3.fromRGB(13, 13, 17)
local CARD = Color3.fromRGB(23, 23, 29)
local BORDA = Color3.fromRGB(48, 46, 53)
local TEXTO = Color3.fromRGB(238, 236, 239)
local CINZA = Color3.fromRGB(151, 148, 157)
local VINHO = Color3.fromRGB(126, 42, 61)

local bg = create("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = FUNDO,
    BorderSizePixel = 0
}, gui)

local content = create("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.48),
    Size = UDim2.fromOffset(350, 290),
    BackgroundColor3 = CARD,
    BorderSizePixel = 0
}, bg)
create("UICorner", {CornerRadius = UDim.new(0, 14)}, content)
create("UIStroke", {
    Color = BORDA,
    Thickness = 1,
    Transparency = 0.15
}, content)

local logo = create("ImageLabel", {
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 27),
    Size = UDim2.fromOffset(58, 58),
    BackgroundTransparency = 1,
    Image = "rbxassetid://109276734890323",
    ScaleType = Enum.ScaleType.Crop
}, content)
create("UICorner", {CornerRadius = UDim.new(1, 0)}, logo)

create("TextLabel", {
    Position = UDim2.new(0, 20, 0, 96),
    Size = UDim2.new(1, -40, 0, 27),
    BackgroundTransparency = 1,
    Text = "RD4X HUB",
    TextColor3 = TEXTO,
    TextSize = 19,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Center
}, content)

create("TextLabel", {
    Position = UDim2.new(0, 20, 0, 124),
    Size = UDim2.new(1, -40, 0, 18),
    BackgroundTransparency = 1,
    Text = "BROOKHAVEN 🏡 RP  •  BETA",
    TextColor3 = CINZA,
    TextSize = 10,
    Font = Enum.Font.GothamMedium,
    TextXAlignment = Enum.TextXAlignment.Center
}, content)

local status = create("TextLabel", {
    Position = UDim2.new(0, 25, 0, 174),
    Size = UDim2.new(1, -50, 0, 20),
    BackgroundTransparency = 1,
    Text = "Inicializando script...",
    TextColor3 = CINZA,
    TextSize = 11,
    Font = Enum.Font.Gotham,
    TextXAlignment = Enum.TextXAlignment.Left
}, content)

local percentage = create("TextLabel", {
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -25, 0, 174),
    Size = UDim2.fromOffset(45, 20),
    BackgroundTransparency = 1,
    Text = "0%",
    TextColor3 = TEXTO,
    TextSize = 10,
    Font = Enum.Font.GothamSemibold,
    TextXAlignment = Enum.TextXAlignment.Right
}, content)

local barBackground = create("Frame", {
    Position = UDim2.new(0, 25, 0, 203),
    Size = UDim2.new(1, -50, 0, 4),
    BackgroundColor3 = BORDA,
    BorderSizePixel = 0
}, content)
create("UICorner", {CornerRadius = UDim.new(1, 0)}, barBackground)

local bar = create("Frame", {
    Size = UDim2.fromScale(0, 1),
    BackgroundColor3 = VINHO,
    BorderSizePixel = 0
}, barBackground)
create("UICorner", {CornerRadius = UDim.new(1, 0)}, bar)

create("TextLabel", {
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 1, -13),
    Size = UDim2.new(1, -30, 0, 16),
    BackgroundTransparency = 1,
    Text = "By nxz7 • RD4X Team",
    TextColor3 = Color3.fromRGB(103, 100, 108),
    TextSize = 9,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Center
}, content)

bg.BackgroundTransparency = 1
content.BackgroundTransparency = 1
content.Position = UDim2.fromScale(0.5, 0.51)
tween(bg, 0.25, {BackgroundTransparency = 0})
tween(content, 0.3, {
    BackgroundTransparency = 0,
    Position = UDim2.fromScale(0.5, 0.48)
})

local TEMPO_CARREGAMENTO = 8.2
local inicioCarregamento = os.clock()

local stages = {
    {0, "Inicializando script..."},
    {2, "Carregando funções..."},
    {4, "Preparando Interface..."},
    {6, "Finalizando checagem..."},
    {8.2, "Pronto!"}
}

task.spawn(function()
    while gui.Parent do
        local progresso = math.clamp(
            (os.clock() - inicioCarregamento) / TEMPO_CARREGAMENTO,
            0,
            1
        )
        bar.Size = UDim2.fromScale(progresso, 1)
        percentage.Text = math.floor(progresso * 100) .. "%"
        if progresso >= 1 then break end
        task.wait(0.03)
    end
end)

for _, stage in ipairs(stages) do
    local restante = stage[1] - (os.clock() - inicioCarregamento)
    if restante > 0 then task.wait(restante) end
    if not gui.Parent then return end
    status.Text = stage[2]
end

percentage.Text = "100%"
bar.Size = UDim2.fromScale(1, 1)

local enter = create("TextButton", {
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 232),
    Size = UDim2.fromOffset(132, 31),
    BackgroundColor3 = Color3.fromRGB(37, 35, 41),
    BorderSizePixel = 0,
    Text = "Abrir script",
    TextColor3 = TEXTO,
    TextSize = 11,
    Font = Enum.Font.GothamSemibold,
    AutoButtonColor = false
}, content)
create("UICorner", {CornerRadius = UDim.new(0, 7)}, enter)
create("UIStroke", {
    Color = BORDA,
    Thickness = 1,
    Transparency = 0.2
}, enter)

enter.MouseEnter:Connect(function()
    tween(enter, 0.15, {BackgroundColor3 = Color3.fromRGB(49, 45, 53)})
end)
enter.MouseLeave:Connect(function()
    tween(enter, 0.15, {BackgroundColor3 = Color3.fromRGB(37, 35, 41)})
end)

local abrindo = false
enter.MouseButton1Click:Connect(function()
    if abrindo then return end
    abrindo = true

    tween(content, 0.22, {
        BackgroundTransparency = 1,
        Position = UDim2.fromScale(0.5, 0.51)
    })
    tween(bg, 0.22, {BackgroundTransparency = 1})
    task.wait(0.25)

    if gui.Parent then gui:Destroy() end

    MainFrame.Visible = true
    MainFrame.Size = UDim2.new(0, 0, 0, 0)
    MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    MainFrame.BackgroundTransparency = 1

    if _G.RD4X_AnimarHeader then
        task.delay(0.15, _G.RD4X_AnimarHeader)
    end

    tween(MainFrame, 0.5, {
        Size = UDim2.new(0, 560, 0, 400),
        Position = UDim2.new(0.5, -280, 0.5, -200),
        BackgroundTransparency = TRANSP_FUNDO
    })

    -- O aviso só aparece quando o launcher termina de fechar e o painel abre.
    task.delay(0.55, function()
        local notifyFn = _G.RD4X_Notify
        if type(notifyFn) == "function" and MainFrame and MainFrame.Parent then
            notifyFn("RD4X Hub", "Interface carregada", 4)
        end
    end)
end)

-- Bolhas
local BolhasContainer = Instance.new("Frame", MainFrame)
BolhasContainer.Name = "BolhasContainer"
BolhasContainer.Size = UDim2.new(1, 0, 1, 0)
BolhasContainer.BackgroundTransparency = 1
BolhasContainer.ClipsDescendants = true
BolhasContainer.ZIndex = 0
BolhasContainer.Active = false
_G.RD4X_BolhasContainer = BolhasContainer

local function criarBolha()
    if not _G.RD4X_BolhasAtivas or not BolhasContainer.Parent then return end
    local tam = math.random(6, 14)
    local bolha = Instance.new("Frame", BolhasContainer)
    bolha.Size = UDim2.new(0, tam, 0, tam)
    bolha.Position = UDim2.new(math.random() * 0.95, 0, 1, 10)
    local cores = {COR_VERMELHO, Color3.fromRGB(150, 0, 0), Color3.fromRGB(255, 100, 100)}
    bolha.BackgroundColor3 = cores[math.random(1, #cores)]
    bolha.BackgroundTransparency = math.random(15, 40) / 100
    bolha.BorderSizePixel = 0
    bolha.ZIndex = 0
    Instance.new("UICorner", bolha).CornerRadius = UDim.new(1, 0)

    local tween = TweenService:Create(bolha, TweenInfo.new(math.random(6, 12), Enum.EasingStyle.Linear), {
        Position = UDim2.new(0, bolha.Position.X.Scale * 560 + math.random(-60, 60), 0, -20),
        BackgroundTransparency = 1
    })
    tween:Play()
    tween.Completed:Connect(function() if bolha and bolha.Parent then bolha:Destroy() end end)
end
_G.RD4X_criarBolha = criarBolha

task.spawn(function()
    while _G.RD4X_BolhasAtivas and BolhasContainer.Parent do
        criarBolha()
        task.wait(math.random(8, 30) / 100)
    end
end)

-- header (desliza do canto + digitação letra por letra)
local Header = Instance.new("Frame", MainFrame)
Header.Size = UDim2.new(1, 0, 0, 38)
Header.BackgroundTransparency = 1
Header.ZIndex = 5

local IconHeader = Instance.new("ImageLabel", Header)
IconHeader.Size = UDim2.new(0, 24, 0, 24)
IconHeader.Position = UDim2.new(0, 10, 0, 7)
IconHeader.BackgroundTransparency = 1
IconHeader.Image = "rbxassetid://109276734890323"
IconHeader.ScaleType = Enum.ScaleType.Crop
IconHeader.ZIndex = 6
Instance.new("UICorner", IconHeader).CornerRadius = UDim.new(1, 0)

local TEXTO_TITULO_HEADER = "  Rd4X HUB > Brookhaven 🏡 RP < 'PT'"
local TEXTO_CREDITO_HEADER = "By nxz7"

local TitleHeader = Instance.new("TextLabel", Header)
TitleHeader.Size = UDim2.new(0, 260, 0, 38)
TitleHeader.Position = UDim2.new(0, 34, 0, 0)
TitleHeader.BackgroundTransparency = 1
TitleHeader.Text = TEXTO_TITULO_HEADER
TitleHeader.TextColor3 = COR_TEXTO
TitleHeader.TextSize = 11
TitleHeader.Font = Enum.Font.GothamBold
TitleHeader.TextXAlignment = Enum.TextXAlignment.Left
TitleHeader.MaxVisibleGraphemes = 0
TitleHeader.ZIndex = 6

local UserCredit = Instance.new("TextLabel", Header)
UserCredit.Size = UDim2.new(0, 80, 0, 38)
UserCredit.Position = UDim2.new(1, -242, 0, 0)
UserCredit.BackgroundTransparency = 1
UserCredit.Text = TEXTO_CREDITO_HEADER
UserCredit.TextColor3 = COR_VERMELHO
UserCredit.TextSize = 9
UserCredit.Font = Enum.Font.GothamBold
UserCredit.TextXAlignment = Enum.TextXAlignment.Right
UserCredit.MaxVisibleGraphemes = 0
UserCredit.ZIndex = 6

local PlanoBadge = Instance.new("Frame", Header)
PlanoBadge.Name = "PlanoBadgeHeader"
PlanoBadge.AnchorPoint = Vector2.new(1, 0.5)
PlanoBadge.Position = UDim2.new(1, -66, 0.5, 0)
PlanoBadge.Size = UDim2.new(0, 48, 0, 16)
PlanoBadge.BackgroundColor3 = COR_SECUNDARIA
PlanoBadge.BackgroundTransparency = 0
PlanoBadge.BorderSizePixel = 0
PlanoBadge.ZIndex = 7
Instance.new("UICorner", PlanoBadge).CornerRadius = UDim.new(0, 5)

local PlanoStroke = Instance.new("UIStroke", PlanoBadge)
PlanoStroke.Color = COR_BORDA
PlanoStroke.Thickness = 1
PlanoStroke.Transparency = 0.25

local PlanoLabel = Instance.new("TextLabel", PlanoBadge)
PlanoLabel.Size = UDim2.new(1, 0, 1, 0)
PlanoLabel.BackgroundTransparency = 1
PlanoLabel.Text = "FREE"
PlanoLabel.TextColor3 = COR_TEXTO_CINZA
PlanoLabel.TextSize = 9
PlanoLabel.Font = Enum.Font.GothamBold
PlanoLabel.ZIndex = 8

local function aplicarPlanoHeader(novoPlano)
    local p = normalizarPlano(novoPlano) or "FREE"
    _G.RD4X_Plano = p
    PlanoLabel.Text = p

    local largura = math.max(44, #p * 7 + 12)
    PlanoBadge.Size = UDim2.new(0, largura, 0, 16)

    if p == "VIP" then
        PlanoBadge.BackgroundColor3 = COR_VERMELHO
        PlanoBadge.BackgroundTransparency = 0.15
        PlanoStroke.Color = Color3.fromRGB(165, 58, 82)
        PlanoStroke.Transparency = 0.1
        PlanoLabel.TextColor3 = COR_TEXTO
    elseif p == "PREMIUM" then
        PlanoBadge.BackgroundColor3 = COR_SECUNDARIA
        PlanoBadge.BackgroundTransparency = 0
        PlanoStroke.Color = COR_VERMELHO
        PlanoStroke.Transparency = 0.35
        PlanoLabel.TextColor3 = Color3.fromRGB(224, 155, 170)
    else
        PlanoBadge.BackgroundColor3 = COR_SECUNDARIA
        PlanoBadge.BackgroundTransparency = 0
        PlanoStroke.Color = COR_BORDA
        PlanoStroke.Transparency = 0.25
        PlanoLabel.TextColor3 = COR_TEXTO_CINZA
    end
end

_G.RD4X_SetPlano = aplicarPlanoHeader
aplicarPlanoHeader(_G.RD4X_Plano or (UsuarioAutorizado and "PREMIUM" or "FREE"))

local MinimizeBtn = Instance.new("ImageButton", Header)
MinimizeBtn.Size = UDim2.new(0, 24, 0, 24)
MinimizeBtn.Position = UDim2.new(1, -56, 0.5, -12)
MinimizeBtn.BackgroundTransparency = 1
MinimizeBtn.Image = "rbxthumb://type=Asset&id=15396334032&w=150&h=150"
MinimizeBtn.ImageColor3 = COR_TEXTO_CINZA
MinimizeBtn.ZIndex = 6
MinimizeBtn.AutoButtonColor = false

MinimizeBtn.MouseEnter:Connect(function() TweenService:Create(MinimizeBtn, TweenInfo.new(0.15), {ImageColor3 = COR_TEXTO}):Play() end)
MinimizeBtn.MouseLeave:Connect(function() TweenService:Create(MinimizeBtn, TweenInfo.new(0.15), {ImageColor3 = COR_TEXTO_CINZA}):Play() end)

local CloseBtn = Instance.new("ImageButton", Header)
CloseBtn.Size = UDim2.new(0, 20, 0, 20)
CloseBtn.Position = UDim2.new(1, -30, 0.5, -10)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Image = "rbxthumb://type=Asset&id=96089977023576&w=150&h=150"
CloseBtn.ImageColor3 = COR_TEXTO_CINZA
CloseBtn.ZIndex = 6
CloseBtn.AutoButtonColor = false

CloseBtn.MouseEnter:Connect(function() TweenService:Create(CloseBtn, TweenInfo.new(0.15), {ImageColor3 = COR_VERMELHO}):Play() end)
CloseBtn.MouseLeave:Connect(function() TweenService:Create(CloseBtn, TweenInfo.new(0.15), {ImageColor3 = COR_TEXTO_CINZA}):Play() end)

local headerAnimToken = 0

local function digitarLabel(label, textoCompleto, delayInicial, intervaloLetra, token)
    task.spawn(function()
        if delayInicial and delayInicial > 0 then
            task.wait(delayInicial)
        end
        if headerAnimToken ~= token or not label or not label.Parent then return end

        label.Text = textoCompleto
        label.MaxVisibleGraphemes = 0

        local totalLetras = utf8.len(textoCompleto) or #textoCompleto
        for i = 1, totalLetras do
            if headerAnimToken ~= token or not label or not label.Parent then return end
            label.MaxVisibleGraphemes = i
            task.wait(intervaloLetra or 0.025)
        end
        label.MaxVisibleGraphemes = -1
    end)
end

local function animarHeaderEntrada()
    headerAnimToken = headerAnimToken + 1
    local tokenAtual = headerAnimToken

    local posIconFinal = UDim2.new(0, 10, 0, 7)
    local posTitleFinal = UDim2.new(0, 34, 0, 0)
    local posCreditFinal = UDim2.new(1, -242, 0, 0)
    local posBadgeFinal = UDim2.new(1, -66, 0.5, 0)
    local posMinFinal = UDim2.new(1, -56, 0.5, -12)
    local posCloseFinal = UDim2.new(1, -30, 0.5, -10)

    IconHeader.Position = UDim2.new(0, -30, 0, -14)
    TitleHeader.Position = UDim2.new(0, 14, 0, -14)
    UserCredit.Position = UDim2.new(1, -242, 0, -16)
    PlanoBadge.Position = UDim2.new(1, -40, 0.5, -16)
    MinimizeBtn.Position = UDim2.new(1, -30, 0.5, -24)
    CloseBtn.Position = UDim2.new(1, 10, 0.5, -22)

    TitleHeader.MaxVisibleGraphemes = 0
    UserCredit.MaxVisibleGraphemes = 0

    local tweenSlide = TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    TweenService:Create(IconHeader, tweenSlide, { Position = posIconFinal }):Play()
    TweenService:Create(TitleHeader, tweenSlide, { Position = posTitleFinal }):Play()
    TweenService:Create(UserCredit, tweenSlide, { Position = posCreditFinal }):Play()
    TweenService:Create(PlanoBadge, tweenSlide, { Position = posBadgeFinal }):Play()
    TweenService:Create(MinimizeBtn, tweenSlide, { Position = posMinFinal }):Play()
    TweenService:Create(CloseBtn, tweenSlide, { Position = posCloseFinal }):Play()

    digitarLabel(TitleHeader, TEXTO_TITULO_HEADER, 0.08, 0.022, tokenAtual)
    digitarLabel(UserCredit, TEXTO_CREDITO_HEADER, 0.28, 0.045, tokenAtual)
end

_G.RD4X_AnimarHeader = animarHeaderEntrada

-- sidebar móvel
local Sidebar = Instance.new("ScrollingFrame", MainFrame)
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 150, 1, -38)
Sidebar.Position = UDim2.new(0, 0, 0, 38)
Sidebar.BackgroundColor3 = COR_SIDEBAR
Sidebar.BackgroundTransparency = TRANSP_SIDEBAR
Sidebar.BorderSizePixel = 0
Sidebar.ScrollBarThickness = 3
Sidebar.ScrollBarImageColor3 = COR_VERMELHO
Sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
Sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
Sidebar.ZIndex = 5
Sidebar.Active = true

local SidebarHandle = Instance.new("TextButton", MainFrame)
SidebarHandle.Name = "SidebarHandle"
SidebarHandle.Size = UDim2.new(0, 5, 1, -38)
SidebarHandle.Position = UDim2.new(0, 150, 0, 38)
SidebarHandle.BackgroundColor3 = COR_BORDA
SidebarHandle.BackgroundTransparency = 0.5
SidebarHandle.BorderSizePixel = 0
SidebarHandle.Text = ""
SidebarHandle.AutoButtonColor = false
SidebarHandle.ZIndex = 20

local sidebarDragging = false
local sidebarDragStartX = 0
local sidebarStartWidth = 150
local LARGURA_MIN = 100
local LARGURA_MAX = 320

SidebarHandle.MouseEnter:Connect(function() TweenService:Create(SidebarHandle, TweenInfo.new(0.15), {BackgroundColor3 = COR_VERMELHO, BackgroundTransparency = 0.2}):Play() end)
SidebarHandle.MouseLeave:Connect(function()
    if not sidebarDragging then TweenService:Create(SidebarHandle, TweenInfo.new(0.15), {BackgroundColor3 = COR_BORDA, BackgroundTransparency = 0.5}):Play() end
end)

SidebarHandle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        sidebarDragging = true
        sidebarDragStartX = input.Position.X
        sidebarStartWidth = Sidebar.AbsoluteSize.X
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                sidebarDragging = false
                TweenService:Create(SidebarHandle, TweenInfo.new(0.15), {BackgroundColor3 = COR_BORDA, BackgroundTransparency = 0.5}):Play()
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if sidebarDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local deltaX = input.Position.X - sidebarDragStartX
        local nova = math.clamp(sidebarStartWidth + deltaX, LARGURA_MIN, LARGURA_MAX)
        Sidebar.Size = UDim2.new(0, nova, 1, -38)
        SidebarHandle.Position = UDim2.new(0, nova, 0, 38)
        for _, conteudo in pairs(TabFrames) do
            conteudo.Position = UDim2.new(0, nova + 6, 0, 44)
            conteudo.Size = UDim2.new(1, -(nova + 12), 1, -50)
        end
    end
end)

local sideLayout = Instance.new("UIListLayout", Sidebar)
sideLayout.Padding = UDim.new(0, 3)
sideLayout.SortOrder = Enum.SortOrder.LayoutOrder

local sidePadding = Instance.new("UIPadding", Sidebar)
sidePadding.PaddingTop = UDim.new(0, 6)
sidePadding.PaddingBottom = UDim.new(0, 6)
sidePadding.PaddingLeft = UDim.new(0, 6)
sidePadding.PaddingRight = UDim.new(0, 6)

-- NOTIFICAÇÕES (MAIORES + ÍCONE DA ABA NO CANTO SUPERIOR ESQUERDO + COR DO HUB + BRANCO FORTE)
local BRANCO_FORTE = Color3.fromRGB(255, 255, 255)
local BRANCO_SUAVE = Color3.fromRGB(245, 245, 248)

local NotifHolder = Instance.new("Frame", ScreenGui)
NotifHolder.Name = "RD4X_NotifHolder"
NotifHolder.Size = UDim2.new(0, 304, 1, -20)
NotifHolder.Position = UDim2.new(1, -314, 0, 10)
NotifHolder.BackgroundTransparency = 1
NotifHolder.ZIndex = 20000
_G.RD4X_NotifHolder = NotifHolder

local notifLayout = Instance.new("UIListLayout", NotifHolder)
notifLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
notifLayout.Padding = UDim.new(0, 8)

local function resolverIdAba(abaOuId)
    if abaOuId and tostring(abaOuId) ~= "" then
        local str = tostring(abaOuId)
        if TabIcons[str] then
            local num = tostring(TabIcons[str]):match("%d+")
            if num then return num end
        end
        local numDireto = str:match("%d+")
        if numDireto then return numDireto end
    end
    local atual = _G.RD4X_AbaAtual
    if atual and TabIcons[atual] then
        local numAtual = tostring(TabIcons[atual]):match("%d+")
        if numAtual then return numAtual end
    end
    local fallbackNum = tostring(_G.RD4X_AbaAtualIcon or "10941503192"):match("%d+")
    return fallbackNum or "10941503192"
end

local function Notify(title, content, duration, abaOuId)
    if _G.RD4X_NotifAtivas == false then return end
    duration = duration or 3

    local corTema = _G.RD4X_COR_VERMELHO or COR_VERMELHO
    local idAba = resolverIdAba(abaOuId)

    local frame = Instance.new("Frame", NotifHolder)
    frame.Name = "RD4X_NotifyCard"
    frame.Size = UDim2.new(1, 0, 0, 76)
    frame.Position = UDim2.new(1.5, 0, 0, 0)
    frame.BackgroundColor3 = corTema
    frame.BackgroundTransparency = 0.06
    frame.BorderSizePixel = 0
    frame.ZIndex = 20001
    frame:SetAttribute("RD4X_ThemeCard", true)
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 9)

    local s = Instance.new("UIStroke", frame)
    s.Color = BRANCO_FORTE
    s.Thickness = 1.1
    s.Transparency = 0.6
    s.ZIndex = 20002

    local iconImg = Instance.new("ImageLabel", frame)
    iconImg.Name = "TabIcon"
    iconImg.Size = UDim2.new(0, 18, 0, 18)
    iconImg.Position = UDim2.new(0, 10, 0, 8)
    iconImg.BackgroundTransparency = 1
    iconImg.Image = "rbxthumb://type=Asset&id=" .. idAba .. "&w=150&h=150"
    iconImg.ImageColor3 = BRANCO_FORTE
    iconImg.ZIndex = 20003

    local titleLbl = Instance.new("TextLabel", frame)
    titleLbl.Name = "TitleLabel"
    titleLbl.Size = UDim2.new(1, -40, 0, 18)
    titleLbl.Position = UDim2.new(0, 33, 0, 8)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = tostring(title or "Aviso")
    titleLbl.TextColor3 = BRANCO_FORTE
    titleLbl.TextSize = 12
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
    titleLbl.ZIndex = 20003

    local contentLbl = Instance.new("TextLabel", frame)
    contentLbl.Name = "ContentLabel"
    contentLbl.Size = UDim2.new(1, -20, 0, 36)
    contentLbl.Position = UDim2.new(0, 10, 0, 31)
    contentLbl.BackgroundTransparency = 1
    contentLbl.Text = tostring(content or "")
    contentLbl.TextColor3 = BRANCO_SUAVE
    contentLbl.TextSize = 11
    contentLbl.Font = Enum.Font.GothamMedium
    contentLbl.TextXAlignment = Enum.TextXAlignment.Left
    contentLbl.TextYAlignment = Enum.TextYAlignment.Top
    contentLbl.TextWrapped = true
    contentLbl.ZIndex = 20003

    TweenService:Create(frame, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = UDim2.new(0, 0, 0, 0)}):Play()

    task.delay(duration, function()
        pcall(function()
            TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.new(1.5, 0, 0, 0), BackgroundTransparency = 1}):Play()
            TweenService:Create(s, TweenInfo.new(0.3), {Transparency = 1}):Play()
            TweenService:Create(iconImg, TweenInfo.new(0.3), {ImageTransparency = 1}):Play()
            TweenService:Create(titleLbl, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
            TweenService:Create(contentLbl, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
            task.wait(0.35)
            if frame and frame.Parent then
                frame:Destroy()
            end
        end)
    end)
end
_G.RD4X_Notify = Notify

-- Avisos do estado da API e do benefício VIP.
local planoAvisoVIP = tostring(_G.RD4X_Plano or "FREE"):upper()
local creatorAvisoVIP = LocalPlayer.UserId == (_G.RD4X_CREATOR_ID or 4200878493)
local beneficioVIPAtivo = not _G.RD4X_Blacklisted and (
    creatorAvisoVIP
    or _G.RD4X_Autorizado == true
    or planoAvisoVIP == "VIP"
    or planoAvisoVIP == "PREMIUM"
)
_G.RD4X_BeneficioVIP = beneficioVIPAtivo

task.spawn(function()
    task.wait(0.2)

    if _G.RD4X_Manutencao then
        Notify("RD4X Hub", "Manutenção em andamento", 4)
        task.wait(0.35)
    end

    if _G.RD4X_Blacklisted then
        Notify("Blacklist", "Você está na blacklist, portanto, seu painel não foi ativo.", 5)
        task.wait(0.35)
    end

    Notify("RD4X Hub", beneficioVIPAtivo and "Benefício Vip On" or "Benefício Vip Off", 3)
end)

local function NotifyCountdown(title, content, seconds, onFinish, abaOuId)
    if _G.RD4X_NotifAtivas == false then
        if onFinish then pcall(onFinish) end
        return
    end

    local total = math.max(1, math.floor(tonumber(seconds) or 10))
    local corTema = _G.RD4X_COR_VERMELHO or COR_VERMELHO
    local idAba = resolverIdAba(abaOuId)

    local frame = Instance.new("Frame", NotifHolder)
    frame.Name = "RD4X_NotifyCountdownCard"
    frame.Size = UDim2.new(1, 0, 0, 82)
    frame.Position = UDim2.new(1.5, 0, 0, 0)
    frame.BackgroundColor3 = corTema
    frame.BackgroundTransparency = 0.06
    frame.BorderSizePixel = 0
    frame.ZIndex = 20001
    frame:SetAttribute("RD4X_ThemeCard", true)
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 9)

    local s = Instance.new("UIStroke", frame)
    s.Color = BRANCO_FORTE
    s.Thickness = 1.2
    s.Transparency = 0.6
    s.ZIndex = 20002

    local iconImg = Instance.new("ImageLabel", frame)
    iconImg.Name = "TabIcon"
    iconImg.Size = UDim2.new(0, 18, 0, 18)
    iconImg.Position = UDim2.new(0, 10, 0, 8)
    iconImg.BackgroundTransparency = 1
    iconImg.Image = "rbxthumb://type=Asset&id=" .. idAba .. "&w=150&h=150"
    iconImg.ImageColor3 = BRANCO_FORTE
    iconImg.ZIndex = 20003

    local timerLbl = Instance.new("TextLabel", frame)
    timerLbl.Size = UDim2.new(0, 60, 0, 18)
    timerLbl.Position = UDim2.new(1, -70, 0, 8)
    timerLbl.BackgroundTransparency = 1
    timerLbl.Text = tostring(total) .. "s"
    timerLbl.TextColor3 = BRANCO_FORTE
    timerLbl.TextSize = 11
    timerLbl.Font = Enum.Font.GothamBold
    timerLbl.TextXAlignment = Enum.TextXAlignment.Right
    timerLbl.ZIndex = 20003

    local titleLbl = Instance.new("TextLabel", frame)
    titleLbl.Size = UDim2.new(1, -106, 0, 18)
    titleLbl.Position = UDim2.new(0, 33, 0, 8)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = tostring(title or "Aviso")
    titleLbl.TextColor3 = BRANCO_FORTE
    titleLbl.TextSize = 12
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
    titleLbl.ZIndex = 20003

    local contentLbl = Instance.new("TextLabel", frame)
    contentLbl.Size = UDim2.new(1, -20, 0, 40)
    contentLbl.Position = UDim2.new(0, 10, 0, 33)
    contentLbl.BackgroundTransparency = 1
    contentLbl.Text = tostring(content or "")
    contentLbl.TextColor3 = BRANCO_SUAVE
    contentLbl.TextSize = 11
    contentLbl.Font = Enum.Font.GothamMedium
    contentLbl.TextXAlignment = Enum.TextXAlignment.Left
    contentLbl.TextYAlignment = Enum.TextYAlignment.Top
    contentLbl.TextWrapped = true
    contentLbl.ZIndex = 20003

    TweenService:Create(
        frame,
        TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
        { Position = UDim2.new(0, 0, 0, 0) }
    ):Play()

    task.spawn(function()
        local restante = total
        while restante > 0 and frame and frame.Parent do
            timerLbl.Text = tostring(restante) .. "s"
            task.wait(1)
            restante = restante - 1
        end

        if frame and frame.Parent then
            timerLbl.Text = "0s"
            pcall(function()
                TweenService:Create(
                    frame,
                    TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                    { Position = UDim2.new(1.5, 0, 0, 0), BackgroundTransparency = 1 }
                ):Play()
                TweenService:Create(s, TweenInfo.new(0.3), { Transparency = 1 }):Play()
                TweenService:Create(iconImg, TweenInfo.new(0.3), { ImageTransparency = 1 }):Play()
                TweenService:Create(titleLbl, TweenInfo.new(0.3), { TextTransparency = 1 }):Play()
                TweenService:Create(timerLbl, TweenInfo.new(0.3), { TextTransparency = 1 }):Play()
                TweenService:Create(contentLbl, TweenInfo.new(0.3), { TextTransparency = 1 }):Play()
                task.wait(0.35)
                if frame and frame.Parent then
                    frame:Destroy()
                end
            end)
        end

        if onFinish then
            pcall(onFinish)
        end
    end)

    return frame
end
_G.RD4X_NotifyCountdown = NotifyCountdown

-- MINIMIZAR / FECHAR

local isMinimized = false
local alturaNormal = 400
local alturaMinimizada = 38

MinimizeBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    if isMinimized then
        TweenService:Create(MainFrame, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0, 560, 0, alturaMinimizada)}):Play()
        Sidebar.Visible = false
        SidebarHandle.Visible = false
        for _, c in pairs(TabFrames) do c.Visible = false end
        MinimizeBtn.ImageColor3 = COR_VERMELHO
    else
        TweenService:Create(MainFrame, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0, 560, 0, alturaNormal)}):Play()
        task.wait(0.35)
        Sidebar.Visible = true
        SidebarHandle.Visible = true
        for n, c in pairs(TabFrames) do
            local txt = TabButtons[n]:FindFirstChildOfClass("TextLabel")
            if txt and txt.TextColor3 == COR_TEXTO then c.Visible = true end
        end
        MinimizeBtn.ImageColor3 = COR_TEXTO_CINZA
    end
end)

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    BotaoFlutuante.Visible = true
end)

BotaoFlutuante.MouseButton1Click:Connect(function()
    BotaoFlutuante.Visible = false
    MainFrame.Visible = true
end)

local dragging, dragInput, dragStart, startPos
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- UI TOOLKIT

local UI = {}

function UI.Paragraph(parent, opts)
    local container = Instance.new("Frame", parent)
    container.BackgroundColor3 = COR_SECUNDARIA
    container.BackgroundTransparency = TRANSP_CARDS
    container.BorderSizePixel = 0
    container.ZIndex = 6
    container.Size = UDim2.new(1, -4, 0, 0)
    container.AutomaticSize = Enum.AutomaticSize.Y
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)

    local p = Instance.new("UIPadding", container)
    p.PaddingTop = UDim.new(0, 8)
    p.PaddingBottom = UDim.new(0, 8)
    p.PaddingLeft = UDim.new(0, 10)
    p.PaddingRight = UDim.new(0, 10)

    local temIcone = (opts.Icon ~= nil)
    local textOffset = temIcone and 28 or 0

    if temIcone then
        local numId = tostring(opts.Icon):match("%d+")
        if numId then
            local img = Instance.new("ImageLabel", container)
            img.Size = UDim2.new(0, 20, 0, 20)
            img.Position = UDim2.new(0, 0, 0, 0)
            img.BackgroundTransparency = 1
            img.Image = "rbxthumb://type=Asset&id=" .. numId .. "&w=150&h=150"
            img.ZIndex = 7
        end
    end

    local textFrame = Instance.new("Frame", container)
    textFrame.BackgroundTransparency = 1
    textFrame.Position = UDim2.new(0, textOffset, 0, 0)
    textFrame.Size = UDim2.new(1, -textOffset, 0, 0)
    textFrame.AutomaticSize = Enum.AutomaticSize.Y
    textFrame.ZIndex = 7

    local layout = Instance.new("UIListLayout", textFrame)
    layout.Padding = UDim.new(0, 2)
    layout.SortOrder = Enum.SortOrder.LayoutOrder

    if opts.Title then
        local titleLbl = Instance.new("TextLabel", textFrame)
        titleLbl.Size = UDim2.new(1, 0, 0, 0)
        titleLbl.AutomaticSize = Enum.AutomaticSize.Y
        titleLbl.BackgroundTransparency = 1
        titleLbl.Text = opts.Title
        titleLbl.TextColor3 = COR_TEXTO
        titleLbl.TextSize = 13
        titleLbl.Font = Enum.Font.GothamBold
        titleLbl.TextXAlignment = Enum.TextXAlignment.Left
        titleLbl.TextWrapped = true
        titleLbl.ZIndex = 7
    end

    if opts.Content then
        local contentLbl = Instance.new("TextLabel", textFrame)
        contentLbl.Size = UDim2.new(1, 0, 0, 0)
        contentLbl.AutomaticSize = Enum.AutomaticSize.Y
        contentLbl.BackgroundTransparency = 1
        contentLbl.Text = opts.Content
        contentLbl.TextColor3 = COR_TEXTO_CINZA
        contentLbl.TextSize = 11
        contentLbl.Font = Enum.Font.Gotham
        contentLbl.TextXAlignment = Enum.TextXAlignment.Left
        contentLbl.TextWrapped = true
        contentLbl.ZIndex = 7
    end

    return container
end

function UI.InfoBlock(parent, opts)
    local frame = Instance.new("Frame", parent)
    frame.Size = UDim2.new(1, -4, 0, opts.Description and 34 or 24)
    frame.BackgroundTransparency = 1
    frame.ZIndex = 6

    local temIcone = (opts.Icon ~= nil)
    local textOffset = temIcone and 26 or 0

    if temIcone then
        local numId = tostring(opts.Icon):match("%d+")
        if numId then
            local img = Instance.new("ImageLabel", frame)
            img.Size = UDim2.new(0, 18, 0, 18)
            img.Position = UDim2.new(0, 0, 0.5, -9)
            img.BackgroundTransparency = 1
            img.Image = "rbxthumb://type=Asset&id=" .. numId .. "&w=150&h=150"
            img.ZIndex = 7
        end
    end

    local title = Instance.new("TextLabel", frame)
    title.Size = UDim2.new(1, -textOffset, 0, opts.Description and 16 or 24)
    title.Position = UDim2.new(0, textOffset, 0, opts.Description and 2 or 0)
    title.BackgroundTransparency = 1
    title.Text = opts.Title or "Título"
    title.TextColor3 = COR_TEXTO
    title.TextSize = 12
    title.Font = Enum.Font.GothamBold
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.TextYAlignment = Enum.TextYAlignment.Center
    title.ZIndex = 7

    if opts.Description then
        local desc = Instance.new("TextLabel", frame)
        desc.Size = UDim2.new(1, -textOffset, 0, 14)
        desc.Position = UDim2.new(0, textOffset, 0, 18)
        desc.BackgroundTransparency = 1
        desc.Text = opts.Description
        desc.TextColor3 = COR_TEXTO_CINZA
        desc.TextSize = 9
        desc.Font = Enum.Font.Gotham
        desc.TextXAlignment = Enum.TextXAlignment.Left
        desc.ZIndex = 7
    end

    return frame
end

function UI.Button(parent, opts)
    local container = Instance.new("TextButton", parent)
    container.Size = UDim2.new(1, -4, 0, 36)
    container.AutomaticSize = Enum.AutomaticSize.Y
    container.BackgroundColor3 = COR_SECUNDARIA
    container.BackgroundTransparency = TRANSP_CARDS
    container.BorderSizePixel = 0
    container.Text = ""
    container.AutoButtonColor = false
    container.ZIndex = 6
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)

    local pad = Instance.new("UIPadding", container)
    pad.PaddingTop = UDim.new(0, 4)
    pad.PaddingBottom = UDim.new(0, 4)

    local title = Instance.new("TextLabel", container)
    title.Size = UDim2.new(1, -30, 0, 16)
    title.AutomaticSize = Enum.AutomaticSize.Y
    title.Position = UDim2.new(0, 10, 0, 0)
    title.BackgroundTransparency = 1
    title.Text = opts.Name or "Botão"
    title.TextColor3 = COR_TEXTO
    title.TextSize = 11
    title.Font = Enum.Font.GothamBold
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.TextWrapped = true
    title.ZIndex = 7

    local desc = Instance.new("TextLabel", container)
    desc.Size = UDim2.new(1, -30, 0, 14)
    desc.AutomaticSize = Enum.AutomaticSize.Y
    desc.Position = UDim2.new(0, 10, 0, 18)
    desc.BackgroundTransparency = 1
    desc.Text = opts.Description or ""
    desc.TextColor3 = COR_TEXTO_CINZA
    desc.TextSize = 9
    desc.Font = Enum.Font.Gotham
    desc.TextXAlignment = Enum.TextXAlignment.Left
    desc.TextWrapped = true
    desc.ZIndex = 7

    local arrow = Instance.new("TextLabel", container)
    arrow.Size = UDim2.new(0, 20, 1, 0)
    arrow.Position = UDim2.new(1, -25, 0, 0)
    arrow.BackgroundTransparency = 1
    arrow.Text = ">"
    arrow.TextColor3 = COR_TEXTO_CINZA
    arrow.TextSize = 14
    arrow.Font = Enum.Font.GothamBold
    arrow.ZIndex = 7

    container.MouseEnter:Connect(function() TweenService:Create(container, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(38, 38, 46)}):Play() end)
    container.MouseLeave:Connect(function() TweenService:Create(container, TweenInfo.new(0.15), {BackgroundColor3 = COR_SECUNDARIA}):Play() end)
    container.MouseButton1Click:Connect(function()
        if _G.RD4X_SomAtivo ~= false then
            pcall(function() local s = Instance.new("Sound", SoundService) s.SoundId = "rbxassetid://3665143844" s.Volume = 0.3 s:Play() task.delay(2, function() s:Destroy() end) end)
        end
        if opts.Callback then pcall(opts.Callback) end
    end)
    return container
end

function UI.Input(parent, opts)
    local container = Instance.new("Frame", parent)
    container.Size = UDim2.new(1, -4, 0, 32)
    container.BackgroundColor3 = COR_SECUNDARIA
    container.BackgroundTransparency = TRANSP_CARDS
    container.BorderSizePixel = 0
    container.ZIndex = 6
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)

    local label = Instance.new("TextLabel", container)
    label.Size = UDim2.new(0.55, -10, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = opts.Name or "Input"
    label.TextColor3 = COR_TEXTO_CINZA
    label.TextSize = 10
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 7

    local tb = Instance.new("TextBox", container)
    tb.Size = UDim2.new(0.45, -10, 1, -8)
    tb.Position = UDim2.new(0.55, 0, 0, 4)
    tb.BackgroundColor3 = COR_FUNDO
    tb.BackgroundTransparency = TRANSP_INPUT
    tb.BorderSizePixel = 0
    tb.Text = opts.CurrentValue or ""
    tb.PlaceholderText = opts.PlaceholderText or "..."
    tb.PlaceholderColor3 = COR_TEXTO_CINZA
    tb.TextColor3 = COR_TEXTO
    tb.TextSize = 10
    tb.Font = Enum.Font.Gotham
    tb.ClearTextOnFocus = false
    tb.ZIndex = 7
    Instance.new("UICorner", tb).CornerRadius = UDim.new(0, 4)
    Instance.new("UIPadding", tb).PaddingLeft = UDim.new(0, 6)

    tb.FocusLost:Connect(function()
        if opts.Callback then pcall(opts.Callback, tb.Text) end
    end)
    return tb
end

function UI.Toggle(parent, opts)
    local container = Instance.new("TextButton", parent)
    container.Size = UDim2.new(1, -4, 0, 28)
    container.BackgroundColor3 = COR_SECUNDARIA
    container.BackgroundTransparency = TRANSP_CARDS
    container.BorderSizePixel = 0
    container.Text = ""
    container.AutoButtonColor = false
    container.ZIndex = 6
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)

    local label = Instance.new("TextLabel", container)
    label.Size = UDim2.new(1, -60, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = opts.Name or "Toggle"
    label.TextColor3 = COR_TEXTO
    label.TextSize = 10
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 7

    local switchBg = Instance.new("Frame", container)
    switchBg.Size = UDim2.new(0, 34, 0, 18)
    switchBg.Position = UDim2.new(1, -44, 0.5, -9)
    switchBg.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    switchBg.BorderSizePixel = 0
    switchBg.ZIndex = 7
    Instance.new("UICorner", switchBg).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame", switchBg)
    knob.Size = UDim2.new(0, 14, 0, 14)
    knob.Position = UDim2.new(0, 2, 0.5, -7)
    knob.BackgroundColor3 = COR_TEXTO
    knob.BorderSizePixel = 0
    knob.ZIndex = 8
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local state = opts.CurrentValue or false
    local function update()
        TweenService:Create(switchBg, TweenInfo.new(0.2), {BackgroundColor3 = state and _G.RD4X_COR_VERMELHO or Color3.fromRGB(60, 60, 70)}):Play()
        TweenService:Create(knob, TweenInfo.new(0.2), {Position = state and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)}):Play()
    end
    update()

    container.MouseButton1Click:Connect(function()
        state = not state
        update()
        if opts.Callback then pcall(opts.Callback, state) end
    end)
    return { Set = function(v) state = v update() if opts.Callback then pcall(opts.Callback, v) end end }
end

_G.RD4X_DropdownAberto = _G.RD4X_DropdownAberto or nil

function UI.Dropdown(parent, opts)
    opts = opts or {}

    local container = Instance.new("Frame")
    container.Name = "RD4X_Dropdown"
    container.Size = UDim2.new(1, -4, 0, 32)
    container.BackgroundColor3 = COR_SECUNDARIA
    container.BackgroundTransparency = TRANSP_CARDS
    container.BorderSizePixel = 0
    container.ClipsDescendants = false
    container.ZIndex = 8
    container.Parent = parent

    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.ZIndex = 9
    btn.Parent = container

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.6, -10, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = opts.Name or "Dropdown"
    label.TextColor3 = COR_TEXTO_CINZA
    label.TextSize = 10
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 10
    label.Parent = btn

    local currentLabel = Instance.new("TextLabel")
    currentLabel.Size = UDim2.new(0.4, -20, 1, 0)
    currentLabel.Position = UDim2.new(0.6, 0, 0, 0)
    currentLabel.BackgroundTransparency = 1
    currentLabel.Text = (opts.CurrentOption and opts.CurrentOption[1]) or "..."
    currentLabel.TextColor3 = COR_TEXTO
    currentLabel.TextSize = 10
    currentLabel.Font = Enum.Font.GothamMedium
    currentLabel.TextXAlignment = Enum.TextXAlignment.Right
    currentLabel.ZIndex = 10
    currentLabel.Parent = btn

    local arrow = Instance.new("TextLabel")
    arrow.Size = UDim2.new(0, 14, 0, 14)
    arrow.Position = UDim2.new(1, -20, 0.5, -7)
    arrow.BackgroundTransparency = 1
    arrow.Text = "▼"
    arrow.TextColor3 = COR_TEXTO_CINZA
    arrow.TextSize = 8
    arrow.Font = Enum.Font.GothamBold
    arrow.ZIndex = 10
    arrow.Parent = btn

    local listFrame = Instance.new("ScrollingFrame")
    listFrame.Name = "DropdownOptions"
    listFrame.Size = UDim2.new(1, 0, 0, 100)
    listFrame.Position = UDim2.new(0, 0, 1, 4)
    listFrame.BackgroundColor3 = COR_SECUNDARIA
    listFrame.BackgroundTransparency = 0
    listFrame.BorderSizePixel = 0
    listFrame.Visible = false
    listFrame.ZIndex = 60
    listFrame.ScrollBarThickness = 3
    listFrame.ScrollBarImageColor3 = COR_BORDA
    listFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    listFrame.ScrollingDirection = Enum.ScrollingDirection.Y
    listFrame.ClipsDescendants = true
    listFrame.Active = true
    listFrame.Parent = container

    Instance.new("UICorner", listFrame).CornerRadius = UDim.new(0, 6)

    local stroke = Instance.new("UIStroke")
    stroke.Color = COR_BORDA
    stroke.Thickness = 1
    stroke.Parent = listFrame

    local listLayout = Instance.new("UIListLayout")
    listLayout.Padding = UDim.new(0, 2)
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Parent = listFrame

    local listPad = Instance.new("UIPadding")
    listPad.PaddingTop = UDim.new(0, 4)
    listPad.PaddingBottom = UDim.new(0, 4)
    listPad.PaddingLeft = UDim.new(0, 4)
    listPad.PaddingRight = UDim.new(0, 4)
    listPad.Parent = listFrame

    local isOpen = false
    local options = opts.Options or {}
    local selected = (opts.CurrentOption and opts.CurrentOption[1]) or options[1]

    local api = {}

    local function atualizarZIndex()
        local base = isOpen and 90000 or 15
        listFrame.ZIndex = isOpen and 90000 or 60
        for _, ch in ipairs(listFrame:GetChildren()) do
            if ch:IsA("TextButton") then
                ch.ZIndex = base + 1
                for _, sub in ipairs(ch:GetChildren()) do
                    if sub:IsA("GuiObject") then
                        sub.ZIndex = base + 2
                    end
                end
            end
        end
    end

    local function setOpen(abrir)
        isOpen = abrir
        listFrame.Visible = abrir
        arrow.Text = abrir and "▲" or "▼"

        if abrir then
            local absPos = container.AbsolutePosition
            local absSize = container.AbsoluteSize
            local camera = Workspace.CurrentCamera or Camera
            if not camera then return end

            local viewport = camera.ViewportSize
            local alturaLista = math.min(math.max(#options * 28 + 8, 30), 140)
            local espacoAbaixo = viewport.Y - (absPos.Y + absSize.Y + 4)
            local espacoAcima = absPos.Y - 4
            local novaY

            if espacoAbaixo >= alturaLista then
                novaY = absPos.Y + absSize.Y + 4
            elseif espacoAcima >= alturaLista then
                novaY = absPos.Y - alturaLista - 4
            else
                if espacoAbaixo >= espacoAcima then
                    alturaLista = math.max(30, espacoAbaixo)
                    novaY = absPos.Y + absSize.Y + 4
                else
                    alturaLista = math.max(30, espacoAcima)
                    novaY = absPos.Y - alturaLista - 4
                end
            end

            listFrame.Parent = ScreenGui
            listFrame.Position = UDim2.fromOffset(absPos.X, novaY)
            listFrame.Size = UDim2.fromOffset(absSize.X, alturaLista)
            atualizarZIndex()
        else
            listFrame.Parent = container
            listFrame.Position = UDim2.new(0, 0, 1, 4)
            listFrame.Size = UDim2.new(1, 0, 0, math.clamp(#options * 28 + 8, 30, 140))
            atualizarZIndex()
        end
    end

    api.Close = function()
        setOpen(false)
        if _G.RD4X_DropdownAberto == api then
            _G.RD4X_DropdownAberto = nil
        end
    end

    local function refreshOptions(newOptions)
        options = newOptions or {}
        for _, ch in ipairs(listFrame:GetChildren()) do
            if ch:IsA("TextButton") then
                ch:Destroy()
            end
        end

        for index, opt in ipairs(options) do
            local ob = Instance.new("TextButton")
            ob.Name = "Option_" .. tostring(index)
            ob.LayoutOrder = index
            ob.Size = UDim2.new(1, -4, 0, 26)
            ob.BackgroundColor3 = COR_FUNDO
            ob.BackgroundTransparency = 0
            ob.BorderSizePixel = 0
            ob.Text = ""
            ob.AutoButtonColor = false
            ob.ZIndex = isOpen and 90001 or 16
            ob.Parent = listFrame

            Instance.new("UICorner", ob).CornerRadius = UDim.new(0, 4)

            local p = Players:FindFirstChild(tostring(opt))
            local txtPadding = 8

            if p then
                local img = Instance.new("ImageLabel")
                img.Size = UDim2.new(0, 18, 0, 18)
                img.Position = UDim2.new(0, 4, 0.5, -9)
                img.BackgroundTransparency = 1
                img.Image = "rbxthumb://type=AvatarHeadShot&id=" .. p.UserId .. "&w=150&h=150"
                img.ZIndex = isOpen and 90002 or 17
                img.Parent = ob
                Instance.new("UICorner", img).CornerRadius = UDim.new(1, 0)
                txtPadding = 26
            end

            local txt = Instance.new("TextLabel")
            txt.Size = UDim2.new(1, -txtPadding, 1, 0)
            txt.Position = UDim2.new(0, txtPadding, 0, 0)
            txt.BackgroundTransparency = 1
            txt.Text = tostring(opt)
            txt.TextColor3 = COR_TEXTO
            txt.TextSize = 10
            txt.Font = Enum.Font.Gotham
            txt.TextXAlignment = Enum.TextXAlignment.Left
            txt.ZIndex = isOpen and 90002 or 17
            txt.Parent = ob

            ob.MouseEnter:Connect(function()
                ob.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
            end)
            ob.MouseLeave:Connect(function()
                ob.BackgroundColor3 = COR_FUNDO
            end)
            ob.MouseButton1Click:Connect(function()
                selected = opt
                currentLabel.Text = tostring(opt)
                setOpen(false)
                if _G.RD4X_DropdownAberto == api then
                    _G.RD4X_DropdownAberto = nil
                end
                if opts.Callback then
                    pcall(opts.Callback, {opt})
                end
            end)
        end

        local alturaConteudo = #options * 28 + 8
        listFrame.CanvasSize = UDim2.new(0, 0, 0, alturaConteudo)
        if not isOpen then
            listFrame.Size = UDim2.new(1, 0, 0, math.clamp(alturaConteudo, 30, 140))
        end
        atualizarZIndex()
    end

    refreshOptions(options)

    btn.MouseButton1Click:Connect(function()
        local proximoEstado = not isOpen
        if proximoEstado and _G.RD4X_DropdownAberto and _G.RD4X_DropdownAberto ~= api then
            pcall(function() _G.RD4X_DropdownAberto.Close() end)
        end
        setOpen(proximoEstado)
        if proximoEstado then
            _G.RD4X_DropdownAberto = api
        elseif _G.RD4X_DropdownAberto == api then
            _G.RD4X_DropdownAberto = nil
        end
    end)

    UserInputService.InputBegan:Connect(function(input)
        if not isOpen then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
            and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        local mx = input.Position.X
        local my = input.Position.Y

        local function clicouDentro(frame)
            if not frame or not frame.Visible then return false end
            local pos = frame.AbsolutePosition
            local size = frame.AbsoluteSize
            return mx >= pos.X and mx <= pos.X + size.X and my >= pos.Y and my <= pos.Y + size.Y
        end

        if not clicouDentro(container) and not clicouDentro(listFrame) then
            setOpen(false)
            if _G.RD4X_DropdownAberto == api then
                _G.RD4X_DropdownAberto = nil
            end
        end
    end)

    api.Refresh = function(a, b)
        local newList = (b ~= nil) and b or a
        refreshOptions(newList)
    end

    api.Set = function(a, b)
        local v = (b ~= nil) and b or a
        selected = v
        currentLabel.Text = tostring(v)
    end

    return api
end

_G.RD4X_SliderAtivo = _G.RD4X_SliderAtivo or nil

function UI.Slider(parent, opts)
    local minVal = opts.Min or 1
    local maxVal = opts.Max or 100
    local defaultVal = math.clamp(opts.CurrentValue or minVal, minVal, maxVal)
    local suffix = opts.Suffix or ""

    local container = Instance.new("Frame", parent)
    container.Size = UDim2.new(1, -4, 0, 42)
    container.BackgroundColor3 = COR_SECUNDARIA
    container.BackgroundTransparency = TRANSP_CARDS
    container.BorderSizePixel = 0
    container.ZIndex = 6
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)

    local titleLbl = Instance.new("TextLabel", container)
    titleLbl.Size = UDim2.new(0.52, -10, 0, 16)
    titleLbl.Position = UDim2.new(0, 10, 0, 5)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = opts.Name or "Velocidade"
    titleLbl.TextColor3 = COR_TEXTO
    titleLbl.TextSize = 10
    titleLbl.Font = Enum.Font.GothamMedium
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.ZIndex = 7

    local valueLbl = Instance.new("TextLabel", container)
    valueLbl.Size = UDim2.new(0.24, -6, 0, 16)
    valueLbl.Position = UDim2.new(0.52, 0, 0, 5)
    valueLbl.BackgroundTransparency = 1
    valueLbl.Text = tostring(defaultVal) .. suffix
    valueLbl.TextColor3 = COR_TEXTO_CINZA
    valueLbl.TextSize = 10
    valueLbl.Font = Enum.Font.GothamBold
    valueLbl.TextXAlignment = Enum.TextXAlignment.Right
    valueLbl.ZIndex = 7

    local numBox = Instance.new("TextBox", container)
    numBox.Size = UDim2.new(0.24, -6, 0, 16)
    numBox.Position = UDim2.new(0.76, 0, 0, 5)
    numBox.BackgroundColor3 = COR_FUNDO
    numBox.BackgroundTransparency = TRANSP_INPUT
    numBox.BorderSizePixel = 0
    numBox.Text = tostring(defaultVal)
    numBox.PlaceholderText = tostring(minVal) .. "-" .. tostring(maxVal)
    numBox.PlaceholderColor3 = COR_TEXTO_CINZA
    numBox.TextColor3 = COR_TEXTO
    numBox.TextSize = 9
    numBox.Font = Enum.Font.GothamBold
    numBox.ClearTextOnFocus = true
    numBox.ZIndex = 8
    Instance.new("UICorner", numBox).CornerRadius = UDim.new(0, 4)

    local numStroke = Instance.new("UIStroke", numBox)
    numStroke.Color = COR_BORDA
    numStroke.Thickness = 1
    numStroke.Transparency = 0.25

    local track = Instance.new("TextButton", container)
    track.Size = UDim2.new(1, -20, 0, 6)
    track.AnchorPoint = Vector2.new(0.5, 0.5)
    track.Position = UDim2.new(0.5, 0, 0, 30)
    track.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
    track.BorderSizePixel = 0
    track.Text = ""
    track.AutoButtonColor = false
    track.ZIndex = 7
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame", track)
    fill.Size = UDim2.new((defaultVal - minVal) / math.max(maxVal - minVal, 1), 0, 1, 0)
    fill.BackgroundColor3 = _G.RD4X_COR_VERMELHO
    fill.BorderSizePixel = 0
    fill.ZIndex = 8
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame", track)
    knob.Size = UDim2.new(0, 12, 0, 12)
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.Position = UDim2.new((defaultVal - minVal) / math.max(maxVal - minVal, 1), 0, 0.5, 0)
    knob.BackgroundColor3 = COR_TEXTO
    knob.BorderSizePixel = 0
    knob.ZIndex = 9
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local currentVal = defaultVal
    local draggingSlider = false
    local activeInput = nil
    local ultimoMovimentoId = 0
    local sincronizandoBox = false

    local inclinacaoBarra = 2.5
    local tweenMovimento = TweenInfo.new(0.06, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local tweenRotacao = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local tweenReset = TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

    local function setScrollParent(ativo)
        if parent and parent:IsA("ScrollingFrame") then
            parent.ScrollingEnabled = ativo
        end
    end

    local api = {}

    local function soltarSlider()
        if not draggingSlider then return end
        draggingSlider = false
        activeInput = nil
        if _G.RD4X_SliderAtivo == api then
            _G.RD4X_SliderAtivo = nil
        end
        setScrollParent(true)

        TweenService:Create(track, tweenReset, { Rotation = 0 }):Play()
        TweenService:Create(knob, tweenReset, { Size = UDim2.new(0, 12, 0, 12) }):Play()
    end

    api.ForceRelease = soltarSlider

    local function atualizarCaixaTexto()
        if numBox:IsFocused() then return end
        sincronizandoBox = true
        numBox.Text = tostring(currentVal)
        sincronizandoBox = false
    end

    local function animarVisual(norm, direcao)
        valueLbl.Text = tostring(currentVal) .. suffix
        atualizarCaixaTexto()

        TweenService:Create(fill, tweenMovimento, {
            Size = UDim2.new(norm, 0, 1, 0)
        }):Play()

        TweenService:Create(knob, tweenMovimento, {
            Position = UDim2.new(norm, 0, 0.5, 0)
        }):Play()

        if direcao and direcao ~= 0 then
            local angulo = (direcao > 0) and inclinacaoBarra or -inclinacaoBarra
            TweenService:Create(track, tweenRotacao, {
                Rotation = angulo
            }):Play()

            ultimoMovimentoId = ultimoMovimentoId + 1
            local idAtual = ultimoMovimentoId
            task.delay(0.13, function()
                if idAtual == ultimoMovimentoId and track and track.Parent then
                    TweenService:Create(track, tweenReset, {
                        Rotation = 0
                    }):Play()
                end
            end)
        end
    end

    local function aplicarValor(novoBruto, dispararCallback)
        local numero = tonumber(novoBruto)
        if not numero then
            atualizarCaixaTexto()
            return
        end

        local novo = math.clamp(math.floor(numero + 0.5), minVal, maxVal)
        local direcao = (novo > currentVal and 1) or (novo < currentVal and -1) or 0
        currentVal = novo

        local norm = (currentVal - minVal) / math.max(maxVal - minVal, 1)
        animarVisual(norm, direcao)

        if dispararCallback and opts.Callback then
            pcall(opts.Callback, currentVal)
        end
    end

    local function setSliderFromX(posX)
        local absPos = track.AbsolutePosition.X
        local absSize = math.max(track.AbsoluteSize.X, 1)
        local alpha = math.clamp((posX - absPos) / absSize, 0, 1)
        local raw = minVal + (maxVal - minVal) * alpha
        aplicarValor(raw, true)
    end

    numBox.Focused:Connect(function()
        TweenService:Create(numStroke, TweenInfo.new(0.15), {
            Color = _G.RD4X_COR_VERMELHO,
            Transparency = 0
        }):Play()
    end)

    numBox.FocusLost:Connect(function()
        TweenService:Create(numStroke, TweenInfo.new(0.15), {
            Color = COR_BORDA,
            Transparency = 0.25
        }):Play()

        if sincronizandoBox then return end
        local limpo = tostring(numBox.Text or ""):gsub("[^%d%-]", "")
        if limpo == "" or limpo == "-" then
            atualizarCaixaTexto()
            return
        end
        aplicarValor(limpo, true)
    end)

    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if _G.RD4X_SliderAtivo and _G.RD4X_SliderAtivo ~= api then
                pcall(function() _G.RD4X_SliderAtivo.ForceRelease() end)
            end

            draggingSlider = true
            activeInput = input
            _G.RD4X_SliderAtivo = api
            setScrollParent(false)

            TweenService:Create(knob, tweenRotacao, {
                Size = UDim2.new(0, 15, 0, 15)
            }):Play()
            setSliderFromX(input.Position.X)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if draggingSlider and _G.RD4X_SliderAtivo == api and input == activeInput then
            if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                setSliderFromX(input.Position.X)
            end
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if draggingSlider and _G.RD4X_SliderAtivo == api and input == activeInput then
            soltarSlider()
        end
    end)

    api.Set = function(v)
        aplicarValor(v, true)
    end

    return api
end

function UI.Separator(parent, opts)
    opts = opts or {}

    local container = Instance.new("Frame", parent)
    container.Size = UDim2.new(1, -4, 0, 22)
    container.BackgroundTransparency = 1
    container.BorderSizePixel = 0
    container.ZIndex = 6

    local temIcone = false
    local numId = opts.Icon and tostring(opts.Icon):match("%d+")
    if numId then
        temIcone = true
    end

    local linhaEsquerda = Instance.new("Frame", container)
    linhaEsquerda.AnchorPoint = Vector2.new(0, 0.5)
    linhaEsquerda.Position = UDim2.new(0, 8, 0.5, 0)
    linhaEsquerda.Size = temIcone and UDim2.new(0.5, -24, 0, 1) or UDim2.new(1, -16, 0, 1)
    linhaEsquerda.BackgroundColor3 = COR_BORDA
    linhaEsquerda.BackgroundTransparency = 0.45
    linhaEsquerda.BorderSizePixel = 0
    linhaEsquerda.ZIndex = 7

    if temIcone then
        local img = Instance.new("ImageLabel", container)
        img.AnchorPoint = Vector2.new(0.5, 0.5)
        img.Position = UDim2.new(0.5, 0, 0.5, 0)
        img.Size = UDim2.new(0, 16, 0, 16)
        img.BackgroundTransparency = 1
        img.Image = "rbxthumb://type=Asset&id=" .. numId .. "&w=150&h=150"
        img.ImageColor3 = COR_TEXTO_CINZA
        img.ZIndex = 8

        local linhaDireita = Instance.new("Frame", container)
        linhaDireita.AnchorPoint = Vector2.new(1, 0.5)
        linhaDireita.Position = UDim2.new(1, -8, 0.5, 0)
        linhaDireita.Size = UDim2.new(0.5, -24, 0, 1)
        linhaDireita.BackgroundColor3 = COR_BORDA
        linhaDireita.BackgroundTransparency = 0.45
        linhaDireita.BorderSizePixel = 0
        linhaDireita.ZIndex = 7
    end

    return container
end

_G.RD4X_UI = UI

--Sistemas De Abas
local function ShowTab(name)
    _G.RD4X_AbaAtual = name
    if TabIcons[name] then
        _G.RD4X_AbaAtualIcon = tostring(TabIcons[name])
    end

    local larguraAtual = Sidebar.AbsoluteSize.X
    for n, f in pairs(TabFrames) do
        if n == name then
            f.Visible = true
            f.Size = UDim2.new(1, -(larguraAtual + 12), 1, -50)
            f.Position = UDim2.new(0, larguraAtual + 15, 0, 44)
            TweenService:Create(f, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Position = UDim2.new(0, larguraAtual + 6, 0, 44)
            }):Play()
        else
            f.Visible = false
        end
    end

    for n, b in pairs(TabButtons) do
        local txt = b:FindFirstChildOfClass("TextLabel")
        if n == name then
            b.BackgroundTransparency = TRANSP_CARDS
            if txt then txt.TextColor3 = COR_TEXTO end
        else
            b.BackgroundTransparency = 1
            if txt then txt.TextColor3 = COR_TEXTO_CINZA end
        end
    end
end

local function CreateTab(name, iconId, displayName)
    local numId = iconId and tostring(iconId):match("%d+")
    TabIcons[name] = tostring(numId or iconId or name)

    local btn = Instance.new("TextButton", Sidebar)
    btn.Size = UDim2.new(1, 0, 0, 30)
    btn.BackgroundColor3 = COR_SECUNDARIA
    btn.BackgroundTransparency = 1
    btn.BorderSizePixel = 0
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.ZIndex = 6
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

    if numId then
        local img = Instance.new("ImageLabel", btn)
        img.Size = UDim2.new(0, 16, 0, 16)
        img.Position = UDim2.new(0, 10, 0.5, -8)
        img.BackgroundTransparency = 1
        img.Image = "rbxthumb://type=Asset&id=" .. numId .. "&w=150&h=150"
        img.ZIndex = 7
    end

    local txt = Instance.new("TextLabel", btn)
    txt.Size = UDim2.new(1, -40, 1, 0)
    txt.Position = UDim2.new(0, numId and 34 or 10, 0, 0)
    txt.BackgroundTransparency = 1
    txt.Text = displayName or name
    txt.TextColor3 = COR_TEXTO_CINZA
    txt.TextSize = 10
    txt.Font = Enum.Font.GothamBold
    txt.TextXAlignment = Enum.TextXAlignment.Left
    txt.TextYAlignment = Enum.TextYAlignment.Center
    txt.ZIndex = 7

    local content = Instance.new("ScrollingFrame", MainFrame)
    content.Size = UDim2.new(1, -162, 1, -50)
    content.Position = UDim2.new(0, 156, 0, 44)
    content.BackgroundTransparency = 1
    content.BorderSizePixel = 0
    content.ScrollBarThickness = 3
    content.ScrollBarImageColor3 = COR_VERMELHO
    content.CanvasSize = UDim2.new(0, 0, 0, 0)
    content.AutomaticCanvasSize = Enum.AutomaticSize.Y
    content.Visible = false
    content.ZIndex = 5

    local layout = Instance.new("UIListLayout", content)
    layout.Padding = UDim.new(0, 6)
    layout.SortOrder = Enum.SortOrder.LayoutOrder

    TabFrames[name] = content
    TabButtons[name] = btn

    btn.MouseButton1Click:Connect(function() ShowTab(name) end)
    return content
end

local Tabs = {
    Principal   = CreateTab("Informações", "10941503192",       "Info"),
    Player      = CreateTab("Jogador",     "7992557371",        "Player"),
    Skins       = CreateTab("Skins",       "11955919656",       "Skins"),
    Servidor    = CreateTab("Servidor",    "14095421789",       "Servidor"),
    Rgb         = CreateTab("RGB",         "107865760439298",   "RGB"),
    Bio         = CreateTab("Bio",         "128809752302807",   "Bio"),
    Carros      = CreateTab("Veículo",     "82734412385826",    "Carro"),
    Casas       = CreateTab("Casa",        "18923169586",       "Casa"),
    SomAll      = CreateTab("SomAll",      "137483969436938",   "SomAll"),
    Musicas     = CreateTab("Música",      "105472378838470",   "Música"),
    Troll       = CreateTab("Troll",       "14436167217",       "Troll"),
    Outros      = CreateTab("Outros",      "109123578002396",   "Outros"),
    Protecao    = CreateTab("Proteção",    "5197571759",        "Proteção"),
    Scripts     = CreateTab("Scripts",     "5650870659",        "Scripts"),
    Teleportes  = CreateTab("Teleportes",  "6723742959",        "Teleportes"),
    Config      = CreateTab("Config",      "134966548587596",   "Config")
}
ShowTab("Informações")

_G.RD4X_Tabs = Tabs
_G.RD4X_TabFrames = TabFrames
_G.RD4X_TabButtons = TabButtons

-- ============================================================================
-- TELA GLOBAL PRETA TRANSLÚCIDA + LOOP /api/v2/sync + BLOQUEIO GLOBAL + CRIADOR
-- ============================================================================
local GLOBAL_MSG_ENDPOINT = API_URL .. "/api/v2/global-message"
local BLOQUEIO_LAUNCHER_PADRAO = 15
_G.RD4X_UltimoAvisoId = _G.RD4X_UltimoAvisoId or nil

local function sincronizarBloqueioGlobal(segundosRestantes, unixAlvo)
    local agoraClock = os.clock()
    local agoraUnix = os.time()
    local restante = 0

    if type(unixAlvo) == "number" and unixAlvo > 0 then
        restante = math.max(0, unixAlvo - agoraUnix)
    elseif type(segundosRestantes) == "number" and segundosRestantes > 0 then
        restante = segundosRestantes
    end

    if restante > 0 then
        local novoClock = agoraClock + restante
        local novoUnix = agoraUnix + restante
        _G.RD4X_BloqueioBrookhavenEndClock = math.max(tonumber(_G.RD4X_BloqueioBrookhavenEndClock) or 0, novoClock)
        _G.RD4X_BloqueioBrookhavenEndUnix = math.max(tonumber(_G.RD4X_BloqueioBrookhavenEndUnix) or 0, novoUnix)
        _G.RD4X_BloqueioBrookhavenAte = _G.RD4X_BloqueioBrookhavenEndClock
    end
end

local function obterTempoRestanteBloqueioGlobal()
    local agoraClock = os.clock()
    local agoraUnix = os.time()
    local restClock = (tonumber(_G.RD4X_BloqueioBrookhavenEndClock) or tonumber(_G.RD4X_BloqueioBrookhavenAte) or 0) - agoraClock
    local restUnix = (tonumber(_G.RD4X_BloqueioBrookhavenEndUnix) or 0) - agoraUnix
    return math.max(0, restClock, restUnix)
end

local function mostrarTelaAvisoGlobal(titulo, mensagem, duracao)
    if not ScreenGui or not ScreenGui.Parent then return end

    local antigo = ScreenGui:FindFirstChild("RD4X_GlobalFullScreen")
    if antigo then
        antigo:Destroy()
    end

    local tempoTotal = tonumber(duracao) or 6

    pcall(function()
        if ScreenGui:IsA("ScreenGui") then
            ScreenGui.IgnoreGuiInset = true
        end
    end)

    local telaPreta = Instance.new("Frame")
    telaPreta.Name = "RD4X_GlobalFullScreen"
    telaPreta.Size = UDim2.new(1, 0, 1, 0)
    telaPreta.Position = UDim2.new(0, 0, 0, 0)
    telaPreta.BackgroundColor3 = Color3.fromRGB(6, 8, 12)
    telaPreta.BackgroundTransparency = 1
    telaPreta.BorderSizePixel = 0
    telaPreta.ZIndex = 9999
    telaPreta.Parent = ScreenGui

    local container = Instance.new("Frame")
    container.Name = "Container"
    container.AnchorPoint = Vector2.new(0.5, 0.5)
    container.Position = UDim2.new(0.5, 0, 0.5, 0)
    container.Size = UDim2.new(0.84, 0, 0.68, 0)
    container.BackgroundTransparency = 1
    container.ZIndex = 10000
    container.Parent = telaPreta

    local maxSize = Instance.new("UISizeConstraint")
    maxSize.MaxSize = Vector2.new(680, 380)
    maxSize.MinSize = Vector2.new(260, 180)
    maxSize.Parent = container

    local layout = Instance.new("UIListLayout")
    layout.FillDirection = Enum.FillDirection.Vertical
    layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    layout.VerticalAlignment = Enum.VerticalAlignment.Center
    layout.Padding = UDim.new(0, 14)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = container

    local tag = Instance.new("TextLabel")
    tag.Name = "Tag"
    tag.LayoutOrder = 1
    tag.Size = UDim2.new(1, 0, 0, 22)
    tag.BackgroundTransparency = 1
    tag.Text = "RD4X HUB  •  AVISO GLOBAL"
    tag.TextColor3 = Color3.fromRGB(96, 165, 250)
    tag.TextTransparency = 1
    tag.TextSize = 12
    tag.Font = Enum.Font.GothamBold
    tag.ZIndex = 10001
    tag.Parent = container

    local lblTitulo = Instance.new("TextLabel")
    lblTitulo.Name = "Titulo"
    lblTitulo.LayoutOrder = 2
    lblTitulo.Size = UDim2.new(1, 0, 0, 38)
    lblTitulo.BackgroundTransparency = 1
    lblTitulo.Text = tostring(titulo or "📢 Aviso Admins")
    lblTitulo.TextColor3 = Color3.fromRGB(255, 255, 255)
    lblTitulo.TextTransparency = 1
    lblTitulo.TextSize = 26
    lblTitulo.Font = Enum.Font.GothamBlack
    lblTitulo.TextWrapped = true
    lblTitulo.ZIndex = 10001
    lblTitulo.Parent = container

    local linha = Instance.new("Frame")
    linha.Name = "Linha"
    linha.LayoutOrder = 3
    linha.Size = UDim2.new(0, 120, 0, 2)
    linha.BackgroundColor3 = Color3.fromRGB(59, 130, 246)
    linha.BackgroundTransparency = 1
    linha.BorderSizePixel = 0
    linha.ZIndex = 10001
    linha.Parent = container

    local linhaCorner = Instance.new("UICorner")
    linhaCorner.CornerRadius = UDim.new(1, 0)
    linhaCorner.Parent = linha

    local lblMensagem = Instance.new("TextLabel")
    lblMensagem.Name = "Mensagem"
    lblMensagem.LayoutOrder = 4
    lblMensagem.Size = UDim2.new(1, 0, 0, 125)
    lblMensagem.BackgroundTransparency = 1
    lblMensagem.Text = tostring(mensagem or "")
    lblMensagem.TextColor3 = Color3.fromRGB(229, 231, 235)
    lblMensagem.TextTransparency = 1
    lblMensagem.TextSize = 18
    lblMensagem.Font = Enum.Font.GothamMedium
    lblMensagem.TextWrapped = true
    lblMensagem.LineHeight = 1.25
    lblMensagem.ZIndex = 10001
    lblMensagem.Parent = container

    local btnFechar = Instance.new("TextButton")
    btnFechar.Name = "BotaoFechar"
    btnFechar.LayoutOrder = 5
    btnFechar.Size = UDim2.new(0, 150, 0, 38)
    btnFechar.BackgroundColor3 = Color3.fromRGB(24, 29, 40)
    btnFechar.BackgroundTransparency = 1
    btnFechar.Text = "Fechar"
    btnFechar.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnFechar.TextTransparency = 1
    btnFechar.TextSize = 14
    btnFechar.Font = Enum.Font.GothamBold
    btnFechar.AutoButtonColor = true
    btnFechar.ZIndex = 10002
    btnFechar.Parent = container

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 10)
    btnCorner.Parent = btnFechar

    local btnStroke = Instance.new("UIStroke")
    btnStroke.Color = Color3.fromRGB(59, 130, 246)
    btnStroke.Thickness = 1.2
    btnStroke.Transparency = 1
    btnStroke.Parent = btnFechar

    local infoFadeIn = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    TweenService:Create(telaPreta, infoFadeIn, { BackgroundTransparency = 0.28 }):Play()
    TweenService:Create(tag, infoFadeIn, { TextTransparency = 0 }):Play()
    TweenService:Create(lblTitulo, infoFadeIn, { TextTransparency = 0 }):Play()
    TweenService:Create(linha, infoFadeIn, { BackgroundTransparency = 0 }):Play()
    TweenService:Create(lblMensagem, infoFadeIn, { TextTransparency = 0 }):Play()
    TweenService:Create(btnFechar, infoFadeIn, { BackgroundTransparency = 0.15, TextTransparency = 0 }):Play()
    TweenService:Create(btnStroke, infoFadeIn, { Transparency = 0 }):Play()

    local fechando = false
    local function fecharTela()
        if fechando then return end
        fechando = true

        local infoFadeOut = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        TweenService:Create(telaPreta, infoFadeOut, { BackgroundTransparency = 1 }):Play()
        TweenService:Create(tag, infoFadeOut, { TextTransparency = 1 }):Play()
        TweenService:Create(lblTitulo, infoFadeOut, { TextTransparency = 1 }):Play()
        TweenService:Create(linha, infoFadeOut, { BackgroundTransparency = 1 }):Play()
        TweenService:Create(lblMensagem, infoFadeOut, { TextTransparency = 1 }):Play()
        TweenService:Create(btnFechar, infoFadeOut, { BackgroundTransparency = 1, TextTransparency = 1 }):Play()
        TweenService:Create(btnStroke, infoFadeOut, { Transparency = 1 }):Play()

        task.delay(0.32, function()
            if telaPreta and telaPreta.Parent then
                telaPreta:Destroy()
            end
        end)
    end

    btnFechar.MouseButton1Click:Connect(fecharTela)
    task.delay(tempoTotal, fecharTela)
end

local function abrirLauncherComBloqueioBrookhaven(segundosBloqueio)
    local duracaoBloqueio = tonumber(segundosBloqueio) or BLOQUEIO_LAUNCHER_PADRAO
    sincronizarBloqueioGlobal(duracaoBloqueio, os.time() + duracaoBloqueio)

    pcall(function()
        _G.RD4X_SessionId = (_G.RD4X_SessionId or 0) + 1
        _G.RD4X_BolhasAtivas = false
        _G.RD4X_BordaPulsando = false
    end)

    local nomesGuis = {
        "Rd4XHubOficial",
        "Rd4XHubVIP",
        "Rd4X_Ad_Anuncio",
        "RD4X_LoadingPreview",
        "RD4X_Incompatible",
        "RD4X_GlobalFullScreen"
    }

    local locais = { CoreGui }
    if type(gethui) == "function" then
        local ok, hui = pcall(gethui)
        if ok and hui then
            table.insert(locais, hui)
        end
    end
    local playerGuiLocal = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if playerGuiLocal then
        table.insert(locais, playerGuiLocal)
    end

    for _, parentAlvo in ipairs(locais) do
        for _, nome in ipairs(nomesGuis) do
            local guiAlvo = parentAlvo:FindFirstChild(nome)
            if guiAlvo then
                pcall(function()
                    guiAlvo:Destroy()
                end)
            end
        end
    end

    task.spawn(function()
        pcall(function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/lhbzk/rd4x-server/refs/heads/main/inicializador_rd4x.lua"))()
        end)
    end)
end

local function processarBloqueioApi(syncData)
    if type(syncData) ~= "table" then return end

    local lockObj = syncData.updateLock or syncData.lock or syncData.maintenanceLock
    if type(lockObj) == "table" then
        local active = lockObj.active
        if active == nil then active = true end
        if active then
            local rem = tonumber(lockObj.remainingSeconds or lockObj.secondsLeft or lockObj.duration)
            local untilUnix = tonumber(lockObj.untilUnix or lockObj.expiresAt or lockObj.lockedUntil)
            sincronizarBloqueioGlobal(rem, untilUnix)
        end
    end

    local gm = syncData.globalMessage
    if type(gm) == "table" then
        local msgId = tostring(gm.id or "")
        if msgId:sub(1, 10) == "CD_UPDATE_" then
            local duracao = tonumber(gm.duration) or 6
            local lockSec = tonumber(gm.lockDuration or gm.blockSeconds) or BLOQUEIO_LAUNCHER_PADRAO
            local createdUnix = tonumber(gm.createdAtUnix or gm.timestamp or gm.createdAt)
            local untilUnix = tonumber(gm.untilUnix or gm.expiresAt or gm.lockedUntil)

            if untilUnix and untilUnix > 0 then
                sincronizarBloqueioGlobal(nil, untilUnix)
            elseif createdUnix and createdUnix > 0 then
                local fimEstimado = createdUnix + duracao + lockSec
                if fimEstimado > os.time() then
                    sincronizarBloqueioGlobal(nil, fimEstimado)
                end
            end
        end
    end
end

local function processarAvisoGlobal(dados)
    if type(dados) ~= "table" then return end
    local msgId   = tostring(dados.id or "")
    local texto   = tostring(dados.message or dados.texto or "")
    local titulo  = tostring(dados.title or dados.titulo or "📢 Aviso Admins")
    local duracao = tonumber(dados.duration) or 6
    local lockSec = tonumber(dados.lockDuration or dados.blockSeconds) or BLOQUEIO_LAUNCHER_PADRAO

    if texto == "" or msgId == "" or msgId == "0" then return end

    local ehUpdate = (tostring(msgId):sub(1, 10) == "CD_UPDATE_")
    if ehUpdate then
        local createdUnix = tonumber(dados.createdAtUnix or dados.timestamp or dados.createdAt)
        local untilUnix = tonumber(dados.untilUnix or dados.expiresAt or dados.lockedUntil)
        if untilUnix and untilUnix > 0 then
            sincronizarBloqueioGlobal(nil, untilUnix)
        elseif createdUnix and createdUnix > 0 then
            local fimEstimado = createdUnix + duracao + lockSec
            if fimEstimado > os.time() then
                sincronizarBloqueioGlobal(nil, fimEstimado)
            end
        end
    end

    if _G.RD4X_UltimoAvisoId == msgId then return end

    if _G.RD4X_PrimeiroCheckGlobal == nil then
        _G.RD4X_PrimeiroCheckGlobal = true
        _G.RD4X_UltimoAvisoId = msgId
        if ehUpdate and obterTempoRestanteBloqueioGlobal() > 0 then
            pcall(function()
                abrirLauncherComBloqueioBrookhaven(obterTempoRestanteBloqueioGlobal())
            end)
        end
        return
    end

    _G.RD4X_UltimoAvisoId = msgId
    if ehUpdate then
        pcall(function()
            _G.RD4X_NotifyCountdown(titulo, texto, duracao, function()
                abrirLauncherComBloqueioBrookhaven(lockSec)
            end)
        end)
    else
        pcall(function()
            mostrarTelaAvisoGlobal(titulo, texto, duracao)
        end)
    end
end

-- Loop único autenticado: renova a sessão antes do vencimento e consulta o sync com token.
task.spawn(function()
    while _G.RD4X_SessionId == sessaoAtual and ScreenGui.Parent do
        local sessionToken = tostring(_G.RD4X_SessionToken or "")
        local renovarEm = tonumber(_G.RD4X_SessaoRenovarEm) or 0

        if sessionToken == "" or os.clock() >= renovarEm then
            local renovado = VerificarWhitelist()
            _G.RD4X_Autorizado = renovado
            sessionToken = tostring(_G.RD4X_SessionToken or "")
            if not renovado or sessionToken == "" then
                task.wait(10)
                continue
            end
            task.spawn(RegistrarExecucao)
        end

        local ok, body, status = fazerHttpGlobal({
            Url = API_URL .. "/api/v2/sync",
            Method = "GET",
            Headers = {
                ["Accept"] = "application/json",
                ["x-session-token"] = sessionToken
            }
        })

        if not ok or (status and (status == 401 or status == 403)) then
            limparSessaoCliente()
        elseif ok and body and body ~= "" then
            local okJson, parsed = pcall(function()
                return HttpService:JSONDecode(body)
            end)
            if okJson and type(parsed) == "table" and parsed.success == true and type(parsed.data) == "table" then
                processarBloqueioApi(parsed.data)
                processarAvisoGlobal(parsed.data.globalMessage)

                if type(parsed.data.commands) == "table" and type(_G.RD4X_ExecutarComandoRecebido) == "function" then
                    for _, cmd in ipairs(parsed.data.commands) do
                        pcall(_G.RD4X_ExecutarComandoRecebido, cmd)
                    end
                end
            end
        end

        task.wait(5)
    end
end)

-- ABA EXCLUSIVA QUE SÓ APARECE SE O USERID FOR O MEU_ID_CREATOR
if LocalPlayer.UserId == MEU_ID_CREATOR then
    Tabs.Creator = CreateTab("Creator", "10941503192")

    UI.InfoBlock(Tabs.Creator, {
        Title = "Painel do Criador",
        Description = "Visível apenas para você (ID_CREATOR). Envia aviso global para todos.",
        Icon = "10941503192"
    })

    local tituloGlobalInput = "📢 Aviso Admins"
    local mensagemGlobalInput = ""
    local duracaoGlobalInput = 6

    UI.Input(Tabs.Creator, {
        Name = "Título da Tela",
        CurrentValue = tituloGlobalInput,
        PlaceholderText = "Ex: 📢 Aviso Admins",
        Callback = function(txt)
            if txt and tostring(txt) ~= "" then
                tituloGlobalInput = tostring(txt)
            end
        end
    })

    UI.Input(Tabs.Creator, {
        Name = "Mensagem Global",
        CurrentValue = "",
        PlaceholderText = "Digite o aviso para todos no script...",
        Callback = function(txt)
            mensagemGlobalInput = tostring(txt or "")
        end
    })

    UI.Input(Tabs.Creator, {
        Name = "Duração (segundos)",
        CurrentValue = "6",
        PlaceholderText = "Ex: 6",
        Callback = function(txt)
            duracaoGlobalInput = tonumber(txt) or 6
        end
    })

    UI.Button(Tabs.Creator, {
        Name = "Enviar Mensagem Global",
        Description = "Abre a tela global para todos com o hub aberto",
        Callback = function()
            local textoLimpo = mensagemGlobalInput:gsub("^%s+", ""):gsub("%s+$", "")
            if textoLimpo == "" then
                Notify("Creator", "Digite uma mensagem antes de enviar!", 2)
                return
            end

            local confirmFn = (_G.RD4X_UI and _G.RD4X_UI.Confirm) or UI.Confirm
            confirmFn({
                Title = "Enviar Mensagem Global",
                Content = "Deseja exibir esta mensagem na tela de todos os usuários agora?",
                ConfirmText = "Enviar",
                CancelText = "Cancelar",
                Callback = function()
                    local payload = {
                        userId = LocalPlayer.UserId,
                        id = tostring(os.time()) .. "_" .. tostring(math.random(1000, 9999)),
                        title = tituloGlobalInput,
                        message = textoLimpo,
                        duration = duracaoGlobalInput
                    }

                    local ok, _, status = fazerHttpGlobal({
                        Url = GLOBAL_MSG_ENDPOINT,
                        Method = "POST",
                        Headers = {
                            ["Content-Type"] = "application/json"
                        },
                        Body = HttpService:JSONEncode(payload)
                    })

                    if ok and (not status or (status >= 200 and status < 300)) then
                        _G.RD4X_PrimeiroCheckGlobal = true
                        _G.RD4X_UltimoAvisoId = payload.id
                        mostrarTelaAvisoGlobal(payload.title, payload.message, payload.duration)
                        Notify("Creator", "Aviso global publicado com sucesso!", 2)
                    else
                        Notify("Creator", "Falha ao enviar para a API (" .. tostring(status or "sem resposta") .. ").", 3)
                    end
                end
            })
        end
    })

    UI.Button(Tabs.Creator, {
        Name = "Enviar Notify de Contagem (Update)",
        Description = "Mostra contagem para todos; ao zerar, abre o Launcher e bloqueia Brookhaven globalmente por 15s",
        Callback = function()
            local textoLimpo = mensagemGlobalInput:gsub("^%s+", ""):gsub("%s+$", "")
            if textoLimpo == "" then
                Notify("Creator", "Digite uma mensagem antes de enviar!", 2)
                return
            end

            local confirmFn = (_G.RD4X_UI and _G.RD4X_UI.Confirm) or UI.Confirm
            confirmFn({
                Title = "Contagem de Update",
                Content = "Isso vai abrir o Launcher e bloquear o Brookhaven por 15s para todos ao zerar. Continuar?",
                ConfirmText = "Confirmar",
                CancelText = "Cancelar",
                Callback = function()
                    local agoraUnix = os.time()
                    local durSec = tonumber(duracaoGlobalInput) or 6
                    local lockSec = BLOQUEIO_LAUNCHER_PADRAO

                    local payload = {
                        userId = LocalPlayer.UserId,
                        id = "CD_UPDATE_" .. tostring(agoraUnix) .. "_" .. tostring(math.random(1000, 9999)),
                        title = tituloGlobalInput,
                        message = textoLimpo,
                        duration = durSec,
                        lockDuration = lockSec,
                        createdAtUnix = agoraUnix,
                        untilUnix = agoraUnix + durSec + lockSec
                    }

                    local ok, _, status = fazerHttpGlobal({
                        Url = GLOBAL_MSG_ENDPOINT,
                        Method = "POST",
                        Headers = {
                            ["Content-Type"] = "application/json"
                        },
                        Body = HttpService:JSONEncode(payload)
                    })

                    if ok and (not status or (status >= 200 and status < 300)) then
                        _G.RD4X_PrimeiroCheckGlobal = true
                        _G.RD4X_UltimoAvisoId = payload.id
                        sincronizarBloqueioGlobal(nil, payload.untilUnix)
                        _G.RD4X_NotifyCountdown(payload.title, payload.message, payload.duration, function()
                            abrirLauncherComBloqueioBrookhaven(lockSec)
                        end)
                        Notify("Creator", "Contagem e bloqueio global enviados!", 2)
                    else
                        Notify("Creator", "Falha ao enviar para a API (" .. tostring(status or "sem resposta") .. ").", 3)
                    end
                end
            })
        end
    })
end

UI.Paragraph(Tabs.SomAll, {
Title = "Aviso do RD4X!", Content = "Em Breve!",
Icon = "137483969436938"
})
UI.Paragraph(Tabs.Skins, {
Title = "Aviso do RD4X!", Content = "Em Breve!",
Icon = "11955919656"
})

-- ABA INFORMAÇÕES
UI.Separator(Tabs.Principal, {
    Icon = "10941503192"
})

local infoContent = Tabs.Principal

local LinkText = Instance.new("TextLabel", infoContent)
LinkText.Size = UDim2.new(1, -4, 0, 14)
LinkText.BackgroundTransparency = 1
LinkText.Text = "discord//"
LinkText.TextColor3 = COR_TEXTO_CINZA
LinkText.TextSize = 10
LinkText.Font = Enum.Font.Gotham
LinkText.TextXAlignment = Enum.TextXAlignment.Left

local CardComunidade = Instance.new("Frame", infoContent)
CardComunidade.Size = UDim2.new(1, -4, 0, 56)
CardComunidade.BackgroundColor3 = COR_SECUNDARIA
CardComunidade.BackgroundTransparency = TRANSP_CARDS
CardComunidade.BorderSizePixel = 0
CardComunidade.ZIndex = 6
Instance.new("UICorner", CardComunidade).CornerRadius = UDim.new(0, 6)

local IconeComunidade = Instance.new("ImageLabel", CardComunidade)
IconeComunidade.Size = UDim2.new(0, 40, 0, 40)
IconeComunidade.Position = UDim2.new(0, 8, 0.5, -20)
IconeComunidade.BackgroundTransparency = 1
IconeComunidade.Image = "rbxassetid://109276734890323"
IconeComunidade.ScaleType = Enum.ScaleType.Crop
IconeComunidade.ZIndex = 7
Instance.new("UICorner", IconeComunidade).CornerRadius = UDim.new(1, 0)

local TituloComunidade = Instance.new("TextLabel", CardComunidade)
TituloComunidade.Size = UDim2.new(1, -70, 0, 18)
TituloComunidade.Position = UDim2.new(0, 56, 0, 10)
TituloComunidade.BackgroundTransparency = 1
TituloComunidade.Text = "Discord"
TituloComunidade.TextColor3 = COR_TEXTO
TituloComunidade.TextSize = 12
TituloComunidade.Font = Enum.Font.GothamBold
TituloComunidade.TextXAlignment = Enum.TextXAlignment.Left
TituloComunidade.ZIndex = 7

local SubComunidade = Instance.new("TextLabel", CardComunidade)
SubComunidade.Size = UDim2.new(1, -70, 0, 16)
SubComunidade.Position = UDim2.new(0, 56, 0, 28)
SubComunidade.BackgroundTransparency = 1
SubComunidade.Text = "Entre no Discord"
SubComunidade.TextColor3 = COR_TEXTO_CINZA
SubComunidade.TextSize = 10
SubComunidade.Font = Enum.Font.Gotham
SubComunidade.TextXAlignment = Enum.TextXAlignment.Left
SubComunidade.ZIndex = 7

local BotaoCopyLink = Instance.new("TextButton", infoContent)
BotaoCopyLink.Size = UDim2.new(1, -4, 0, 34)
BotaoCopyLink.BackgroundColor3 = COR_VERMELHO
BotaoCopyLink.BackgroundTransparency = TRANSP_BOTAO_VERDE
BotaoCopyLink.BorderSizePixel = 0
BotaoCopyLink.Text = "Copy Link"
BotaoCopyLink.TextColor3 = Color3.fromRGB(255, 255, 255)
BotaoCopyLink.TextSize = 12
BotaoCopyLink.Font = Enum.Font.GothamBold
BotaoCopyLink.AutoButtonColor = false
BotaoCopyLink.ZIndex = 6
Instance.new("UICorner", BotaoCopyLink).CornerRadius = UDim.new(0, 6)

BotaoCopyLink.MouseEnter:Connect(function() TweenService:Create(BotaoCopyLink, TweenInfo.new(0.15), {BackgroundTransparency = 0.15}):Play() end)
BotaoCopyLink.MouseLeave:Connect(function() TweenService:Create(BotaoCopyLink, TweenInfo.new(0.15), {BackgroundTransparency = TRANSP_BOTAO_VERDE}):Play() end)
BotaoCopyLink.MouseButton1Click:Connect(function()
    pcall(function() setclipboard("https://discord.gg/kZzuySatK9") end)
end)
UI.Separator(Tabs.Principal)

UI.InfoBlock(Tabs.Principal, {
    Title = "Rd4X Info",
    Description = "VERSÃO BETA. Você pode encontrar bugs.",
    Icon = "10941503192"
})

local CardRelease = Instance.new("Frame", infoContent)
CardRelease.Size = UDim2.new(1, -4, 0, 118)
CardRelease.BackgroundColor3 = COR_SECUNDARIA
CardRelease.BackgroundTransparency = TRANSP_CARDS
CardRelease.BorderSizePixel = 0
CardRelease.ZIndex = 6
Instance.new("UICorner", CardRelease).CornerRadius = UDim.new(0, 6)

local padCR = Instance.new("UIPadding", CardRelease)
padCR.PaddingTop = UDim.new(0, 6)
padCR.PaddingLeft = UDim.new(0, 8)
padCR.PaddingRight = UDim.new(0, 8)

local TitleRelease = Instance.new("TextLabel", CardRelease)
TitleRelease.Size = UDim2.new(1, -10, 0, 16)
TitleRelease.BackgroundTransparency = 1
TitleRelease.Text = "[Updates]🔥 v: BETA:"
TitleRelease.TextColor3 = COR_TEXTO
TitleRelease.TextSize = 11
TitleRelease.Font = Enum.Font.GothamBold
TitleRelease.TextXAlignment = Enum.TextXAlignment.Left
TitleRelease.ZIndex = 7

local DescRelease = Instance.new("TextLabel", CardRelease)
DescRelease.Size = UDim2.new(1, -10, 0, 94)
DescRelease.Position = UDim2.new(0, 0, 0, 20)
DescRelease.BackgroundTransparency = 1
DescRelease.Text = "V: BETA.\nJOGO: Brookhaven 🏡  Rp\nPlaceId: 4924922222\nAproveite!"
DescRelease.TextColor3 = COR_TEXTO_CINZA
DescRelease.TextSize = 10
DescRelease.Font = Enum.Font.Gotham
DescRelease.TextXAlignment = Enum.TextXAlignment.Left
DescRelease.TextYAlignment = Enum.TextYAlignment.Top
DescRelease.TextWrapped = true
DescRelease.ZIndex = 7

local CardInfo2 = Instance.new("Frame", infoContent)
CardInfo2.Size = UDim2.new(1, -4, 0, 58)
CardInfo2.BackgroundColor3 = COR_SECUNDARIA
CardInfo2.BackgroundTransparency = TRANSP_CARDS
CardInfo2.BorderSizePixel = 0
CardInfo2.ZIndex = 6
Instance.new("UICorner", CardInfo2).CornerRadius = UDim.new(0, 6)

local padCI2 = Instance.new("UIPadding", CardInfo2)
padCI2.PaddingTop = UDim.new(0, 6)
padCI2.PaddingLeft = UDim.new(0, 8)
padCI2.PaddingRight = UDim.new(0, 8)

local TitleCI2 = Instance.new("TextLabel", CardInfo2)
TitleCI2.Size = UDim2.new(1, -10, 0, 16)
TitleCI2.BackgroundTransparency = 1
TitleCI2.Text = "Autoria:"
TitleCI2.TextColor3 = COR_TEXTO
TitleCI2.TextSize = 11
TitleCI2.Font = Enum.Font.GothamBold
TitleCI2.TextXAlignment = Enum.TextXAlignment.Left
TitleCI2.ZIndex = 7

local DescCI2 = Instance.new("TextLabel", CardInfo2)
DescCI2.Size = UDim2.new(1, -10, 0, 32)
DescCI2.Position = UDim2.new(0, 0, 0, 18)
DescCI2.BackgroundTransparency = 1
DescCI2.Text = "Dev / Owner = nxz7\nTeam = Rd4X Team"
DescCI2.TextColor3 = COR_TEXTO_CINZA
DescCI2.TextSize = 9
DescCI2.Font = Enum.Font.Gotham
DescCI2.TextXAlignment = Enum.TextXAlignment.Left
DescCI2.TextYAlignment = Enum.TextYAlignment.Top
DescCI2.TextWrapped = true
DescCI2.ZIndex = 7

UI.Separator(Tabs.Principal, {
    Icon = "10941503192"
})

local BotaoReconectar = Instance.new("TextButton", infoContent)
BotaoReconectar.Size = UDim2.new(1, -4, 0, 44)
BotaoReconectar.BackgroundColor3 = COR_SECUNDARIA
BotaoReconectar.BackgroundTransparency = TRANSP_CARDS
BotaoReconectar.BorderSizePixel = 0
BotaoReconectar.Text = ""
BotaoReconectar.AutoButtonColor = false
BotaoReconectar.ZIndex = 6
Instance.new("UICorner", BotaoReconectar).CornerRadius = UDim.new(0, 6)

local ReconectarTitle = Instance.new("TextLabel", BotaoReconectar)
ReconectarTitle.Size = UDim2.new(1, -30, 0, 16)
ReconectarTitle.Position = UDim2.new(0, 10, 0, 6)
ReconectarTitle.BackgroundTransparency = 1
ReconectarTitle.Text = "Reconectar"
ReconectarTitle.TextColor3 = COR_TEXTO
ReconectarTitle.TextSize = 11
ReconectarTitle.Font = Enum.Font.GothamBold
ReconectarTitle.TextXAlignment = Enum.TextXAlignment.Left
ReconectarTitle.ZIndex = 7

local ReconectarDesc = Instance.new("TextLabel", BotaoReconectar)
ReconectarDesc.Size = UDim2.new(1, -30, 0, 14)
ReconectarDesc.Position = UDim2.new(0, 10, 0, 24)
ReconectarDesc.BackgroundTransparency = 1
ReconectarDesc.Text = "Reconecta você ao servidor atual."
ReconectarDesc.TextColor3 = COR_TEXTO_CINZA
ReconectarDesc.TextSize = 9
ReconectarDesc.Font = Enum.Font.Gotham
ReconectarDesc.TextXAlignment = Enum.TextXAlignment.Left
ReconectarDesc.ZIndex = 7

local ReconectarArrow = Instance.new("TextLabel", BotaoReconectar)
ReconectarArrow.Size = UDim2.new(0, 20, 1, 0)
ReconectarArrow.Position = UDim2.new(1, -25, 0, 0)
ReconectarArrow.BackgroundTransparency = 1
ReconectarArrow.Text = ">"
ReconectarArrow.TextColor3 = COR_TEXTO_CINZA
ReconectarArrow.TextSize = 14
ReconectarArrow.Font = Enum.Font.GothamBold
ReconectarArrow.ZIndex = 7

BotaoReconectar.MouseEnter:Connect(function() TweenService:Create(BotaoReconectar, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(38, 38, 46)}):Play() end)
BotaoReconectar.MouseLeave:Connect(function() TweenService:Create(BotaoReconectar, TweenInfo.new(0.15), {BackgroundColor3 = COR_SECUNDARIA}):Play() end)
BotaoReconectar.MouseButton1Click:Connect(function()
    local confirmFn = (_G.RD4X_UI and _G.RD4X_UI.Confirm) or UI.Confirm
    confirmFn({
        Title = "Reconectar",
        Content = "Deseja reconectar ao servidor atual?",
        ConfirmText = "Reconectar",
        CancelText = "Cancelar",
        Callback = function()
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
        end
    })
end)

-- Referência padronizada para o alvo de troll / chinook
local alvotrollSelecionado = _G.RD4X_AlvoTrollSelecionado or nil
_G.RD4X_AlvoTrollSelecionado = alvotrollSelecionado

task.spawn(function()
    local RE, rpText
    local tentativas = 0
    repeat
        task.wait(0.5)
        RE = ReplicatedStorage:FindFirstChild("RE")
        rpText = RE and RE:FindFirstChild("1RPNam1eTex1t")
        tentativas = tentativas + 1
    until rpText or tentativas >= 60

    if not rpText then
        return
    end

    pcall(function()
        rpText:FireServer("RolePlayBio", "W3lc0m3, " .. LocalPlayer.Name)
    end)
    task.wait(0.5)

    local nomeFinal
    if LocalPlayer.UserId == MEU_ID_CREATOR then
        nomeFinal = "🇧🇷 Rd4X Creator◾"
    else
        nomeFinal = "🇧🇷 Rd4X User◾"
    end
    pcall(function()
        rpText:FireServer("RolePlayName", nomeFinal)
    end)

    LocalPlayer.CharacterAdded:Connect(function()
        task.wait(3)
        local RE2 = ReplicatedStorage:FindFirstChild("RE")
        local rp2 = RE2 and RE2:FindFirstChild("1RPNam1eTex1t")
        if rp2 then
            pcall(function() rp2:FireServer("RolePlayBio", "W3lc0m3, " .. LocalPlayer.Name) end)
            task.wait(0.4)
            pcall(function() rp2:FireServer("RolePlayName", nomeFinal) end)
        end
    end)
end)

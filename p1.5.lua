if not _G.RD4X_UI then
    error("[RD4X] Execute a Parte 1 antes de carregar o p1.5.lua!")
end

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local SoundService = game:GetService("SoundService")

local UI = _G.RD4X_UI
local ScreenGui = _G.RD4X_ScreenGui

local COR_FUNDO = _G.RD4X_COR_FUNDO or Color3.fromRGB(13, 13, 17)
local COR_SECUNDARIA = _G.RD4X_COR_SECUNDARIA or Color3.fromRGB(23, 23, 29)
local COR_TEXTO = _G.RD4X_COR_TEXTO or Color3.fromRGB(238, 236, 239)
local COR_TEXTO_CINZA = _G.RD4X_COR_TEXTO_CINZA or Color3.fromRGB(151, 148, 157)
local COR_BORDA = _G.RD4X_COR_BORDA or Color3.fromRGB(48, 46, 53)
local COR_VERMELHO = _G.RD4X_COR_VERMELHO or Color3.fromRGB(126, 42, 61)
local COR_VERDE = _G.RD4X_COR_VERDE or Color3.fromRGB(46, 204, 113)
local TRANSP_CARDS = _G.RD4X_TRANSP_CARDS or 0
local TRANSP_INPUT = _G.RD4X_TRANSP_INPUT or 0

local function tocarSomClique()
    if _G.RD4X_SomAtivo ~= false then
        pcall(function()
            local s = Instance.new("Sound", SoundService)
            s.SoundId = "rbxassetid://3665143844"
            s.Volume = 0.3
            s:Play()
            task.delay(2, function()
                if s and s.Parent then s:Destroy() end
            end)
        end)
    end
end

-- ============================================================================
-- 0. UI.Confirm (Modal de confirmação)
-- Uso: UI.Confirm({ Title = "...", Content = "...", ConfirmText = "Sim", CancelText = "Não", Callback = function() end })
-- ============================================================================
function UI.Confirm(opts)
    opts = opts or {}
    if not ScreenGui or not ScreenGui.Parent then
        if opts.Callback then pcall(opts.Callback) end
        return
    end

    local antigo = ScreenGui:FindFirstChild("RD4X_ConfirmModal")
    if antigo then
        antigo:Destroy()
    end

    local corDestaque = _G.RD4X_COR_VERMELHO or COR_VERMELHO

    local overlay = Instance.new("Frame")
    overlay.Name = "RD4X_ConfirmModal"
    overlay.Size = UDim2.fromScale(1, 1)
    overlay.Position = UDim2.fromOffset(0, 0)
    overlay.BackgroundColor3 = Color3.fromRGB(5, 5, 8)
    overlay.BackgroundTransparency = 1
    overlay.BorderSizePixel = 0
    overlay.ZIndex = 50000
    overlay.Parent = ScreenGui

    local box = Instance.new("Frame")
    box.Name = "ConfirmBox"
    box.AnchorPoint = Vector2.new(0.5, 0.5)
    box.Position = UDim2.fromScale(0.5, 0.53)
    box.Size = UDim2.fromOffset(300, 162)
    box.BackgroundColor3 = COR_SECUNDARIA
    box.BackgroundTransparency = 1
    box.BorderSizePixel = 0
    box.ZIndex = 50001
    box.Parent = overlay
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 10)

    local boxStroke = Instance.new("UIStroke", box)
    boxStroke.Color = corDestaque
    boxStroke.Thickness = 1.2
    boxStroke.Transparency = 1

    local titleLbl = Instance.new("TextLabel")
    titleLbl.Size = UDim2.new(1, -24, 0, 24)
    titleLbl.Position = UDim2.new(0, 12, 0, 12)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = tostring(opts.Title or "Confirmar")
    titleLbl.TextColor3 = COR_TEXTO
    titleLbl.TextTransparency = 1
    titleLbl.TextSize = 13
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
    titleLbl.ZIndex = 50002
    titleLbl.Parent = box

    local linha = Instance.new("Frame")
    linha.Size = UDim2.new(1, -24, 0, 1)
    linha.Position = UDim2.new(0, 12, 0, 40)
    linha.BackgroundColor3 = COR_BORDA
    linha.BackgroundTransparency = 1
    linha.BorderSizePixel = 0
    linha.ZIndex = 50002
    linha.Parent = box

    local contentLbl = Instance.new("TextLabel")
    contentLbl.Size = UDim2.new(1, -24, 0, 56)
    contentLbl.Position = UDim2.new(0, 12, 0, 46)
    contentLbl.BackgroundTransparency = 1
    contentLbl.Text = tostring(opts.Content or "Deseja continuar?")
    contentLbl.TextColor3 = COR_TEXTO_CINZA
    contentLbl.TextTransparency = 1
    contentLbl.TextSize = 11
    contentLbl.Font = Enum.Font.Gotham
    contentLbl.TextXAlignment = Enum.TextXAlignment.Left
    contentLbl.TextYAlignment = Enum.TextYAlignment.Top
    contentLbl.TextWrapped = true
    contentLbl.ZIndex = 50002
    contentLbl.Parent = box

    local btnCancelar = Instance.new("TextButton")
    btnCancelar.Name = "Cancelar"
    btnCancelar.Size = UDim2.new(0.5, -16, 0, 34)
    btnCancelar.Position = UDim2.new(0, 12, 1, -46)
    btnCancelar.BackgroundColor3 = COR_FUNDO
    btnCancelar.BackgroundTransparency = 1
    btnCancelar.BorderSizePixel = 0
    btnCancelar.Text = tostring(opts.CancelText or "Cancelar")
    btnCancelar.TextColor3 = COR_TEXTO
    btnCancelar.TextTransparency = 1
    btnCancelar.TextSize = 11
    btnCancelar.Font = Enum.Font.GothamBold
    btnCancelar.AutoButtonColor = false
    btnCancelar.ZIndex = 50002
    btnCancelar.Parent = box
    Instance.new("UICorner", btnCancelar).CornerRadius = UDim.new(0, 6)

    local cancelStroke = Instance.new("UIStroke", btnCancelar)
    cancelStroke.Color = COR_BORDA
    cancelStroke.Thickness = 1
    cancelStroke.Transparency = 1

    local btnConfirmar = Instance.new("TextButton")
    btnConfirmar.Name = "Confirmar"
    btnConfirmar.Size = UDim2.new(0.5, -16, 0, 34)
    btnConfirmar.Position = UDim2.new(0.5, 4, 1, -46)
    btnConfirmar.BackgroundColor3 = corDestaque
    btnConfirmar.BackgroundTransparency = 1
    btnConfirmar.BorderSizePixel = 0
    btnConfirmar.Text = tostring(opts.ConfirmText or "Confirmar")
    btnConfirmar.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnConfirmar.TextTransparency = 1
    btnConfirmar.TextSize = 11
    btnConfirmar.Font = Enum.Font.GothamBold
    btnConfirmar.AutoButtonColor = false
    btnConfirmar.ZIndex = 50002
    btnConfirmar.Parent = box
    Instance.new("UICorner", btnConfirmar).CornerRadius = UDim.new(0, 6)

    local tweenIn = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    TweenService:Create(overlay, tweenIn, { BackgroundTransparency = 0.45 }):Play()
    TweenService:Create(box, tweenIn, { BackgroundTransparency = 0, Position = UDim2.fromScale(0.5, 0.5) }):Play()
    TweenService:Create(boxStroke, tweenIn, { Transparency = 0 }):Play()
    TweenService:Create(titleLbl, tweenIn, { TextTransparency = 0 }):Play()
    TweenService:Create(linha, tweenIn, { BackgroundTransparency = 0.3 }):Play()
    TweenService:Create(contentLbl, tweenIn, { TextTransparency = 0 }):Play()
    TweenService:Create(btnCancelar, tweenIn, { BackgroundTransparency = 0, TextTransparency = 0 }):Play()
    TweenService:Create(cancelStroke, tweenIn, { Transparency = 0.25 }):Play()
    TweenService:Create(btnConfirmar, tweenIn, { BackgroundTransparency = 0, TextTransparency = 0 }):Play()

    local resolvido = false
    local function fechar(executou)
        if resolvido then return end
        resolvido = true
        tocarSomClique()

        local tweenOut = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        TweenService:Create(overlay, tweenOut, { BackgroundTransparency = 1 }):Play()
        TweenService:Create(box, tweenOut, { BackgroundTransparency = 1, Position = UDim2.fromScale(0.5, 0.52) }):Play()
        TweenService:Create(boxStroke, tweenOut, { Transparency = 1 }):Play()
        TweenService:Create(titleLbl, tweenOut, { TextTransparency = 1 }):Play()
        TweenService:Create(linha, tweenOut, { BackgroundTransparency = 1 }):Play()
        TweenService:Create(contentLbl, tweenOut, { TextTransparency = 1 }):Play()
        TweenService:Create(btnCancelar, tweenOut, { BackgroundTransparency = 1, TextTransparency = 1 }):Play()
        TweenService:Create(cancelStroke, tweenOut, { Transparency = 1 }):Play()
        TweenService:Create(btnConfirmar, tweenOut, { BackgroundTransparency = 1, TextTransparency = 1 }):Play()

        task.delay(0.18, function()
            if overlay and overlay.Parent then
                overlay:Destroy()
            end
            if executou and opts.Callback then
                pcall(opts.Callback)
            elseif (not executou) and opts.OnCancel then
                pcall(opts.OnCancel)
            end
        end)
    end

    btnCancelar.MouseButton1Click:Connect(function()
        fechar(false)
    end)

    btnConfirmar.MouseButton1Click:Connect(function()
        fechar(true)
    end)
end

-- ============================================================================
-- 1. UI.LabelWithTag
-- Uso: UI.LabelWithTag(Tabs.Player, { Title = "Modo VIP", Description = "...", Tag = "BETA", TagColor = COR_VERMELHO })
-- ============================================================================
function UI.LabelWithTag(parent, opts)
    opts = opts or {}

    local container = Instance.new("Frame", parent)
    container.Size = UDim2.new(1, -4, 0, opts.Description and 38 or 28)
    container.BackgroundColor3 = COR_SECUNDARIA
    container.BackgroundTransparency = TRANSP_CARDS
    container.BorderSizePixel = 0
    container.ZIndex = 6
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)

    local tagCor = opts.TagColor or _G.RD4X_COR_VERMELHO or COR_VERMELHO
    local tagTexto = tostring(opts.Tag or "NOVO")

    local tagBadge = Instance.new("Frame", container)
    tagBadge.AnchorPoint = Vector2.new(1, 0.5)
    tagBadge.Position = UDim2.new(1, -10, 0.5, 0)
    tagBadge.Size = UDim2.new(0, math.max(46, #tagTexto * 7 + 14), 0, 18)
    tagBadge.BackgroundColor3 = tagCor
    tagBadge.BackgroundTransparency = 0.15
    tagBadge.BorderSizePixel = 0
    tagBadge.ZIndex = 7
    Instance.new("UICorner", tagBadge).CornerRadius = UDim.new(1, 0)

    local tagStroke = Instance.new("UIStroke", tagBadge)
    tagStroke.Color = tagCor
    tagStroke.Thickness = 1
    tagStroke.Transparency = 0.25

    local tagLbl = Instance.new("TextLabel", tagBadge)
    tagLbl.Size = UDim2.new(1, 0, 1, 0)
    tagLbl.BackgroundTransparency = 1
    tagLbl.Text = tagTexto
    tagLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    tagLbl.TextSize = 9
    tagLbl.Font = Enum.Font.GothamBold
    tagLbl.ZIndex = 8

    local margemDireita = tagBadge.Size.X.Offset + 18

    local titleLbl = Instance.new("TextLabel", container)
    titleLbl.Size = UDim2.new(1, -margemDireita, 0, opts.Description and 16 or 28)
    titleLbl.Position = UDim2.new(0, 10, 0, opts.Description and 4 or 0)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = opts.Title or "Item"
    titleLbl.TextColor3 = COR_TEXTO
    titleLbl.TextSize = 11
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
    titleLbl.ZIndex = 7

    if opts.Description then
        local descLbl = Instance.new("TextLabel", container)
        descLbl.Size = UDim2.new(1, -margemDireita, 0, 14)
        descLbl.Position = UDim2.new(0, 10, 0, 20)
        descLbl.BackgroundTransparency = 1
        descLbl.Text = opts.Description
        descLbl.TextColor3 = COR_TEXTO_CINZA
        descLbl.TextSize = 9
        descLbl.Font = Enum.Font.Gotham
        descLbl.TextXAlignment = Enum.TextXAlignment.Left
        descLbl.TextTruncate = Enum.TextTruncate.AtEnd
        descLbl.ZIndex = 7
    end

    return {
        SetTag = function(novoTexto, novaCor)
            if novoTexto ~= nil then
                local str = tostring(novoTexto)
                tagLbl.Text = str
                tagBadge.Size = UDim2.new(0, math.max(46, #str * 7 + 14), 0, 18)
            end
            if novaCor then
                tagBadge.BackgroundColor3 = novaCor
                tagStroke.Color = novaCor
            end
        end
    }
end

-- ============================================================================
-- 2. UI.ColorPicker
-- Uso: UI.ColorPicker(Tabs.Rgb, { Name = "Cor Personalizada", Default = Color3.fromRGB(126, 42, 61), Callback = function(cor) end })
-- ============================================================================
function UI.ColorPicker(parent, opts)
    opts = opts or {}
    local corAtual = opts.Default or _G.RD4X_COR_VERMELHO or COR_VERMELHO
    local h, s, v = Color3.toHSV(corAtual)
    local aberto = false

    local container = Instance.new("Frame", parent)
    container.Size = UDim2.new(1, -4, 0, 32)
    container.BackgroundColor3 = COR_SECUNDARIA
    container.BackgroundTransparency = TRANSP_CARDS
    container.BorderSizePixel = 0
    container.ClipsDescendants = true
    container.ZIndex = 6
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)

    local headerBtn = Instance.new("TextButton", container)
    headerBtn.Size = UDim2.new(1, 0, 0, 32)
    headerBtn.BackgroundTransparency = 1
    headerBtn.Text = ""
    headerBtn.AutoButtonColor = false
    headerBtn.ZIndex = 7

    local titleLbl = Instance.new("TextLabel", headerBtn)
    titleLbl.Size = UDim2.new(1, -90, 1, 0)
    titleLbl.Position = UDim2.new(0, 10, 0, 0)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = opts.Name or "Cor"
    titleLbl.TextColor3 = COR_TEXTO
    titleLbl.TextSize = 10
    titleLbl.Font = Enum.Font.GothamMedium
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.ZIndex = 8

    local preview = Instance.new("Frame", headerBtn)
    preview.Size = UDim2.new(0, 36, 0, 18)
    preview.Position = UDim2.new(1, -46, 0.5, -9)
    preview.BackgroundColor3 = corAtual
    preview.BorderSizePixel = 0
    preview.ZIndex = 8
    Instance.new("UICorner", preview).CornerRadius = UDim.new(0, 4)

    local previewStroke = Instance.new("UIStroke", preview)
    previewStroke.Color = COR_BORDA
    previewStroke.Thickness = 1

    local painel = Instance.new("Frame", container)
    painel.Size = UDim2.new(1, -20, 0, 68)
    painel.Position = UDim2.new(0, 10, 0, 36)
    painel.BackgroundTransparency = 1
    painel.ZIndex = 7

    -- Barra de Matiz (Hue)
    local hueBar = Instance.new("TextButton", painel)
    hueBar.Size = UDim2.new(1, 0, 0, 14)
    hueBar.Position = UDim2.new(0, 0, 0, 2)
    hueBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    hueBar.BorderSizePixel = 0
    hueBar.Text = ""
    hueBar.AutoButtonColor = false
    hueBar.ZIndex = 8
    Instance.new("UICorner", hueBar).CornerRadius = UDim.new(1, 0)

    local grad = Instance.new("UIGradient", hueBar)
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
        ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
        ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0))
    })

    local hueKnob = Instance.new("Frame", hueBar)
    hueKnob.Size = UDim2.new(0, 10, 0, 18)
    hueKnob.AnchorPoint = Vector2.new(0.5, 0.5)
    hueKnob.Position = UDim2.new(h, 0, 0.5, 0)
    hueKnob.BackgroundColor3 = COR_TEXTO
    hueKnob.BorderSizePixel = 0
    hueKnob.ZIndex = 9
    Instance.new("UICorner", hueKnob).CornerRadius = UDim.new(1, 0)

    -- Paleta de cores rápidas + Caixa HEX
    local presets = {
        Color3.fromRGB(126, 42, 61),
        Color3.fromRGB(239, 68, 68),
        Color3.fromRGB(46, 204, 113),
        Color3.fromRGB(59, 130, 246),
        Color3.fromRGB(168, 85, 247),
        Color3.fromRGB(255, 255, 255)
    }

    local hexBox = Instance.new("TextBox", painel)
    hexBox.Size = UDim2.new(0, 78, 0, 22)
    hexBox.Position = UDim2.new(1, -78, 0, 26)
    hexBox.BackgroundColor3 = COR_FUNDO
    hexBox.BackgroundTransparency = TRANSP_INPUT
    hexBox.BorderSizePixel = 0
    hexBox.Text = "#" .. corAtual:ToHex():upper()
    hexBox.TextColor3 = COR_TEXTO
    hexBox.TextSize = 9
    hexBox.Font = Enum.Font.GothamBold
    hexBox.ClearTextOnFocus = false
    hexBox.ZIndex = 8
    Instance.new("UICorner", hexBox).CornerRadius = UDim.new(0, 4)

    local function aplicarCor(novaCor, disparar)
        corAtual = novaCor
        h, s, v = Color3.toHSV(corAtual)
        preview.BackgroundColor3 = corAtual
        hueKnob.Position = UDim2.new(math.clamp(h, 0, 1), 0, 0.5, 0)
        if not hexBox:IsFocused() then
            hexBox.Text = "#" .. corAtual:ToHex():upper()
        end
        if disparar and opts.Callback then
            pcall(opts.Callback, corAtual)
        end
    end

    for idx, pCor in ipairs(presets) do
        local swatch = Instance.new("TextButton", painel)
        swatch.Size = UDim2.new(0, 20, 0, 20)
        swatch.Position = UDim2.new(0, (idx - 1) * 24, 0, 27)
        swatch.BackgroundColor3 = pCor
        swatch.BorderSizePixel = 0
        swatch.Text = ""
        swatch.AutoButtonColor = false
        swatch.ZIndex = 8
        Instance.new("UICorner", swatch).CornerRadius = UDim.new(1, 0)

        swatch.MouseButton1Click:Connect(function()
            tocarSomClique()
            aplicarCor(pCor, true)
        end)
    end

    local arrastandoHue = false
    local function atualizarHuePorX(posX)
        local rel = math.clamp((posX - hueBar.AbsolutePosition.X) / math.max(hueBar.AbsoluteSize.X, 1), 0, 1)
        aplicarCor(Color3.fromHSV(rel, 0.9, 1), true)
    end

    hueBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            arrastandoHue = true
            atualizarHuePorX(input.Position.X)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if arrastandoHue and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            atualizarHuePorX(input.Position.X)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            arrastandoHue = false
        end
    end)

    hexBox.FocusLost:Connect(function()
        local hex = tostring(hexBox.Text or ""):gsub("#", ""):gsub("%s+", "")
        if #hex == 6 and hex:match("^[0-9a-fA-F]+$") then
            local ok, c = pcall(Color3.fromHex, hex)
            if ok and c then
                aplicarCor(c, true)
                return
            end
        end
        hexBox.Text = "#" .. corAtual:ToHex():upper()
    end)

    headerBtn.MouseButton1Click:Connect(function()
        aberto = not aberto
        tocarSomClique()
        TweenService:Create(container, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(1, -4, 0, aberto and 96 or 32)
        }):Play()
    end)

    return {
        Set = function(c)
            if typeof(c) == "Color3" then
                aplicarCor(c, true)
            end
        end,
        Get = function()
            return corAtual
        end
    }
end

-- ============================================================================
-- 3. UI.MultiToggle
-- Uso: UI.MultiToggle(Tabs.Player, { Name = "Modo", Options = { "Off", "Low", "High" }, CurrentOption = "Off", Callback = function(opt) end })
-- ============================================================================
function UI.MultiToggle(parent, opts)
    opts = opts or {}
    local opcoes = opts.Options or { "Off", "On" }
    local selecionada = opts.CurrentOption or opcoes[1]

    local container = Instance.new("Frame", parent)
    container.Size = UDim2.new(1, -4, 0, 50)
    container.BackgroundColor3 = COR_SECUNDARIA
    container.BackgroundTransparency = TRANSP_CARDS
    container.BorderSizePixel = 0
    container.ZIndex = 6
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)

    local titleLbl = Instance.new("TextLabel", container)
    titleLbl.Size = UDim2.new(1, -20, 0, 16)
    titleLbl.Position = UDim2.new(0, 10, 0, 4)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = opts.Name or "Seletor"
    titleLbl.TextColor3 = COR_TEXTO
    titleLbl.TextSize = 10
    titleLbl.Font = Enum.Font.GothamMedium
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.ZIndex = 7

    local bar = Instance.new("Frame", container)
    bar.Size = UDim2.new(1, -20, 0, 22)
    bar.Position = UDim2.new(0, 10, 0, 23)
    bar.BackgroundColor3 = COR_FUNDO
    bar.BackgroundTransparency = TRANSP_INPUT
    bar.BorderSizePixel = 0
    bar.ZIndex = 7
    Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 5)

    local grid = Instance.new("UIGridLayout", bar)
    grid.CellPadding = UDim2.new(0, 3, 0, 0)
    grid.CellSize = UDim2.new(1 / math.max(#opcoes, 1), -3, 1, -4)
    grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
    grid.VerticalAlignment = Enum.VerticalAlignment.Center
    grid.SortOrder = Enum.SortOrder.LayoutOrder

    local botoes = {}

    local function atualizarVisual()
        local corAtiva = _G.RD4X_COR_VERMELHO or COR_VERMELHO
        for nomeOpt, btn in pairs(botoes) do
            local ativo = (nomeOpt == selecionada)
            TweenService:Create(btn, TweenInfo.new(0.18), {
                BackgroundColor3 = ativo and corAtiva or COR_FUNDO,
                BackgroundTransparency = ativo and 0 or 1,
                TextColor3 = ativo and Color3.fromRGB(255, 255, 255) or COR_TEXTO_CINZA
            }):Play()
        end
    end

    for i, opt in ipairs(opcoes) do
        local chave = tostring(opt)
        local btn = Instance.new("TextButton", bar)
        btn.LayoutOrder = i
        btn.BackgroundColor3 = COR_FUNDO
        btn.BackgroundTransparency = 1
        btn.BorderSizePixel = 0
        btn.Text = chave
        btn.TextColor3 = COR_TEXTO_CINZA
        btn.TextSize = 9
        btn.Font = Enum.Font.GothamBold
        btn.AutoButtonColor = false
        btn.ZIndex = 8
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

        botoes[chave] = btn

        btn.MouseButton1Click:Connect(function()
            if selecionada == chave then return end
            selecionada = chave
            tocarSomClique()
            atualizarVisual()
            if opts.Callback then
                pcall(opts.Callback, selecionada)
            end
        end)
    end

    atualizarVisual()

    return {
        Set = function(v)
            local chave = tostring(v)
            if botoes[chave] then
                selecionada = chave
                atualizarVisual()
                if opts.Callback then
                    pcall(opts.Callback, selecionada)
                end
            end
        end,
        Get = function()
            return selecionada
        end
    }
end

-- ============================================================================
-- 4. UI.ConfirmButton
-- Uso: UI.ConfirmButton(Tabs.Servidor, { Name = "Limpar Tudo", Description = "...", ConfirmText = "Clique novamente para confirmar", Timeout = 3, Callback = function() end })
-- ============================================================================
function UI.ConfirmButton(parent, opts)
    opts = opts or {}
    local nomeOriginal = opts.Name or "Confirmar Ação"
    local descOriginal = opts.Description or ""
    local textoConfirmar = opts.ConfirmText or "Clique novamente para confirmar!"
    local tempoReset = tonumber(opts.Timeout) or 3
    local aguardandoConfirmacao = false
    local tentativaId = 0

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

    local stroke = Instance.new("UIStroke", container)
    stroke.Color = COR_BORDA
    stroke.Thickness = 1
    stroke.Transparency = 0.6

    local pad = Instance.new("UIPadding", container)
    pad.PaddingTop = UDim.new(0, 4)
    pad.PaddingBottom = UDim.new(0, 4)

    local title = Instance.new("TextLabel", container)
    title.Size = UDim2.new(1, -30, 0, 16)
    title.AutomaticSize = Enum.AutomaticSize.Y
    title.Position = UDim2.new(0, 10, 0, 0)
    title.BackgroundTransparency = 1
    title.Text = nomeOriginal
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
    desc.Text = descOriginal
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
    arrow.Text = "!"
    arrow.TextColor3 = COR_TEXTO_CINZA
    arrow.TextSize = 13
    arrow.Font = Enum.Font.GothamBold
    arrow.ZIndex = 7

    local function restaurarEstado()
        aguardandoConfirmacao = false
        title.Text = nomeOriginal
        desc.Text = descOriginal
        arrow.Text = "!"
        arrow.TextColor3 = COR_TEXTO_CINZA
        TweenService:Create(container, TweenInfo.new(0.18), {
            BackgroundColor3 = COR_SECUNDARIA
        }):Play()
        TweenService:Create(stroke, TweenInfo.new(0.18), {
            Color = COR_BORDA,
            Transparency = 0.6
        }):Play()
    end

    container.MouseButton1Click:Connect(function()
        tocarSomClique()
        local corAlerta = _G.RD4X_COR_VERMELHO or COR_VERMELHO

        if not aguardandoConfirmacao then
            aguardandoConfirmacao = true
            tentativaId = tentativaId + 1
            local idAtual = tentativaId

            title.Text = textoConfirmar
            desc.Text = "Expira em " .. tostring(tempoReset) .. "s..."
            arrow.Text = "?"
            arrow.TextColor3 = Color3.fromRGB(255, 255, 255)

            TweenService:Create(container, TweenInfo.new(0.18), {
                BackgroundColor3 = Color3.fromRGB(48, 22, 30)
            }):Play()
            TweenService:Create(stroke, TweenInfo.new(0.18), {
                Color = corAlerta,
                Transparency = 0
            }):Play()

            task.delay(tempoReset, function()
                if aguardandoConfirmacao and idAtual == tentativaId and container and container.Parent then
                    restaurarEstado()
                end
            end)
        else
            tentativaId = tentativaId + 1
            restaurarEstado()
            if opts.Callback then
                pcall(opts.Callback)
            end
        end
    end)

    return container
end

-- ============================================================================
-- 5. UI.BannerAlert
-- Uso: UI.BannerAlert(Tabs.Principal, { Title = "Atenção", Content = "...", Type = "warning" }) -- Type: "info", "warning", "success"
-- ============================================================================
function UI.BannerAlert(parent, opts)
    opts = opts or {}
    local tipo = tostring(opts.Type or "info"):lower()

    local corDestaque = Color3.fromRGB(59, 130, 246)
    local simbolo = "i"

    if tipo == "warning" or tipo == "error" or tipo == "alert" then
        corDestaque = _G.RD4X_COR_VERMELHO or COR_VERMELHO
        simbolo = "!"
    elseif tipo == "success" then
        corDestaque = COR_VERDE
        simbolo = "✓"
    end

    local container = Instance.new("Frame", parent)
    container.Size = UDim2.new(1, -4, 0, 0)
    container.AutomaticSize = Enum.AutomaticSize.Y
    container.BackgroundColor3 = COR_SECUNDARIA
    container.BackgroundTransparency = TRANSP_CARDS
    container.BorderSizePixel = 0
    container.ZIndex = 6
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 6)

    local stroke = Instance.new("UIStroke", container)
    stroke.Color = corDestaque
    stroke.Thickness = 1
    stroke.Transparency = 0.25

    local barraLateral = Instance.new("Frame", container)
    barraLateral.Size = UDim2.new(0, 3, 1, -10)
    barraLateral.Position = UDim2.new(0, 4, 0, 5)
    barraLateral.BackgroundColor3 = corDestaque
    barraLateral.BorderSizePixel = 0
    barraLateral.ZIndex = 7
    Instance.new("UICorner", barraLateral).CornerRadius = UDim.new(1, 0)

    local badge = Instance.new("TextLabel", container)
    badge.Size = UDim2.new(0, 18, 0, 18)
    badge.Position = UDim2.new(0, 14, 0, 8)
    badge.BackgroundColor3 = corDestaque
    badge.BackgroundTransparency = 0.2
    badge.BorderSizePixel = 0
    badge.Text = simbolo
    badge.TextColor3 = Color3.fromRGB(255, 255, 255)
    badge.TextSize = 11
    badge.Font = Enum.Font.GothamBold
    badge.ZIndex = 7
    Instance.new("UICorner", badge).CornerRadius = UDim.new(1, 0)

    local textHolder = Instance.new("Frame", container)
    textHolder.BackgroundTransparency = 1
    textHolder.Position = UDim2.new(0, 38, 0, 0)
    textHolder.Size = UDim2.new(1, -46, 0, 0)
    textHolder.AutomaticSize = Enum.AutomaticSize.Y
    textHolder.ZIndex = 7

    local pad = Instance.new("UIPadding", textHolder)
    pad.PaddingTop = UDim.new(0, 7)
    pad.PaddingBottom = UDim.new(0, 7)

    local list = Instance.new("UIListLayout", textHolder)
    list.Padding = UDim.new(0, 2)
    list.SortOrder = Enum.SortOrder.LayoutOrder

    local titleLbl = Instance.new("TextLabel", textHolder)
    titleLbl.Size = UDim2.new(1, 0, 0, 0)
    titleLbl.AutomaticSize = Enum.AutomaticSize.Y
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = opts.Title or "Aviso"
    titleLbl.TextColor3 = COR_TEXTO
    titleLbl.TextSize = 11
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.TextWrapped = true
    titleLbl.ZIndex = 8

    local contentLbl = Instance.new("TextLabel", textHolder)
    contentLbl.Size = UDim2.new(1, 0, 0, 0)
    contentLbl.AutomaticSize = Enum.AutomaticSize.Y
    contentLbl.BackgroundTransparency = 1
    contentLbl.Text = opts.Content or ""
    contentLbl.TextColor3 = COR_TEXTO_CINZA
    contentLbl.TextSize = 10
    contentLbl.Font = Enum.Font.Gotham
    contentLbl.TextXAlignment = Enum.TextXAlignment.Left
    contentLbl.TextWrapped = true
    contentLbl.ZIndex = 8

    return {
        SetText = function(novoTitulo, novoConteudo)
            if novoTitulo ~= nil then titleLbl.Text = tostring(novoTitulo) end
            if novoConteudo ~= nil then contentLbl.Text = tostring(novoConteudo) end
        end
    }
end

_G.RD4X_UI = UI

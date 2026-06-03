-- ============================================================
-- HUD de Emoções - Figura 0.1.5+1.20.1
-- ============================================================

local nomeModelo = "model"

local function pegarAnim(nome)
    local ok, anim = pcall(function()
        return animations[nomeModelo][nome]
    end)

    return (ok and anim) or nil
end

local animacoes = {
    Normal = pegarAnim("Normal"),
    Feliz  = pegarAnim("Feliz"),
    Triste = pegarAnim("Triste"),
    Raiva  = pegarAnim("Raiva")
}

local listaEmocoes = {
    { nome = "Normal", item = "minecraft:white_wool"  },
    { nome = "Feliz",  item = "minecraft:yellow_wool" },
    { nome = "Triste", item = "minecraft:blue_wool"   },
    { nome = "Raiva",  item = "minecraft:red_wool"    }
}

local emocaoAtual = "Normal"
local guiAtiva = true

-- ============================================================
-- ANIMAÇÕES
-- ============================================================

local function pararTodasAnimacoes()
    for _, anim in pairs(animacoes) do
        if anim then
            anim:stop()
        end
    end
end

local function setEmocao(nome)
    pararTodasAnimacoes()

    emocaoAtual = nome

    if animacoes[nome] then
        animacoes[nome]:play()
    end
end

-- ============================================================
-- ACTION WHEEL
-- ============================================================

local paginaPrincipal = action_wheel:newPage()
local paginaEmocoes = action_wheel:newPage()

action_wheel:setPage(paginaPrincipal)

local botaoHUD = paginaPrincipal:newAction()
    :title("Ativar/Desativar HUD")
    :item("minecraft:bedrock")
    :toggleItem("minecraft:bedrock")
    :onToggle(function(state)
        guiAtiva = state
    end)

botaoHUD:toggled(true)

paginaPrincipal:newAction()
    :title("Emocoes")
    :item("minecraft:jukebox")
    :onLeftClick(function()
        action_wheel:setPage(paginaEmocoes)
    end)

for _, emocao in ipairs(listaEmocoes) do
    paginaEmocoes:newAction()
        :title(emocao.nome)
        :item(emocao.item)
        :onLeftClick(function()
            setEmocao(emocao.nome)
        end)
end

paginaEmocoes:newAction()
    :title("Voltar")
    :item("minecraft:barrier")
    :onLeftClick(function()
        action_wheel:setPage(paginaPrincipal)
    end)

-- ============================================================
-- HUD
-- ============================================================

local textLabel = models:newText("hudLabel")
local textValor = models:newText("hudValor")

textLabel:setText("Emocoes:")
textValor:setText(emocaoAtual)

function events.tick()
    textValor:setText(emocaoAtual)

    textLabel:setPos(-200, 100, 0)
    textValor:setPos(-120, 100, 0)
end
    pcall(function()
        renderer:text("Emocoes: "..emocaoAtual, 10, 10)
    end)

-- ============================================================
-- INICIALIZAÇÃO
-- ============================================================

pararTodasAnimacoes()

if animacoes.Normal then
    animacoes.Normal:play()
end
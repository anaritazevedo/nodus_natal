local Tunnel = module("vrp","lib/Tunnel")
local Proxy  = module("vrp","lib/Proxy")
vRP          = Proxy.getInterface("vRP")

local PERMISSAO_ADMIN = Config.AdminPermission
local ITEM_COIN       = Config.ItemCoin
local isCollecting = {}
local specialEventActive = false

-- Comando /playNatal
RegisterCommand("playNatal", function(source)
    local user_id = vRP.getUserId(source)
    if not user_id or not vRP.hasPermission(user_id, PERMISSAO_ADMIN) then
        TriggerClientEvent("Notify", source, "vermelho", "<b>" .. Config.EventName .. "</b><br>Sem permissão!", 5000)
        return
    end
    TriggerClientEvent("nodus_natal:dicaGlobal", -1, Config.Locations[1].dica)
end)

-- Comando /eventosurpresa (AGORA USA A LISTA ESPECIAL)
RegisterCommand("eventosurpresa", function(source)
    local user_id = vRP.getUserId(source)
    if not user_id or not vRP.hasPermission(user_id, PERMISSAO_ADMIN) then
        TriggerClientEvent("Notify", source, "vermelho", "Sem permissão!", 5000)
        return
    end

    if specialEventActive then
        TriggerClientEvent("Notify", source, "amarelo", "Já existe um evento especial ativo!", 5000)
        return
    end

    specialEventActive = true
    
    -- Sorteia da lista SpecialLocations
    local randIndex = math.random(#Config.SpecialLocations)
    local loc = Config.SpecialLocations[randIndex]

    -- Envia coords e a DICA ESPECIAL
    TriggerClientEvent("nodus_natal:iniciarEventoEspecial", -1, loc.coords, loc.dica)
    TriggerClientEvent("Notify", -1, "verde", "<b>PRESENTE ESPECIAL!</b><br>Evento iniciado!<br>Olhe a dica no topo da tela!", 15000)
end)

-- Coleta Normal
RegisterNetEvent("nodus_natal:coletouPresente")
AddEventHandler("nodus_natal:coletouPresente", function(etapa)
    local src = source
    local user_id = vRP.getUserId(src)
    if not user_id or isCollecting[user_id] then return end

    isCollecting[user_id] = true

    local moedasGanhas = math.random(Config.CoinAmount.min, Config.CoinAmount.max)
    vRP.giveInventoryItem(user_id, ITEM_COIN, moedasGanhas, true)
    
    TriggerClientEvent("Notify", src, "verde", "<b>FELIZ NATAL!</b><br>Você encontrou " .. moedasGanhas .. " Tokens!", 5000)
    TriggerClientEvent("nodus_natal:proximaDica", src, etapa + 1)

    SetTimeout(5000, function() isCollecting[user_id] = nil end)
end)

-- Coleta Especial
RegisterNetEvent("nodus_natal:coletouEspecial")
AddEventHandler("nodus_natal:coletouEspecial", function()
    local src = source
    local user_id = vRP.getUserId(src)
    
    if not specialEventActive then 
        TriggerClientEvent("Notify", src, "vermelho", "Este presente já foi pego!", 5000)
        return 
    end

    specialEventActive = false

    local moedasGanhas = math.random(Config.SpecialRewardAmount.min, Config.SpecialRewardAmount.max)
    vRP.giveInventoryItem(user_id, ITEM_COIN, moedasGanhas, true)
    
    local msgRecompensas = "Ganhou " .. moedasGanhas .. " Tokens"

    if Config.SpecialExtraItems then
        for _, reward in ipairs(Config.SpecialExtraItems) do
            local chance = math.random(100)
            if chance <= reward.chance then
                local amount = math.random(reward.min, reward.max)
                vRP.giveInventoryItem(user_id, reward.item, amount, true)
                msgRecompensas = msgRecompensas .. ", " .. amount .. "x " .. reward.item
            end
        end
    end

    local identity = vRP.getUserIdentity(user_id)
    local nome = identity and identity.name or "Alguém"
    
    TriggerClientEvent("Notify", src, "sucesso", "<b>PARABÉNS!</b><br>" .. msgRecompensas .. "!", 10000)
    TriggerClientEvent("Notify", -1, "amarelo", "<b>EVENTO ENCERRADO!</b><br>" .. nome .. " encontrou o Presente Especial!", 10000)

    TriggerClientEvent("nodus_natal:removerEventoEspecial", -1)
end)

-- Restaurar Skin
RegisterServerEvent("nodus_natal:reapplySkin")
AddEventHandler("nodus_natal:reapplySkin",function()
    local source = source
    local user_id = vRP.getUserId(source)
    if user_id then
        TriggerClientEvent("barbershop:apply",source,vRP.userData(user_id,"Barbershop"))
        TriggerClientEvent("skinshop:apply",source,vRP.userData(user_id,"Clothings"))
        TriggerClientEvent("tattoos:apply",source,vRP.userData(user_id,"Tatuagens"))
        TriggerClientEvent("Notify", source, "aviso", "<b>Efeito acabou!</b><br>Você voltou ao normal.", 5000)
    end
end)
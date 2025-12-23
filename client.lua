if _G.NodusNatalClientLoaded then return end
_G.NodusNatalClientLoaded = true

local etapaAtiva = 0
local pressedCooldown = false
local spawnedObject = nil
local spawnedObjectStep = -1
local oldModel = nil 

-- Variáveis do Evento Especial
local specialCoords = nil
local specialObject = nil
local specialHint = nil -- Nova variável para a dica especial

-- Função de Texto na Tela
function drawTxt(text, font, x, y, scale, r, g, b, a)
    SetTextFont(font)
    SetTextScale(scale, scale)
    SetTextColour(r, g, b, a)
    SetTextOutline()
    SetTextCentre(1)
    SetTextEntry("STRING")
    AddTextComponentString(text)
    DrawText(x, y)
end

-- ====================================================================================
-- EVENTOS SEQUENCIAIS (NORMAL)
-- ====================================================================================
RegisterNetEvent("nodus_natal:syncProgress")
AddEventHandler("nodus_natal:syncProgress", function(etapaSalva)
    etapaAtiva = etapaSalva
    if etapaAtiva > 0 then
        TriggerEvent("Notify", "info", "<b>" .. Config.EventName .. "</b><br>Continue procurando!", 5000)
    end
end)

RegisterNetEvent("nodus_natal:dicaGlobal")
AddEventHandler("nodus_natal:dicaGlobal", function(msg)
    etapaAtiva = 1
    TriggerEvent("Notify", "azul", "<b>" .. Config.EventName .. "</b><br><b>Evento Iniciado!</b><br>Olhe a dica na tela!", 10000)
end)

RegisterNetEvent("nodus_natal:proximaDica")
AddEventHandler("nodus_natal:proximaDica", function(proximaEtapa)
    Citizen.Wait(500)

    if spawnedObject and DoesEntityExist(spawnedObject) then DeleteEntity(spawnedObject) end
    spawnedObject = nil
    spawnedObjectStep = -1

    if proximaEtapa and Config.Locations[proximaEtapa] and proximaEtapa <= #Config.Locations then
        etapaAtiva = proximaEtapa
        TriggerEvent("Notify", "amarelo", "<b>NOVA PISTA!</b><br>Olhe no rodapé da tela.", 5000)
    else
        etapaAtiva = 0
        TriggerEvent("Notify", "verde", "<b>" .. Config.EventName .. "</b><br>Evento Finalizado! Feliz Natal!", 15000)
    end
end)

-- ====================================================================================
-- EVENTO ESPECIAL (ALEATÓRIO / SURPRESA)
-- ====================================================================================
RegisterNetEvent("nodus_natal:iniciarEventoEspecial")
AddEventHandler("nodus_natal:iniciarEventoEspecial", function(coords, dica)
    specialCoords = coords
    specialHint = dica -- Salva a dica recebida
    
    local blip = AddBlipForCoord(coords.x, coords.y, coords.z)
    SetBlipSprite(blip, 1)
    SetBlipColour(blip, 5)
    SetBlipScale(blip, 0.8)
    SetBlipAsShortRange(blip, false)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("Presente Especial")
    EndTextCommandSetBlipName(blip)
    
    SetTimeout(600000, function() if DoesBlipExist(blip) then RemoveBlip(blip) end end)
end)

RegisterNetEvent("nodus_natal:removerEventoEspecial")
AddEventHandler("nodus_natal:removerEventoEspecial", function()
    specialCoords = nil
    specialHint = nil
    if specialObject and DoesEntityExist(specialObject) then
        DeleteEntity(specialObject)
        specialObject = nil
    end
end)

-- ====================================================================================
-- TRANSFORMAÇÃO
-- ====================================================================================
RegisterNetEvent("nodus_natal:aplicarSkin")
AddEventHandler("nodus_natal:aplicarSkin", function(modelName)
    local ped = PlayerPedId()
    if not oldModel then oldModel = GetEntityModel(ped) end

    local model = GetHashKey(modelName)
    RequestModel(model)
    while not HasModelLoaded(model) do Citizen.Wait(10) end

    SetPlayerModel(PlayerId(), model)
    SetModelAsNoLongerNeeded(model)
    TriggerEvent("Notify", "sucesso", "<b>Mágica de Natal!</b><br>Você se transformou!", 5000)

    Citizen.Wait(30000)

    if oldModel then
        RequestModel(oldModel)
        while not HasModelLoaded(oldModel) do Citizen.Wait(10) end
        SetPlayerModel(PlayerId(), oldModel)
        SetModelAsNoLongerNeeded(oldModel)
        oldModel = nil
    end
    TriggerServerEvent("nodus_natal:reapplySkin")
end)

-- ====================================================================================
-- THREAD PRINCIPAL
-- ====================================================================================
CreateThread(function()
    while true do
        local sleep = 1000
        local ped = PlayerPedId()
        local p = GetEntityCoords(ped)

        -- 1. Lógica do Evento Sequencial (Pessoal)
        if etapaAtiva > 0 and Config.Locations[etapaAtiva] then
            sleep = 0
            
            -- Dica Normal (Branca) - Posição 0.93 (Rodapé)
            local textoDica = Config.Locations[etapaAtiva].dica
            drawTxt("~y~PISTA ATUAL:~w~ " .. textoDica, 4, 0.5, 0.93, 0.50, 255, 255, 255, 200)

            local e = Config.Locations[etapaAtiva]

            if etapaAtiva ~= spawnedObjectStep then
                if spawnedObject and DoesEntityExist(spawnedObject) then DeleteEntity(spawnedObject) end
                local model = GetHashKey(Config.ObjectModel)
                RequestModel(model)
                while not HasModelLoaded(model) do Wait(10) end
                spawnedObject = CreateObject(model, e.coords.x, e.coords.y, e.coords.z, true, true, false)
                PlaceObjectOnGroundProperly(spawnedObject)
                FreezeEntityPosition(spawnedObject, true)
                spawnedObjectStep = etapaAtiva
            end

            if spawnedObject and DoesEntityExist(spawnedObject) then
                local objCoords = GetEntityCoords(spawnedObject)
                local dist = #(p - objCoords)
                if dist < 10.0 then
                    DrawText3D(objCoords.x, objCoords.y, objCoords.z + 1.5, "~g~[E]~w~ Coletar Presente")
                    if dist < Config.InteractDistance and IsControlJustPressed(0, Config.InteractKey) and not pressedCooldown and not IsPauseMenuActive() then
                        pressedCooldown = true
                        playAnim(ped)
                        TriggerServerEvent("nodus_natal:coletouPresente", etapaAtiva)
                        if spawnedObject then DeleteEntity(spawnedObject) end
                        spawnedObject = nil
                        spawnedObjectStep = -1
                        SetTimeout(1000, function() pressedCooldown = false end)
                    end
                end
            end
        else
            if spawnedObject and DoesEntityExist(spawnedObject) then DeleteEntity(spawnedObject); spawnedObject = nil end
        end

        -- 2. Lógica do Evento Especial (Global)
        if specialCoords then
            if sleep > 0 then sleep = 500 end -- Se não tiver dica normal, roda a 500, senão mantém 0
            
            -- SE TIVER DICA ESPECIAL, MOSTRA NA TELA (Laranja) - Posição 0.88 (Acima da normal)
            if specialHint then
                sleep = 0
                drawTxt("~p~EVENTO ESPECIAL:~w~ " .. specialHint, 4, 0.5, 0.88, 0.50, 255, 180, 50, 255)
            end

            local distEspecial = #(p - specialCoords)
            if distEspecial < Config.DrawDistance then
                if not specialObject or not DoesEntityExist(specialObject) then
                    local sModel = GetHashKey(Config.SpecialModel)
                    RequestModel(sModel)
                    while not HasModelLoaded(sModel) do Wait(10) end
                    specialObject = CreateObject(sModel, specialCoords.x, specialCoords.y, specialCoords.z, true, true, false)
                    PlaceObjectOnGroundProperly(specialObject)
                    FreezeEntityPosition(specialObject, true)
                end

                local sCoords = GetEntityCoords(specialObject)
                if distEspecial < 10.0 then
                    sleep = 0
                    DrawText3D(sCoords.x, sCoords.y, sCoords.z + 1.5, "~y~[E]~w~ PEGAR PRESENTE ESPECIAL")
                    if distEspecial < Config.InteractDistance and IsControlJustPressed(0, Config.InteractKey) and not pressedCooldown and not IsPauseMenuActive() then
                        pressedCooldown = true
                        playAnim(ped)
                        TriggerServerEvent("nodus_natal:coletouEspecial")
                        if specialObject then DeleteEntity(specialObject); specialObject = nil end
                        specialCoords = nil
                        specialHint = nil
                        SetTimeout(1000, function() pressedCooldown = false end)
                    end
                end
            else
                if specialObject and DoesEntityExist(specialObject) then DeleteEntity(specialObject); specialObject = nil end
            end
        end

        Wait(sleep)
    end
end)

-- Função auxiliar de animação
function playAnim(ped)
    local animDict = Config.Animation.dict
    RequestAnimDict(animDict)
    while not HasAnimDictLoaded(animDict) do Citizen.Wait(100) end
    DisableAllControlActions(0)
    TaskPlayAnim(ped, animDict, Config.Animation.name, 8.0, -8.0, -1, 1, 0, false, false, false)
    Citizen.Wait(Config.Animation.duration)
    ClearPedTasks(ped)
    EnableAllControlActions(0)
end

function DrawText3D(x, y, z, text)
    local onScreen,_x,_y = World3dToScreen2d(x, y, z)
    local px,py,pz = table.unpack(GetGameplayCamCoords())
    local dist = #(vector3(px,py,pz) - vector3(x,y,z))
    if onScreen then
        local scale = (1.0 / math.max(dist, 0.0001)) * 1.2
        local fov = (1.0 / GetGameplayCamFov()) * 100.0
        scale = scale * fov
        SetTextScale(0.0 * scale, 0.40 * scale)
        SetTextFont(4)
        SetTextProportional(1)
        SetTextColour(255, 255, 255, 255)
        SetTextDropshadow(0, 0, 0, 0, 255)
        SetTextEdge(2, 0, 0, 0, 150)
        SetTextOutline()
        SetTextEntry("STRING")
        SetTextCentre(1)
        AddTextComponentString(text)
        DrawText(_x, _y)
    end
end
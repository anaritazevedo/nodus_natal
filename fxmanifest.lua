fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'Ana Rita Azevedo'
description 'nodus_natal - Caça aos Presentes de Natal'

-- ESTA LINHA CONSERTA O ERRO VERMELHO DO CONSOLE
shared_script 'config.lua'

-- Validar se o vRP está disponível antes de carregar os scripts dependentes
if not pcall(function() require("vrp") end) then
    print("Erro: vRP não encontrado. Certifique-se de que o vRP está instalado corretamente.")
    return
end

server_scripts {
    '@vrp/lib/utils.lua',
    'server.lua',
}

client_scripts {
    'client.lua'
}
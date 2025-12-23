fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'Ana Rita Azevedo'
description 'nodus_natal - Caça aos Presentes de Natal'

shared_script 'config.lua'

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
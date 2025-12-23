Config = {}

-- Configurações Gerais
Config.EventName = "NATAL DA CIDADE"
Config.AdminPermission = "Admin"
Config.InteractKey = 38
Config.InteractDistance = 5.0
Config.DrawDistance = 150.0

-- Modelos dos Objetos
Config.ObjectModel = "prop_xmas_tree_int"     -- Normal
Config.SpecialModel = "prop_prlg_snowpile"    -- Especial (Pilha de Neve)

-- Animação "Procurar"
Config.Animation = {
    dict = "amb@world_human_bum_wash@male@high@base",
    name = "base",
    duration = 4000
}

-- CONFIGURAÇÃO DE RECOMPENSAS
Config.ItemCoin = "TokenNatal"

-- 1. Recompensa Normal
Config.CoinAmount = { min = 3, max = 5 }

-- 2. Recompensa Especial
Config.SpecialRewardAmount = { min = 15, max = 30 }

-- 3. ITENS EXTRAS ALEATÓRIOS (Evento Especial)
Config.SpecialExtraItems = {
    { item = "TokenNatal",    min = 1, max = 2, chance = 100 },
    { item = "radio",       min = 1, max = 1, chance = 50  },
    { item = "dollarz",      min = 5000, max = 10000, chance = 20 },
    { item = "gps",          min = 1, max = 1, chance = 1   }
}

-- LOCAIS DA CAÇA SEQUENCIAL (Normal)
Config.Locations = {
    { coords = vector3(-1724.96,-192.06,60.09), dica = "O Grinch tentou enterrar o Natal onde tudo termina..." },
    { coords = vector3(-766.94,-23.41,41.08), dica = "Nem ajoelhado pedi tanto presente quanto aqui." },
    { coords = vector3(110.76,-1313.85,29.2), dica = "Luzes vermelhas que não são da árvore de natal..." },
    { coords = vector3(914.06,56.55,80.9), dica = "Apostei meus presentes e perdi tudo na sorte." },
    { coords = vector3(-496.2,7372.8,12.86), dica = "Um lugar quieto demais para a noite feliz." },
    { coords = vector3(324.95,3570.2,33.62), dica = "Deveria ter risadas de duendes, mas só há vazio nos corredores." },
    { coords = vector3(3426.44,5174.64,7.41), dica = "Eu rodo e ilumino o mar para o trenó passar." },
    { coords = vector3(191.5,-994.12,30.09), dica = "Entre o verde da natureza, um presente foi deixado." },
    { coords = vector3(-1871.77,-368.62,49.47), dica = "Confessei que fui um bom menino, mas ninguém ouviu." },
}

-- LOCAIS DO EVENTO SURPRESA (Apenas para o comando /eventosurpresa)
-- Coloque aqui coordenadas diferentes ou mais difíceis!
Config.SpecialLocations = {
    { coords = vector3(198.85,-934.33,30.68), dica = "SURPRESA: Estou na praça central, onde todos se encontram!" },
    { coords = vector3(-1042.34,-2745.56,21.36), dica = "SURPRESA: Perto do aeroporto, esperando o voo do Noel." },
    { coords = vector3(130.85,-1284.14,29.27), dica = "SURPRESA: Onde a noite é uma criança e as luzes neon brilham." },
    { coords = vector3(1850.55,3685.55,34.27), dica = "SURPRESA: No deserto, onde a areia parece neve." },
}
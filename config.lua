Config = {}

Config.EventName = "NATAL DA CIDADE"
Config.AdminPermission = "Admin"
Config.InteractKey = 38
Config.InteractDistance = 5.0
Config.DrawDistance = 150.0

Config.ObjectModel = "prop_xmas_tree_int"
Config.SpecialModel = "prop_prlg_snowpile"

Config.Animation = {
    dict = "amb@world_human_bum_wash@male@high@base",
    name = "base",
    duration = 4000
}

Config.ItemCoin = "TokenNatal"

Config.CoinAmount = { min = 3, max = 5 }

Config.SpecialRewardAmount = { min = 15, max = 30 }

Config.SpecialExtraItems = {
    { item = "TokenNatal",    min = 1, max = 2, chance = 100 },
    { item = "radio",       min = 1, max = 1, chance = 50  },
    { item = "dollarz",      min = 5000, max = 10000, chance = 20 },
    { item = "gps",          min = 1, max = 1, chance = 1   }
}

Config.Locations = { --insira suas coordenadas aqui
    { coords = vector3(-1724.96,-192.06,60.09), dica = "O Grinch tentou enterrar o Natal onde tudo termina..." },

}

Config.SpecialLocations = { --insira suas coordenadas aqui
    { coords = vector3(198.85,-934.33,30.68), dica = "SURPRESA: Estou na praça central, onde todos se encontram!" },

}
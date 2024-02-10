Config = {}

Config.hideWhenMasked = true -- Hide the tag/nick when the player is wearing a mask

Config.showDistance = 10.0 -- The distance to show the tag/nick

Config.commands = {
    add_friend = {cmd = 'amigo', suggestion = 'Agregar conocido'}, -- Agregar como amigo
}

Config.discordWebhook = 'https://discord.com/api/webhooks/yourwebhookhere' -- Your discord webhook here

Config.maxLenghtNickname = 20
Config.tagLenght = 4

Config.messages = {
    friend_added = '¡%s ha sido agregado a tu lista de conocidos!',
    error_adding_friend = 'Ha ocurrido un error al agregar a este conocido...',
    no_tag_provided = 'Debes ingresar un tag.',
    no_nick_provided = 'Debes ingresar un apodo.',
    nick_too_long = 'El apodo no puede tener más de '..Config.maxLenghtNickname..' caracteres.',
    player_not_online = 'No hay nadie con ese tag...',
    cant_add_yourself = 'No puedes agregarte a ti mismo...',
    already_friend = 'Ya tienes a ese conocido en tu lista...',
}
Config = {}

Config.commands = {
    add_friend = {cmd = 'amigo', suggestion = 'Agregar conocido'}, -- Agregar como amigo
}

Config.maxLenghtNickname = 20
Config.tagLenght = 4

Config.messages = {
    friend_added = '¡%s ha sido agregado a tu lista de conocidos!',
    no_tag_provided = 'Debes ingresar un tag.',
    no_nick_provided = 'Debes ingresar un apodo.',
    nick_too_long = 'El apodo no puede tener más de '..Config.maxLenghtNickname..' caracteres.',
}

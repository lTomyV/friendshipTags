fx_version 'cerulean'
game 'gta5'
lua54 'yes'
version '2.0.0'

shared_scripts {
    'config.lua'
}

client_scripts {
    'client/main.lua',
    'client/events.lua',
    'client/functions.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/callbacks.lua',
    'server/commands.lua',
    'server/functions.lua',
    'server/events.lua'
}

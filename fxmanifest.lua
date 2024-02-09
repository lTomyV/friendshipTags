fx_version 'cerulean'
game 'gta5'
lua54 'yes'
version '2.0.0'

shared_scripts {
    'config.lua'
}

client_scripts {
    'client/cl.lua',
    'client/functions.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/sv.lua',
    'server/commands.lua',
    'server/functions.lua'
}

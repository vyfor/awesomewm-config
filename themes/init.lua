local fs = require 'gears.filesystem'
local beautiful = require 'beautiful'

local theme = 'material'

local theme_path = fs.get_configuration_dir() .. '/themes/' .. theme .. '.lua'
beautiful.init(theme_path)

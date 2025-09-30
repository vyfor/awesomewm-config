local awful = require 'awful'
local gears = require 'gears'
local beautiful = require 'beautiful'

client.connect_signal('manage', function(c)
  if awesome.startup and not c.size_hints.user_position and not c.size_hints.program_position then
    awful.placement.no_offscreen(c)
  end
  if not c.fullscreen then
    c.shape = function(cr, w, h) gears.shape.rounded_rect(cr, w, h, beautiful.border_radius) end
  end
end)

client.connect_signal('request::geometry', function(c)
  if not c.fullscreen and not c.maximized then
    c.shape = function(cr, w, h) gears.shape.rounded_rect(cr, w, h, beautiful.border_radius) end
  else
    c.shape = function(cr, w, h) gears.shape.rectangle(cr, w, h) end
  end
end)

client.connect_signal(
  'mouse::enter',
  function(c) c:emit_signal('request::activate', 'mouse_enter', { raise = false }) end
)

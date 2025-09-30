local awful = require 'awful'

awful.screen.connect_for_each_screen(function(s)
  awful.tag(
    { 'I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X' },
    s,
    awful.layout.layouts[1]
  )

  awful.tag.add('S', {
    screen = s,
    layout = awful.layout.suit.floating,
    gap = 10,
    selected = false,
  })
end)

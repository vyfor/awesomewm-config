local awful = require 'awful'
local beautiful = require 'beautiful'

awful.rules.rules = {
  {
    rule = {},
    properties = {
      border_width = beautiful.border_width,
      border_color = beautiful.border_normal,
      focus = awful.client.focus.filter,
      raise = true,
      keys = clientkeys,
      buttons = clientbuttons,
      screen = awful.screen.preferred,
      placement = awful.placement.centered
        + awful.placement.no_offscreen
        + awful.placement.no_overlap,
    },
  },

  {
    rule_any = {
      instance = {
        'DTA',
        'copyq',
        'pinentry',
      },
      class = {
        'Arandr',
        'Blueman-manager',
        'Gpick',
        'Kruler',
        'Sxiv',
        'Wpa_gui',
        'veromix',
        'xtightvncviewer',
      },

      name = {
        'Event Tester',
      },
      role = {
        'AlarmWindow',
        'ConfigManager',
        'pop-up',
      },
    },
    properties = { floating = true },
  },

  {
    rule_any = {
      type = { 'normal', 'dialog' },
      properties = { requests_no_titlebar = false },
    },
    properties = { titlebars_enabled = true },
  },
}

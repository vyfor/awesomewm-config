local awful = require 'awful'
local gears = require 'gears'
local tabbed = require 'lib.bling.module.tabbed'

modkey = 'Mod4'

globalkeys = gears.table.join(
  awful.key({ modkey }, 'q', function()
    local c = client.focus
    if c then c:kill() end
  end, { description = 'kill focused client', group = 'client' }),
  awful.key {
    modifiers = { modkey },
    key = 'Tab',
    on_press = function() tabbed.pick_by_direction 'right' end,
  },
  awful.key {
    modifiers = { modkey, 'Shift' },
    key = 'Tab',
    on_press = function() tabbed.pick_by_direction 'left' end,
  },

  -- Applications
  awful.key(
    { modkey },
    'Return',
    function() awful.spawn(terminal) end,
    { description = 'open terminal (alacritty)', group = 'launcher' }
  ),
  awful.key(
    { modkey },
    'b',
    function() awful.spawn 'floorp' end,
    { description = 'open browser (floorp)', group = 'launcher' }
  ),
  awful.key(
    { modkey },
    'e',
    function() awful.spawn 'thunar' end,
    { description = 'open file manager (thunar)', group = 'launcher' }
  ),
  awful.key(
    { modkey },
    'space',
    function() awful.spawn 'rofi -show drun' end,
    { description = 'rofi launcher', group = 'launcher' }
  ),
  awful.key(
    { modkey },
    'v',
    function() awful.spawn.with_shell '~/.config/bspwm/rofi_clipboard.sh' end,
    { description = 'rofi clipboard', group = 'launcher' }
  ),

  -- Screenshots
  awful.key(
    {},
    'Print',
    function() awful.spawn.with_shell 'maim -s | xclip -selection clipboard -t image/png' end,
    { description = 'screenshot area to clipboard', group = 'screenshot' }
  ),
  awful.key(
    { 'Shift' },
    'Print',
    function() awful.spawn.with_shell 'maim | xclip -selection clipboard -t image/png' end,
    { description = 'screenshot fullscreen to clipboard', group = 'screenshot' }
  ),

  -- Tag navigation
  awful.key(
    { modkey },
    'Left',
    awful.tag.viewprev,
    { description = 'view previous', group = 'tag' }
  ),
  awful.key({ modkey }, 'Right', awful.tag.viewnext, { description = 'view next', group = 'tag' }),
  awful.key(
    { modkey },
    'bracketleft',
    awful.tag.viewprev,
    { description = 'view previous tag', group = 'tag' }
  ),
  awful.key(
    { modkey },
    'bracketright',
    awful.tag.viewnext,
    { description = 'view next tag', group = 'tag' }
  ),
  awful.key(
    { modkey },
    'Escape',
    awful.tag.history.restore,
    { description = 'go back', group = 'tag' }
  ),

  -- Client focus (vim keys)
  awful.key(
    { modkey },
    'j',
    function() awful.client.focus.byidx(1) end,
    { description = 'focus next by index', group = 'client' }
  ),
  awful.key(
    { modkey },
    'k',
    function() awful.client.focus.byidx(-1) end,
    { description = 'focus previous by index', group = 'client' }
  ),
  awful.key(
    { modkey },
    'h',
    function() awful.client.focus.bydirection 'left' end,
    { description = 'focus left', group = 'client' }
  ),
  awful.key(
    { modkey },
    'l',
    function() awful.client.focus.bydirection 'right' end,
    { description = 'focus right', group = 'client' }
  ),

  -- Cycle through clients
  awful.key(
    { modkey },
    'c',
    function() awful.client.focus.byidx(1) end,
    { description = 'focus next client', group = 'client' }
  ),
  awful.key(
    { modkey, 'Shift' },
    'c',
    function() awful.client.focus.byidx(-1) end,
    { description = 'focus previous client', group = 'client' }
  ),

  -- Swap clients (vim keys)
  awful.key(
    { modkey, 'Shift' },
    'j',
    function() awful.client.swap.byidx(1) end,
    { description = 'swap with next client', group = 'client' }
  ),
  awful.key(
    { modkey, 'Shift' },
    'k',
    function() awful.client.swap.byidx(-1) end,
    { description = 'swap with previous client', group = 'client' }
  ),
  awful.key({ modkey, 'Shift' }, 'h', function()
    local c = client.focus
    if c then
      local idx = awful.client.idx(c)
      awful.client.swap.byidx(-1, c)
    end
  end, { description = 'swap with left client', group = 'client' }),
  awful.key({ modkey, 'Shift' }, 'l', function()
    local c = client.focus
    if c then awful.client.swap.byidx(1, c) end
  end, { description = 'swap with right client', group = 'client' }),

  -- Screen focus
  awful.key(
    { modkey, 'Control' },
    'j',
    function() awful.screen.focus_relative(1) end,
    { description = 'focus the next screen', group = 'screen' }
  ),
  awful.key(
    { modkey, 'Control' },
    'k',
    function() awful.screen.focus_relative(-1) end,
    { description = 'focus the previous screen', group = 'screen' }
  ),

  -- History
  awful.key({ modkey }, 'o', function()
    awful.client.focus.history.previous()
    if client.focus then client.focus:raise() end
  end, { description = 'focus older client', group = 'client' }),
  awful.key({ modkey }, 'i', function()
    local c = awful.client.focus.history.get(awful.screen.focused(), 1)
    if c then
      client.focus = c
      c:raise()
    end
  end, { description = 'focus newer client', group = 'client' }),

  -- Layout manipulation
  awful.key(
    { modkey, 'Shift' },
    'm',
    function() awful.layout.inc(1) end,
    { description = 'cycle to next layout', group = 'layout' }
  ),
  awful.key(
    { modkey, 'Control' },
    'r',
    awesome.restart,
    { description = 'reload awesome', group = 'awesome' }
  ),
  awful.key(
    { modkey, 'Shift' },
    'q',
    awesome.quit,
    { description = 'quit awesome', group = 'awesome' }
  )
)

for i = 1, 10 do
  local key = i == 10 and '0' or tostring(i)
  globalkeys = gears.table.join(
    globalkeys,
    -- View tag only
    awful.key({ modkey }, key, function()
      local screen = awful.screen.focused()
      local tag = screen.tags[i]
      if tag then tag:view_only() end
    end, { description = 'view tag #' .. i, group = 'tag' }),

    -- Toggle tag display
    awful.key({ modkey, 'Control' }, key, function()
      local screen = awful.screen.focused()
      local tag = screen.tags[i]
      if tag then awful.tag.viewtoggle(tag) end
    end, { description = 'toggle tag #' .. i, group = 'tag' }),

    -- Move client to tag
    awful.key({ modkey, 'Shift' }, key, function()
      if client.focus then
        local tag = client.focus.screen.tags[i]
        if tag then client.focus:move_to_tag(tag) end
      end
    end, { description = 'move focused client to tag #' .. i, group = 'tag' }),

    -- Move client to tag and follow
    awful.key({ modkey, 'Mod1' }, key, function()
      if client.focus then
        local tag = client.focus.screen.tags[i]
        if tag then
          client.focus:move_to_tag(tag)
          tag:view_only()
        end
      end
    end, { description = 'move client to tag #' .. i .. ' and follow', group = 'tag' }),

    -- Toggle tag on focused client
    awful.key({ modkey, 'Control', 'Shift' }, key, function()
      if client.focus then
        local tag = client.focus.screen.tags[i]
        if tag then client.focus:toggle_tag(tag) end
      end
    end, { description = 'toggle focused client on tag #' .. i, group = 'tag' })
  )
end

clientbuttons = gears.table.join(
  awful.button(
    {},
    1,
    function(c) c:emit_signal('request::activate', 'mouse_click', { raise = true }) end
  ),
  awful.button({ modkey }, 1, function(c)
    c:emit_signal('request::activate', 'mouse_click', { raise = true })
    awful.mouse.client.move(c)
  end),
  awful.button({ modkey }, 3, function(c)
    c:emit_signal('request::activate', 'mouse_click', { raise = true })
    awful.mouse.client.resize(c)
  end)
)

root.keys(globalkeys)

local awful = require 'awful'

local cmds = {
  'xrandr --output HDMI-A-0 --primary --mode 1920x1080 --pos 0x0 --rate 60',
  'xinput --set-prop 19 "libinput Accel Profile Enabled" 0, 1',
  'xinput --set-prop 19 "libinput Accel Speed" 0.25',
  'setxkbmap -layout us,ru -option grp:caps_toggle',
  '/usr/lib/polkit-kde-authentication-agent-1',
  '/usr/bin/gnome-keyring-daemon --start --components=secrets',
  'dunst',
  'nm-applet --indicator',
  'xss-lock -- i3lock -c 000000',
  'greenclip daemon',
  '/home/vyfor/scripts/vmic.sh',
  '/home/vyfor/scripts/camera.sh',
  'qpwgraph',
  'discord',
  'qtractor',
}

for _, cmd in ipairs(cmds) do
  awful.spawn.once(cmd, {})
end

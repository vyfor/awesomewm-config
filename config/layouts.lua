local awful = require 'awful'
local bling = require 'lib.bling'

awful.layout.layouts = {
  awful.layout.suit.tile,
  bling.layout.centered,
  bling.layout.mstab,
}

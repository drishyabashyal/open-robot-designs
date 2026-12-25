partdown 2
assembly "Jetson Orin Nano kit" {
  use board = part("board.part")
  use ports = part("ports.part")
  use sockets = part("jack_header.part")
  use pins = part("header_pins.part")
  use module = part("module.part")
  use heatsink = part("heatsink.part")
  use fan = part("fan.part")
  joint j_ports = fixed(board.seat, ports.seat, same_way: true)
  joint j_sockets = fixed(board.seat, sockets.seat, same_way: true)
  joint j_pins = fixed(board.seat, pins.seat, same_way: true)
  joint j_module = fixed(board.seat, module.seat, same_way: true)
  joint j_heatsink = fixed(board.seat, heatsink.seat, same_way: true)
  joint fan_spin = revolute(heatsink.fan_axis, fan.bore, same_way: true)
}

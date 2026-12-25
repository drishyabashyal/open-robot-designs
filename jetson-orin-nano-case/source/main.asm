partdown 2
assembly "Slim Jetson Orin Nano case" {
  use tray = part("tray.part")
  use kit = assembly("jetson.asm")
  use shell = part("shell.part")
  use bracket_a = part("bracket_a.part")
  use bracket_b = part("bracket_b.part")
  use zed = part("zed_mini.part")
  use jetson_screws = part("screw.part", copies: 4)
  use screws = part("screw.part", copies: 4)
  joint bracket_a_place = fixed(tray.seat, bracket_a.seat, same_way: true)
  joint bracket_b_place = fixed(tray.seat, bracket_b.seat, same_way: true)
  joint zed_place = fixed(tray.seat, zed.seat, same_way: true)
  joint kit_seat = fixed(tray.jetson_seat, kit.board.seat, same_way: true)
  // Slide this up to see the Jetson inside
  joint lift_shell = prismatic(tray.jetson_seat, shell.seat, same_way: true, limit: 0..70, at: 0)
  joint board_screwed = fixed(kit.board.screw_seats, jetson_screws.seat, same_way: true)
  joint screwed = fixed(shell.screw_seats, screws.seat, same_way: true)
  pose open = [lift_shell: 60]
}

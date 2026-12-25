partdown 2
assembly "Locking wire clip" {
  use rail = part("rail.part", shown: 172)

  use base_one = part("base.part")
  use holder_one = part("holder.part", wires: 1)
  frame one_place = place(origin: [24, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  joint one_turn = revolute(one_place, base_one.turn, limit: 0..90 deg, at: 0 deg, same_way: true)
  joint one_slide = prismatic(base_one.slide, holder_one.slide, limit: -5..0, at: 0, same_way: true)
  use cover_one = part("cover.part", wires: 1)
  joint one_cover = fixed(holder_one.cover_seat, cover_one.seat, same_way: true)

  use base_two = part("base.part")
  use holder_two = part("holder.part", wires: 2)
  frame two_place = place(origin: [64, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  joint two_turn = revolute(two_place, base_two.turn, limit: 0..90 deg, at: 0 deg, same_way: true)
  joint two_slide = prismatic(base_two.slide, holder_two.slide, limit: -5..0, at: 0, same_way: true)
  use cover_two = part("cover.part", wires: 2)
  joint two_cover = fixed(holder_two.cover_seat, cover_two.seat, same_way: true)

  use base_three = part("base.part")
  use holder_three = part("holder.part", wires: 3)
  frame three_place = place(origin: [104, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  joint three_turn = revolute(three_place, base_three.turn, limit: 0..90 deg, at: 0 deg, same_way: true)
  joint three_slide = prismatic(base_three.slide, holder_three.slide, limit: -5..0, at: 0, same_way: true)
  use cover_three = part("cover.part", wires: 3)
  joint three_cover = fixed(holder_three.cover_seat, cover_three.seat, same_way: true)

  use base_open = part("base.part")
  use holder_open = part("holder.part", wires: 2)
  frame open_place = place(origin: [146, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  joint open_turn = revolute(open_place, base_open.turn, limit: 0..90 deg, at: 0 deg, same_way: true)
  // Drawn lifted off its base, 5 mm back, ready to drop in.
  frame open_lifted = place(origin: [141, 0, 16], z: [0, 0, 1], x: [1, 0, 0])
  joint open_hold = fixed(open_lifted, holder_open.cover_seat, same_way: true)
  use cover_open = part("cover.part", wires: 2)
  frame cover_lifted = place(origin: [141, 0, 30], z: [0, 0, 1], x: [1, 0, 0])
  joint cover_hold = fixed(cover_lifted, cover_open.seat, same_way: true)
}

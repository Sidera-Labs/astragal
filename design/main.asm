partdown 2
assembly "Double door T-astragal" {
  // why: measured with a tape along the old strip's wide cap. Its leg had already broken off at the top.
  param total_length: length = 2009.775 in 1524..2489.2 "Total length, along the cap"
  // why: the fixed door's edge measures 79-7/16 in, and the cap 79-1/8 in. The leg makes up the rest.
  param leg_extra: length = 7.9375 in 0..19.05 "Leg above the cap, at the top"
  // rough: read off a tape held against the old strip, photographed square on, about 1/16 in either way. Keep it in the middle of the fourth piece.
  param strike_height: length = 898.525 in 635..1143 "Strike center, from the bottom"
  // why: longer than the rest, so there's enough leg and screws below the bolt's pocket to hold it in the stress test.
  param top_piece: length = 306.3875 in 254..309 "Top piece, along the cap"
  // why: seven equal pieces below it keep the joints away from the strike.
  let piece = (total_length - top_piece) / 7

  use section_1 = part("section.part", length: piece)
  use section_2 = part("section.part", length: piece)
  use section_3 = part("section.part", length: piece)
  use section_4 = part("strike_section.part", length: piece, strike_z: strike_height - 3 * piece)
  use section_5 = part("section.part", length: piece)
  use section_6 = part("section.part", length: piece)
  use section_7 = part("section.part", length: piece)
  use section_8 = part("top_section.part", length: top_piece, leg_extra: leg_extra)

  joint joint_1 = fixed(section_1.high_end, section_2.low_end, same_way: true)
  joint joint_2 = fixed(section_2.high_end, section_3.low_end, same_way: true)
  joint joint_3 = fixed(section_3.high_end, section_4.low_end, same_way: true)
  joint joint_4 = fixed(section_4.high_end, section_5.low_end, same_way: true)
  joint joint_5 = fixed(section_5.high_end, section_6.low_end, same_way: true)
  joint joint_6 = fixed(section_6.high_end, section_7.low_end, same_way: true)
  joint joint_7 = fixed(section_7.high_end, section_8.low_end, same_way: true)

  use cap_key_1 = part("key.part")
  joint cap_key_joint_1 = fixed(section_1.cap_key_seat, cap_key_1.middle, same_way: true)
  use leg_key_1 = part("key.part")
  joint leg_key_joint_1 = fixed(section_1.leg_key_seat, leg_key_1.middle, same_way: true)
  use cap_key_2 = part("key.part")
  joint cap_key_joint_2 = fixed(section_2.cap_key_seat, cap_key_2.middle, same_way: true)
  use leg_key_2 = part("key.part")
  joint leg_key_joint_2 = fixed(section_2.leg_key_seat, leg_key_2.middle, same_way: true)
  use cap_key_3 = part("key.part")
  joint cap_key_joint_3 = fixed(section_3.cap_key_seat, cap_key_3.middle, same_way: true)
  use leg_key_3 = part("key.part")
  joint leg_key_joint_3 = fixed(section_3.leg_key_seat, leg_key_3.middle, same_way: true)
  use cap_key_4 = part("key.part")
  joint cap_key_joint_4 = fixed(section_4.cap_key_seat, cap_key_4.middle, same_way: true)
  use leg_key_4 = part("key.part")
  joint leg_key_joint_4 = fixed(section_4.leg_key_seat, leg_key_4.middle, same_way: true)
  use cap_key_5 = part("key.part")
  joint cap_key_joint_5 = fixed(section_5.cap_key_seat, cap_key_5.middle, same_way: true)
  use leg_key_5 = part("key.part")
  joint leg_key_joint_5 = fixed(section_5.leg_key_seat, leg_key_5.middle, same_way: true)
  use cap_key_6 = part("key.part")
  joint cap_key_joint_6 = fixed(section_6.cap_key_seat, cap_key_6.middle, same_way: true)
  use leg_key_6 = part("key.part")
  joint leg_key_joint_6 = fixed(section_6.leg_key_seat, leg_key_6.middle, same_way: true)
  use cap_key_7 = part("key.part")
  joint cap_key_joint_7 = fixed(section_7.cap_key_seat, cap_key_7.middle, same_way: true)
  use leg_key_7 = part("key.part")
  joint leg_key_joint_7 = fixed(section_7.leg_key_seat, leg_key_7.middle, same_way: true)

  // why: the plain pieces are glued and nailed, so each needs only its middle screw. The end holes are spares.
  use screw_1_mid = part("screw.part")
  joint screw_joint_1_mid = fixed(section_1.screw_seat_mid, screw_1_mid.head, same_way: true)
  use screw_2_mid = part("screw.part")
  joint screw_joint_2_mid = fixed(section_2.screw_seat_mid, screw_2_mid.head, same_way: true)
  use screw_3_mid = part("screw.part")
  joint screw_joint_3_mid = fixed(section_3.screw_seat_mid, screw_3_mid.head, same_way: true)
  use screw_4_low = part("screw.part")
  joint screw_joint_4_low = fixed(section_4.screw_seat_low, screw_4_low.head, same_way: true)
  use screw_4_high = part("screw.part")
  joint screw_joint_4_high = fixed(section_4.screw_seat_high, screw_4_high.head, same_way: true)
  use screw_5_mid = part("screw.part")
  joint screw_joint_5_mid = fixed(section_5.screw_seat_mid, screw_5_mid.head, same_way: true)
  use screw_6_mid = part("screw.part")
  joint screw_joint_6_mid = fixed(section_6.screw_seat_mid, screw_6_mid.head, same_way: true)
  use screw_7_mid = part("screw.part")
  joint screw_joint_7_mid = fixed(section_7.screw_seat_mid, screw_7_mid.head, same_way: true)
  use screw_8_low = part("screw.part")
  joint screw_joint_8_low = fixed(section_8.screw_seat_low, screw_8_low.head, same_way: true)
  use screw_8_mid = part("screw.part")
  joint screw_joint_8_mid = fixed(section_8.screw_seat_mid, screw_8_mid.head, same_way: true)
  use screw_8_high = part("screw.part")
  joint screw_joint_8_high = fixed(section_8.screw_seat_high, screw_8_high.head, same_way: true)

  use strike_plate = part("strike_plate.part")
  joint strike_joint = fixed(section_4.plate_seat, strike_plate.back_face, same_way: true)
  use strike_screw_low = part("screw.part")
  joint strike_screw_joint_low = fixed(strike_plate.screw_low, strike_screw_low.head, same_way: true)
  use strike_screw_high = part("screw.part")
  joint strike_screw_joint_high = fixed(strike_plate.screw_high, strike_screw_high.head, same_way: true)

  // The old bolt goes back into the top piece. Its tab lies in the notch in the top of the fixed door.
  use flush_bolt = part("flush_bolt.part")
  joint bolt_joint = fixed(section_8.bolt_seat, flush_bolt.seat, same_way: true)
  use bolt_slide = part("bolt_slide.part")
  joint bolt_travel = prismatic(flush_bolt.seat, bolt_slide.seat, limit: 0..19.05, at: 19.05, same_way: true)
  // rough: the old bolt has a leaf spring that holds it where you leave it.
  physics bolt_hold = friction(bolt_travel, holds: 5 N)
  // why: the top piece prints lying on its back, for strength, so the cap's far edge is a strip of its own.
  use cap_edge = part("cap_edge.part", length: top_piece)
  joint cap_edge_joint = fixed(section_8.low_end, cap_edge.low_end, same_way: true)
  use plate_screw = part("bolt_screw.part")
  joint plate_screw_joint = fixed(flush_bolt.plate_screw, plate_screw.head, same_way: true)
  use tab_screw = part("bolt_screw.part")
  joint tab_screw_joint = fixed(flush_bolt.tab_screw_seat, tab_screw.head, same_way: true)
}

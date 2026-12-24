partdown 2
assembly "Fit test" {
  use test_piece = part("fit_test.part")
  use strike_plate = part("strike_plate.part")
  use key = part("key.part")
  joint plate_joint = fixed(test_piece.plate_seat, strike_plate.back_face, same_way: true)
  joint key_joint = fixed(test_piece.cap_key_seat, key.middle, same_way: true)
}

# Printable T-astragal

A replacement T-astragal for a pair of interior doors, cut into eight sections that fit a Bambu Lab H2S (340 x 320 x 340 mm) and printed in PLA. It has not been test printed yet.

## Print files

**Measure the old bolt before printing the top piece.** Its pocket was sized from photos and leaves only 0.3 mm around the bolt's plate. Print the top piece and try the bolt in it before printing the rest.

| File | Contents | PLA, estimated |
|---|---|---|
| `print/astragal-fit-test.3mf` | 5 in slice of the strip, strike plate, one key | 64 g |
| `print/astragal-top-piece.3mf` | Top section with the pocket for the old bolt | |
| `print/astragal-top-edge-strip.3mf` | Thin strip that is glued to the top section | |
| `print/astragal-full-set-plate-1.3mf` and `-plate-2.3mf` | Everything: 6 plain sections, strike section, top section, edge strip, strike plate, 14 keys | 1.1 kg |

Print the fit test first. Plain sections print with the wide face down. The top section prints solid, lying on its back with the pocket facing up, because it is much weaker face down. None should need supports. Walls and infill are set per part in the 3MF files.

## Sizes

| Size | Value | Source |
|---|---|---|
| Total length, along the wide cap | 79-1/8 in | Tape measure |
| Leg above the cap, at the top | 7/16 in | Photos, 0.35 to 0.5 in |
| Old bolt's plate | 3/4 x 6-3/16 in | Photos, about 1/16 in either way |
| T profile | 1-1/4 x 2 in | Photos and a phone measuring app |
| Strike center, from the bottom | 35-3/8 in | Tape measure photo taken square on (43-3/4 in down from the top), about 1/16 in either way |
| Door thickness | 1-3/8 in | Assumed |

## Putting it up

The full steps are in `design/build_it.tab`. In short:

| Piece | Held by |
|---|---|
| 6 plain sections | Construction adhesive on the back of the leg, one #8 screw in the middle hole, and two 2 in 18-gauge brads, each halfway between the middle hole and an end hole |
| Strike section and strike plate | 4 #8 screws, no brads |
| Top section | 3 #8 screws, no brads |
| Old bolt | 2 #6 screws, no brads |

Try two brads on the fit test piece first. If the plastic cracks, skip the brads and put a screw in all three holes of every plain section.

Also needed: 13 #8 x 1-1/2 in flat-head wood screws, plus 12 spares in case the brads crack the test piece, 2 #6 x 1-1/2 in flat-head wood screws, 12 brads and a few to practice with, the old flush bolt, super glue gel and construction adhesive.

## Changing it

`design/` holds the Partdown source for Claude's 3D Builds editor. `total_length` and `strike_height` are at the top of `design/main.asm`; the profile sizes are in `design/section.part`, and the bolt's sizes are in `design/flush_bolt.part`. The print files are exports, so export them again after a change.

## Limits

- Not for fire-rated doors, and not a security part.
- PLA softens in heat, so keep it out of hot sun.
- The top section only just reaches the 3x target (100 lb push), and only with the screw through the lower end of the bolt's plate. Without that screw it falls to about 2.3x.
- The plain sections rely on the glue. The estimate is about 4.6x with a full glue bond, and 1.6x, below the target, with the middle screw alone. It assumes that the glue doesn't let go, and gives the brads no credit.
- Strength figures in the design are simulation estimates. Slams, brads, the glue bond itself, screw pull-out and long-term wear were not tested.
- Have someone qualified check the design before it is used.

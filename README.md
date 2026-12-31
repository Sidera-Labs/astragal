# Printable T-astragal

A replacement T-astragal for a pair of interior doors, cut into eight sections that fit a Bambu Lab H2S (340 x 320 x 340 mm) and printed in PLA. The fit test and an earlier, two-part top piece have been printed. The fit on the doors hasn't been confirmed yet.

## Print files

**Print the top piece and try the old bolt in it before printing the rest.** The bolt's plate was measured, but its back was scaled from photos, and the pocket leaves only 0.3 mm on each side of the plate.

| File | Contents | PLA, estimated |
|---|---|---|
| `print/astragal-fit-test.3mf` | 5 in slice of the strip, strike plate, one key | 64 g |
| `print/astragal-top-piece.3mf` | Top section, one piece with both ledges and the pocket for the old bolt. Lies on its side, with supports and a brim. **Use this one** | 303 g |
| `print/astragal-top-piece-upright.3mf` | The same top section standing up like the other pieces, with supports. It should be less than half as strong | 292 g |
| `print/astragal-full-set-plate-1.3mf` and `-plate-2.3mf` | Everything: 6 plain sections, strike section, top section, strike plate, 14 keys | 1.1 kg |

If Bambu Studio says "The file does not contain any geometry data", the downloaded copy is probably incomplete, or it's a web page saved under the file's name. Download it again with GitHub's download button. These files open in Bambu Studio 2.9.2 for an H2S, and all but full-set plate 1 have been sliced there as a check. Plate 1 opens, but slicing it with the new top piece wasn't finished. There are also plain STL copies in `print/stl/`. They're in millimetres and already the right way up, but they carry no settings, so set these by hand (0.2 mm layers, and supports for the top piece only):

| STL | Print | Walls | Infill |
| --- | --- | --- | --- |
| `astragal-fit-test-piece.stl` | 1, first | 4 | 20% |
| `astragal-joining-key.stl` | 14 | 4 | 100% |
| `astragal-strike-plate.stl` | 1 | 5 | 100% |
| `astragal-top-piece.stl` | 1 | 6 | 100% |
| `astragal-strip-section.stl` | 6 | 4 | 20% |
| `astragal-strike-section.stl` | 1 | 6 | 40% |

Print the fit test first. Plain sections print with the wide face down. The top section prints solid, on its side with the pocket facing up. It rests on the narrow edge of its cap, with supports under the back of the leg, so rub that face flat afterward. Only the top section needs supports. In `astragal-top-piece.3mf` it also has an 8 mm outer brim, so its ends are less likely to curl. On the full-set plate it doesn't, so add one there. Walls and infill are set per part in the 3MF files.

Supports let the top section print standing up too, but they come off afterward, and the layers then run across the thin leg beside the pocket. In the 100 lb push estimate that takes it from about 3.6x to about 1.6x, below the 3x target.

## Sizes

| Size | Value | Source |
|---|---|---|
| Total length, along the wide cap | 79-1/8 in | Tape measure |
| Fixed door's edge, top to bottom | 79-7/16 in | Tape measure |
| Leg above the cap, at the top | 5/16 in | The door's edge less the cap |
| Old bolt's plate | 3/4 x 6 in, lower screw 5-3/4 in down | Measured |
| Notch in the door's top for the bolt's tab | 3/16 in deep | Measured |
| Door frame's stop, past the door's top | 1/8 in | Photo; must be under 5/16 in |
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

Also needed: 13 #8 x 1-1/2 in flat-head wood screws, plus 12 spares in case the brads crack the test piece, 2 #6 x 1-1/2 in flat-head wood screws, 12 brads and a few to practice with, the old flush bolt and construction adhesive.

## Changing it

`design/` holds the Partdown source for Claude's 3D Builds editor. `total_length` and `strike_height` are at the top of `design/main.asm`; the profile sizes are in `design/section.part`, and the bolt's sizes are in `design/flush_bolt.part`. The print files are exports, so export them again after a change.

## Limits

- Not for fire-rated doors, and not a security part.
- PLA softens in heat, so keep it out of hot sun.
- The top section, printed on its side, reaches about 3.6x against a 3x target (100 lb push), or 3.3x without the screw through the lower end of the bolt's plate. The screw is still needed to hold the bolt. Printed standing up it reaches only about 1.6x.
- The plain sections rely on the glue. The estimate is about 4.6x with a full glue bond, and 1.6x, below the target, with the middle screw alone. It assumes that the glue doesn't let go, and gives the brads no credit.
- Strength figures in the design are simulation estimates. Slams, brads, the glue bond itself, screw pull-out and long-term wear were not tested.
- Have someone qualified check the design before it is used.

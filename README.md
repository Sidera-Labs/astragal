# Printable T-astragal

A replacement T-astragal for a pair of interior doors, cut into eight sections that fit a Bambu Lab H2S (340 x 320 x 340 mm) and printed in PLA. It has not been test printed yet.

## Print files

**Don't print the full set yet.** The top section still needs a pocket for the old bolt, which has to line up with the existing hole in the door frame. The fit test is fine to print.

| File | Contents | PLA, estimated |
|---|---|---|
| `print/astragal-fit-test.3mf` | 5 in slice of the strip, strike plate, one key | 64 g |
| `print/astragal-full-set.3mf` | 7 plain sections, 1 strike section, strike plate, 14 keys | 959 g |

Print the fit test first. Sections print with the wide face down and should not need supports. Walls and infill are set per part in the 3MF files.

## Sizes

| Size | Value | Source |
|---|---|---|
| Total length | 79-1/8 in | Tape measure |
| T profile | 1-1/4 x 2 in | Photos and a phone measuring app |
| Strike center, from the bottom | 35-3/8 in | Tape measure photo taken square on (43-3/4 in down from the top), about 1/16 in either way |
| Door thickness | 1-3/8 in | Assumed |

Also needed: 25 #8 x 1-1/2 in flat-head wood screws.

## Changing it

`design/` holds the Partdown source for Claude's 3D Builds editor. `total_length` and `strike_height` are at the top of `design/main.asm`; the profile sizes are in `design/section.part`. The print files are exports, so export them again after a change.

## Limits

- Not for fire-rated doors, and not a security part.
- PLA softens in heat, so keep it out of hot sun.
- Strength figures in the design are simulation estimates. Slams, screw pull-out and long-term wear were not tested.
- Have someone qualified check the design before it is used.

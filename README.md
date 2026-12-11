# Spice cylinder

One vertical holder for a round Morrisons or Schwartz spice jar. Print one cylinder per jar. The bore is **46.6 mm** on every version: 45 mm glass plus 0.8 mm radial clearance on each side.

**Print v2.** It is 30 mm shorter than v1. Open `cylinder-v2.3mf` in Bambu Studio. `cylinder-v2.stl` is the same mesh. `fit-reference-v2.stl` is two v2 cylinders already slid together, for checking the joint.

| | v1 | v2 |
|---|---|---|
| OpenSCAD | `spice-cylinder-v1.scad` | `spice-cylinder-v2.scad` |
| Print file | `cylinder-v1.3mf` | `cylinder-v2.3mf` |
| Overall height | 89.4 mm | 59.4 mm |
| Cavity depth | 87 mm | 57 mm |
| Jar above the rim | 25 mm | 55 mm |

## Jar and lip

The jar drops in glass-first and sits on the lip, so it cannot fall through. The lip hole is 32 mm, smaller than a Morrisons base (about 40 mm) and big enough to push a stuck jar out from below. On v2, 55 mm of the 112 mm jar stands above the rim, so the lid is well clear of the bore.

A Morrisons jar that is only about 40 mm across at the base will rest on the lip and can rattle in this bore. The bore is the shared size for the 45 mm glass.

## How two cylinders slide together

Eight dovetails run the full height of the outer wall, one every 45°. They alternate tongue and groove: tongue, groove, tongue, groove. There is no separate coupler. Any cylinder slides onto any other of the same version.

Tongues sit opposite tongues. Turn one cylinder by **45°** (135°, 225°, and 315° work as well) so a tongue faces a groove, then slide it straight down the axis until the lips are level. A 90° turn leaves a tongue facing a tongue. In a row or a grid, alternate that 45° turn from one cylinder to the next.

Seated, the centres are 55.4 mm apart. The groove is 0.30 mm wider than the tongue on each side, about 0.28 mm of air between the sliding faces. The tongue stops 0.40 mm short of the other wall. The joint holds them sideways and still slides along the height, so sit the row on the counter.

## Print

- **Material:** PETG.
- **Orientation:** stand the cylinder on the lip, opening upward. The dovetails run vertically.
- **Supports:** none. The joint is a constant vertical profile, and the lip is the first layer on the bed.
- **Bed:** v2 is 58.6 × 58.6 × 59.4 mm. Corner to corner across the dovetails is 59.8 mm. That fits the Bambu Lab X2D main volume (256 × 256 × 260 mm) and the 235.5 mm dual-nozzle width.

If a test print is sticky, raise `dt_gap` by 0.05 mm. If the joint rattles, lower it by 0.05 mm. Export the next version with a new number on the file:

```
openscad -o cylinder-v2.stl spice-cylinder-v2.scad
```

Jar diameter, clearance, jar height, wall, and the dovetail sizes are the parameters at the top of the `.scad` file. `version` is there too.

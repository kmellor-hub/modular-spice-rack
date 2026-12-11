# Spice cylinder

One vertical holder for a round Morrisons or Schwartz spice jar. Print one cylinder per jar. The bore is **46.6 mm**: 45 mm glass plus 0.8 mm radial clearance on each side.

Open `cylinder.3mf` in Bambu Studio (File → Open, or drop it on the plate). `cylinder.stl` is the same mesh. `fit-reference.stl` is two cylinders already slid together, for checking the joint. The file to print for each jar is `cylinder.3mf`.

## Jar and lip

| | |
|---|---|
| Bore | 46.6 mm |
| Wall | 2.4 mm |
| Cavity depth | 87 mm |
| Overall height | 89.4 mm |
| Lip hole | 32 mm |

The jar drops in glass-first and sits on the lip, so it cannot fall through. The lip hole is smaller than a Morrisons base (about 40 mm) and big enough to push a stuck jar out from below. About 25 mm of the 112 mm jar, including the lid, stays above the rim, so the lid is outside the bore. If a lid is taller than that, increase `lid_exposure` at the top of `spice-cylinder.scad` and export again.

A Morrisons jar that is only about 40 mm across at the base will rest on the lip and can rattle in this bore. The bore is the shared size for the 45 mm glass.

## How two cylinders slide together

Eight dovetails run the full height of the outer wall, one every 45°. They alternate tongue and groove: tongue, groove, tongue, groove. There is no separate coupler. Any cylinder slides onto any other.

Tongues sit opposite tongues. Turn one cylinder by **45°** (135°, 225°, and 315° work as well) so a tongue faces a groove, then slide it straight down the axis until the lips are level. A 90° turn leaves a tongue facing a tongue. In a row or a grid, alternate that 45° turn from one cylinder to the next.

Seated, the centres are 55.4 mm apart. The groove is 0.30 mm wider than the tongue on each side, about 0.28 mm of air between the sliding faces. The tongue stops 0.40 mm short of the other wall. The joint holds them sideways and still slides along the height, so sit the row on the counter.

## Print

- **Material:** PETG.
- **Orientation:** stand the cylinder on the lip, opening upward. The dovetails run vertically.
- **Supports:** none. The joint is a constant vertical profile, and the lip is the first layer on the bed.
- **Bed:** the part is 58.6 × 58.6 × 89.4 mm. Corner to corner across the dovetails is 59.8 mm. That fits the Bambu Lab X2D main volume (256 × 256 × 260 mm) and the 235.5 mm dual-nozzle width, with room for several on one plate.

If a test print is sticky, raise `dt_gap` by 0.05 mm. If the joint rattles, lower it by 0.05 mm. Export with:

```
openscad -o cylinder.stl spice-cylinder.scad
```

Jar diameter, clearance, jar height, wall, and the dovetail sizes are the first parameters in `spice-cylinder.scad`.

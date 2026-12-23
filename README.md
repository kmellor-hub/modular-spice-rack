# Spice cylinder

One holder for a round Morrisons or Schwartz spice jar. Print one cylinder per jar. The bore is **46.6 mm** on every version: 45 mm glass plus 0.8 mm radial clearance on each side.

**Print stand v4** with each cylinder if you want the jar held at 30° on the worktop. Open `stand-v4.3mf` in Bambu Studio. The stand uses the same dovetail as cylinder v5. v4 is a tripod: three feet on the worktop, with legs that taper up to a slim rail.

**Print v5.** Same 59.4 mm height as v4. The groove is the same size as the tongue. Open `cylinder-v5.3mf` in Bambu Studio. `cylinder-v5.stl` is the same mesh. `fit-reference-v5.stl` is two v5 cylinders already slid together, for checking the joint.

| | v1 | v2 | v3 | v4 | v5 |
|---|---|---|---|---|---|
| OpenSCAD | `spice-cylinder-v1.scad` | `spice-cylinder-v2.scad` | `spice-cylinder-v3.scad` | `spice-cylinder-v4.scad` | `spice-cylinder-v5.scad` |
| Print file | `cylinder-v1.3mf` | `cylinder-v2.3mf` | `cylinder-v3.3mf` | `cylinder-v4.3mf` | `cylinder-v5.3mf` |
| Overall height | 89.4 mm | 59.4 mm | 59.4 mm | 59.4 mm | 59.4 mm |
| Cavity depth | 87 mm | 57 mm | 57 mm | 57 mm | 57 mm |
| Jar above the rim | 25 mm | 55 mm | 55 mm | 55 mm | 55 mm |
| Dovetail side clearance | 0.30 mm | 0.30 mm | 0.15 mm | 0.10 mm | 0 mm |

v4 was still loose. On v5 the tongue stays 5.0 mm at the wall and 8.0 mm at the tip, and the groove is cut to those same widths, so the sliding faces meet with no designed gap.

## Jar and lip

The jar drops in glass-first and sits on the lip, so it cannot fall through. The lip hole is 32 mm, smaller than a Morrisons base (about 40 mm) and big enough to push a stuck jar out from below. On v5, 55 mm of the 112 mm jar stands above the rim, so the lid is well clear of the bore.

A Morrisons jar that is only about 40 mm across at the base will rest on the lip and can rattle in this bore. The bore is the shared size for the 45 mm glass.

## How two cylinders slide together

Eight dovetails run the full height of the outer wall, one every 45°. They alternate tongue and groove: tongue, groove, tongue, groove. There is no separate coupler. Any cylinder slides onto any other of the same version.

Tongues sit opposite tongues. Turn one cylinder by **45°** (135°, 225°, and 315° work as well) so a tongue faces a groove, then slide it straight down the axis until the lips are level. A 90° turn leaves a tongue facing a tongue. In a row or a grid, alternate that 45° turn from one cylinder to the next.

Seated, the centres are 55.4 mm apart. The tongue and groove sides match. The flat tongue tip still stops 0.40 mm short of the other wall, and the flat jaw tips stop 0.30 mm short, because that wall is curved and a zero gap there would make the corners dig in. The joint holds them sideways and still slides along the height, so sit the row on the counter.

## Stand

`spice-stand-v4.scad` is one stand for one v5 cylinder. The cylinder axis sits **30° above horizontal**, opening uphill. The lip inside the cylinder stops the jar sliding out.

The stand has one tongue, the same size as the cylinder tongue. Turn the cylinder so one of its grooves faces that tongue, then slide the cylinder downhill until the lip meets the small stopper at the back. The groove is the same line-to-line fit as two v5 cylinders.

The stand is a tripod. The rail under the cylinder is 16 mm wide. Two front legs taper down and out to feet, and the low back of the rail is the third foot. With a jar in the cylinder, the combined centre of mass stays inside those three feet.

Print the stand with the feet on the bed, in PETG. `stand-fit-v4.stl` is the stand with a cylinder already slid on, for checking the joint. It is not the print file.

## Print

- **Material:** PETG.
- **Orientation:** stand the cylinder on the lip, opening upward. The dovetails run vertically.
- **Supports:** none. The joint is a constant vertical profile, and the lip is the first layer on the bed.
- **Bed:** v5 is 58.6 × 58.6 × 59.4 mm. Corner to corner across the dovetails is 59.7 mm. That fits the Bambu Lab X2D main volume (256 × 256 × 260 mm) and the 235.5 mm dual-nozzle width.

v5 is a line-to-line fit. If the printed joint will not slide, raise `dt_gap` by 0.05 mm and export the next version with a new number on the file:

```
openscad -o cylinder-v5.stl spice-cylinder-v5.scad
openscad -o stand-v4.stl spice-stand-v4.scad
```

Jar diameter, clearance, jar height, wall, and the dovetail sizes are the parameters at the top of the `.scad` file. `version` is there too.

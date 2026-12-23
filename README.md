# Spice cylinder

One holder for a round Morrisons or Schwartz spice jar. Print one cylinder per jar. The bore is **46.6 mm** on every version: 45 mm glass plus 0.8 mm radial clearance on each side.

**Print stand v7** with a single cylinder if you want the jar held at 30° on the worktop. Open `stand-v7.3mf` in Bambu Studio. For two joined cylinders, print one `stand-v7.3mf` and one `stand-female-v2.3mf`. The feet are 54.0 mm wide, so the two stands sit side by side.

**Print v6.** Same 59.4 mm height as v5. The tongue seats on the groove floor, and the groove sides still match the tongue. Open `cylinder-v6.3mf` in Bambu Studio. `cylinder-v6.stl` is the same mesh. `fit-reference-v6.stl` is two v6 cylinders already slid together, for checking the joint.

| | v1 | v2 | v3 | v4 | v5 | v6 |
|---|---|---|---|---|---|---|
| OpenSCAD | `spice-cylinder-v1.scad` | `spice-cylinder-v2.scad` | `spice-cylinder-v3.scad` | `spice-cylinder-v4.scad` | `spice-cylinder-v5.scad` | `spice-cylinder-v6.scad` |
| Print file | `cylinder-v1.3mf` | `cylinder-v2.3mf` | `cylinder-v3.3mf` | `cylinder-v4.3mf` | `cylinder-v5.3mf` | `cylinder-v6.3mf` |
| Overall height | 89.4 mm | 59.4 mm | 59.4 mm | 59.4 mm | 59.4 mm | 59.4 mm |
| Cavity depth | 87 mm | 57 mm | 57 mm | 57 mm | 57 mm | 57 mm |
| Jar above the rim | 25 mm | 55 mm | 55 mm | 55 mm | 55 mm | 55 mm |
| Dovetail side clearance | 0.30 mm | 0.30 mm | 0.15 mm | 0.10 mm | 0 mm | 0 mm |

v5 matched the tongue and groove sides, but the tongue still stopped short of the groove floor, so the pair could close up by 0.45 mm. On v6 the tongue tip seats on the groove floor. The sides still match, so a seated pair cannot close, open, or shift sideways.

## Jar and lip

The jar drops in glass-first and sits on the lip, so it cannot fall through. The lip hole is 32 mm, smaller than a Morrisons base (about 40 mm) and big enough to push a stuck jar out from below. On v5, 55 mm of the 112 mm jar stands above the rim, so the lid is well clear of the bore.

A Morrisons jar that is only about 40 mm across at the base will rest on the lip and can rattle in this bore. The bore is the shared size for the 45 mm glass.

## How two cylinders slide together

Eight dovetails run the full height of the outer wall, one every 45°. They alternate tongue and groove: tongue, groove, tongue, groove. There is no separate coupler. Any cylinder slides onto any other of the same version.

Tongues sit opposite tongues. Turn one cylinder by **45°** (135°, 225°, and 315° work as well) so a tongue faces a groove, then slide it straight down the axis until the lips are level. A 90° turn leaves a tongue facing a tongue. In a row or a grid, alternate that 45° turn from one cylinder to the next.

Seated, the centres are 55.0 mm apart. The tongue tip sits on the groove floor, and the tongue and groove sides match. The jaw tips stay 0.15 mm clear of the other cylinder at the closest corner, because that wall is curved. The joint holds them with no designed play and still slides along the height, so sit the row on the counter.

## Stand

`spice-stand-v7.scad` is the male stand for one v6 cylinder. The cylinder axis sits **30° above horizontal**, opening uphill. The lip inside the cylinder stops the jar sliding out.

The male stand tongue is 0.05 mm narrower on each side than the cylinder tongue, so a printed cylinder can slide on. The tip still seats on the groove floor. Turn the cylinder so one of its grooves faces that tongue, then slide the cylinder downhill until the lip meets the small stopper at the back.

`spice-stand-female-v2.scad` is the matching stand with a groove instead of a tongue. Turn the cylinder so one of its tongues faces that groove. Use the female stand on the second cylinder of a joined pair. One cylinder is turned so a groove faces down, and the other so a tongue faces down. Those two turns also put a tongue opposite a groove between the cylinders, so the pair can slide together.

Both stands are tripods with feet 54.0 mm wide. Two joined cylinders sit 55.0 mm apart, so the stands clear each other by 1 mm.

Print each stand with the feet on the bed, in PETG. `stand-fit-v7.stl` and `stand-female-fit-v2.stl` show a cylinder already slid on. They are not the print files.

## Print

- **Material:** PETG.
- **Orientation:** stand the cylinder on the lip, opening upward. The dovetails run vertically.
- **Supports:** none. The joint is a constant vertical profile, and the lip is the first layer on the bed.
- **Bed:** v6 is 58.6 × 58.6 × 59.4 mm. Corner to corner across the dovetails is 59.4 mm. That fits the Bambu Lab X2D main volume (256 × 256 × 260 mm) and the 235.5 mm dual-nozzle width.

v6 seats the tongue on the groove floor. If the printed joint will not slide, raise `dt_gap` by 0.05 mm and export the next version with a new number on the file:

```
openscad -o cylinder-v6.stl spice-cylinder-v6.scad
openscad -o stand-v7.stl spice-stand-v7.scad
openscad -o stand-female-v2.stl spice-stand-female-v2.scad
```

Jar diameter, clearance, jar height, wall, and the dovetail sizes are the parameters at the top of the `.scad` file. `version` is there too.

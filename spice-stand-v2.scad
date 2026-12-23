// Stand for one spice cylinder v5.
// The cylinder mounts on the stand with the same dovetail used between
// cylinders. The stand carries a tongue. Turn the cylinder so one of its
// grooves faces the tongue, then slide it downhill until the lip meets the stop.
//
// The cylinder axis sits 30 degrees above horizontal, opening uphill.
// The lip in the cylinder stops the jar sliding out.
//
// Print with the base on the bed. Units are millimetres.
//
//   openscad -o stand-v2.stl spice-stand-v2.scad

use <spice-cylinder-v5.scad>

/* [Version] */
stand_version = 2; // Same stand as v1, with a small stopper at the back.
cylinder_version = 5; // dovetail sizes below must match spice-cylinder-v5.scad

/* [Tilt] */
tilt = 30;            // degrees above horizontal

/* [Jar and cylinder] */
jar_diameter = 45;
clearance = 0.8;
jar_height = 112;
wall = 2.4;
lid_exposure = 55;
floor_thickness = 2.4;

/* [Dovetail] */
dt_neck = 5.0;
dt_tip = 8.0;
dt_depth = 3.6;
dt_gap = 0;
dt_end_gap = 0.40;
dt_face_gap = 0.30;
dt_embed = 1.0;

/* [Stand] */
base_thickness = 4.0;
base_width = 96;
base_length = 188;
base_corner = 6;
rail_width = 22;
rail_drop = 52;       // local depth of the rail body, enough to meet the base
stop_thickness = 3.2;
stop_width = 12;      // small tab, not the 40 mm plate used on v1
stop_rise = 8;        // how far the tab rises from the rail face toward the lip
stop_gap = 0.15;      // lip stops this far short of the tab, so the faces do not share a plane
tongue_inset = 1.2;
lip_clearance = 2.5;  // lowest corner of the mounted cylinder above the base
$fn = 128;

/* [Hidden] */
part = "stand";
male_extra = 0;
slide = 0;            // test only. Negative moves the cylinder downhill, past its seat.

bore = jar_diameter + 2 * clearance;
cyl_height = jar_height - lid_exposure + floor_thickness;
R = bore / 2 + wall;
axis_offset = R + dt_depth + dt_end_gap;
cyl_yaw = 135;        // female groove at 45 degrees, turned to face the tongue
feature_r = 29.9;     // outer corner of a v5 dovetail, a little past the measured 29.83

ca = cos(tilt);
sa = sin(tilt);
// Lip centre. Lowest rim point sits lip_clearance above the base.
lip_z = base_thickness + lip_clearance + feature_r * ca;
// Keep the downhill lip and the uphill jar over the plate, with the longer
// reach on the uphill side where the jar's weight acts.
lip_x = -36;

function male_half(x) = dt_neck / 2 + male_extra + (dt_tip - dt_neck) / 2 * (x / dt_depth);

assert(tilt == 30, "this stand is the 30 degree stand");
assert(dt_gap == 0, "stand tongue must match the v5 cylinder groove");
assert(base_width < 235.5 && base_length < 256, "stand must fit the bed");

echo(Stand_version = stand_version);
echo(Tilt_deg = tilt);
echo(Lip_x_mm = lip_x);
echo(Lip_z_mm = lip_z);
echo(Axis_offset_mm = axis_offset);
echo(Cylinder_height_mm = cyl_height);

module male_2d() {
  xb = -dt_embed;
  xt = dt_depth;
  yb = male_half(xb);
  yt = male_half(xt);
  polygon([
    [xb, -yb],
    [xb,  yb],
    [xt,  yt],
    [xt, -yt]
  ]);
}

// Local frame: origin at the lip centre, +Z uphill along the cylinder,
// +X toward the upper side of the tilt, rail on -X.
module on_axis() {
  translate([lip_x, 0, lip_z])
    multmatrix([
      [-sa, 0, ca, 0],
      [0,   1, 0,  0],
      [ ca, 0, sa, 0],
      [0,   0, 0,  1]
    ])
      children();
}

module tongue_solid() {
  tongue_len = cyl_height - tongue_inset - 1.0;
  translate([-axis_offset, 0, tongue_inset])
    linear_extrude(height = tongue_len, convexity = 2)
      male_2d();
}

module rail_solid() {
  translate([-axis_offset - rail_drop, -rail_width / 2, -stop_thickness - stop_gap])
    cube([rail_drop, rail_width, cyl_height + stop_thickness + stop_gap]);
}

module stop_solid() {
  // Small tab just downhill of the lip. It rises from the rail far enough
  // to catch the lip rim, and stays clear of the bore.
  translate([-axis_offset - 1, -stop_width / 2, -stop_gap - stop_thickness])
    cube([stop_rise + 1, stop_width, stop_thickness]);
}

module base_plate() {
  hull() {
    for (sx = [-1, 1], sy = [-1, 1])
      translate([
        sx * (base_length / 2 - base_corner),
        sy * (base_width / 2 - base_corner),
        0
      ])
        cylinder(h = base_thickness, r = base_corner);
  }
}

module stand() {
  union() {
    base_plate();
    intersection() {
      translate([-base_length / 2 + 1, -base_width / 2 + 1, base_thickness - 0.4])
        cube([base_length - 2, base_width - 2, 140]);
      on_axis() {
        rail_solid();
        stop_solid();
        tongue_solid();
      }
    }
  }
}

module placed_cylinder() {
  on_axis()
    translate([0, 0, slide])
      rotate([0, 0, cyl_yaw])
        holder();
}

module placed_jar() {
  on_axis()
    translate([0, 0, floor_thickness])
      cylinder(h = jar_height, d = jar_diameter);
}

if (part == "stand") {
  stand();
} else if (part == "fit") {
  stand();
  placed_cylinder();
} else if (part == "show") {
  stand();
  placed_cylinder();
  placed_jar();
} else if (part == "intersect") {
  intersection() {
    stand();
    placed_cylinder();
  }
} else {
  assert(false, str("unknown part: ", part));
}

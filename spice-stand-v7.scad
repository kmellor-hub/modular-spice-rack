// Stand for one spice cylinder v6.
// The cylinder mounts on the stand with the same dovetail used between
// cylinders. The stand carries a tongue. Turn the cylinder so one of its
// grooves faces the tongue, then slide it downhill until the lip meets the stop.
//
// The cylinder axis sits 30 degrees above horizontal, opening uphill.
// The lip in the cylinder stops the jar sliding out.
//
// Print with the feet on the bed. Three legs taper from the feet up to a
// slim mounting rail. Units are millimetres.
//
//   openscad -o stand-v7.stl spice-stand-v7.scad

use <spice-cylinder-v6.scad>

/* [Version] */
stand_version = 7; // Same male tripod as v6. Tongue is 0.05 mm narrower on each side.
cylinder_version = 6; // dovetail sizes below must match spice-cylinder-v6.scad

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
dt_end_gap = 0;
dt_face_gap = 0.03;
dt_embed = 1.0;
stand_side_clearance = 0.05; // tongue narrower than the cylinder groove, each side

/* [Stand] */
base_thickness = 0;
rail_width = 16;      // slim rail under the tongue
rail_thick = 7;       // rail depth below the mating face
foot_r = 8;
foot_h = 2.6;
// Tripod feet. The rear foot sits under the low end of the rail.
// The two front feet spread out and the legs taper up to the rail.
rear_foot = [-26, 0];
front_foot_x = 38;
front_foot_y = 19.0;  // outer foot edge at 27.0 mm, so two stands fit 55.0 mm apart
stop_thickness = 3.2;
stop_width = 12;      // small tab, not the 40 mm plate used on v1
stop_rise = 8;        // how far the tab rises from the rail face toward the lip
stop_gap = 0.15;      // lip stops this far short of the tab, so the faces do not share a plane
tongue_inset = 1.2;
lip_clearance = 2.5;  // lowest corner of the mounted cylinder above the worktop
$fn = 128;

/* [Hidden] */
part = "stand";
male_extra = -stand_side_clearance;
slide = 0;            // test only. Negative moves the cylinder downhill, past its seat.

bore = jar_diameter + 2 * clearance;
cyl_height = jar_height - lid_exposure + floor_thickness;
R = bore / 2 + wall;
axis_offset = R + dt_depth + dt_end_gap;
cyl_yaw = 135;        // female groove at 45 degrees, turned to face the tongue
feature_r = 29.9;     // outer corner of a v6 dovetail, kept at the v5 clearance

ca = cos(tilt);
sa = sin(tilt);
// Lip centre. Lowest rim point sits lip_clearance above the base.
lip_z = base_thickness + lip_clearance + feature_r * ca;
// Keep the downhill lip and the uphill jar over the plate, with the longer
// reach on the uphill side where the jar's weight acts.
lip_x = -36;

function male_half(x) = dt_neck / 2 + male_extra + (dt_tip - dt_neck) / 2 * (x / dt_depth);

assert(tilt == 30, "this stand is the 30 degree stand");
assert(dt_gap == 0, "cylinder groove stays the v6 size");
assert(stand_side_clearance == 0.05, "v7 tongue is 0.05 mm narrower on each side");
assert(dt_end_gap == 0, "stand tongue must seat on the v6 groove floor");
assert(rail_width < 235.5, "stand must fit the bed");

echo(Stand_version = stand_version);
echo(Tilt_deg = tilt);
echo(Lip_x_mm = lip_x);
echo(Lip_z_mm = lip_z);
echo(Axis_offset_mm = axis_offset);
echo(Cylinder_height_mm = cyl_height);
echo(Tongue_neck_mm = 2 * male_half(0));
echo(Tongue_tip_mm = 2 * male_half(dt_depth));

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
  translate([-axis_offset - rail_thick, -rail_width / 2, -stop_thickness - stop_gap])
    cube([rail_thick, rail_width, cyl_height + stop_thickness + stop_gap]);
}

// World point on the underside of the rail, at local station z along the cylinder.
function rail_under(z, y) = [
  lip_x + (-sa) * (-axis_offset - rail_thick) + ca * z,
  y,
  lip_z + ca * (-axis_offset - rail_thick) + sa * z
];

module foot_pad(x, y) {
  translate([x, y, 0])
    cylinder(h = foot_h, r = foot_r);
}

module taper_leg(foot, top) {
  hull() {
    foot_pad(foot[0], foot[1]);
    translate(top)
      sphere(d = 9);
  }
}

module stop_solid() {
  // Small tab just downhill of the lip. It rises from the rail far enough
  // to catch the lip rim, and stays clear of the bore.
  translate([-axis_offset - 1, -stop_width / 2, -stop_gap - stop_thickness])
    cube([stop_rise + 1, stop_width, stop_thickness]);
}

module stand() {
  intersection() {
    translate([-120, -40, 0])
      cube([240, 80, 140]);
    union() {
      intersection() {
        translate([-120, -40, -20])
          cube([240, 80, 160]);
        on_axis() {
          rail_solid();
          stop_solid();
          tongue_solid();
        }
      }
      // The downhill end of the rail already meets the bed, so it is the rear foot.
      translate([rear_foot[0], rear_foot[1], 0])
        cylinder(h = foot_h, r = foot_r);
      taper_leg([front_foot_x, -front_foot_y], rail_under(cyl_height - 8, -3));
      taper_leg([front_foot_x,  front_foot_y], rail_under(cyl_height - 8,  3));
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

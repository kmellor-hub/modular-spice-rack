// Vertical modular spice cylinder.
// One printed part per jar. Eight full-height sliding dovetails alternate
// male, female, male, female around the wall. Yaw one cylinder by 45 degrees
// and a male meets a female, so any cylinder slides onto any other along Z.
// No separate coupler.
//
// Print standing on the lip (Z up). The dovetail profile is constant in Z,
// so it needs no supports. Units are millimetres.
//
//   openscad -o cylinder-v6.stl spice-cylinder-v6.scad

/* [Version] */
version = 6; // Tongue seats on the groove floor. Sides still match.

/* [Jar] */
jar_diameter = 45;    // glass diameter, Morrisons and Schwartz round jars
clearance = 0.8;      // radial clearance each side (project notes)
jar_height = 112;     // including the lid
wall = 2.4;

/* [Dovetail] */
dt_neck = 5.0;        // male width where it meets the wall
dt_tip = 8.0;         // male width at the outer end (wider, so it is captured)
dt_depth = 3.6;       // how far the male sticks out from the wall
dt_gap = 0;           // groove matches the tongue
dt_end_gap = 0;       // tongue tip seats on the groove floor
dt_face_gap = 0.03;   // jaws stop short of the other wall; the seated tongue takes the load
jaw = 2.4;            // female jaw thickness, in the same direction as the width
jaw_clearance = 0.15; // closest jaw corner to the other cylinder, once the tongue is seated

/* [Lip and height] */
// Same height as v2: 55 mm of the 112 mm jar stands above the rim.
lid_exposure = 55;
floor_thickness = 2.4;
// Open centre of the lip. Smaller than a ~40 mm Morrisons base, so the jar
// cannot fall through, and large enough to push a stuck jar out.
lip_hole = 32;

/* [Hidden] */
// "cylinder" is the printed part. "fit" poses two mated cylinders (reference
// only). "intersect" and "neighbors" are overlap checks.
part = "cylinder";
// Widens every male. 0 is the printed part. Set equal to dt_gap to consume
// the side clearance; set higher to prove the flanks actually meet.
male_extra = 0;
dovetail_count = 8;
mate_yaw = 45;

// --- derived ---
bore = jar_diameter + 2 * clearance;                 // 46.6
// Cavity depth is jar_height - lid_exposure. The lip thickness is added
// below that, so the lid still clears the rim when the jar sits on the lip.
height = jar_height - lid_exposure + floor_thickness;
R = bore / 2 + wall;
dt_embed = 1.0;          // dovetail stock sunk into the wall for a solid union
slot_back_cut = 0;       // groove floor is the seat for the tongue tip
$fn = 128;

function dt_slope() = ((dt_neck / 2 + dt_gap) - (dt_tip / 2 + dt_gap)) / dt_depth;
// Female half-width. x = 0 on this cylinder's outer wall, +x outward.
// The male tip sits on the groove floor at x = dt_end_gap, and the male root at x = dt_end_gap + dt_depth.
function slot_half(x) = (dt_tip / 2 + dt_gap) + dt_slope() * (x - dt_end_gap);
// Male half-width in the male's own frame: x = 0 on its wall, +x outward.
// The neck width is at the wall, not at the embed, so the flank stays parallel
// to the female groove and the side clearance is dt_gap along the whole slide.
function male_half(x) = dt_neck / 2 + male_extra + (dt_tip - dt_neck) / 2 * (x / dt_depth);
function x_root() = dt_end_gap + dt_depth;
function x_mouth() = x_root() - dt_face_gap;
function mate_distance() = 2 * R + dt_depth + dt_end_gap;
function feature_radius() = sqrt(
  pow(R + x_mouth(), 2) + pow(slot_half(x_mouth()) + jaw, 2));

assert(dt_tip > dt_neck, "dovetail tip must be wider than the neck");
assert(dt_gap >= 0 && dt_gap < 1, "sliding clearance must stay small");
assert(dt_end_gap == 0, "tongue tip must seat on the groove floor");
assert(dt_face_gap >= 0 && dt_face_gap < 0.2, "jaw tips stay just short of the other wall");
assert(sqrt(pow(mate_distance() - (R + x_mouth()), 2) + pow(slot_half(x_mouth()), 2)) - R >= jaw_clearance - 0.01, "jaw corner hits the other wall");
assert(dt_embed + 0.3 < wall, "dovetail embed must not reach the bore");
assert(slot_back_cut < dt_embed, "groove must keep a web of wall behind it");
assert(lip_hole + 6 < bore, "lip must be wide enough to hold the jar");
assert(lip_hole < 38, "lip hole must stop a jar base of about 40 mm");
assert(x_mouth() > dt_depth * 0.5, "female mouth collapsed");
assert(slot_half(x_mouth()) > 1, "female mouth is too narrow");
assert(height > 40 && height < 260, "height must cradle the jar and fit the printer");
assert(2 * feature_radius() < 235.5, "footprint must fit the dual-nozzle width");
assert(dovetail_count == 8, "this part is an 8-dovetail cylinder");
assert(male_half(-dt_embed) > 1, "embed pinched the male");
assert(abs((slot_half(dt_end_gap) - male_half(dt_depth)) - (dt_gap - male_extra)) < 1e-6, "tip clearance");
assert(abs((slot_half(x_mouth()) - male_half(dt_face_gap)) - (dt_gap - male_extra)) < 1e-6, "mouth clearance");

echo(Version = version);
echo(Bore_mm = bore);
echo(Height_mm = height);
echo(Cavity_mm = height - floor_thickness);
echo(Mate_distance_mm = mate_distance());
echo(Feature_diameter_mm = 2 * feature_radius());
echo(Side_clearance_tip_mm = slot_half(dt_end_gap) - male_half(dt_depth));
echo(Side_clearance_mouth_mm = slot_half(x_mouth()) - male_half(dt_face_gap));
echo(Jaw_corner_clearance_mm = sqrt(pow(mate_distance() - (R + x_mouth()), 2) + pow(slot_half(x_mouth()), 2)) - R);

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

module slot_2d() {
  xb = -slot_back_cut;
  xf = x_mouth() + 0.08;
  yb = slot_half(xb);
  yf = slot_half(xf);
  polygon([
    [xb, -yb],
    [xb,  yb],
    [xf,  yf],
    [xf, -yf]
  ]);
}

module boss_2d() {
  xb = -dt_embed;
  xf = x_mouth();
  yb = slot_half(xb) + jaw;
  yf = slot_half(xf) + jaw;
  polygon([
    [xb, -yb],
    [xb,  yb],
    [xf,  yf],
    [xf, -yf]
  ]);
}

module at_wall(ang) {
  rotate([0, 0, ang])
    translate([R, 0, 0])
      children();
}

module holder() {
  step = 360 / dovetail_count;
  difference() {
    union() {
      cylinder(h = height, d = bore + 2 * wall);
      for (i = [0 : dovetail_count - 1]) {
        if (i % 2 == 0) {
          at_wall(i * step)
            linear_extrude(height = height, convexity = 2)
              male_2d();
        } else {
          at_wall(i * step)
            linear_extrude(height = height, convexity = 2)
              boss_2d();
        }
      }
    }
    // Bore above the lip. The jar drops in here; the lid stays above the rim.
    translate([0, 0, floor_thickness])
      cylinder(h = height, d = bore);
    // Hole through the lip so the jar cannot fall through, but can be pushed out.
    translate([0, 0, -1])
      cylinder(h = floor_thickness + 2, d = lip_hole);
    for (i = [0 : dovetail_count - 1]) {
      if (i % 2 == 1) {
        at_wall(i * step)
          translate([0, 0, -1])
            linear_extrude(height = height + 2, convexity = 2)
              slot_2d();
      }
    }
  }
}

module mated_pair() {
  holder();
  translate([mate_distance(), 0, 0])
    rotate([0, 0, mate_yaw])
      holder();
}

module overlap_check() {
  intersection() {
    holder();
    translate([mate_distance(), 0, 0])
      rotate([0, 0, mate_yaw])
        holder();
  }
}

// Adjacent male and female stock on the same cylinder, before the groove
// is cut. Empty means the eight dovetails do not run into each other.
module neighbor_check() {
  step = 360 / dovetail_count;
  intersection() {
    at_wall(0)
      linear_extrude(height = height, convexity = 2)
        male_2d();
    at_wall(step)
      linear_extrude(height = height, convexity = 2)
        boss_2d();
  }
}

if (part == "cylinder") {
  holder();
} else if (part == "fit") {
  mated_pair();
} else if (part == "intersect") {
  overlap_check();
} else if (part == "neighbors") {
  neighbor_check();
} else {
  assert(false, str("unknown part: ", part));
}

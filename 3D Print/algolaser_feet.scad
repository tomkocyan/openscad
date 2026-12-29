// Zvedací nožky AlgoLaser Alpha MK2.
// Dva díly: horní objímka a spodní šroub. Výška se staví širokým závitem.
// Nahoře zapuštění pro originální nožku: průměr 27,7 mm, hloubka 10 mm.
// Uprostřed díra M6 na trn.

/* [Nahled] */
part = "assembled"; // [assembled, sleeve, screw, print]
extend = 20; // [0:1:40]

/* [Rozmery] */
stud_hole = 6.6;
foot_d = 27.7;
foot_h = 10;
foot_clearance = 0.6;

thread_d = 32;
thread_pitch = 3;
thread_depth = 1.5;
clearance = 0.4;

sleeve_d = 48;
sleeve_h = 60;
top_h = 4;

base_d = 54;
base_h = 12;
screw_h = 70;

$fn = 96;

module thread_tooth(r_root, r_crest, pitch) {
    polygon([
        [r_root, -pitch * 0.42],
        [r_crest, -pitch * 0.16],
        [r_crest, pitch * 0.16],
        [r_root, pitch * 0.42]
    ]);
}

module helix_thread(r_root, r_crest, pitch, h) {
    steps = max(24, ceil(h / pitch * 24));
    for (i = [0 : steps - 1]) {
        z0 = h * i / steps;
        z1 = h * (i + 1) / steps;
        hull() {
            rotate([0, 0, 360 * z0 / pitch])
                translate([0, 0, z0])
                    rotate([90, 0, 0])
                        linear_extrude(0.05, center = true)
                            thread_tooth(r_root, r_crest, pitch);
            rotate([0, 0, 360 * z1 / pitch])
                translate([0, 0, z1])
                    rotate([90, 0, 0])
                        linear_extrude(0.05, center = true)
                            thread_tooth(r_root, r_crest, pitch);
        }
    }
}

module sleeve() {
    r_in = thread_d / 2 - thread_depth + clearance;
    pocket_d = foot_d + foot_clearance;
    floor_z = sleeve_h - foot_h - top_h;
    difference() {
        cylinder(d = sleeve_d, h = sleeve_h);
        // Zapuštění originální nožky.
        translate([0, 0, sleeve_h - foot_h])
            cylinder(d = pocket_d, h = foot_h + 0.1);
        // Díra M6 pod zapuštěním.
        translate([0, 0, floor_z])
            cylinder(d = stud_hole, h = top_h + 0.1);
        translate([0, 0, -0.1])
            cylinder(r = r_in, h = floor_z + 0.1);
        translate([0, 0, -0.1])
            helix_thread(r_in, thread_d / 2 + clearance, thread_pitch, floor_z + 0.2);
    }
}

module screw() {
    r_root = thread_d / 2 - thread_depth;
    union() {
        cylinder(d = base_d, h = base_h);
        translate([0, 0, base_h])
            cylinder(r = r_root, h = screw_h - base_h);
        translate([0, 0, base_h])
            helix_thread(r_root, thread_d / 2, thread_pitch, screw_h - base_h);
    }
}

module print_sleeve() {
    translate([0, 0, sleeve_h])
        rotate([180, 0, 0])
            sleeve();
}

if (part == "sleeve")
    print_sleeve();
else if (part == "screw")
    screw();
else if (part == "print") {
    print_sleeve();
    translate([50, 0, 0])
        screw();
} else {
    screw();
    translate([0, 0, screw_h - 25 - extend])
        sleeve();
}

// Nastavitelné zvedací nožky pro AlgoLaser Alpha MK2.
// Jednotky jsou milimetry.
//
// Originální gumová nožka: výška 10 mm, průměr 27,7 mm, šroubovací trn M6.
// Nožka zvedne stroj, aby se pod něj vešel rotary nástavec.
// Oficiální raisery zvedají stroj o 100 mm. Tady je výška stavitelná širokým závitem.
//
// Sestava jedné nožky:
// 1. Sundej originální gumovou nožku.
// 2. Horní objímku přišroubuj k rámu šroubem M6. Hlava šroubu sedí uvnitř objímky.
// 3. Spodní šroub zašroubuj do širokého závitu a nastav výšku.
// 4. Pojistným kroužkem výšku zajisti proti vibracím.
// 5. Zespodu můžeš našroubovat originální gumovou nožku, nebo dát TPU podložku.
//
// Tisk: PETG, 0,20 mm vrstva, 4 perimetry, 40 % výplň, bez podpěr.
// Objímka horní deskou na podložce. Šroub patkou na podložce. Kroužek naplocho.
// Po tisku závit jednou protoč. Když jde ztuha, zvětši thread_clearance.

/* [Nahled] */
// assembled = jedna složená nožka
// exploded = rozložená sestava
// cutaway = řez složenou nožkou
// print = deska se 4 kusy od každého dílu
// sleeve / screw / lock = jeden díl
part = "assembled"; // [assembled, exploded, cutaway, print, sleeve, screw, lock]

// Vysunutí spodního šroubu v náhledu. 0 = nejnižší poloha, 1 = nejvyšší.
preview_extend = 0.45; // [0:0.05:1]

/* [Originalni nozka] */
// Změřený průměr originální gumové nožky.
original_foot_diameter = 27.7; // [20:0.1:40]

// Změřená výška originální gumové nožky.
original_foot_height = 10; // [4:0.1:20]

// Trn originální nožky. AlgoLaser Alpha MK2 používá M6.
stud_diameter = 6.0; // [4:0.1:10]

// Díra pro trn. FDM díra vyjde menší, proto je větší než 6 mm.
stud_hole_diameter = 6.6; // [5:0.1:12]

/* [Zdvih] */
// Nejmenší výška složené nožky od stolu po dosedací plochu rámu.
height_min = 96; // [40:1:160]

// Největší výška složené nožky.
height_max = 128; // [50:1:180]

/* [Siroky zavit] */
// Vnější průměr širokého stavitelného závitu.
thread_diameter = 24; // [16:0.5:36]

// Stoupání. 3 mm se na 0,4mm trysce tiskne spolehlivě.
thread_pitch = 3.0; // [2:0.5:5]

// Hloubka závitu.
thread_depth = 1.55; // [0.8:0.05:2.5]

// Vůle mezi vnějším a vnitřním závitem. Na každou stranu.
thread_clearance = 0.38; // [0.15:0.05:0.8]

// Nejmenší zašroubování v nejvyšší poloze. Pod tím už závit stroj neudrží.
thread_min_engagement = 18; // [12:1:30]

/* [Telo] */
// Vnější průměr horní objímky.
sleeve_diameter = 40; // [32:0.5:56]

// Tloušťka horní desky. Šroub M6 jí prochází do rámu.
top_plate = 4.0; // [3.2:0.4:8]

// Průměr spodní patky. Širší než originální nožka, ať stroj stojí jistě.
base_diameter = 50; // [36:0.5:70]

// Tloušťka spodní patky.
base_thickness = 8; // [5:0.4:14]

// Výška pojistného kroužku.
lock_height = 8; // [5:0.4:14]

// Kapsa na šestihrannou hlavu M6 zespodu horní desky.
bolt_head_diameter = 10.6; // [8:0.1:14]
bolt_head_height = 6.4; // [3:0.1:10]

// Kapsa na matici M6 ve spodní patce. Sem se dá našroubovat originální nožka.
bottom_nut_flat = 10.4; // [8:0.1:14]
bottom_nut_height = 5.4; // [3:0.1:8]

// Mělká kapsa na TPU nebo gumovou podložku.
pad_depth = 1.6; // [0:0.2:3]
pad_inset = 3.0; // [1:0.5:8]

/* [Tisk] */
$fn = 64;
thread_slices_per_turn = 20;

// Odvozené rozměry
thread_radius = thread_diameter / 2;
thread_root_radius = thread_radius - thread_depth;
female_thread_radius = thread_radius + thread_clearance;
female_root_radius = thread_root_radius + thread_clearance;
sleeve_inner_radius = female_thread_radius + 0.2;

travel = height_max - height_min;
female_thread_height = travel + thread_min_engagement;
male_thread_height = female_thread_height + lock_height + 2;
shoulder_height = 2.4;
sleeve_height = top_plate + bolt_head_height + 1.2 + female_thread_height;
natural_min_height = base_thickness + shoulder_height + male_thread_height
    + top_plate + bolt_head_height + 1.2;
column_height = max(0, height_min - natural_min_height);
screw_height = base_thickness + shoulder_height + column_height + male_thread_height;
actual_min_height = natural_min_height + column_height;
actual_max_height = actual_min_height + travel;

assert(height_max > height_min, "height_max musí být větší než height_min");
assert(sleeve_diameter / 2 - sleeve_inner_radius >= 3.2, "Objímka má tenkou stěnu, zvětši sleeve_diameter");
assert(stud_hole_diameter > stud_diameter, "stud_hole_diameter musí být větší než průměr trnu");

function preview_engagement() =
    thread_min_engagement + (1 - preview_extend) * travel;

function preview_height() =
    height_min + preview_extend * travel;

// Lichoběžníkový zub v rovině poloměr × osa.
// 45° boky se tisknou bez podpěr.
module thread_tooth_2d(r_root, r_crest, pitch) {
    depth = r_crest - r_root;
    crest_half = max(0.18, pitch * 0.16);
    root_half = min(pitch * 0.48, crest_half + depth);
    polygon([
        [r_root - 0.15, -pitch / 2],
        [r_root - 0.15, -root_half],
        [r_crest, -crest_half],
        [r_crest, crest_half],
        [r_root - 0.15, root_half],
        [r_root - 0.15, pitch / 2]
    ]);
}

module thread_tooth_slice(r_root, r_crest, pitch, z, angle) {
    rotate([0, 0, angle])
        translate([0, 0, z])
            rotate([90, 0, 0])
                linear_extrude(height = 0.08, center = true)
                    thread_tooth_2d(r_root, r_crest, pitch);
}

module helical_thread(r_root, r_crest, pitch, length, slices_per_turn) {
    turns = length / pitch;
    steps = max(12, ceil(turns * slices_per_turn));
    for (i = [0 : steps - 1]) {
        z0 = length * i / steps;
        z1 = length * (i + 1) / steps;
        hull() {
            thread_tooth_slice(r_root, r_crest, pitch, z0, 360 * z0 / pitch);
            thread_tooth_slice(r_root, r_crest, pitch, z1, 360 * z1 / pitch);
        }
    }
}

module male_thread(diameter, pitch, length, depth, clearance = 0) {
    r_crest = diameter / 2 - clearance;
    r_root = r_crest - depth;
    intersection() {
        union() {
            cylinder(r = r_root + 0.05, h = length);
            helical_thread(r_root, r_crest, pitch, length, thread_slices_per_turn);
        }
        cylinder(r = r_crest + 0.2, h = length);
    }
}

module female_thread_cut(diameter, pitch, length, depth, clearance) {
    r_crest = diameter / 2 + clearance;
    r_root = r_crest - depth;
    union() {
        translate([0, 0, -0.1])
            cylinder(r = r_root, h = length + 0.2);
        translate([0, 0, -pitch])
            helical_thread(r_root, r_crest + 0.15, pitch, length + 2 * pitch, thread_slices_per_turn);
    }
}

module hex_prism(flat_to_flat, height) {
    cylinder(d = flat_to_flat / cos(30), h = height, $fn = 6);
}

module knurl(diameter, height, count, depth) {
    for (i = [0 : count - 1]) {
        rotate([0, 0, i * 360 / count])
            translate([diameter / 2, 0, 0])
                cylinder(r = depth, h = height, $fn = 12);
    }
}

module sleeve() {
    difference() {
        union() {
            cylinder(d = sleeve_diameter, h = sleeve_height);
            knurl(sleeve_diameter, sleeve_height - 1.2, 18, 1.1);
        }

        // Horní díra na trn M6.
        translate([0, 0, sleeve_height - top_plate - 0.1])
            cylinder(d = stud_hole_diameter, h = top_plate + 0.2);

        // Kapsa na hlavu šroubu zevnitř.
        translate([0, 0, sleeve_height - top_plate - bolt_head_height])
            cylinder(d = bolt_head_diameter, h = bolt_head_height + 0.1);

        // Široký vnitřní závit zdola.
        translate([0, 0, -0.05])
            female_thread_cut(
                thread_diameter,
                thread_pitch,
                female_thread_height + 0.1,
                thread_depth,
                thread_clearance
            );

        // Náběh, aby šel závit snadno nasadit.
        translate([0, 0, -0.05])
            cylinder(d1 = thread_diameter + 2.4, d2 = thread_diameter + 2 * thread_clearance, h = 1.6);

        // Sražení vnějších hran.
        translate([0, 0, -0.05])
            cylinder(d1 = sleeve_diameter + 3, d2 = sleeve_diameter - 1.2, h = 1.1);
        translate([0, 0, sleeve_height - 0.9])
            cylinder(d1 = sleeve_diameter - 1.2, d2 = sleeve_diameter + 3, h = 1.0);
    }
}

module screw() {
    difference() {
        union() {
            // Patka
            cylinder(d = base_diameter, h = base_thickness);
            knurl(base_diameter, base_thickness - 0.8, 22, 1.15);

            // Krk a případný sloup pod závitem. Sem dosedne pojistný kroužek.
            translate([0, 0, base_thickness - 0.05])
                cylinder(d = thread_root_radius * 2 - 0.4, h = shoulder_height + column_height + 0.05);

            // Široký vnější závit
            translate([0, 0, base_thickness + shoulder_height + column_height])
                male_thread(thread_diameter, thread_pitch, male_thread_height, thread_depth);

            // Náběh na špičce
            translate([0, 0, screw_height - 1.8])
                cylinder(d1 = thread_diameter - 0.2, d2 = thread_root_radius * 2 - 0.6, h = 1.8);
        }

        // Díra a matice, aby šla zespodu našroubovat originální nožka.
        translate([0, 0, -0.1])
            cylinder(d = stud_hole_diameter, h = base_thickness + 0.2);
        translate([0, 0, pad_depth])
            hex_prism(bottom_nut_flat, bottom_nut_height);

        // Kapsa na protiskluzovou podložku.
        if (pad_depth > 0)
            translate([0, 0, -0.05])
                cylinder(d = base_diameter - 2 * pad_inset, h = pad_depth + 0.05);

        // Sražení patky
        translate([0, 0, -0.05])
            cylinder(d1 = base_diameter + 3, d2 = base_diameter - 1.2, h = 1.0);
        translate([0, 0, base_thickness - 0.8])
            cylinder(d1 = base_diameter - 1.0, d2 = base_diameter + 3, h = 0.9);
    }
}

module lock_ring() {
    outer = sleeve_diameter;
    difference() {
        union() {
            cylinder(d = outer, h = lock_height);
            knurl(outer, lock_height - 0.6, 18, 1.1);
        }
        translate([0, 0, -0.05])
            female_thread_cut(
                thread_diameter,
                thread_pitch,
                lock_height + 0.1,
                thread_depth,
                thread_clearance
            );
        translate([0, 0, -0.05])
            cylinder(d1 = outer + 3, d2 = outer - 1.2, h = 0.9);
        translate([0, 0, lock_height - 0.85])
            cylinder(d1 = outer - 1.2, d2 = outer + 3, h = 0.95);
    }
}

module original_foot_preview() {
    color("Black", 0.85) {
        cylinder(d = original_foot_diameter, h = original_foot_height);
        translate([0, 0, original_foot_height])
            cylinder(d = stud_diameter, h = 12);
    }
}

module assembled_foot(extend = preview_extend) {
    engagement = thread_min_engagement + (1 - extend) * travel;
    male_bottom = base_thickness + shoulder_height + column_height;
    male_top = male_bottom + male_thread_height;
    sleeve_z = male_top - engagement;

    color("DimGray")
        screw();

    color("Silver")
        translate([0, 0, sleeve_z - lock_height])
            lock_ring();

    color("SlateGray")
        translate([0, 0, sleeve_z])
            sleeve();
}

module exploded_foot() {
    color("DimGray")
        screw();
    color("Silver")
        translate([0, 0, screw_height + 8])
            lock_ring();
    color("SlateGray")
        translate([0, 0, screw_height + lock_height + 18])
            sleeve();
}

module cutaway_foot() {
    difference() {
        assembled_foot();
        translate([0, -60, -1])
            cube([60, 120, 220]);
    }
}

module print_sleeve() {
    // Horní deska na podložce, závit nahoru.
    translate([0, 0, sleeve_height])
        rotate([180, 0, 0])
            sleeve();
}

module print_plate() {
    gap = 8;
    sleeve_span = sleeve_diameter + 4;
    screw_span = base_diameter + 4;
    lock_span = sleeve_diameter + 4;

    for (i = [0 : 3]) {
        translate([i * (sleeve_span + gap), 0, 0])
            print_sleeve();
        translate([i * (screw_span + gap), sleeve_span + gap + screw_span / 2, 0])
            screw();
        translate([i * (lock_span + gap), sleeve_span + gap + screw_span + lock_span / 2 + gap, 0])
            lock_ring();
    }
}

echo(str("Výška objímky: ", sleeve_height, " mm"));
echo(str("Výška šroubu: ", screw_height, " mm"));
echo(str("Zdvih: ", actual_min_height, " až ", actual_max_height, " mm"));
echo(str("Náhledová výška: ", actual_min_height + preview_extend * travel, " mm"));
echo(str("Vnitřní závit: ", female_thread_height, " mm, vnější: ", male_thread_height, " mm"));
echo(str("Sloup pod závitem: ", column_height, " mm"));

if (part == "sleeve")
    print_sleeve();
else if (part == "screw")
    screw();
else if (part == "lock")
    lock_ring();
else if (part == "print")
    print_plate();
else if (part == "exploded")
    exploded_foot();
else if (part == "cutaway")
    cutaway_foot();
else
    assembled_foot();

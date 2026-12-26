// Hravá verze stojánku na kávové příslušenství. Jednotky jsou milimetry.
// Seriózní kvádr je v coffee_stand.scad.
//
// Stojánek je kávové zrno: oválný obrys, klenutý hřbet a hluboká rýha uprostřed.
// Kolem nářadí zůstávají rovné plošky, ať tamper i distributor sedí rovně.
// Stačí jedna barva.
//
// Rozložení zůstává stejné:
// - vpředu distributor
// - za ním dávkovací límec na hraně
// - potom tamper
// - vzadu štětec a jehlový distributor
//
// Tisk dnem na podložce, bez podpěr.

/* [Náhled] */
show_space_preview = true;
show_stand = true;
show_tamper_preview = true;
show_distributor_preview = true;
show_dosing_ring_preview = true;
show_brush_preview = true;
show_wdt_preview = true;

/* [Misto a tisk] */
stand_max_width = 105; // [50:1:200]
printer_bed_x = 256;
printer_bed_y = 256;
printer_max_height = 260;
printer_dual_bed_x = 235.5;
printer_dual_bed_y = 256;
printer_dual_max_height = 256;
stand_max_length = printer_bed_y; // [50:1:256]

/* [Zrno] */
// Největší šířka zrna. Drž ji pod 105 mm.
bean_width = 104; // [86:1:105]

// Výška rovných plošek, na kterých sedí nářadí.
seat_height = 32; // [16:0.4:60]

// Výška hřbetu zrna uprostřed.
dome_height = 44; // [32:0.4:60]

floor_thickness = 2.4; // [1.2:0.4:8]
end_margin = 8; // [4:0.5:20]
station_gap = 8; // [3:0.5:20]

// Jak daleko zrno přesahuje funkční délku na obou koncích.
bean_tip = 20; // [8:1:30]

// Nižší číslo dělá zrno oválnější.
bean_power = 2.6; // [2.2:0.1:4]

// Hluboká rýha uprostřed zrna.
crease_width = 8; // [4:0.2:14]
crease_floor = 33; // [28:0.4:40]

pocket_clearance = 0.5; // [0.2:0.1:2]
pocket_extra_depth = 0.4; // [0:0.1:2]
hole_clearance = 0.6; // [0.2:0.1:2]
tool_hole_depth = 28; // [12:0.4:50]
slot_clearance = 0.6; // [0.2:0.1:2]
slot_depth = 20; // [8:0.5:40]

/* [Tamper] */
tamper_base_diameter = 58.4; // [40:0.1:70]
tamper_collar_diameter = 68.5; // [40:0.1:80]
tamper_base_protrusion = 6; // [1:0.1:20]
tamper_collar_thickness = 1.6; // [0.4:0.1:10]

/* [Distributor] */
distributor_base_diameter = 58.55; // [40:0.1:70]
distributor_collar_diameter = 64; // [40:0.1:80]
distributor_base_protrusion = 6.5; // [1:0.1:20]
distributor_collar_thickness = 1.6; // [0.4:0.1:10]

/* [Davkovaci limec] */
dosing_ring_diameter = 79; // [50:0.1:100]
dosing_ring_height = 15.1; // [5:0.1:40]
dosing_ring_inner_diameter = 58; // [30:0.1:90]

/* [Stetec] */
brush_diameter = 21; // [8:0.1:40]
brush_length = 80; // [20:1:200]

/* [Jehlovy distributor] */
wdt_bottom_diameter = 21.4; // [8:0.1:40]
wdt_waist_diameter = 16; // [8:0.1:40]
wdt_top_diameter = 20; // [8:0.1:40]
wdt_handle_height = 70; // [20:1:150]

/* [Hidden] */
$fn = 72;

function dosing_slot_width() = dosing_ring_diameter + 2 * slot_clearance;
function dosing_slot_thickness() = dosing_ring_height + 2 * slot_clearance;
function brush_hole_diameter() = brush_diameter + 2 * hole_clearance;
function wdt_hole_diameter() = wdt_bottom_diameter + 2 * hole_clearance;
function back_station_depth() = max(brush_hole_diameter(), wdt_hole_diameter());

function stand_length() =
    end_margin
    + distributor_collar_diameter
    + station_gap
    + dosing_slot_thickness()
    + station_gap
    + tamper_collar_diameter
    + station_gap
    + back_station_depth()
    + end_margin;

function bean_length() = stand_length() + 2 * bean_tip;
function bean_center_y() = stand_length() / 2;

function distributor_y() = end_margin + distributor_collar_diameter / 2;

function dosing_y() =
    end_margin
    + distributor_collar_diameter
    + station_gap
    + dosing_slot_thickness() / 2;

function tamper_y() =
    end_margin
    + distributor_collar_diameter
    + station_gap
    + dosing_slot_thickness()
    + station_gap
    + tamper_collar_diameter / 2;

function back_y() = stand_length() - end_margin - back_station_depth() / 2;

function back_tool_offset() =
    (brush_hole_diameter() + wdt_hole_diameter()) / 4 + station_gap / 2;

function bean_half_width_at(y) =
    let (
        yy = abs(y - bean_center_y()) / (bean_length() / 2)
    )
    yy >= 1 ? 0 : (bean_width / 2) * pow(1 - pow(yy, bean_power), 1 / bean_power);

assert(bean_width <= stand_max_width, "Zrno je širší než místo mezi kávovarem a knock boxem.");
assert(bean_length() <= stand_max_length, "Zrno je delší než tisková plocha.");
assert(2 * bean_half_width_at(dosing_y()) >= dosing_slot_width() + 8, "U štěrbiny je zrno moc úzké.");
assert(2 * bean_half_width_at(end_margin) >= distributor_collar_diameter + 10, "U distributoru je zrno moc úzké.");
assert(2 * bean_half_width_at(back_y() + back_station_depth() / 2) >= 2 * (back_tool_offset() + wdt_hole_diameter() / 2) + 10, "Vzadu je zrno moc úzké.");
assert(seat_height >= tool_hole_depth + floor_thickness, "Díry pro štětec a WDT nemají dno.");
assert(seat_height >= slot_depth + floor_thickness, "Štěrbina pro límec nemá dno.");
assert(dome_height > seat_height, "Hřbet zrna musí být vyšší než plošky pro nářadí.");
assert(crease_floor > seat_height, "Rýha nesmí klesnout pod plošky pro nářadí.");
assert(crease_floor < dome_height, "Rýha musí být mělčí než hřbet zrna.");

echo(str("Šířka zrna: ", bean_width, " mm"));
echo(str("Délka zrna: ", bean_length(), " mm"));
echo(str("Výška plošek: ", seat_height, " mm"));
echo(str("Výška hřbetu: ", dome_height, " mm"));

module bean_2d(scale_xy = 1) {
    translate([0, bean_center_y()])
        polygon([
            for (i = [0:143])
                let (
                    t = 360 * i / 144,
                    ct = cos(t),
                    st = sin(t)
                )
                [
                    scale_xy * (bean_width / 2) * sign(ct) * pow(abs(ct), 2 / bean_power),
                    scale_xy * (bean_length() / 2) * sign(st) * pow(abs(st), 2 / bean_power)
                ]
        ]);
}

module bean_blank() {
    union() {
        linear_extrude(seat_height + 0.4)
            bean_2d();
        hull() {
            translate([0, 0, seat_height])
                linear_extrude(1)
                    bean_2d(0.94);
            translate([0, 0, dome_height - 3])
                linear_extrude(3)
                    bean_2d(0.68);
        }
    }
}

module flatten_seats() {
    translate([0, distributor_y(), seat_height])
        cylinder(d = distributor_collar_diameter + 3, h = dome_height);
    translate([0, tamper_y(), seat_height])
        cylinder(d = tamper_collar_diameter + 3, h = dome_height);
    translate([0, dosing_y(), seat_height])
        linear_extrude(dome_height)
            square([dosing_slot_width() + 2, dosing_slot_thickness() + 3], center = true);
    translate([-back_tool_offset(), back_y(), seat_height])
        cylinder(d = brush_hole_diameter() + 3, h = dome_height);
    translate([back_tool_offset(), back_y(), seat_height])
        cylinder(d = wdt_hole_diameter() + 3, h = dome_height);
}

module crease_path_2d() {
    y0 = -bean_tip + 8;
    y1 = stand_length() + bean_tip - 8;
    steps = 40;
    for (i = [0:steps - 1]) {
        y_a = y0 + (y1 - y0) * i / steps;
        y_b = y0 + (y1 - y0) * (i + 1) / steps;
        x_a = 7 * sin(360 * (y_a - y0) / (y1 - y0));
        x_b = 7 * sin(360 * (y_b - y0) / (y1 - y0));
        hull() {
            translate([x_a, y_a]) circle(d = crease_width);
            translate([x_b, y_b]) circle(d = crease_width);
        }
    }
}

module crease_cut() {
    translate([0, 0, crease_floor])
        linear_extrude(dome_height)
            crease_path_2d();
}

module pocket_cuts() {
    translate([0, distributor_y(), seat_height - distributor_base_protrusion - pocket_extra_depth])
        cylinder(d = distributor_base_diameter + 2 * pocket_clearance, h = distributor_base_protrusion + pocket_extra_depth + 0.1);

    translate([0, tamper_y(), seat_height - tamper_base_protrusion - pocket_extra_depth])
        cylinder(d = tamper_base_diameter + 2 * pocket_clearance, h = tamper_base_protrusion + pocket_extra_depth + 0.1);

    translate([0, dosing_y(), seat_height - slot_depth / 2])
        cube([dosing_slot_width(), dosing_slot_thickness(), slot_depth + 0.1], center = true);

    translate([-back_tool_offset(), back_y(), seat_height - tool_hole_depth])
        cylinder(d = brush_hole_diameter(), h = tool_hole_depth + 0.1);

    translate([back_tool_offset(), back_y(), seat_height - tool_hole_depth])
        cylinder(d = wdt_hole_diameter(), h = tool_hole_depth + 0.1);
}

module stand() {
    difference() {
        bean_blank();
        crease_cut();
        flatten_seats();
        pocket_cuts();
    }
}

module collar_tool_preview(base_d, collar_d, protrusion, collar_h, base_color, collar_color) {
    color(base_color, 0.85)
        cylinder(d = base_d, h = protrusion);
    color(collar_color, 0.9)
        translate([0, 0, protrusion])
            cylinder(d = collar_d, h = collar_h);
}

module tamper_preview() {
    collar_tool_preview(tamper_base_diameter, tamper_collar_diameter, tamper_base_protrusion, tamper_collar_thickness, "DimGray", "Black");
}

module distributor_preview() {
    collar_tool_preview(distributor_base_diameter, distributor_collar_diameter, distributor_base_protrusion, distributor_collar_thickness, "DimGray", "Black");
}

module dosing_ring_preview() {
    color("Silver", 0.9)
        translate([0, 0, dosing_ring_diameter / 2])
            rotate([90, 0, 0])
                difference() {
                    cylinder(d = dosing_ring_diameter, h = dosing_ring_height, center = true);
                    cylinder(d = dosing_ring_inner_diameter, h = dosing_ring_height + 0.2, center = true);
                }
}

module brush_preview() {
    color("BurlyWood", 0.9)
        cylinder(d = brush_diameter, h = brush_length);
}

module wdt_preview() {
    color("Silver", 0.9) {
        cylinder(d1 = wdt_bottom_diameter, d2 = wdt_waist_diameter, h = wdt_handle_height / 2);
        translate([0, 0, wdt_handle_height / 2])
            cylinder(d1 = wdt_waist_diameter, d2 = wdt_top_diameter, h = wdt_handle_height / 2);
    }
}

module space_preview() {
    color("Gainsboro", 0.35)
        translate([-stand_max_width / 2, bean_center_y() - stand_max_length / 2, -0.6])
            cube([stand_max_width, stand_max_length, 0.6]);
}

if (show_space_preview)
    %space_preview();

if (show_stand)
    color("SaddleBrown")
        stand();

if (show_distributor_preview)
    %translate([0, distributor_y(), seat_height - distributor_base_protrusion])
        distributor_preview();

if (show_dosing_ring_preview)
    %translate([0, dosing_y(), seat_height - slot_depth])
        dosing_ring_preview();

if (show_tamper_preview)
    %translate([0, tamper_y(), seat_height - tamper_base_protrusion])
        tamper_preview();

if (show_brush_preview)
    %translate([-back_tool_offset(), back_y(), seat_height - tool_hole_depth])
        brush_preview();

if (show_wdt_preview)
    %translate([back_tool_offset(), back_y(), seat_height - tool_hole_depth])
        wdt_preview();

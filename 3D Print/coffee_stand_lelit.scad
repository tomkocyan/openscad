// Třetí verze stojánku: Lelit. Jednotky jsou milimetry.
// Má sedět vedle Lelit Bianca V3 a mlýnku Eureka:
// krémové tělo, světlá dřevěná deska a kulaté dřevěné nožky.
//
// Rozložení zůstává stejné:
// - vpředu distributor
// - za ním dávkovací límec na hraně
// - potom tamper
// - vzadu štětec a jehlový distributor
//
// Na X2D jde tisknout dvěma barvami: krémové tělo a dřevěný dekor.
// Tisk dnem na podložce. Nožky jsou součástí modelu.

/* [Náhled] */
show_space_preview = true;
show_stand = true;
show_tamper_preview = true;
show_distributor_preview = true;
show_dosing_ring_preview = true;
show_brush_preview = true;
show_wdt_preview = true;

// all = krém i dřevo, body = jen tělo, wood = jen dřevěná deska a nožky.
part = "all"; // [all, body, wood]

/* [Misto a tisk] */
stand_max_width = 105; // [50:1:200]
printer_bed_x = 256;
printer_bed_y = 256;
printer_max_height = 260;
stand_max_length = printer_bed_y; // [50:1:256]

/* [Stojanek] */
stand_width = 100; // [80:1:105]
body_height = 24; // [16:0.4:40]
wood_thickness = 3.2; // [1.6:0.4:8]
foot_height = 8; // [0:0.4:16]
foot_diameter = 16; // [8:0.5:24]
foot_inset = 12; // [8:0.5:20]
floor_thickness = 2.4; // [1.2:0.4:8]
end_margin = 8; // [4:0.5:20]
station_gap = 8; // [3:0.5:20]
corner_radius = 6; // [0:0.5:12]
pocket_clearance = 0.5; // [0.2:0.1:2]
pocket_extra_depth = 0.4; // [0:0.1:2]
hole_clearance = 0.6; // [0.2:0.1:2]
tool_hole_depth = 22; // [12:0.4:40]
slot_clearance = 0.6; // [0.2:0.1:2]
slot_depth = 16; // [8:0.5:30]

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
$fn = 96;

function dosing_slot_width() = dosing_ring_diameter + 2 * slot_clearance;
function dosing_slot_thickness() = dosing_ring_height + 2 * slot_clearance;
function brush_hole_diameter() = brush_diameter + 2 * hole_clearance;
function wdt_hole_diameter() = wdt_bottom_diameter + 2 * hole_clearance;
function back_station_depth() = max(brush_hole_diameter(), wdt_hole_diameter());
function top_height() = foot_height + body_height + wood_thickness;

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

assert(stand_width <= stand_max_width, "Stojánek je širší než místo mezi kávovarem a knock boxem.");
assert(stand_length() <= stand_max_length, "Stojánek je delší než tisková plocha.");
assert(dosing_slot_width() + 8 <= stand_width, "Štěrbina pro límec se nevejde do šířky stojánku.");
assert(body_height + wood_thickness >= tool_hole_depth + floor_thickness, "Díry pro štětec a WDT nemají dno.");
assert(body_height + wood_thickness >= slot_depth + floor_thickness, "Štěrbina pro límec nemá dno.");
assert(foot_inset > foot_diameter / 2, "Nožky by trčely mimo stojánek.");

echo(str("Šířka stojánku: ", stand_width, " mm"));
echo(str("Délka stojánku: ", stand_length(), " mm"));
echo(str("Výška včetně nožek: ", top_height(), " mm"));

module rounded_rect(x, y, r) {
    hull() {
        for (dx = [-1, 1], dy = [-1, 1])
            translate([dx * (x / 2 - r), dy * (y / 2 - r)])
                circle(r = r);
    }
}

module pocket_cuts() {
    translate([0, distributor_y(), top_height() - distributor_base_protrusion - pocket_extra_depth])
        cylinder(d = distributor_base_diameter + 2 * pocket_clearance, h = distributor_base_protrusion + pocket_extra_depth + 0.1);

    translate([0, tamper_y(), top_height() - tamper_base_protrusion - pocket_extra_depth])
        cylinder(d = tamper_base_diameter + 2 * pocket_clearance, h = tamper_base_protrusion + pocket_extra_depth + 0.1);

    translate([0, dosing_y(), top_height() - slot_depth / 2])
        cube([dosing_slot_width(), dosing_slot_thickness(), slot_depth + 0.1], center = true);

    translate([-back_tool_offset(), back_y(), top_height() - tool_hole_depth])
        cylinder(d = brush_hole_diameter(), h = tool_hole_depth + 0.1);

    translate([back_tool_offset(), back_y(), top_height() - tool_hole_depth])
        cylinder(d = wdt_hole_diameter(), h = tool_hole_depth + 0.1);
}

module cream_body() {
    difference() {
        translate([0, stand_length() / 2, foot_height])
            linear_extrude(body_height + 0.2)
                rounded_rect(stand_width, stand_length(), corner_radius);
        pocket_cuts();
    }
}

module wood_top() {
    difference() {
        translate([0, stand_length() / 2, foot_height + body_height])
            linear_extrude(wood_thickness)
                rounded_rect(stand_width, stand_length(), corner_radius);
        pocket_cuts();
    }
}

module wood_feet() {
    for (sx = [-1, 1], sy = [0, 1])
        translate([
            sx * (stand_width / 2 - foot_inset),
            sy == 0 ? foot_inset : stand_length() - foot_inset,
            0
        ])
            cylinder(d = foot_diameter, h = foot_height + 0.2);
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
        translate([-stand_max_width / 2, -((stand_max_length - stand_length()) / 2), -0.6])
            cube([stand_max_width, stand_max_length, 0.6]);
}

if (show_space_preview)
    %space_preview();

if (show_stand) {
    if (part == "all" || part == "body")
        color("#f3ead7")
            cream_body();
    if (part == "all" || part == "wood") {
        color("#d7b07a")
            wood_top();
        color("#d7b07a")
            wood_feet();
    }
}

if (show_distributor_preview)
    %translate([0, distributor_y(), top_height() - distributor_base_protrusion])
        distributor_preview();

if (show_dosing_ring_preview)
    %translate([0, dosing_y(), top_height() - slot_depth])
        dosing_ring_preview();

if (show_tamper_preview)
    %translate([0, tamper_y(), top_height() - tamper_base_protrusion])
        tamper_preview();

if (show_brush_preview)
    %translate([-back_tool_offset(), back_y(), top_height() - tool_hole_depth])
        brush_preview();

if (show_wdt_preview)
    %translate([back_tool_offset(), back_y(), top_height() - tool_hole_depth])
        wdt_preview();

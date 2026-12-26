// Stojánek na kávové příslušenství. Jednotky jsou milimetry.
// První seriózní verze: rovný kvádr se zaoblenými rohy.
// Hravá verze je v coffee_stand_funky.scad.
// Verze k Lelit Bianca a Eurece je v coffee_stand_lelit.scad.
//
// Rozložení zepředu dozadu:
// - distributor základnou dolů
// - dávkovací límec na výšku, na hraně, kruhem dopředu
// - tamper základnou dolů
// - vzadu štětec a jehlový distributor vedle sebe
//
// Tamper i distributor sedí límcem na horní ploše. Základna zapadne do kapsy.
// Základna je nastavitelná, proto jsou kapsy hlubší než změřený výstupek.
// Stojánek patří mezi kávovar a knock box. Na šířku je místo 105 mm.
// Na délku limituje tisková plocha Bambu Lab X2D: 256 mm hlavní tryskou.
//
// Tisk: dnem na podložce, bez podpěr. Tloušťky dna jsou násobky 0,4 mm.

/* [Náhled] */
// Obrys místa 105 × 256 mm. Do STL se neexportuje.
show_space_preview = true;

// Samotný stojánek. Tohle jde do STL.
show_stand = true;

// Průhledný tamper v náhledu. Do STL se neexportuje.
show_tamper_preview = true;

// Průhledný distributor v náhledu. Do STL se neexportuje.
show_distributor_preview = true;

// Průhledný dávkovací límec v náhledu. Do STL se neexportuje.
show_dosing_ring_preview = true;

// Průhledný štětec v náhledu. Do STL se neexportuje.
show_brush_preview = true;

// Průhledný jehlový distributor v náhledu. Do STL se neexportuje.
show_wdt_preview = true;

/* [Misto a tisk] */
// Šířka místa mezi kávovarem a knock boxem. Stojánek nesmí být širší.
stand_max_width = 105; // [50:1:200]

// Bambu Lab X2D, tisk hlavní tryskou.
printer_bed_x = 256;
printer_bed_y = 256;
printer_max_height = 260;

// Bambu Lab X2D, společná plocha obou trysek. V ose X je kratší.
printer_dual_bed_x = 235.5;
printer_dual_bed_y = 256;
printer_dual_max_height = 256;

// Délka stojánku. Limit je tisková plocha hlavní trysky.
stand_max_length = printer_bed_y; // [50:1:256]

/* [Stojanek] */
// Vnější šířka. Nech pod 105 mm, ať se vejde mezi kávovar a knock box.
stand_width = 100; // [80:1:105]

// Výška stojánku. Štětec a jehlový distributor v ní stojí v dírách.
stand_height = 32; // [16:0.4:60]

// Tloušťka dna pod kapsami a dírami.
floor_thickness = 2.4; // [1.2:0.4:8]

// Okraj před prvním a za posledním kusem.
end_margin = 8; // [4:0.5:20]

// Mezera mezi stanovišti.
station_gap = 8; // [3:0.5:20]

// Zaoblení vnějších rohů.
corner_radius = 4; // [0:0.5:12]

// Vůle na každou stranu u základen tamperu a distributoru.
// 0,7 mm počítá s tím, že FDM díra po tisku vyjde o kousek menší.
pocket_clearance = 0.7; // [0.2:0.1:2]

// Hloubka kapes pro tamper a distributor.
// Základna je nastavitelná, kapsa proto musí unést i větší výstupek než změřený.
// Límec sedí na horní ploše, základna se dna kapsy nedotkne.
pocket_depth = 20; // [8:0.4:28]

// Vůle na každou stranu u štětce a jehlového distributoru.
hole_clearance = 0.8; // [0.2:0.1:2]

// Hloubka děr pro štětec a jehlový distributor.
tool_hole_depth = 28; // [12:0.4:50]

// Vůle na každou stranu u dávkovacího límce.
slot_clearance = 0.8; // [0.2:0.1:2]

// Jak hluboko dávkovací límec zapadne do štěrbiny.
slot_depth = 20; // [8:0.5:40]

// Zkosení ústí kapes, štěrbiny a děr. Usnadní nasazení po tisku.
mouth_chamfer = 0.5; // [0:0.1:2]

// Zkosení horní obvodové hrany. Hrana pak není ostrá do ruky.
top_edge_chamfer = 1; // [0:0.1:3]

// Menší zkosení spodní hrany. Pomůže proti sloní noze a ostrému spodku.
bottom_edge_chamfer = 0.6; // [0:0.1:2]

/* [Tamper] */
// Průměr základny. Sedí do košíku portafiltru.
tamper_base_diameter = 58.4; // [40:0.1:70]

// Průměr límce. Límec je širší než základna.
tamper_collar_diameter = 68.5; // [40:0.1:80]

// Jak vysoko základna vyčnívá pod límcem.
tamper_base_protrusion = 6; // [1:0.1:20]

// Tloušťka límce zatím není změřená. V náhledu je jen tenký kotouč,
// ať je vidět průměr. Až přijde rozměr, přepiš ho.
tamper_collar_thickness = 1.6; // [0.4:0.1:10]

/* [Distributor] */
// Průměr základny. Sedí do košíku portafiltru.
distributor_base_diameter = 58.55; // [40:0.1:70]

// Průměr límce. Límec je širší než základna.
distributor_collar_diameter = 64; // [40:0.1:80]

// Jak vysoko základna vyčnívá pod límcem.
distributor_base_protrusion = 6.5; // [1:0.1:20]

// Tloušťka límce zatím není změřená. V náhledu je jen tenký kotouč,
// ať je vidět průměr. Až přijde rozměr, přepiš ho.
distributor_collar_thickness = 1.6; // [0.4:0.1:10]

/* [Davkovaci limec] */
// Vnější průměr. Když stojí na hraně, tohle je jeho výška.
dosing_ring_diameter = 79; // [50:0.1:100]

// Výška límce. Když stojí na hraně, tohle je tloušťka, kterou drží stojánek.
dosing_ring_height = 15.1; // [5:0.1:40]

// Vnitřní průměr zatím není změřený. V náhledu je jen odhad, ať je vidět kroužek.
dosing_ring_inner_diameter = 58; // [30:0.1:90]

/* [Stetec] */
// Průměr štětce. Podle něj bude otvor nebo kapsa ve stojánku.
brush_diameter = 21; // [8:0.1:40]

// Délka zatím není změřená. V náhledu je jen odhad, ať je štětec vidět.
brush_length = 80; // [20:1:200]

/* [Jehlovy distributor] */
// Průměr dole. Podle něj bude otvor nebo kapsa, pokud bude stát na spodku.
wdt_bottom_diameter = 21.4; // [8:0.1:40]

// Průměr v pase zatím není změřený. Rukojeť se uprostřed zužuje.
wdt_waist_diameter = 16; // [8:0.1:40]

// Průměr nahoře u jehel zatím není změřený.
wdt_top_diameter = 20; // [8:0.1:40]

// Výška rukojeti zatím není změřená. V náhledu je jen odhad.
wdt_handle_height = 70; // [20:1:150]

/* [Hidden] */
$fn = 96;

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

function distributor_y() =
    end_margin + distributor_collar_diameter / 2;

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

function back_y() =
    stand_length() - end_margin - back_station_depth() / 2;

function back_tool_offset() =
    (brush_hole_diameter() + wdt_hole_diameter()) / 4 + station_gap / 2;

assert(stand_width <= stand_max_width, "Stojánek je širší než místo mezi kávovarem a knock boxem.");
assert(stand_length() <= stand_max_length, "Stojánek je delší než tisková plocha.");
assert(dosing_slot_width() + 8 <= stand_width, "Štěrbina pro límec se nevejde do šířky stojánku.");
assert(dosing_slot_width() + 2 * mouth_chamfer + 4 <= stand_width, "Zkosení štěrbiny se nevejde do šířky stojánku.");
assert(stand_height >= tool_hole_depth + floor_thickness, "Díry pro štětec a WDT nemají dno.");
assert(stand_height >= slot_depth + floor_thickness, "Štěrbina pro límec nemá dno.");
assert(stand_height >= pocket_depth + floor_thickness, "Kapsy tamperu a distributoru nemají dno.");
assert(pocket_depth >= distributor_base_protrusion + 0.4, "Kapsa distributoru je mělčí než změřená základna.");
assert(pocket_depth >= tamper_base_protrusion + 0.4, "Kapsa tamperu je mělčí než změřená základna.");
assert(mouth_chamfer < slot_depth, "Zkosení je hlubší než štěrbina.");
assert(mouth_chamfer < tool_hole_depth, "Zkosení je hlubší než díry.");
assert(distributor_collar_diameter >= distributor_base_diameter + 2 * pocket_clearance + 2 * mouth_chamfer, "Zkosení sebere dosedací plochu límce distributoru.");
assert(tamper_collar_diameter >= tamper_base_diameter + 2 * pocket_clearance + 2 * mouth_chamfer, "Zkosení sebere dosedací plochu límce tamperu.");
assert(top_edge_chamfer + bottom_edge_chamfer < stand_height, "Zkosení hran je vyšší než stojánek.");
assert(top_edge_chamfer < corner_radius, "Horní zkosení je větší než zaoblení rohů.");
assert(bottom_edge_chamfer < corner_radius, "Spodní zkosení je větší než zaoblení rohů.");
assert(dosing_slot_width() + 2 * mouth_chamfer + 2 * top_edge_chamfer + 2 <= stand_width, "Horní zkosení sebere stěnu u štěrbiny.");

echo(str("Šířka stojánku: ", stand_width, " mm"));
echo(str("Délka stojánku: ", stand_length(), " mm"));
echo(str("Výška stojánku: ", stand_height, " mm"));

module rounded_rect(x, y, r) {
    hull() {
        for (dx = [-1, 1], dy = [-1, 1])
            translate([dx * (x / 2 - r), dy * (y / 2 - r)])
                circle(r = r);
    }
}

module stand_profile(inset) {
    rounded_rect(
        stand_width - 2 * inset,
        stand_length() - 2 * inset,
        max(corner_radius - inset, 0.4)
    );
}

// Tělo se zkosenou horní i spodní obvodovou hranou.
module stand_blank() {
    if (bottom_edge_chamfer > 0.05)
        hull() {
            linear_extrude(0.01)
                stand_profile(bottom_edge_chamfer);
            translate([0, 0, bottom_edge_chamfer])
                linear_extrude(0.01)
                    stand_profile(0);
        }

    translate([0, 0, bottom_edge_chamfer])
        linear_extrude(stand_height - bottom_edge_chamfer - top_edge_chamfer)
            stand_profile(0);

    if (top_edge_chamfer > 0.05)
        hull() {
            translate([0, 0, stand_height - top_edge_chamfer])
                linear_extrude(0.01)
                    stand_profile(0);
            translate([0, 0, stand_height - 0.01])
                linear_extrude(0.01)
                    stand_profile(top_edge_chamfer);
        }
}

// Kužel končí 0,1 mm nad horní plochou a drží sklon 45°,
// aby ústí na horní ploše bylo širší přesně o mouth_chamfer.
module mouth_chamfer_round(d) {
    if (mouth_chamfer > 0.05)
        translate([0, 0, stand_height - mouth_chamfer])
            cylinder(
                d1 = d,
                d2 = d + 2 * (mouth_chamfer + 0.1),
                h = mouth_chamfer + 0.1
            );
}

module mouth_chamfer_slot() {
    if (mouth_chamfer > 0.05)
        hull() {
            translate([0, 0, stand_height - mouth_chamfer])
                cube([dosing_slot_width(), dosing_slot_thickness(), 0.01], center = true);
            translate([0, 0, stand_height + 0.1])
                cube([
                    dosing_slot_width() + 2 * (mouth_chamfer + 0.1),
                    dosing_slot_thickness() + 2 * (mouth_chamfer + 0.1),
                    0.01
                ], center = true);
        }
}

module stand() {
    difference() {
        translate([0, stand_length() / 2, 0])
            stand_blank();

        translate([0, distributor_y(), stand_height - pocket_depth])
            cylinder(d = distributor_base_diameter + 2 * pocket_clearance, h = pocket_depth + 0.1);

        translate([0, tamper_y(), stand_height - pocket_depth])
            cylinder(d = tamper_base_diameter + 2 * pocket_clearance, h = pocket_depth + 0.1);

        translate([0, dosing_y(), stand_height - slot_depth / 2])
            cube([dosing_slot_width(), dosing_slot_thickness(), slot_depth + 0.1], center = true);

        translate([-back_tool_offset(), back_y(), stand_height - tool_hole_depth])
            cylinder(d = brush_hole_diameter(), h = tool_hole_depth + 0.1);

        translate([back_tool_offset(), back_y(), stand_height - tool_hole_depth])
            cylinder(d = wdt_hole_diameter(), h = tool_hole_depth + 0.1);

        translate([0, distributor_y(), 0])
            mouth_chamfer_round(distributor_base_diameter + 2 * pocket_clearance);

        translate([0, tamper_y(), 0])
            mouth_chamfer_round(tamper_base_diameter + 2 * pocket_clearance);

        translate([0, dosing_y(), 0])
            mouth_chamfer_slot();

        translate([-back_tool_offset(), back_y(), 0])
            mouth_chamfer_round(brush_hole_diameter());

        translate([back_tool_offset(), back_y(), 0])
            mouth_chamfer_round(wdt_hole_diameter());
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
    collar_tool_preview(
        tamper_base_diameter,
        tamper_collar_diameter,
        tamper_base_protrusion,
        tamper_collar_thickness,
        "DimGray",
        "Black"
    );
}

module distributor_preview() {
    collar_tool_preview(
        distributor_base_diameter,
        distributor_collar_diameter,
        distributor_base_protrusion,
        distributor_collar_thickness,
        "DimGray",
        "Black"
    );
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

// Náhled zmizí při renderu (F6) i v STL.
if (show_space_preview)
    %space_preview();

if (show_stand) {
    color("BurlyWood")
        stand();
}

if (show_distributor_preview)
    %translate([0, distributor_y(), stand_height - distributor_base_protrusion])
        distributor_preview();

if (show_dosing_ring_preview)
    %translate([0, dosing_y(), stand_height - slot_depth])
        dosing_ring_preview();

if (show_tamper_preview)
    %translate([0, tamper_y(), stand_height - tamper_base_protrusion])
        tamper_preview();

if (show_brush_preview)
    %translate([-back_tool_offset(), back_y(), stand_height - tool_hole_depth])
        brush_preview();

if (show_wdt_preview)
    %translate([back_tool_offset(), back_y(), stand_height - tool_hole_depth])
        wdt_preview();

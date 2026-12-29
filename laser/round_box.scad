// Kulatá krabička pro laser. Jednotky jsou milimetry.
// Průměr je vnější průměr dna a víčka. Výška je výška stěny, bez čepů.
// Stěna se ohne do válce. Řezy jdou střídavě skrz horní a spodní hranu,
// proto se pás ohne. Čočky a díry se opakují po obvodu i po výšce.
// Čepy stěny zapadnou do dna a do horního prstence. Víčko drží kroužek v otvoru.
// Díly se lepí.
//
// Rozložené díly exportuj jako DXF nebo SVG.
// Kerf a tloušťka jsou v settings.scad. Tady to neměň.

include <settings.scad>

/* [Krabička] */
// Vnější průměr dna a víčka v mm
diameter = 86; // [40:1:220]

// Výška stěny v mm. Čepy jsou navíc, ven z této výšky.
height = 40; // [26:1:160]

// Srdce ve víčku
heart = true;

/* [Hidden] */
// Přesah dna a víčka přes vnější stěnu, v mm
rim = 4;

// Vůle kroužku víčka v otvoru, na průměr, v mm
lid_gap = 0.8;

// Šířka čepu v mm
tab_w = 4.6;

wall_outer_d = diameter - 2 * rim;
wall_inner_d = wall_outer_d - 2 * thickness;
wall_center_d = wall_outer_d - thickness;
wall_len = PI * wall_center_d;
slot_r = wall_center_d / 2;

hole_d = wall_inner_d - 3.6;
ring_outer_d = hole_d - lid_gap;
ring_inner_d = ring_outer_d - 2 * max(3.2, thickness);

// Řez musí zůstat širší než kerf, jinak ho offset zavře.
cut_w = max(0.5, kerf + 0.28);
relief_d = 3.6;
edge_wood = 1.6;
col_pitch = 5.5;
lens_h = 7.6;
lens_gap = 0.7;
lens_w = min(3.7, col_pitch - 1.7);
tab_target = 30;
// U čepu zůstane hrana plná, ale čočky a díra pokračují.
tab_keep = tab_w / 2 + cut_w / 2 + 0.45;

pitch_y = lens_h + lens_gap;
shift_first = lens_h / 2 + lens_gap + edge_wood + relief_d + pitch_y / 2;
shift_room = height - edge_wood - relief_d - 0.3 - shift_first - lens_h / 2;
plain_first = lens_h / 2 + lens_gap + edge_wood + relief_d;
plain_room = height - 0.6 - plain_first - lens_h / 2;
lens_count = max(1, 1 + floor(min(shift_room, plain_room) / pitch_y));
lens_count_shift = lens_count;

// Čepy jdou rovnoměrně od začátku pásu až na konec. Nahoře i dole sedí proti sobě.
// Vzor pod čepem pokračuje, jen řez nejde skrz hranu. Po ohnutí se konce potkají
// v jednom širším zářezu.
tab_spans = max(3, round((wall_len - tab_w) / tab_target));
tab_pitch = (wall_len - tab_w) / tab_spans;
tab_count = tab_spans + 1;
col_count = max(8, round(wall_len / col_pitch));
col_step = wall_len / col_count;
edge_tabs = tab_count;
edge_slots = tab_count - 1;
seam_slot_w = 2 * tab_w + joint_clearance;

heart_size = min(34, hole_d * 0.46);

assert(diameter > 2 * (rim + thickness + 8), "Průměr je moc malý na stěnu a okraj");
assert(height >= edge_wood + relief_d + 2 * pitch_y, "Výška je moc malá na čočky");
assert(wall_inner_d > hole_d + 2, "Otvor ve víku se nevejde do stěny");
assert(ring_inner_d > 8, "Kroužek víčka je moc úzký");
assert(slot_r + (thickness + joint_clearance) / 2 < diameter / 2 - 1.6,
    "Zářezy by vyjely z okraje dna");
assert(slot_r - (thickness + joint_clearance) / 2 > hole_d / 2 + 1.1,
    "Zářezy by se potkaly s otvorem");
assert(cut_w > kerf + 0.15, "Řez je užší, než kerf unese");
assert(lens_w > cut_w + 1.2, "Čočka je moc úzká");
assert(col_step > lens_w + 1.3, "Sloupce jsou moc hustě");
assert(tab_count >= 4, "Na stěnu se vejde málo čepů");
assert(tab_pitch > tab_w + 2 * col_step, "Čepy jsou moc blízko u sebe");
assert(lens_count_shift >= 1, "Posunutý sloupec nemá žádnou čočku");
assert(lens_h / 2 + lens_gap + edge_wood + relief_d + (lens_count - 1) * pitch_y + lens_h / 2
    < height - 0.6, "Čočky by vyjely z horní hrany");
assert(lens_h / 2 + lens_gap + edge_wood + relief_d + pitch_y / 2
    + (lens_count_shift - 1) * pitch_y + lens_h / 2
    < height - edge_wood - relief_d - 0.3, "Posunuté čočky by se potkaly s dírou");

function mm(x) = round(x * 10) / 10;

log_laser();
echo("—— díly ——");
echo(str("Dno ⌀ ", mm(diameter), " mm, zářezů ", edge_slots,
    ", z toho spoj ", mm(seam_slot_w), " mm"));
echo(str("Horní prstenec ⌀ ", mm(diameter), " mm, otvor ⌀ ", mm(hole_d),
    " mm, zářezů ", edge_slots, ", z toho spoj ", mm(seam_slot_w), " mm"));
echo(str("Víčko ⌀ ", mm(diameter), " mm",
    heart ? str(", srdce ", mm(heart_size), " mm") : ""));
echo(str("Kroužek víčka ⌀ ", mm(ring_outer_d), " mm, díra ⌀ ", mm(ring_inner_d), " mm"));
echo(str("Stěna ", mm(wall_len), " × ", mm(height), " mm, s čepy ",
    mm(wall_len), " × ", mm(height + 2 * thickness), " mm"));
echo(str("Čepů na hraně ", edge_tabs, ", sloupců ", col_count,
    ", čoček ", lens_count));
echo(str("Složená výška ", mm(height + 3 * thickness), " mm"));
echo("Rozložené díly, export DXF nebo SVG.");

$fn = 64;

function tab_cx(i) = tab_w / 2 + i * tab_pitch;
function col_x(i) = (i + 0.5) * col_step;
function on_tab(x) = min([for (i = [0:tab_count - 1]) abs(x - tab_cx(i))]) < tab_keep;

module heart_2d(size) {
    s = size / 30;
    scale(s)
        union() {
            translate([-7.2, 3.2])
                circle(r = 8.4, $fn = 36);
            translate([7.2, 3.2])
                circle(r = 8.4, $fn = 36);
            polygon([
                [-15.2, 1.2],
                [0, -16.5],
                [15.2, 1.2]
            ]);
        }
}

module lens_2d() {
    steps = 12;
    polygon(concat(
        [for (i = [0:steps])
            let (t = i / steps)
            [lens_w / 2 * sin(180 * t), -lens_h / 2 + lens_h * t]],
        [for (i = [steps:-1:0])
            let (t = i / steps)
            [-lens_w / 2 * sin(180 * t), -lens_h / 2 + lens_h * t]]
    ));
}

module slit(y0, y1) {
    translate([-cut_w / 2, min(y0, y1)])
        square([cut_w, abs(y1 - y0)]);
}

// open_top: řez začíná na horní hraně a končí dírou dole.
// through=false nechá hranu plnou, ať na ní drží čep. Čočky zůstanou.
module hinge_cut(open_top, through = true) {
    hole_y = open_top
        ? edge_wood + relief_d / 2
        : height - edge_wood - relief_d / 2;
    // Lichý sloupec je posunutý o půl rozteče, ať čočky zapadnou mezi sousedy.
    y_first = lens_h / 2 + lens_gap + edge_wood + relief_d
        + (open_top ? 0 : pitch_y / 2);
    n_lens = open_top ? lens_count : lens_count_shift;
    y_last = y_first + (n_lens - 1) * pitch_y;

    translate([0, hole_y])
        circle(d = relief_d, $fn = 18);

    if (open_top) {
        if (through)
            slit(y_last + lens_h / 2 - 0.15, height + 0.4);
        else
            slit(y_last + lens_h / 2 - 0.15, height - edge_wood);
        slit(hole_y, y_first - lens_h / 2 + 0.15);
    } else {
        if (through)
            slit(-0.4, y_first - lens_h / 2 + 0.15);
        else
            slit(edge_wood, y_first - lens_h / 2 + 0.15);
        slit(y_last + lens_h / 2 - 0.15, hole_y);
    }

    for (i = [0:n_lens - 1]) {
        y = y_first + i * pitch_y;
        translate([0, y])
            lens_2d();
        if (i < n_lens - 1)
            slit(y + lens_h / 2 - 0.15, y + pitch_y - lens_h / 2 + 0.15);
    }
}

module wall_2d() {
    difference() {
        union() {
            square([wall_len, height]);
            for (i = [0:tab_count - 1]) {
                translate([tab_cx(i) - tab_w / 2, -thickness])
                    square([tab_w, thickness + 0.05]);
                translate([tab_cx(i) - tab_w / 2, height - 0.05])
                    square([tab_w, thickness + 0.05]);
            }
        }
        for (i = [0:col_count - 1])
            translate([col_x(i), 0])
                hinge_cut(i % 2 == 0, !on_tab(col_x(i)));
    }
}

module tab_slots(top) {
    slot_rad = thickness + joint_clearance;
    slot_tan = tab_w + joint_clearance;
    // Spoj stěny je na úhlu 0. Oba koncové čepy sedí v jednom zářezu.
    translate([slot_r, 0])
        square([slot_rad, seam_slot_w], center = true);
    for (i = [1:tab_count - 2])
        rotate(tab_cx(i) / wall_len * 360)
            translate([slot_r, 0])
                square([slot_rad, slot_tan], center = true);
}

module bottom_2d() {
    difference() {
        circle(d = diameter);
        tab_slots(false);
    }
}

module top_2d() {
    difference() {
        circle(d = diameter);
        circle(d = hole_d);
        tab_slots(true);
    }
}

module lid_2d() {
    difference() {
        circle(d = diameter);
        if (heart)
            heart_2d(heart_size);
    }
}

module ring_2d() {
    difference() {
        circle(d = ring_outer_d);
        circle(d = ring_inner_d);
    }
}

module place_on_sheet() {
    disk = diameter;
    y_disks = sheet_margin + thickness;
    x0 = sheet_margin;

    translate([x0 + disk / 2, y_disks + disk / 2])
        laser_cut()
            bottom_2d();
    translate([x0 + disk + part_gap + disk / 2, y_disks + disk / 2])
        laser_cut()
            top_2d();
    translate([x0 + 2 * (disk + part_gap) + disk / 2, y_disks + disk / 2])
        laser_cut()
            lid_2d();
    translate([x0 + 3 * (disk + part_gap) + ring_outer_d / 2, y_disks + disk / 2])
        laser_cut()
            ring_2d();

    translate([x0, y_disks + disk / 2 + disk / 2 + part_gap + thickness])
        laser_cut()
            wall_2d();
}

sheet_w = 3 * (diameter + part_gap) + ring_outer_d;
sheet_h = diameter + part_gap + height + 2 * thickness;

$vpr = [0, 0, 0];
$vpt = [sheet_margin + max(sheet_w, wall_len) / 2, sheet_margin + sheet_h / 2, 0];
$vpd = max(sheet_w, wall_len) * 1.7;

place_on_sheet();

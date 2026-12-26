// Hvězda na špičku stromku. Jednotky jsou milimetry.
// Dvě desky do kříže. Dole jsou čtyři nohy, mezi ně vejde větvička.
// Nohy jsou dole užší a ke hvězdě se rozšiřují. Kroužky se navlékají odspodu,
// největší první, ať může vyjet nahoru. Čím větší díra, tím výš sedne.
// Nejmenší zůstane dole, kde je větvička silnější.
//
// Zapni rozložení a exportuj DXF nebo SVG. Vypni ho pro složený náhled.
// Kerf a tloušťka jsou v settings.scad. Tady to neměň.

include <settings.scad>

/* [Hvězda] */
// Vzdálenost od středu ke špičce hrotu v mm
point_radius = 85; // [50:1:160]

// Vzdálenost od středu k vnitřnímu rohu obrysu v mm. Menší číslo je ostřejší hrot.
valley_radius = 32; // [24:1:100]

// Šířka dřeva podél hrotu v mm. Okno je o tolik uvnitř obrysu.
frame = 6.5; // [4:0.5:14]

// Plný střed. Menší číslo táhne okna blíž ke středu.
hub = 10; // [10:1:45]

/* [Nohy] */
// Mezera mezi nohama nahoře, u hvězdy, v mm. Sem vejde tenká špička.
gap_top = 7; // [6:1:24]

// Mezera mezi nohama dole, v mm. Sem vejde silnější část větvičky.
gap_bottom = 10; // [8:1:30]

// Délka nohou v mm
leg_length = 60; // [30:1:140]

// Šířka nohy na volném konci v mm. U hvězdy je širší, ať se dá ohnout.
leg_thick = 6; // [4:0.5:12]

/* [Kroužky] */
// Kolik kroužků svírá nohy. Každý má jinou díru a sedne jinde.
ring_count = 3; // [1:1:5]

// O kolik mm je díra kroužku menší než nohy v místě, kde má sedět.
ring_squeeze = 1; // [0.2:0.1:2]

// Šířka dřeva kroužku v mm
ring_wall = 6; // [3:0.5:8]

/* [Rozložení] */
// Díly na desce. Vypni pro složený náhled.
flat_layout = false;

/* [Hidden] */
// O kolik mm je noha pod údolím, než začne svěrák.
neck = 8;

// O kolik mm je obvod nohou u hvězdy širší než na konci.
// Díky tomu kroužek navlečený zdola cestou nahoru utahuje.
spread = 8;

// Zářezy se uprostřed míjejí, ať po kerfu nezůstane můstek.
slot_overshoot = 0.5;

valley_offset = 22.5;
arm_step = 45;
// Nejužší dřevo mezi okny u středu. Dál od středu je můstek širší.
spoke = 5;

slot_width = thickness + joint_clearance;

function leg_top_y() = -(valley_radius * sin(67.5) + neck);
function leg_bottom_y() = leg_top_y() - leg_length;
function outer_half_bottom() = gap_bottom / 2 + leg_thick;
function outer_half_top() = outer_half_bottom() + spread / 2;
function outer_half_at(t) =
    outer_half_top() + t * (outer_half_bottom() - outer_half_top());
function ring_t(i) = ring_count <= 1 ? 0.45 : 0.2 + 0.55 * i / (ring_count - 1);
function ring_inner_r(i) = outer_half_at(ring_t(i)) - ring_squeeze / 2;
function ring_outer_r(i) = ring_inner_r(i) + ring_wall;
function leg_y(t) = leg_top_y() + t * (leg_bottom_y() - leg_top_y());
function rings_offset(i) = i == 0 ? 0 :
    rings_offset(i - 1) + 2 * ring_outer_r(i - 1) + part_gap;

function xy(r, a) = [r * cos(a), r * sin(a)];

// Úhel okna od osy hrotu. Mezi okny nechá `spoke` dřeva na kružnici středu.
function hole_limit() = (arm_step - spoke / hub * (180 / PI)) / 2;

function stem_bottom() = -leg_bottom_y();
function piece_span() = 2 * point_radius;
function piece_height() = point_radius + stem_bottom();

// Horních sedm hrotů. Dolů jde osazení, ne hrot.
function tip_angles() = [90, 45, 0, -45, -135, 180, 135];

// Po směru hodin od horního hrotu. Dole nohy, na konci širší mezera.
function outline() = [
    xy(point_radius, 90),
    xy(valley_radius, 67.5),
    xy(point_radius, 45),
    xy(valley_radius, 22.5),
    xy(point_radius, 0),
    xy(valley_radius, -22.5),
    xy(point_radius, -45),
    xy(valley_radius, -67.5),
    [outer_half_top(), leg_top_y()],
    [outer_half_bottom(), leg_bottom_y()],
    [-outer_half_bottom(), leg_bottom_y()],
    [-outer_half_top(), leg_top_y()],
    xy(valley_radius, -112.5),
    xy(point_radius, -135),
    xy(valley_radius, -157.5),
    xy(point_radius, 180),
    xy(valley_radius, 157.5),
    xy(point_radius, 135),
    xy(valley_radius, 112.5)
];

// Plná osmicípá hvězda, jen kvůli oknům. Čep se do ní nepočítá.
function full_star() = [
    for (i = [0:7]) each [
        xy(point_radius, 90 - i * arm_step),
        xy(valley_radius, 90 - i * arm_step - valley_offset)
    ]
];

// Okno je hvězda zmenšená o rám, uříznutá na výseč hrotu a mimo plný střed.
module arm_holes() {
    lim = hole_limit();
    outer = point_radius + 2;
    for (a = tip_angles())
        intersection() {
            rotate(a)
                polygon([
                    [hub, hub * tan(lim)],
                    [outer, outer * tan(lim)],
                    [outer, -outer * tan(lim)],
                    [hub, -hub * tan(lim)]
                ]);
            offset(delta = -frame)
                polygon(full_star());
        }
}

// Zářez otevřený přes okraj, ať do něj druhá deska vjede.
module slot(from_top) {
    y0 = from_top ? -slot_overshoot : leg_bottom_y() - 1;
    y1 = from_top ? point_radius + 1 : slot_overshoot;
    translate([-slot_width / 2, y0])
        square([slot_width, y1 - y0]);
}

// Mezera mezi nohama. Dole širší, u hvězdy užší, otevřená přes konec.
module tree_socket() {
    polygon([
        [gap_top / 2, leg_top_y()],
        [gap_bottom / 2, leg_bottom_y() - 1],
        [-gap_bottom / 2, leg_bottom_y() - 1],
        [-gap_top / 2, leg_top_y()]
    ]);
}

module star_2d(from_top) {
    difference() {
        polygon(outline());
        arm_holes();
        slot(from_top);
        tree_socket();
    }
}

module ring_2d(i) {
    difference() {
        circle(r = ring_outer_r(i), $fn = 96);
        circle(r = ring_inner_r(i), $fn = 96);
    }
}

module flat_sheet() {
    for (i = [0:1])
        translate([
            sheet_margin + point_radius + i * (piece_span() + part_gap),
            sheet_margin + stem_bottom()
        ])
            laser_cut()
                star_2d(i == 0);

    for (i = [0:ring_count - 1])
        translate([
            sheet_margin + 2 * (piece_span() + part_gap) + rings_offset(i) + ring_outer_r(i),
            sheet_margin + ring_outer_r(i)
        ])
            laser_cut()
                ring_2d(i);
}

wood = "#4a2e1c";

module assembled() {
    color(wood)
        rotate([90, 0, 0])
            linear_extrude(thickness, center = true, convexity = 8)
                star_2d(true);
    color(wood)
        rotate([0, 0, 90])
            rotate([90, 0, 0])
                linear_extrude(thickness, center = true, convexity = 8)
                    star_2d(false);
    for (i = [0:ring_count - 1])
        color(wood)
            translate([0, 0, leg_y(ring_t(i)) - thickness / 2])
                linear_extrude(thickness, convexity = 4)
                    ring_2d(i);
}

assert(valley_radius < point_radius - 10, "Vnitřní roh musí být blíž než hrot");
assert(frame >= 4, "Rám je moc tenký");
assert(hub + frame < valley_radius, "Střed je moc velký, okna by zmizela");
assert(hole_limit() > 8 && hole_limit() < valley_offset - 1, "Okna se buď nesvedou, nebo se propojí");
assert(gap_bottom > gap_top + 2, "Dole musí být mezera širší než u hvězdy");
assert(leg_thick >= 4, "Noha je moc tenká");
assert(leg_length > 30, "Nohy jsou moc krátké na víc kroužků");
assert(spread > ring_squeeze * 4, "Nohy se málo rozšiřují, kroužky by seděly na sobě");
assert(ring_inner_r(ring_count - 1) > outer_half_bottom(),
    "Nejmenší kroužek neprojde přes konec nohou");
assert(leg_top_y() < -valley_radius * sin(67.5), "Nohy vjíždějí do cípů");

log_laser();
echo(str("Hvězda ", 2 * point_radius, " mm přes hroty"));
echo(str("Nohy ", leg_length, " mm, mezera ", gap_top, "–", gap_bottom, " mm"));
for (i = [0:ring_count - 1])
    echo(str("Kroužek ", i + 1, ": díra ⌀ ", round(2 * ring_inner_r(i) * 10) / 10,
        " mm, sedne ", round((1 - ring_t(i)) * leg_length), " mm nad koncem nohou"));
echo(flat_layout
    ? "Rozložené díly, export DXF nebo SVG. Levá deska má zářez shora, pravá zdola."
    : "Složený náhled");

function rings_span() =
    rings_offset(ring_count - 1) + 2 * ring_outer_r(ring_count - 1);
function sheet_width() =
    2 * (piece_span() + part_gap) + rings_span();

$vpr = flat_layout ? [0, 0, 0] : [108, 0, 28];
$vpt = flat_layout
    ? [sheet_margin + sheet_width() / 2, sheet_margin + piece_height() / 2, 0]
    : [0, 0, -8];
$vpd = flat_layout ? sheet_width() * 2.15 : (point_radius + stem_bottom()) * 2.9;

if (flat_layout)
    flat_sheet();
else
    assembled();

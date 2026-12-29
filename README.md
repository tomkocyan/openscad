# OpenSCAD

Parametric models. 3D-print files are in `3D Print`, laser-cut files are in `laser`.

## Laser

### Box
An open plywood box (no lid) with finger joints:
- Outer size, thickness, kerf, joint clearance, and finger width are parameters
- Flat layout exports to DXF or SVG for the laser
- Turn the flat layout off to preview the assembled box

### Round box
A round plywood box with a bendable living-hinge wall:
- File: `laser/round_box.scad`
- Diameter and wall height are parameters
- The wave pattern repeats around the wall and along the height
- Flat layout exports to DXF or SVG for the laser

## Current Models

### 10 CZK Coin
A model of a 10 CZK coin designed for toy carts:
- Accurate dimensions (24.5 mm diameter, 2.55 mm thickness)
- Embossed number "10" with rounded font
- Raised edge for better grip
- Optimized for 3D printing

### 5 CZK Coin
A model of a 5 CZK coin designed for toy carts:
- Accurate dimensions (23 mm diameter, 1.85 mm thickness)
- Embossed number "5" with rounded font
- Raised edge for better grip
- Optimized for 3D printing

### Keychain
A customizable keychain with:
- Customizable icon selection
- Adjustable dimensions
- Parametric eyelet (keyring hole) positioning
- Export-ready for 3D printing

### Coffee Stand
A stand for coffee accessories. Dimensions and placement limits are in `3D Print/coffee_stand.md`.
- Serious version: `3D Print/coffee_stand.scad`
- Funky coffee-bean version: `3D Print/coffee_stand_funky.scad`
- Lelit version for Bianca V3 and Eureka: `3D Print/coffee_stand_lelit.scad`
- Fits in a 105 mm gap between the coffee machine and the knock box
- Length is limited by the Bambu Lab X2D bed, 256 mm with the main nozzle
- Front to back: distributor, dosing ring on edge, tamper, then brush and needle distributor
- Holds a tamper, distributor, dosing ring, brush, and needle distributor

### AlgoLaser Feet
Adjustable riser feet for the AlgoLaser Alpha MK2. Assembly and print notes are in `3D Print/algolaser_feet.md`.
- File: `3D Print/algolaser_feet.scad`
- Fits the original M6 foot studs
- Two parts: a sleeve and a screw with a wide adjusting thread
- Print 4 of each part in PETG

## Usage

1. Open the `.scad` file in OpenSCAD
2. Adjust parameters in the Customizer
3. For 3D print, render and export STL
4. For laser, keep the flat layout on and export DXF or SVG

## Parameters

Each model has its own set of customizable parameters, typically including:
- Dimensions and sizes
- Positions of elements
- Custom icons and graphics

## License

Feel free to use and modify this project for your own needs.

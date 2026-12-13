thickness = 0.45;
board_thickness = 0.52;
height = 3.5;
back_height = 1;
middle_depth = 1.2;

$fn=32;

// Front.
cuboid([thickness, thickness, height]);

// Top.
translate([0, -thickness - board_thickness, height - thickness]) {
    cuboid([
        thickness,
        thickness * 2 + board_thickness,
        thickness
    ]);
}

// Top back.
translate([
    0,
    -thickness - board_thickness,
    height - thickness - back_height
]) {
    cuboid([thickness, thickness, back_height + thickness]);
}

// Middle back.
translate([0, -middle_depth + thickness, 0]) {
    cuboid([thickness, middle_depth, thickness]);
}

module cuboid(sizes, radius = 0.1) {
    r2 = radius * 2;
    cubeSizes = [
        sizes[0] - r2,
        sizes[1] - r2,
        sizes[2] - r2,
    ];
    translate([radius, radius, radius]) {
        minkowski() {
            cube(cubeSizes);
            sphere(radius);
        }
    }
}

thickness = 4.5;
board_thickness = 5.2;
height = 35;
back_height = 7.5;
middle_depth = 12;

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

module cuboid(sizes, radius = 1) {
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

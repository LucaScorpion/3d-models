include<Variables.scad>;

hook(15);

/*
The hook base and tail combined.
This puts the hook so that the bottom of the tail sits on z=0.
*/
module hook(tail_height = 0) {
    translate([0, 0, tail_height]) {
        hook_base();
        if (tail_height > 0) {
            hook_tail(tail_height);
        }
    }
}

/*
The hook base, the part that hooks into the pegboard.
*/
module hook_base() {
    back_height = 7.5;
    middle_depth = 12;

    // Front.
    cuboid([thickness, thickness, hook_base_height]);

    // Top.
    translate([0, -thickness - board_thickness, hook_base_height - thickness]) {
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
        hook_base_height - thickness - back_height
    ]) {
        cuboid([thickness, thickness, back_height + thickness]);
    }

    // Middle back.
    translate([0, -middle_depth + thickness, 0]) {
        cuboid([thickness, middle_depth, thickness]);
    }
}

/*
The hook tail, this part "dangles" out right below the hook base.
This is where the actual hook part would typically be attached.
*/
module hook_tail(height) {
    translate([0, 0, -height]) {
        cuboid([thickness, thickness, height + thickness]);
    }
}

/*
A cuboid with rounded edges.
*/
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

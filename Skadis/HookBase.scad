use<Cuboid.scad>;
include<Variables.scad>;

hook_base();

translate([0, 30, 0]) {
    hook_base(15);
}

/*
The hook base, the part that hooks into the pegboard.
This puts the hook so that the bottom of the tail sits on z=0, going up.
*/
module hook_base(tail_height = 0) {
    back_height = 7.5;
    middle_depth = 12;

    translate([0, 0, tail_height]) {
        // Front.
        cuboid([thickness, thickness, hook_base_height]);

        // Top.
        translate([0, -thickness - board_thickness, hook_base_height - thickness]) {
            cuboid([
                thickness,
                thickness * 2 + board_thickness,
                thickness,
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

        // Hook tail.
        if (tail_height > 0) {
            translate([0, 0, -tail_height]) {
                cuboid([thickness, thickness, tail_height + thickness]);
            }
        }
    }
}

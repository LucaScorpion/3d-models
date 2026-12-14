include<HookBase.scad>;

hook_depth = 15;

/* [Hidden] */

tail_height = 15;
hook_angle = 90;
hook_height = 10;

hook_base();
hook_tail(tail_height);

// Hook bottom.
translate([0, 0, -tail_height]) {
    cuboid([thickness, hook_depth + thickness * 2, thickness]);
}

// Hook front.
translate([0, hook_depth + thickness * 2, -tail_height]) {
    rotate([hook_angle, 0, 0]) {
        cuboid([thickness, hook_height + thickness, thickness]);
    }
}

/*
// This works nicely for angle = 45
translate([0, hook_depth + thickness - 1, -bottom_height - 0.4]) {
    rotate([hook_angle, 0, 0]) {
        cuboid([thickness, hook_height + thickness, thickness]);
    }
}
*/
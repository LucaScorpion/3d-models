use<HookBase.scad>;

thickness = 4.5;
hook_depth = 15;

/* [Hidden] */

hook_angle = 90;
hook_height = 10;

// Hook base and tail.
hook(15);

// Hook bottom.
cuboid([thickness, hook_depth + thickness * 2, thickness]);

// Hook front.
translate([0, hook_depth + thickness * 2, 0]) {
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
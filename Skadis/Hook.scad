include<HookBase.scad>;

bottom_height = 15;
hook_depth = 15;
hook_angle = 90;
hook_height = 10;

// Bottom.
translate([0, 0, -bottom_height]) {
    cuboid([thickness, thickness, bottom_height + thickness]);
}

// Hook bottom.
translate([0, 0, -bottom_height]) {
    cuboid([thickness, hook_depth + thickness, thickness]);
}

// Hook front.
translate([0, hook_depth + thickness, -bottom_height]) {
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
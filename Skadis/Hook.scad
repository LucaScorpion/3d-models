include<HookBase.scad>;

bottom_height = 1.5;
hook_depth = 1.5;
hook_angle = 90;
hook_height = 1;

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

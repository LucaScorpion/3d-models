use<Cuboid.scad>;
use<HookBase.scad>;
include<Variables.scad>;

hook_tail = 15;
hook_depth = 15;
hook_height = 10;

// True for a 45 degree angle, false for straight up.
hook_angled = true;

hook(hook_tail, hook_depth, hook_height, hook_angled);

module hook(tail, depth, height, angled) {
    hook_base(tail);
    hook_bottom_front(depth, height, angled);
}

module hook_bottom_front(depth, height, angled) {
    hook_bottom(depth, angled);
    hook_front(depth, height, angled);
}

module hook_bottom(depth, angled) {
    yOffset = angled ? -2.1 : 0;
    cuboid([thickness, depth + thickness * 2 + yOffset, thickness]);
}

module hook_front(depth, height, angled) {
    hook_angle = angled ? 45 : 90;
    offsets = angled ? [0, -3, -0.4] : [0, 0, 0];

    translate([0, depth + thickness * 2, 0] + offsets) {
        rotate([hook_angle, 0, 0]) {
            cuboid([thickness, height + thickness, thickness]);
        }
    }
}

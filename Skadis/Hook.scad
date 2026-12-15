use<HookBase.scad>;

hook_depth = 15;

// True for a 45 degree angle, false for straight up.
hook_angled = true;

/* [Hidden] */

thickness = 4.5;
hook_angle = hook_angled ? 45 : 90;
hook_height = 10;

hook(15);
hook_bottom();
hook_front();

module hook_bottom() {
    yOffset = hook_angled ? -2.1 : 0;
    cuboid([thickness, hook_depth + thickness * 2 + yOffset, thickness]);
}

module hook_front() {
    offsets = hook_angled ? [0, -3, -0.4] : [0, 0, 0];

    translate([0, hook_depth + thickness * 2, 0] + offsets) {
        rotate([hook_angle, 0, 0]) {
            cuboid([thickness, hook_height + thickness, thickness]);
        }
    }
}

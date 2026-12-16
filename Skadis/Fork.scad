use<Cuboid.scad>;
use<Hook.scad>;
use<HookCutout.scad>;
include<Variables.scad>;

// The width of the backplate.
backplate_width = 15;
// The space between the fork hooks.
fork_inner_width = 25;

hook_depth = 15;
hook_height = 10;
hook_angled = true;

fork();

module fork() {
    // Connecting backplate to back of hooks.
    connector_width = (backplate_width - hook_thickness) / 2;
    outer_width = fork_inner_width + hook_thickness * 2;
    
    fork_backplate();

    // Back of hooks.
    translate([-outer_width / 2, hook_thickness, 0]) {
        cuboid([outer_width, hook_thickness, hook_thickness]);
    }

    module fork_half() {
        // Connector.
        translate([backplate_width / 2 - connector_width, 0, 0]) {
            cuboid([connector_width, hook_thickness * 2, hook_thickness]);
        }

        // Fork.
        translate([outer_width / 2 - hook_thickness, hook_thickness, 0]) {
            hook_bottom_front(hook_depth, hook_height, hook_angled);
        }
    }

    // Left, right.
    fork_half();
    mirror([1, 0, 0]) {
        fork_half();
    }
}

module fork_backplate() {
    difference() {
        translate([-backplate_width / 2, 0, 0]) {
            cuboid([backplate_width, hook_thickness, hook_base_height]);
        }
        translate([0, 0, hook_base_height]) {
            hook_cutout(true);
        }
    }
}

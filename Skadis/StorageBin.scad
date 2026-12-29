use<Cuboid.scad>;
use<HookBase.scad>;
use<HookCutout.scad>;
include<Variables.scad>;

inner_width = 75; // .1
inner_height = 30; // .1
inner_depth = 50; // .1

wall_thickness = 1.2; // .1
bottom_thickness = 1.2; // .1

hooks_count = 2;

// Whether to add a cutout for the bottom bump of the hooks to slot into.
bottom_hook_bump = false;

front_angled = true;

/* [Hidden] */

// Preset dimensions.
hole_distance = 40;
front_angle = front_angled ? 45 : 0;

// Calculated outer dimensions.
container_width = inner_width + wall_thickness * 2;
container_height = inner_height + bottom_thickness;
container_depth = inner_depth + wall_thickness + hook_thickness;

hooks_width = hook_thickness + (hooks_count - 1) * hole_distance;

container();

module container() {
    difference() {
        box();

        translate([(container_width - hooks_width) / 2, 0, container_height]) {
            for (i = [0:hooks_count - 1]) {
                translate([i * hole_distance, 0, 0]) {
                    hook_cutout(bottom_hook_bump, false);
                }
            }
        }
    }
}

module box() {
    r = 0.5;
    
    // Back (hooks side).
    cuboid([container_width, hook_thickness, container_height], r);

    // Front.
    front_length = front_angled ? container_height / sin(front_angle) / 2 : container_height;
    front_z_offset = front_angled ? wall_thickness / 2 : 0;
    
    translate([0, container_depth - wall_thickness, front_z_offset]) {
        rotate([-front_angle, 0, 0]) {
            cuboid([container_width, wall_thickness, front_length], r);

            // Angled sides.
            if (front_angled) {
                translate([0, -front_length + wall_thickness, 0]) {
                    cuboid([wall_thickness, front_length, front_length], r);

                    translate([container_width - wall_thickness, 0, 0]) {
                        cuboid([wall_thickness, front_length, front_length], r);
                    }
                }
            }
        }
    }

    // Left.
    cuboid([wall_thickness, container_depth, container_height], r);

    // Right.
    translate([container_width - wall_thickness, 0, 0]) {
        cuboid([wall_thickness, container_depth, container_height], r);
    }

    // Bottom.
    cuboid([container_width, container_depth, bottom_thickness], r);
}

use<Cuboid.scad>;
use<HookBase.scad>;
include<Variables.scad>;

inner_width = 80; // .1
inner_height = 20; // .1
inner_depth = 40; // .1

wall_thickness = 1.2; // .1
bottom_thickness = 1.2; // .1

hooks_count = 2;

/* [Hidden] */

// Preset dimensions.
hook_width = thickness;
hole_distance = 40;
tiny = 0.001;

// Calculated outer dimensions.
container_width = inner_width + wall_thickness * 2;
container_height = inner_height + bottom_thickness;
container_depth = inner_depth + wall_thickness + hook_width;

hooks_width = hooks_count * hook_width + (hooks_count - 1) * (hole_distance - hook_width);

// Used to debug hook positioning.
fill_in = false;

// Render.
difference() {
    box();

    translate([container_width / 2 - hooks_width / 2, 0, container_height]) {
        for (i = [0:hooks_count - 1]) {
            translate([i * hole_distance, 0, 0]) {
                hook();
            }
        }
    }
}

module hook() {
    bottom_to_top = 15.5;
    top_cutout = 10;

    translate([0, 0, -hook_width]) {
        if (fill_in) {
            // Fill in above top cutout.
            # cube(hook_width);
        }

        // Top cutout.
        translate([0, 0, -top_cutout]) {
            translate([0, -tiny, 0]) {
                cube([hook_width, hook_width + tiny * 2, top_cutout]);
            }

            translate([0, 0, -bottom_to_top]) {
                if (fill_in) {
                    // Fill in between bottom and top cutout.
                    # cube([hook_width, hook_width, bottom_to_top]);
                }

                // Bottom cutout.
                translate([0, -tiny, -hook_width * 2]) {
                    cube([hook_width, hook_width + tiny * 2, hook_width * 2]);
                }
            }
        }
    }
}

module box() {
    r = 0.5;
    
    // Back (hooks side).
    cuboid([container_width, hook_width, container_height], r);

    // Front.
    translate([0, container_depth - wall_thickness, 0]) {
        cuboid([container_width, wall_thickness, container_height], r);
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

include<Variables.scad>;

hook_cutout(true, true);

/*
A cutout for a container hook.

`bottom_hook_bump` indicates whether a cutout should be created for the hook's bottom bump,
this should match the hook's `bottom_bump` value.
*/
module hook_cutout(bottom_hook_bump = false, debug = false) {
    tiny = 0.001;
    bottom_to_top = 15.5;
    top_cutout = 10;

    translate([0, 0, -hook_thickness]) {
        if (debug) {
            // Fill in above top cutout.
            # cube(hook_thickness);
        }

        // Top cutout.
        translate([0, 0, -top_cutout]) {
            translate([0, -tiny, 0]) {
                cube([hook_thickness, hook_thickness + tiny * 2, top_cutout]);
            }

            if (bottom_hook_bump) {
                translate([0, 0, -bottom_to_top]) {
                    if (debug) {
                        // Fill in between bottom and top cutout.
                        # cube([hook_thickness, hook_thickness, bottom_to_top]);
                    }

                    // Bottom cutout.
                    translate([0, -tiny, -hook_thickness * 2]) {
                        cube([hook_thickness, hook_thickness + tiny * 2, hook_thickness * 2]);
                    }
                }
            }
        }
    }
}

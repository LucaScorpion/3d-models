use<Cuboid.scad>;
use<HookBase.scad>;
use<Hook.scad>;
include<Variables.scad>;

// Whether to add a bump at the bottom of the hook, for increased stability with higher attachments.
bottom_bump = false;

/* [Hidden] */

// The height of the prismoid part of the hook.
hook_height = 5;

// The height of the hook front, so that it transfers nicely into the prismoid.
hook_height_base = 2;

// Slightly scale the width, so it fits more nicely in the container slot.
scale_x = 0.95;

scale([scale_x, 1, 1]) {
    hook_base();

    // Offset the hook bottom and front so that they sit at the top of the hook.
    translate([0, 0, hook_base_height - thickness - hook_height]) {
        hook_bottom(thickness, false);
        hook_front(thickness, hook_height_base, false);

        translate([0, thickness * 2, thickness]) {
            triangular_prismoid(thickness, thickness, hook_height);
        }
    }

    if (bottom_bump) {
        cuboid([thickness, thickness * 2, thickness]);
    }
}

/*
A triangular prismoid with rounded edges.
*/
module triangular_prismoid(x, y, z, r = 1) {
    d = r * 2;
    points = [
        [0 + r, 0 + r, 0 + r], // 0
        [x - r, 0 + r, 0 + r], // 1
        [x - r, y - r, 0 + r], // 2
        [0 + r, y - r, 0 + r], // 3
        [0 + r, 0 + r, z - r], // 4
        [x - r, 0 + r, z - r], // 5
        [0 + r, 0 + r, z - r], // 6
        [0 + r, 0 + r, z - r], // 7
    ];
    faces = [
        [0,1,2,3], // Bottom
        [4,5,1,0], // Front
        [7,6,5,4], // Top
        [5,6,2,1], // Right
        [6,7,3,2], // Back
        [7,4,0,3], // Left
    ];
    minkowski() {
        polyhedron(points, faces);
        sphere(r);
    }
}

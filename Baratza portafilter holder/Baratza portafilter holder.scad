use<Cuboid.scad>
use<Cylindroid.scad>

portafilter_diameter = 60;
portafilter_depth = 55;

prongs_diameter = 10;
prongs_between = 87;
prongs_depth = 45;

/* [Hidden] */

$fn = 32;
roundness = 2;

prongs_radius = prongs_diameter / 2;
portafilter_radius = portafilter_diameter / 2;

z_thickness = 2;
base_height = prongs_diameter + z_thickness * 2;

ring_width = 10;
ring_outer_diameter = portafilter_diameter + ring_width * 2;
ring_start = portafilter_depth - ring_outer_diameter / 2 + ring_width;

holder();

module holder() {
    base_right();
    mirror([1, 0, 0]) {
        base_right();
    }
    ring();
}

module ring() {
    translate([0, ring_start, 0]) {
        intersection() {
            difference() {
                cylindroid(base_height, ring_outer_diameter, roundness, center = true);
                cylinder(base_height, d = portafilter_diameter, center = true);
            }
            // Keep only the +Y half.
            translate([-ring_outer_diameter / 2, 0, -base_height / 2]) {
                cube([ring_outer_diameter, ring_outer_diameter / 2, base_height]);
            }
        }
    }
}

module base_right() {
    x_thickness = 2;
    half_width = prongs_between / 2 + prongs_diameter + x_thickness;
    right_width = half_width - portafilter_radius;
    
    difference() {
        union() {
            // The main supporting cuboid.
            translate([half_width - right_width, 0, -base_height / 2]) {
                cuboid([right_width, prongs_depth, base_height], roundness);
            }
            // The front of the ring, up to the front of the base.
            translate([portafilter_radius, 0, -base_height / 2]) {
                cube([ring_width, ring_start, base_height]);
            }
        }
        prong_right();
    }
}

module prong_right() {
    prongs_depth_offset = 1;
    
    translate([prongs_between / 2 + prongs_radius, prongs_depth_offset, 0]) {
        rotate([-90, 0, 0]) {
            #cylinder(prongs_depth, d = prongs_diameter);
        }
    }
}

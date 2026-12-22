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

base();

module base() {
    base_right();
    mirror([1, 0, 0]) {
        base_right();
    }
    base_back();
}

module base_back() {
    ring_width = 8;
    outer_diameter = portafilter_diameter + ring_width * 2;
    margin = 1;

    translate([0, portafilter_depth - outer_diameter / 2, 0]) {
        intersection() {
            difference() {
                cylindroid(base_height, outer_diameter, roundness, center = true);
                cylinder(base_height + margin * 2, d = portafilter_diameter, center = true);
            }
            // Keep only the +Y half.
            translate([-outer_diameter / 2 - margin, 0, -base_height / 2 - margin]) {
                cube([outer_diameter + margin * 2, outer_diameter / 2 + margin, base_height + margin * 2]);
            }
        }
    }
}

module base_right() {
    x_thickness = 2;
    half_width = prongs_between / 2 + prongs_diameter + x_thickness;
    
    width = half_width - portafilter_radius;
    
    difference() {
        translate([half_width - width, 0, -base_height / 2]) {
            cuboid([width, prongs_depth, base_height], roundness);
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

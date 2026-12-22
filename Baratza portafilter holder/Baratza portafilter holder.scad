use<Cuboid.scad>
use<Cylindroid.scad>

portafilter_diameter = 60;
portafilter_depth = 55;

prongs_diameter = 10;
prongs_between = 87;
prongs_depth = 45;

/* [Hidden] */

$fn = 32;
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
    // TODO
}

module base_right() {
    x_thickness = 2;
    half_width = prongs_between / 2 + prongs_diameter + x_thickness;
    
    width = half_width - portafilter_radius;
    
    difference() {
        translate([half_width - width, 0, -base_height / 2]) {
            cuboid([width, prongs_depth, base_height], prongs_radius);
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

/*
A cylinder with rounded edges.
*/
module cylindroid(h, d, radius = 1, center = false) {
    assert(radius * 2 <= min(h, d), "radius must be at most half of h and d");

    translate([0, 0, center ? 0 : radius]) {
        minkowski() {
            cylinder(h - radius * 2, d = d - radius * 2, center = center);
            sphere(radius);
        }
    }
}

cylindroid(20, 40, 3);

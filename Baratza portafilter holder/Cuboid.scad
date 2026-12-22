/*
A cube with rounded edges.
*/
module cuboid(sizes, radius = 1, center = false) {
    assert(len(sizes) == 3, "sizes must contain 3 elements");
    
    d = radius * 2;
    translateFactor = center ? 0 : radius;
    
    translate([1, 1, 1] * translateFactor) {
        minkowski() {
            cube([
                sizes[0] - d,
                sizes[1] - d,
                sizes[2] - d,
            ], center);
            sphere(radius);
        }
    }
}

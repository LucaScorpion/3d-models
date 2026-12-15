/*
A cuboid with rounded edges.
*/
module cuboid(sizes, radius = 1) {
    assert(len(sizes) == 3, "sizes must contain 3 elements");
    
    d = radius * 2;
    translate([radius, radius, radius]) {
        minkowski() {
            cube([
                sizes[0] - d,
                sizes[1] - d,
                sizes[2] - d,
            ]);
            sphere(radius);
        }
    }
}

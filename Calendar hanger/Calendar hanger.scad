$fn = 32;

h = 5;
d = 20;

difference() {
    cylinder(h, d = d);
    translate([0, 0, -0.001]) {
        cylinder(h + 0.002, d1 = 4, d2 = 10);
    }
}

translate([d / 2 - 2, 0, 4.5]) {
    rotate([0, -10, 0]) {
        cylinder(10, d = 4);
    }
}

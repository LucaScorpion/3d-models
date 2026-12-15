include<Variables.scad>;
use<HookBase.scad>;
use<Hook.scad>;

/* [Hidden] */

hook_height = 5;

hook();

// Offset the hook bottom and front so that they sit at the top of the hook.
translate([0, 0, hook_base_height - thickness - hook_height]) {
    hook_bottom(thickness);
    hook_front(thickness, hook_height, false);
}

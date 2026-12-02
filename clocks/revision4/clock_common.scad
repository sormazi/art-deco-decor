// Shared dimensions and print-safe primitives, millimetres.
// 12-inch diameter; 0.4 mm nozzle, 0.20 mm layers.
$fn = 120;
D = 304.8;
R = D/2;
shaft_d = 4.6;       // M4 screw: 0.6 mm diametral clearance
hand_bore_d = 4.7;  // M4: 0.7 mm diametral clearance
hand_h = 2.2;
shim_h = 0.6;
base_h = 4.2;
eps = 0.04;

module ring2(r,w) { difference(){ circle(r=r); circle(r=r-w); } }
module annulus2(ro,ri) { difference(){ circle(r=ro); circle(r=ri); } }
module stroke2(points,w=1.8){
    for(i=[0:len(points)-2]) hull(){
        translate(points[i]) circle(d=w,$fn=24);
        translate(points[i+1]) circle(d=w,$fn=24);
    }
}
module arc2(c,r,a0,a1,w=1.8,n=30){
    stroke2([for(i=[0:n]) [c[0]+r*cos(a0+(a1-a0)*i/n),c[1]+r*sin(a0+(a1-a0)*i/n)]],w);
}
module washer(h,d=12,bore=hand_bore_d){
    difference(){ cylinder(h=h,d=d,$fn=80); translate([0,0,-eps]) cylinder(h=h+2*eps,d=bore,$fn=70); }
}
// Head sits at the back, beneath a thin continuous central web.
module pivot_cut(p=[0,0],zmax=25){
    translate([p[0],p[1],-eps]) cylinder(d=shaft_d,h=zmax+eps,$fn=80);
    translate([p[0],p[1],-eps]) cylinder(d=8.5,h=2.65+eps,$fn=80);
}
module hand_with_bore(){
    difference(){ linear_extrude(height=hand_h) union(){circle(d=14,$fn=80); children();}
        translate([0,0,-eps]) cylinder(d=hand_bore_d,h=hand_h+2*eps,$fn=70);
    }
}
// Decorative cap over M4 7 mm-AF nyloc. The nominal 7.29 mm-AF cavity can be shimmed with tape.
// Print with closed top down using the cap_print() orientation.
module hub_cap(){
    difference(){
        union(){cylinder(d=15.4,h=8.4,$fn=90); translate([0,0,8.4]) cylinder(d1=15.4,d2=13.6,h=0.8,$fn=90);}
        translate([0,0,-eps]) cylinder(d=8.42,h=7.9+eps,$fn=6);
    }
}
module cap_print(){ translate([0,0,9.2]) rotate([180,0,0]) hub_cap(); }

// Back only: generous glue plates for optional segmented fabrication.
module joiner(){
    linear_extrude(2.4) hull(){for(x=[-22,22]) for(y=[-7,7]) translate([x,y]) circle(r=3,$fn=32);}
}
// Glue-on hidden wall hanger. Wide lower entry catches head of a 4 mm wall screw.
// Its wall-facing surface is Z=5; print flat with pocket toward build plate? Printed
// in this orientation (wall side down) so head pocket is open upward and no bridge.
module hanger(){
    difference(){
        linear_extrude(5) hull(){for(x=[-12,12]) for(y=[-15,15]) translate([x,y]) circle(r=3,$fn=32);}
        // Through head entry and narrow shaft slot on wall-facing side (Z=0).
        translate([0,-7,-eps]) cylinder(d=9.2,h=5+2*eps,$fn=70);
        translate([0,-7,-eps]) linear_extrude(5+2*eps) hull(){circle(d=4.8,$fn=48);translate([0,15])circle(d=4.8,$fn=48);}
        // Open face-side head pocket. Keep 2 mm of material on wall-facing side.
        translate([0,-7,2]) linear_extrude(3.1) hull(){circle(d=9.2,$fn=48);translate([0,15])circle(d=9.2,$fn=48);}
    }
}
module bumper(){cylinder(d=18,h=5,$fn=70);}

// Split at cardinal axes. Use a 0.10 mm assembly gap per side for paint/glue.
// Quadrants retain the same assembly coordinates; on export PrusaSlicer centres them.
module quadrant(q, gap=0.10, angle_offset=0){
    intersection(){
        children();
        rotate([0,0,90*q+angle_offset]) translate([gap,gap,-1]) cube([R+30,R+30,40]);
    }
}
module quadrant2(q=-1,gap=0.10,angle_offset=0){
    if(q<0)children();
    else intersection(){children();rotate(90*q+angle_offset)translate([gap,gap])square([R+30,R+30]);}
}

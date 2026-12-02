// CLOCK 2 — reconstructed from the right image in the spreadsheet only.
// The photographed number annulus is clipped; user approved restoring its circular
// shape; the user's correction established thirteen numerals, not fifteen.
include <clock_common.scad>
part = "assembly"; // [assembly,face,segment0,segment1,segment2,segment3,inset,center_medallion,hand_long,hand_short,spacer,shim,cap,joiner,hanger,bumper]
segment_gap=0.10;
angle_long=130;
angle_short=-7;
num_count=13;
num_1_angle=111;
numeral_font="Cochin:style=Regular"; // expressive antique serif, vintage railway-sign style
insert_r=96.5;
recess_r=97;
center_r=31.0;
center_recess_r=31.4;
insert_base_h=2.0;
copper_h=1.6;
inset_top=base_h+insert_base_h+copper_h;
// Three distinct depth levels: recessed turquoise face, intermediate grooved
// charcoal ring, and the highest outer chapter ring. Dimensions are from rear.
groove_floor_z=9.8;
groove_top_z=11.4;
bezel_flat_z=15.2;
bezel_top=16.6;
stand_h=4.8;
zlo=inset_top+stand_h;
zhi=zlo+hand_h+shim_h;

// Each numeral is framed by the photo's inward-facing rounded arch: two
// straight radial sides anchored to the outer rim and a semicircular inner end.
// The inner chapter line stops inside each arch rather than crossing its face.
arch_radius=12.6;
arch_center_y=-4.6;
arch_outer_y=16.5;
arch_points=concat([[-arch_radius,arch_outer_y]],
    [for(i=[0:32]) [arch_radius*cos(180+i*180/32),arch_center_y+arch_radius*sin(180+i*180/32)]],
    [[arch_radius,arch_outer_y]]);
module arch_fill2(){polygon(arch_points);}
module arches_at_numbers2(){
    for(i=[1:num_count]){
        a=num_1_angle-(i-1)*360/num_count;
        translate([138.5*cos(a),138.5*sin(a)])rotate(a-90)children();
    }
}
module chapter_backing2(q=-1){
    // Solid dark tabs support the gold arches where they protrude past the
    // inner edge of the raised chapter ring, as in the reference.
    translate([0,0,groove_floor_z-eps]) linear_extrude(bezel_flat_z-groove_floor_z+eps)
        quadrant2(q,segment_gap) intersection(){
            circle(r=R);
            union(){annulus2(R,123.5);arches_at_numbers2()offset(r=1.0)arch_fill2();}
        }
}
module disc_base(q=-1){linear_extrude(base_h)quadrant2(q,segment_gap)circle(r=R);}
module raised_annulus(z,h,ro,ri,q=-1){translate([0,0,z])linear_extrude(h)quadrant2(q,segment_gap)annulus2(ro,ri);}
module black_bezel(q=-1){
    union(){
        disc_base(q);
        // Continuous stepped supporting walls, with no unsupported ledges.
        raised_annulus(base_h-eps,groove_floor_z-base_h+eps,R,recess_r,q);
        chapter_backing2(q);
        // The middle recessed bezel contains squared radial grooves at 1.6 mm depth.
        raised_annulus(groove_floor_z-eps,groove_top_z-groove_floor_z+eps,123.6,120.9,q);
        raised_annulus(groove_floor_z-eps,groove_top_z-groove_floor_z+eps,103.3,97,q);
        translate([0,0,groove_floor_z-eps]) linear_extrude(height=groove_top_z-groove_floor_z+eps)
            quadrant2(q,segment_gap)difference(){annulus2(121.0,103.2);for(a=[0:5:355])rotate(a)translate([101.6,-1.05])square([20,2.10]);}
        // No additional outer decorative geometry beyond the photographed outline.
        raised_annulus(bezel_flat_z-eps,0.4+eps,R,R-2.5,q);
    }
}
module numeral_medallions2(){
    union(){
        ring2(R-0.2,1.9);
        difference(){ring2(125.7,1.8);arches_at_numbers2()arch_fill2();}
        intersection(){circle(r=R-0.2);arches_at_numbers2()stroke2(arch_points,1.65);}
        for(i=[1:num_count]){
            a=num_1_angle-(i-1)*360/num_count;
            // Thirteen serif numbers, upright, with the arched frames oriented radially.
            translate([138.5*cos(a),138.5*sin(a)]){
                // Eased widening of fine serif strokes for FDM. Edit font if needed.
                offset(r=0.30)text(str(i),size=i<10?19.0:15.0,font=numeral_font,halign="center",valign="center",$fn=48);
            }
        }
    }
}
module gold_bezel(q=-1){translate([0,0,bezel_flat_z-eps])linear_extrude(bezel_top-bezel_flat_z+eps)quadrant2(q,segment_gap)numeral_medallions2();}
module face(q=-1){difference(){union(){black_bezel(q);gold_bezel(q);}pivot_cut();}}
module face_colored(){
    color([0.10,0.12,0.13])difference(){black_bezel();pivot_cut();}
    color([0.78,0.60,0.24])difference(){gold_bezel();pivot_cut();}
}

// Lacy copper spokes: trace the observable radial arms and round cut-outs,
// not a generic gear pattern. The tiny holes in the photograph vary and cannot
// be recovered one-for-one; the outer silhouette, branching and scale are preserved.
// Each spoke is expressed as [radial mm, lateral mm, outer radius, hole radius].
nodes = [
 [31,0,7.0,3.1], [40,4.5,6.4,2.0], [45,-4.4,6.2,2.5],
 [52,3.6,5.7,2.0], [56,-5.2,5.6,2.3], [61,6.1,5.7,2.0],
 [67,-4.4,6.8,2.8], [70,5.6,6.0,2.3], [76,-9.9,7.0,2.8],
 [80,9.7,6.1,2.3], [84,-1.2,7.6,3.2], [88,-13.4,7.3,2.2], [90,12.8,7.6,2.0],
 [94,-5.0,6.8,2.8], [95,6.1,5.8,2.2]
];
module ndisc(p, inner=false, variant=0){
    translate([p[0],p[1]*(variant%2==0?1:-1)])circle(r=inner?p[3]:p[2],$fn=40);
}
module web_arm2(variant=0){
    difference(){
        union(){
            // A single manifold branching ornament: overlapping lobes and narrow, tapering spine.
            // The photo's orange ornament flows outward and widens at the blue dial's rim.
            hull(){translate([25,0])circle(r=9,$fn=32);translate([38,0])circle(r=7,$fn=32);}
            polygon([[24,-7.2],[39,-7.7],[52,-5.2],[70,-8.5],[82,-14.4],[91,-19.5],[102,-16.5],[102,17.0],[94,18.0],[81,12.8],[68,8.4],[54,5.2],[39,7.6],[24,7.2]]);
            for(p=nodes)ndisc(p,false,variant);
            // Links with 1.8+ mm connecting webs remain attached to the central and outer portions.
            for(k=[0:len(nodes)-2])hull(){ndisc(nodes[k],false,variant);ndisc(nodes[k+1],false,variant);}
        }
        for(p=nodes)ndisc(p,true,variant);
        // Small secondary curls visible near the outer spokes; no fragile sub-nozzle holes.
        translate([85,4.6])circle(d=3.2,$fn=32);
        translate([90,-3.5])circle(d=3.0,$fn=32);
    }
}
arm_angles=[for(i=[0:7])i*45]; // exactly equidistant, each arm every 45 degrees
module outer_bleed2(){
    // Scalloped orange filigree joins neighbouring flared arms along the edge of
    // the blue dial; rounded lobes fade inward rather than a harsh isolated end.
    difference(){
        union(){
            annulus2(insert_r-0.12,93.4);
            for(a=[0:45:315])for(k=[-2:2])rotate(a+9*k)
                translate([93.3,0])circle(r=(abs(k)==2?4.3:5.6),$fn=40);
        }
        for(a=[0:45:315])for(k=[-2:2])if(abs(k)>0)rotate(a+9*k)
            translate([93.1,0])circle(r=1.65,$fn=32);
    }
}
module copper_main2(){
    // Tiny setback from the inset bore avoids a coincident CGAL vertical edge;
    // it is not visible at wall-clock viewing distance and preserves the fit.
    intersection(){annulus2(insert_r-0.12,center_recess_r+0.12);union(){
        for(i=[0:len(arm_angles)-1])rotate(arm_angles[i])web_arm2(i);
        outer_bleed2();
    }}
}
function polar(r,a)=[r*cos(a),r*sin(a)];
// Two gold concentric thin rings, connected ONLY on the lower half by the
// short diagonal chords seen in the photographed turquoise sectors.
module gold_web2(){
    union(){
        ring2(83,1.45);ring2(60,1.45);
        for(ab=[[-20,-28],[-32,-34],[-68,-75],[-113,-119],[-149,-158],[-160,-166]])
            stroke2([polar(59.2,ab[0]),polar(82.2,ab[1])],1.45);
    }
}
module insert_base(){linear_extrude(insert_base_h)annulus2(insert_r,center_recess_r);}
module insert_relief(){translate([0,0,insert_base_h-eps])linear_extrude(copper_h+eps)copper_main2();}
module insert_gold(){translate([0,0,insert_base_h-eps])linear_extrude(0.8+eps)gold_web2();}
module insert(){union(){insert_base();insert_gold();insert_relief();}}
module insert_colored(){
    color([0.16,0.67,0.68])insert_base();
    color([0.83,0.64,0.24])insert_gold();
    color([0.68,0.38,0.19])insert_relief();
}
// Separate dark-and-gold fixed medallion matches the visible dark circular hub.
// A 0.4 mm radial gap around it makes the insert independent and easy to paint/fit.
module medallion_base(){cylinder(r=center_r,h=insert_base_h);}
module medallion_relief(){translate([0,0,insert_base_h-eps])linear_extrude(copper_h+eps)union(){
    ring2(center_r,2.35);ring2(24.0,1.85);ring2(17.4,1.65);
    circle(d=15);
    for(a=[12,69,168,247])rotate(a)stroke2([[5,0],[29,0]],1.75);
}}
module medallion_cut(){translate([0,0,-eps])cylinder(d=shaft_d,h=insert_base_h+copper_h+2*eps,$fn=70);}
module medallion(){difference(){union(){medallion_base();medallion_relief();}medallion_cut();}}
module medallion_colored(){
    color([0.09,0.10,0.11])difference(){medallion_base();medallion_cut();}
    color([0.74,0.56,0.26])difference(){medallion_relief();medallion_cut();}
}
module loop_hand(){
    // Upper-left looped pointer, reconstructed as a single printable hand.
    hand_with_bore(){
        stroke2([[0,0],[36,0],[72,0],[87,0]],2.8);
        translate([92,0])ring2(9.5,2.1);
        translate([79,0])ring2(5.3,1.8);
        // Paired small scrolls near the circular finial, as seen in the photo.
        translate([79,6.2])ring2(4.5,1.8);
        translate([79,-6.2])ring2(4.5,1.8);
        stroke2([[67,0],[74,5.3],[79,6.2]],2);
        stroke2([[67,0],[74,-5.3],[79,-6.2]],2);
    }
}
module spear_hand(){
    // The horizontal ornate pointer: narrow stem, two opposed cutout curves,
    // flared pointed end aligned with the visible right-hand gold feature.
    hand_with_bore(){difference(){
        union(){
            stroke2([[0,0],[40,0],[67,0]],2.8);
            polygon([[42,-2.2],[53,-6.3],[64,-8.5],[71,-12.1],[71,-5.2],[82,0],[71,5.2],[71,12.1],[64,8.5],[53,6.3],[42,2.2]]);
            translate([49,0])ring2(5,1.8);
        }
        hull(){translate([59,0])circle(r=2.6);translate([70,0])circle(r=2.1);}
    }
    }
}
module assembly(){
    face_colored();
    translate([0,0,base_h])insert_colored();
    translate([0,0,base_h])medallion_colored();
    translate([0,0,inset_top])color([0.62,0.43,0.21])washer(stand_h);
    translate([0,0,zlo])rotate([0,0,angle_long])color([0.82,0.66,0.29])loop_hand();
    translate([0,0,zlo+hand_h])color([0.67,0.54,0.29])washer(shim_h,10);
    translate([0,0,zhi])rotate([0,0,angle_short])color([0.92,0.73,0.32])spear_hand();
    translate([0,0,zhi+hand_h+0.4])color([0.75,0.57,0.22])hub_cap();
}

if(part=="assembly")assembly();
else if(part=="face")face();
else if(part=="segment0")face(0);
else if(part=="segment1")face(1);
else if(part=="segment2")face(2);
else if(part=="segment3")face(3);
else if(part=="inset")insert();
else if(part=="center_medallion")medallion();
else if(part=="hand_long")loop_hand();
else if(part=="hand_short")spear_hand();
else if(part=="spacer")washer(stand_h);
else if(part=="shim")washer(shim_h,10);
else if(part=="cap")cap_print();
else if(part=="joiner")joiner();
else if(part=="hanger")hanger();
else if(part=="bumper")bumper();

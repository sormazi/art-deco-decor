// CLOCK 1 — hand-traced only from the left photo in "Art deco clocks" row.
// Coordinates below are photo pixels, transformed into mm without adding ornament.
// Select `part` in Customizer or override from CLI: -D 'part="face"'.
include <clock_common.scad>
part = "assembly"; // [assembly,face,segment0,segment1,segment2,segment3,hand_long,hand_short,spacer,shim,cap,joiner,bumper]
segment_gap = 0.10;
angle_long = 169;    // reference display, not a clock-time calibration
angle_short = 70;

photo_c = [169,169];
photo_r = 138.5;
sc = R/photo_r;
function ip(p)=[(p[0]-photo_c[0])*sc,(photo_c[1]-p[1])*sc];
P=ip([166,159]); // visible centre of hands, slightly above body centre
relief_h = 1.2;
face_top = base_h+relief_h;
stand_h = 1.2;
zlo = face_top+stand_h;
zhi = zlo+hand_h+shim_h;

module ps(points,w=2){stroke2([for(p=points)ip(p)],w*sc);}
module pr(c,r,w=2){translate(ip(c)) ring2(r*sc,w*sc);}
module pc(c,r){translate(ip(c))circle(r=r*sc);}
module pa(c,r,a0,a1,w=2){arc2(ip(c),r*sc,a0,a1,w*sc,36);}

module tab2(){
    // The hanging loop is present in the supplied image.
    difference(){hull(){translate(ip([169.5,21]))circle(r=10.0*sc);translate(ip([169.5,34]))square([20*sc,6*sc],center=true);}translate(ip([169.5,21]))circle(d=7.7);}
}
module silhouette2(){ union(){circle(r=R);tab2();} }

// Roman chapter ring measured by unwrapping the actual reference photograph.
// Angle is clockwise from 12:00. The strokes join both circular rims, like
// the reference rather than conventional freestanding font glyphs.
function rp(r,a)=[r*sin(a),r*cos(a)];
ro=R-0.25; ri=115*sc-1.6;
module roman_i(a,b=undef,w=2.7){stroke2([rp(ro,a),rp(ri,is_undef(b)?a:b)],w);}
module roman_v(a,b,c,w=2.6){stroke2([rp(ro,a),rp(ri,c),rp(ro,b)],w);}
module roman_x(a,b,w=2.6){roman_i(a,b,w);roman_i(b,a,w);}
module perimeter_marks2(){
    intersection(){
        annulus2(R-1,R-30.1);
        union(){
            // II at the top, followed clockwise by the visible 13-position sequence.
            roman_i(-2.4,-2.0);roman_i(2.0,1.8); // II
            for(a=[26,29.5,33])roman_i(a); // III
            for(a=[55,59,63,67])roman_i(a); // IIII (the four-bar clock convention in the photo)
            roman_v(81.8,89.9,85.8); // V
            roman_v(106.7,115.1,110.9);roman_i(119.0); // VI
            roman_v(134.8,142.6,138.8);roman_i(146.0);roman_i(151.0); // VII
            roman_v(167.0,175.8,171.9);for(a=[180.5,185.5,190.3])roman_i(a); // VIII
            // The user's 1–13 correction resolves the faint/missing IX in the gap on the lower-left.
            roman_i(195.5);roman_x(199.2,205.7); // IX; leave visual separation before X
            roman_x(211.8,220.2); // X
            roman_x(239.0,247.7);roman_i(252.4); // XI
            roman_x(266.2,274.4);roman_i(278.7);roman_i(282.8); // XII
            roman_x(291.2,300.4);for(a=[303.4,307.7,311.7])roman_i(a); // XIII
            roman_i(326.5); // I
        }
    }
}
module linework_inner2(){
    intersection(){
        circle(r=115.3*sc);
        union(){
            // The visible large framework: vertical and paired horizontal divisions.
            // Vertical axis stops at the top of the dome; it resumes beneath the wings.
            ps([[169,54],[169,69]],2.1);ps([[169,102],[169,283]],2.1);
            ps([[54,159],[284,159]],2.3);
            ps([[53,181],[284,181]],2.0);
            ps([[83,159],[83,244]],2.1);ps([[252,160],[252,245]],2.0);
            ps([[83,242],[132,193]],2.0);ps([[209,193],[252,243]],2.1);
            ps([[87,89],[166,159]],2.0);ps([[250,87],[166,159]],1.8);
            // Large intersecting geometric rings visible in upper, central and lower fields.
            // The top silhouette is a dome, NOT a complete circle. Two curved
            // wing-like divisions close the base, traced from the left reference.
            pa([169,101],34,14,166,2.2);
            ps([[136,94],[143,93],[150,93],[158,95],[164,98],[169,103]],2.0);
            ps([[169,103],[176,97],[184,94],[191,93],[198,94],[202,97]],2.0);
            pr([125,117],24,2.2);
            pr([213,117],24,2.2);pr([213,117],12,1.8);
            // The large central outline terminates where it meets the lower ring;
            // the photo has no extra arc cutting through the lowest subdial.
            pa([168,163],61.5,-42,222,2.2);pr([166,159],32,2.0);pr([166,159],16.2,2.0);
            pr([169,220],51.5,2.2);pr([169,220],34.6,2.1);pr([169,220],17.4,2.2);
            // Heavier lower diagonal radius seen inside the overlapping circles.
            ps([[169,220],[203,242]],3.1);
            // Two fixed subsidiary dials, per the reference clarification.
            // Two short, distinct spokes and a common axis on each dial; no invented numerals.
            pr([100,202],15.3,2);pr([234,202],15.3,2);
            pc([100,202],1.7);ps([[100,202],[104.7,194.7]],1.7);ps([[100,202],[101.5,209.0]],1.7);
            pc([234,202],1.7);ps([[234,202],[238.7,195.1]],1.7);ps([[234,202],[228.0,203.3]],1.7);
            // Three small, overlapping loops clustered asymmetrically in the left dial.
            pr([116.2,106.7],7.0,1.8);pr([127.1,112.3],8.0,1.8);pr([116.2,125.0],8.5,1.8);
            // The right dial only has the inner circle plus the visible diagonal crossing.
            ps([[195,103],[225,130]],1.8);
            // Small loops at the hand axis are fixed relief, not extra moving hands.
            pr([166,159],10.2,1.7);ps([[155,148],[177,171]],1.8);ps([[156,171],[176,148]],1.8);
            translate(P) circle(d=13); // concealed flat bearing pad, under the two hand hubs
        }
    }
}
module relief2(){
    union(){
        ring2(R,2.8);
        ring2(115.0*sc,2.6);
        perimeter_marks2();
        linework_inner2();
        // Paired horizontal framework crosses the chapter ring, as in the photograph.
        intersection(){circle(r=R-0.5);union(){ps([[30,159],[307,159]],2.1);ps([[30,181],[307,181]],2.0);}}
    }
}
module base_solid(q=-1){linear_extrude(base_h) quadrant2(q,segment_gap,45)silhouette2();}
module raised_solid(q=-1){translate([0,0,base_h-eps])linear_extrude(relief_h+eps)quadrant2(q,segment_gap,45)relief2();}
module face(q=-1){
    difference(){union(){base_solid(q);raised_solid(q);} pivot_cut(P);}
}
module face_colored(){
    color([0.67,0.70,0.68])difference(){base_solid();pivot_cut(P);}
    color([0.18,0.15,0.14])difference(){raised_solid();pivot_cut(P);}
}
module long_hand(){
    // Photo's distinctive open diamond/spade pointer. All stems/nozzle features >=1.8mm.
    hand_with_bore(){difference(){
        polygon([[0,-3.1],[56,-2.6],[71,-10.4],[109,0],[72,11.2],[56,2.7],[0,3.1]]);
        polygon([[70,-5.4],[92.5,0],[71,5.8],[64,0]]);
    }}
}
module short_hand(){
    // The thin upper pointer is hollowed to match the framed spear seen in the photo.
    hand_with_bore(){difference(){
        polygon([[0,-2.9],[42,-2.0],[58,-3.5],[85,0],[58,3.5],[42,2.0],[0,2.9]]);
        polygon([[54,-1.45],[73,0],[54,1.45],[50,0]]);
    }}
}
module assembly(){
    face_colored();
    translate([P[0],P[1],face_top]) color([0.25,0.20,0.17]) washer(stand_h);
    translate([P[0],P[1],zlo]) rotate([0,0,angle_long]) color([0.19,0.13,0.12])long_hand();
    translate([P[0],P[1],zlo+hand_h])color([0.5,0.45,0.38])washer(shim_h,10);
    translate([P[0],P[1],zhi]) rotate([0,0,angle_short]) color([0.20,0.13,0.12])short_hand();
    translate([P[0],P[1],zhi+hand_h+0.4])color([0.25,0.17,0.14])hub_cap();
}

if(part=="assembly")assembly();
else if(part=="face")face();
else if(part=="segment0")face(0);
else if(part=="segment1")face(1);
else if(part=="segment2")face(2);
else if(part=="segment3")face(3);
else if(part=="hand_long")long_hand();
else if(part=="hand_short")short_hand();
else if(part=="spacer")washer(stand_h);
else if(part=="shim")washer(shim_h,10);
else if(part=="cap")cap_print();
else if(part=="joiner")joiner();
else if(part=="bumper")bumper();

// Lightweight 127 mm vintage balloon ornament; original photograph is sole design reference.
// Print the relief flat-back-down. Glue two matching halves for ceiling display.
// Units mm; edit height_mm and part. Reference normalized to 127 mm overall.
$fn=72;
height_mm=127;
part="relief"; // [relief,batch2,batch3,batch4,assembly,hollow_benchmark]
base_h=1.4; // 7 x 0.20 mm layers, structural backing
panel_h=0.4;
rope_top=2.4;
weave_top=2.5;
rope_w=1.0;
eps=0.04;
// [vertical position, silhouette half-width] traced from visible round envelope.
control_profile=[[46.0,2.1],[47,7],[49,14.5],[53,22],[59,29],[67,35.2],[76,39.3],[86,41.0],[96,40.0],[105,36.1],[113,29.0],[119,20.0],[123,7.6],[124,0.6]];
function tangent(i)=let(a=max(0,i-1),b=min(len(control_profile)-1,i+1))(control_profile[b][1]-control_profile[a][1])/(control_profile[b][0]-control_profile[a][0]);
function interp_w(y,i=0)=i>=len(control_profile)-1?control_profile[len(control_profile)-1][1]: y<=control_profile[i+1][0]?let(a=control_profile[i],b=control_profile[i+1],d=b[0]-a[0],t=(y-a[0])/d)max(0.6,(2*t*t*t-3*t*t+1)*a[1]+(t*t*t-2*t*t+t)*d*tangent(i)+(-2*t*t*t+3*t*t)*b[1]+(t*t*t-t*t)*d*tangent(i+1)):interp_w(y,i+1);
profile=[for(y=[46:0.5:124]) [y,interp_w(y)]];
function span(y,u)= [interp_w(y)*u,y];
function net_x(y,u,k)=interp_w(y)*(u+k*(y-85)/78);
function sy(y)=y;
module line2(points,w=1){for(i=[0:len(points)-2])hull(){translate(points[i])circle(d=w,$fn=16);translate(points[i+1])circle(d=w,$fn=16);}}
module envelope2(){polygon(concat([for(p=profile)[p[1],p[0]]],[for(i=[len(profile)-1:-1:0])[-profile[i][1],profile[i][0]]]));}
module panel2(l,r){polygon(concat([for(p=profile)[p[1]*r,p[0]]],[for(i=[len(profile)-1:-1:0]) [profile[i][1]*l,profile[i][0]]]));}
panel_edges=[-1,-0.79,-0.49,-0.17,0.17,0.49,0.79,1];
module green_panels2(){for(i=[1,3,5])panel2(panel_edges[i],panel_edges[i+1]);}
module basket2(){hull(){translate([-11.1,2.5])circle(r=2.3);translate([11.1,2.5])circle(r=2.3);translate([-13.8,26.0])circle(r=2.4);translate([13.8,26.0])circle(r=2.4);}}
module rim2(){translate([0,28])scale([15.6,4.05])circle(r=1);}
module inner_rim2(){translate([0,28.6])scale([12.7,2.55])circle(r=1);}
module basket_shape2(){union(){basket2();rim2();}}
module hanger2(){translate([0,123])circle(r=4);}
module hanger_hole2(){translate([0,123])circle(d=3.2,$fn=60);}
module suspension2(){
    // Stout flattened ropes, connected to basket and balloon without weak air gaps.
    for(s=[-1,1]){
        line2([[s*27,57],[s*19,44],[s*8.4,30]],2.5);
        line2([[s*7,48],[s*4.1,38],[s*3.2,29]],2.25);
    }
}
module base_outline2(){union(){envelope2();hanger2();suspension2();basket_shape2();}}
module rope_net2(){
    intersection(){envelope2();union(){
        // Two criss-cross families bend with the panel silhouette, creating diamonds.
        for(u=[-2.0:0.34:2.05])for(k=[-1.78,1.78])
            line2([for(y=[46:2:124]) [net_x(y,u,k),y]],rope_w);
        // Fine longitudinal panel seams plus edge cord.
        for(u=panel_edges)line2([for(p=profile)[p[1]*u,p[0]]],0.85);
        difference(){envelope2();offset(delta=-0.8)envelope2();}
    }}
}
module wicker2(){
    intersection(){basket2();union(){
        for(j=[0:8]){
            y=3.1+j*2.75;
            line2([for(x=[-16:1:16])[x,y+0.28*cos(x*25)]],0.85);
            for(x=[-14+(j%2)*2.4:4.8:14])line2([[x,y+0.35],[x+0.65,y+2.1]],0.82);
        }
        difference(){basket2();offset(delta=-0.85)basket2();}
    }}
    difference(){rim2();inner_rim2();}
}
module zshape(z,h){translate([0,0,z])linear_extrude(h)children();}
module relief_raw(){
    union(){
        zshape(0,base_h)base_outline2();
        zshape(base_h-eps,panel_h+eps)green_panels2();
        zshape(base_h-eps,0.35+eps)basket_shape2();
        zshape(base_h-eps,rope_top-base_h+eps)union(){rope_net2();suspension2();}
        zshape(base_h+0.35-eps,weave_top-base_h-0.35+eps)wicker2();
    }
}
module relief(){difference(){relief_raw();zshape(-eps,3.5)hanger_hole2();}}
module colored_relief(){
    color([0.93,0.87,0.73])difference(){zshape(0,base_h)base_outline2();zshape(-eps,3.5)hanger_hole2();}
    color([0.04,0.40,0.25])zshape(base_h,panel_h)green_panels2();
    color([0.52,0.29,0.13])zshape(base_h,0.35)basket_shape2();
    color([0.91,0.80,0.61])zshape(base_h,rope_top-base_h)union(){rope_net2();suspension2();}
    color([0.73,0.48,0.25])zshape(base_h+0.35,weave_top-base_h-0.35)wicker2();
    color([0.27,0.14,0.08])zshape(base_h+0.351,0.05)inner_rim2();
}
module batch(n=3){
    // 220x220 bed: three 127 mm reliefs, including one rotated 90 degrees.
    if(n==2){for(x=[48,137])translate([x,6,0])relief();}
    if(n==3){for(x=[48,137])translate([x,5,0])relief();translate([177,176,0])rotate(90)relief();}
    // 256x256 bed: four, arranged upright / rotated as two staggered rows.
    if(n==4){for(x=[43.5,128,212.5])translate([x,5,0])relief();translate([166,193,0])rotate(90)relief();}
}
module hollow_benchmark(){
    // Half of a closed 3D balloon (two shells required). This is a low-bound
    // manufacturing benchmark without relief lattice on the curved surface.
    // Shell wall 1.4mm; internal support may be required; paint net by hand.
    difference(){union(){
        intersection(){
            difference(){translate([0,85,0])scale([41,39,40])sphere(r=1,$fn=80);
                         translate([0,85,0])scale([39.6,37.6,38.6])sphere(r=1,$fn=80);}
            translate([-45,40,0])cube([90,90,45]);
        }
        // Basket and suspension form the cheap relief lower assembly as before.
        zshape(0,base_h)union(){suspension2();basket_shape2();hanger2();}
        // A narrow flat flange at the equator makes a continuous glue seam.
        zshape(0,base_h) difference(){translate([0,85])scale([41,39])circle(r=1);translate([0,85])scale([38.8,36.8])circle(r=1);}
        zshape(base_h-eps,0.35+eps)basket_shape2();
        zshape(base_h+0.35-eps,weave_top-base_h-0.35+eps)wicker2();
    }zshape(-eps,3.5)hanger_hole2();}
}
scale([height_mm/127,height_mm/127,height_mm/127]){
    if(part=="relief")relief();
    if(part=="batch2")batch(2);
    if(part=="batch3")batch(3);
    if(part=="batch4")batch(4);
    if(part=="assembly"){colored_relief();mirror([0,0,1])colored_relief();}
    if(part=="hollow_benchmark")hollow_benchmark();
}

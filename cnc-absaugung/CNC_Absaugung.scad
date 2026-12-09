// CNC dust extraction prototype V1 - all dimensions in mm.
// Set part, then F6 and export STL. Coordinate system: +Y toward operator, +Z up.
// Hose fittings updated: pool-hose male OD 30, vacuum female ID 32.
// Spindle mount geometry (flange, M5, brace, aim) unchanged from V1.
part = "nozzle"; // [nozzle,bulkhead,fit_test,mount_test,assembly]
print_orientation = true;
// MEASURED
mount_face_y = 40;
mount_flat_width = 40;
collet_bottom_z = -40;
collet_diameter = 25;
// HOSE CONNECTIONS (edit these; mount geometry below stays fixed)
hose_male_od = 30;      // Poolschlauch: Stecknippel Außendurchmesser
vacuum_female_id = 32;  // Staubsaugerseite: Buchse Innendurchmesser
socket_length = 25;
wall = 3;
// Aim and mouth height (relative to collet bottom).
mouth_x = -12;
mouth_y = 29;
mouth_z_offset = -1;
aim_z_offset = -28;
plate_thickness = 6;
m5_clearance = 5.5;
chamfer_return = 2;
chamfer_gap = 0.6;
n = 80;
$fn = n;

function unit(v) = v/norm(v);
function ring(c,u,v,a,b) = [for(i=[0:n-1]) c + a*cos(360*i/n)*u + b*sin(360*i/n)*v];
function capfaces(k,flip=false) = flip ? [for(i=[1:n-2]) [k,k+i+1,k+i]] : [for(i=[1:n-2]) [k,k+i,k+i+1]];
// stations [centre, normal (toward hose), horizontal radius, vertical radius]
function rr(s) = let(w=unit(s[1]),u=unit(cross([0,1,0],w)),v=cross(w,u)) ring(s[0],u,v,s[2],s[3]);
module loft(st) {
    m=len(st);
    polyhedron(points=[for(s=st) each rr(s)],
      faces=concat(capfaces(0,true),
      [for(j=[0:m-2], i=[0:n-1]) let(a=j*n+i,b=j*n+(i+1)%n,c=(j+1)*n+(i+1)%n,d=(j+1)*n+i) each [[a,b,c],[a,c,d]]],
      capfaces((m-1)*n)),convexity=10);
}
hose_r = hose_male_od/2;          // male stub outer radius
bore = hose_r - wall;             // airflow through male stub
top=[-33,mount_face_y+30,16];
mouth=[mouth_x,mouth_y,collet_bottom_z+mouth_z_offset];
aim=unit([-mouth[0],-mouth[1],collet_bottom_z+aim_z_offset-mouth[2]]); // direction from inlet toward cutter
w=-aim;
function station(c,normal,a,b) = [c,normal,a,b];
// sock: outer loft -> hose_r; inner loft -> bore (= hose_r - wall)
function stations(inner=false) = let(t=inner?0:wall, ext=inner?0.8:0, sock=bore+t)
[
 station(mouth+aim*ext,w,15+t,10+t),
 station([-22,mount_face_y+9,collet_bottom_z+8],[-0.35,0.62,0.70],15.5+t,13+t),
 station([-31,mount_face_y+27,-22],[-0.12,0.22,0.97],bore+t,bore+t),
 station([top[0],top[1],top[2]-socket_length-7],[0,0,1],bore+t,bore+t),
 station([top[0],top[1],top[2]-socket_length],[0,0,1],sock,sock),
 station(top+[0,0,ext],[0,0,1],sock,sock)
];
module flange() {
  // Narrow flat face + two short, 45-degree locating lips with clearance.
  // UNCHANGED mount geometry.
  a=mount_flat_width/2; e=chamfer_return; y=mount_face_y;
  translate([0,0,-8]) linear_extrude(16)
    polygon([[-a-e,y-e+chamfer_gap],[-a,y], [a,y],[a+e,y-e+chamfer_gap],[a+e,y+plate_thickness],[-a-e,y+plate_thickness]]);
}
module brace() {
  // Side connection leaves central screw visible. Hull overlaps duct; bore cut later.
  // UNCHANGED mount geometry.
  hull() {
    translate([-21,mount_face_y+3,-7]) cube([9,3,14]);
    translate([-33,mount_face_y+10,-11]) cube([13,19,16]);
  }
}
module nozzle() {
  difference(){
    union(){loft(stations()); flange(); brace();}
    loft(stations(true));
    translate([0,mount_face_y-8,0]) rotate([-90,0,0]) cylinder(h=plate_thickness+25,d=m5_clearance);
  }
}
module bulkhead() {
  // Print on vacuum-socket mouth (z=0).
  // Outside: female socket ID = vacuum_female_id for vacuum male cuff.
  // Inside: male stub OD = hose_male_od for pool / DN hose.
  // Flange Ø70 x 5 and 4x Ø4.5 on Ø56 pitch circle unchanged.
  rv=vacuum_female_id/2;
  male_bore=bore;
  difference(){
    union(){
      cylinder(h=25,r=rv+wall);
      translate([0,0,25]) cylinder(h=5,r=35);
      translate([0,0,30]) cylinder(h=7,r1=rv+wall,r2=hose_r);
      translate([0,0,37]) cylinder(h=socket_length,r=hose_r);
    }
    translate([0,0,-1]) cylinder(h=21,r=rv);
    translate([0,0,20]) cylinder(h=5,r1=rv,r2=male_bore);
    translate([0,0,25]) cylinder(h=5,r=male_bore);
    translate([0,0,30]) cylinder(h=7,r=male_bore);
    translate([0,0,37]) cylinder(h=socket_length+1,r=male_bore);
    for(a=[0:90:270]) rotate([0,0,a]) translate([28,0,24]) cylinder(h=7,d=4.5);
  }
}
module fit_test(){
  // Short samples: male OD ring + vacuum female ID ring.
  translate([0,0,0]) difference(){
    cylinder(h=8,r=hose_r);
    translate([0,0,-1]) cylinder(h=10,r=bore);
  }
  translate([51,0,0]) difference(){
    cylinder(h=8,r=vacuum_female_id/2+wall);
    translate([0,0,-1]) cylinder(h=10,r=vacuum_female_id/2);
  }
}
module mock_machine(){
  color("silver",0.7) translate([0,0,-10]) linear_extrude(20)
    polygon([[-40,-24],[40,-24],[40,20],[20,40],[-20,40],[-40,20]]);
  color("dimgray",0.7) translate([0,0,10]) cylinder(h=90,d=55);
  color("gray") translate([0,0,collet_bottom_z]) cylinder(h=30,d=collet_diameter);
  color("darkgray") translate([0,0,collet_bottom_z-30]) cylinder(h=30,d=3);
}
if(part=="nozzle") {
  if(print_orientation) translate([0,0,top[2]]) rotate([180,0,0]) nozzle(); else nozzle();
} else if(part=="bulkhead") bulkhead();
else if(part=="fit_test") fit_test();
else if(part=="mount_test") rotate([-90,0,0]) translate([0,-mount_face_y-plate_thickness,0]) difference(){ flange(); translate([0,mount_face_y-8,0]) rotate([-90,0,0]) cylinder(h=plate_thickness+25,d=m5_clearance); }
else if(part=="assembly"){ color("royalblue") nozzle(); mock_machine(); }

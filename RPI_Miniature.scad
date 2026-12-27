// Rajshahi Polytechnic Institute miniature souvenir (inspired design, not a survey replica)
// Units: mm.  Envelope: 90 W x 70 D x 108 H.  Front faces -Y.  PLA, 0.4 nozzle, 0.2 layer.
$fn = 40;
font = "DejaVu Sans:style=Bold";
e = 0.05;            // boolean overlap

H1 = 14;             // base height
FL = 18;             // floor height
ROOF_W = H1 + 3*FL;  // wing roof (68)
ROOF_C = 82;         // central block roof

module box(x0,x1,y0,y1,z0,z1) translate([x0,y0,z0]) cube([x1-x0,y1-y0,z1-z0]);

// ledge with 45 degree underside, so it needs no support
module ledge(x0,x1,y0,y1,z,p,t) hull(){
  box(x0,x1,y0,y1,z,z+e);
  box(x0-p,x1+p,y0-p,y1+p,z+p,z+p+t);
}
module parapet(x0,x1,y0,y1,z) difference(){
  box(x0,x1,y0,y1,z-e,z+3);
  box(x0+1.6,x1-1.6,y0+1.6,y1-1.6,z,z+4);
}

// ---------- base + nameplate ----------
module base(){
  box(-45,45,-33.8,35,0,H1);
  for (l=[["RAJSHAHI POLYTECHNIC",7.6],["INSTITUTE",1.8]])
    translate([0,-33.8+e,l[1]]) rotate([90,0,0]) linear_extrude(1.2+e)
      resize([l[0]=="INSTITUTE"?40:84,4.6])
        text(l[0],size=4.6,font=font,halign="center");
}

// ---------- windows: local frame, wall face at y=0, wall behind = +y ----------
module cut(w,h) translate([-w/2,-e,0]) cube([w,1.2+e,h]);
module mullion(w,h){
  translate([-0.45,0.6,-e]) cube([0.9,0.6+e,h+2*e]);
  translate([-w/2-e,0.6,h*0.55]) cube([w+2*e,0.6+e,0.9]);
}
module place(x,y,z,a) translate([x,y,z]) rotate([0,0,a]) children();

// list of [x, y, z, angle]
floors = [0,1,2];
wins = concat(
  [for(f=floors, x=[-36.8,-30,-23.2, 23.2,30,36.8]) [x,-6, H1+5+f*FL, 0]],   // front
  [for(f=floors, x=[-35,-27,-9,0,9,27,35]) [x, abs(x)<20?30:28, H1+5+f*FL, 180]], // back
  [for(f=floors, y=[1,11,21]) [ 42,y,H1+5+f*FL, 90]],
  [for(f=floors, y=[1,11,21]) [-42,y,H1+5+f*FL,-90]],
  [for(x=[-11,0,11]) [x,-11,H1+2*FL+8,0]],     // central, above portico
  [for(x=[-11,11]) [x,-11,H1+FL+4,0]],         // central, behind columns
  [[0,-11,H1+FL+4,0]]
);

module building(){
  difference(){
    union(){
      box(-42,42,-6,28,H1-e,ROOF_W);              // wings
      box(-20,20,-11,30,H1-e,ROOF_C);             // central block
    }
    for(w=wins) place(w[0],w[1],w[2],w[3]) cut(5,9.5);
    place(0,-11,H1+4.5-e,0) cut(9,15);            // main door
  }
  for(w=wins) place(w[0],w[1],w[2],w[3]) mullion(5,9.5);
  place(0,-11,H1+4.5,0) mullion(9,15);
  // sills
  for(w=wins) place(w[0],w[1],w[2],w[3]) hull(){
    translate([-3,-e,-1.4]) cube([6,2*e,e]);
    translate([-3,-0.8,-0.6]) cube([6,0.8+e,0.6]);
  }
  // pilasters on wing fronts
  for(s=[-1,1], x=[20.8,26.6,33.4,40.4])
    box(s*x-0.8,s*x+0.8,-6.8,-6+e,H1-e,ROOF_W);
  // floor bands and cornice (wings)
  for(f=[1,2]) for(s=[-1,1])
    ledge(s<0?-42:20-e, s<0?-20+e:42, -6,28, H1+f*FL, 0.9, 0.8);
  for(s=[-1,1]){
    ledge(s<0?-42:20-e, s<0?-20+e:42, -6,28, ROOF_W-2.2, 1.2, 1);
    parapet(s<0?-42:20-e, s<0?-20+e:42, -6,28, ROOF_W);
  }
  ledge(-20,20,-11,30,ROOF_C-2.2,1.2,1);
  parapet(-20,20,-11,30,ROOF_C);
}

// ---------- entrance: steps, columns, canopy ----------
module portico(){
  for(i=[0:2]) box(-19+i,19-i, -25+2.2*i, -11+e, H1-e+1.5*i, H1+1.5*(i+1));
  for(x=[-15.6,-6.4,6.4,15.6]) translate([x,-16.2,0]){
    translate([0,0,H1+4.5-e]) cylinder(r=2.4,h=1.5);
    translate([0,0,H1+4.5]) cylinder(r=1.8,h=30);
    translate([0,0,47]) cylinder(r1=1.8,r2=2.4,h=1.5+e);
  }
  box(-18,18,-18.6,-11+e,H1+34.5,H1+38.5);       // canopy (short bridges only)
  translate([0,-11+e,H1+38.5-e]) rotate([90,0,0]) linear_extrude(7.6+e)
    polygon([[-18,0],[18,0],[0,5.5]]);           // pediment
}

// ---------- RPI banner ----------
module banner(){
  box(-20,20,-11,-5,ROOF_C-e,105);
  hull(){
    box(-20,20,-11,-5,105-e,105);
    box(-21,21,-12,-4,106,108);
  }
  // raised frame
  translate([0,-11+e,0]) rotate([90,0,0]) linear_extrude(1+e) difference(){
    translate([-19.5,85]) square([39,19.5]);
    translate([-18,86.5]) square([36,16.5]);
  }
  // letters, 1.6 mm relief
  translate([0,-11+e,88]) rotate([90,0,0]) linear_extrude(1.6+e)
    offset(delta=0.2) resize([30,13.2]) text("RPI",size=13,font=font,halign="center");
}

// ---------- landscaping ----------
module bush(x,y,r) translate([x,y,H1-0.4]) scale([1,1,0.9]) difference(){
  sphere(r); translate([-r,-r,-r]) cube([2*r,2*r,r]);
}
module tree(x,y) translate([x,y,H1-e]){
  cylinder(r=1.6,h=4);
  translate([0,0,3]) cylinder(r1=3.6,r2=0.8,h=11);
}
module garden(){
  for(s=[-1,1]){
    tree(s*40,-25); tree(s*40,-14);
    for(x=[24,29.5,35]) bush(s*x,-12,2.6);
    box(s<0?-37:21, s<0?-21:37, -30,-18, H1-e, H1+0.8);   // lawn pads
    bush(s*29,-24,3.2);
  }
  box(-7,7,-33,-25+e,H1-e,H1+0.6);                        // walkway
}

union(){ base(); building(); portico(); banner(); garden(); }

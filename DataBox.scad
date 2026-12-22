// GCdev DataBox 7 | mm | p=0 aberto, 15 fechado
p=0;
folga=0.6;
passo=124.5;
$fn=48;
module b(x,y,z,a,d,h) translate([x,y,z]) cube([a,d,h]);
module painel(h,div=false) difference(){
 union(){
 cube([5,200,h]);
 for(z=[0:35:h-1]) b(5,0,z,9,155,3);
 }
 if(div) for(z=[0:35:h-1]) b(-1,158,z+5,7,36,24);
}
module gaveta(){
 w=112-2*folga;
 difference(){
 union(){
 cube([w,155,3]);
 b(0,0,0,w,5,29);
 for(x=[0,w-3]) b(x,0,0,3,155,11);
 }
 for(x=[10,20,w-24,w-14]) b(x,-1,6,4,8,18);
 b(w/2-21,-1,9,42,8,12);
 for(x=[w/2-49,w/2+45,w/2-32,w/2+28])
 for(y=[12,87]) b(x,y,-1,4,62,5);
 for(x=[w/2-19,w/2-4,w/2+11]) b(x,16,-1,8,128,5);
 }}
module face(rear,top) intersection(){
 b(0,0,top?126.5:0,200,4,126.5);
 difference(){
 cube([200,4,253]);
 translate([76,-1,126.5]) rotate([-90,0,0]) cylinder(r=66,h=6,$fn=96);
 for(x=[-1,1],z=[-1,1]) translate([76+x*passo/2,-1,126.5+z*passo/2]) rotate([-90,0,0]) cylinder(d=4.6,h=6);
 if(rear) b(151,-1,16,38,6,32);
 for(x=[152:7:187]) b(x,-1,178,4,6,48);
 }}
module grade() difference(){
 union(){
 difference(){cube([140,140,3]);translate([70,70,-1]) cylinder(r=66,h=5,$fn=96);}
 for(x=[10:10:130]) b(x-1,3,0,2,134,3);
 b(3,69,0,134,2,3);
 }
 for(x=[-1,1],y=[-1,1]) translate([70+x*passo/2,70+y*passo/2,-1]) cylinder(d=4.6,h=5);
}
module placa() difference(){
 cube([4,164,108]);
 for(y=[12:20:152],z=[8,60]) b(-1,y,z,6,3.6,40);
}
module montar(){
 for(z=[0,249]) color("SlateGray") b(0,0,z,200,200,4);
 for(i=[0,1]) translate([0,0,4+140*i]){
 h=i==0?140:105;
 painel(h);
 translate([122,0,0]) mirror([1,0,0]) painel(h,true);
 if(p==15)b(196,0,0,4,200,h);
 }
 for(i=[0:6]) color("DarkSlateGray") translate([5+folga,i==6&&p==0?-55:0,7+35*i]) gaveta();
 translate([136,14,4]) placa();
 for(i=[0,1]) if(i==1||p==15){
 for(t=[0,1])translate([0,i==1?200:-4,0])face(i==1,t==1);
 translate([6,i==1?232:-29,56.5])rotate([90,0,0])grade();
 %b(6,i==1?204:-29,56.5,140,25,140);
 }}
if(p==0||p==15) montar();
if(p==1) cube([200,200,4]);
if(p>=2&&p<=5) rotate([0,-90,0]) painel(p%2==0?140:105,p>=4);
if(p==6||p==7) cube([200,p==6?140:105,4]);
if(p==8) gaveta();
if(p>=9&&p<=12) rotate([90,0,0])face(p>=11,p%2==0);
if(p==13)grade();
if(p==14)rotate([0,-90,0])placa();
if(p==16)intersection(){rotate([0,-90,0])painel(70);b(-71,0,0,72,35,16);}

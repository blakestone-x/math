'use strict';
const A=(v,msg)=>{if(!v)throw Error(msg)},s=(x,y)=>x*x+y*y;
A(s(221,60)===229**2,'D');A(s(175,60)===185**2,'d');A(s(175-46,60)===20241,'R');A(20241>139**2&&20241<143**2&&s(46,120)<129**2&&s(10,60)<61**2,'bands');
let geometry=0; // rational arc parameters v=tan(theta/2) from zero to 1/6
for(let n=2;n<=100;n++){let k=6*n;for(let j=0;j<=n;j++){let den=k*k+j*j,x=185*(k*k-j*j),y=370*j*k;
 A(x>=175*den&&x<=185*den&&y>=0&&y<=60*den,'arc');
 let b=BigInt(den),X=BigInt(x),Y=BigInt(y);let ss=(x,y)=>x*x+y*y;
 A(ss(X,Y)===185n**2n*b*b,'spoke');A(ss(X-46n*b,Y)<=20241n*b*b,'inner');A(ss(X-221n*b,Y+60n*b)<129n**2n*b*b,'far flank');geometry++
}}
 // pi<22/7, sqrt(3)<7/4, unscaled D_I<143: sufficient N threshold
const threshold=100,bbNum=22*(229+143)*229,bbDen=7*threshold;
A((229**2-185**2)*4*bbDen>=7*bbNum,'top gap');A((185**2-20241)*bbDen>bbNum,'next gap');
console.log('rational arc tests',geometry,'; exact squared ranks',229**2,185**2,20241,'; gap certificate N >=',threshold);

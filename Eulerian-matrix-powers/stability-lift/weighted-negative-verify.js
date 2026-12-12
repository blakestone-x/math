"use strict";
// Weighted upper-edge sign certificate. Node, no package dependencies.
const assert=(x,msg)=>{if(!x)throw Error(msg)};
const abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a}
function R(a,b=1n){a=BigInt(a);b=BigInt(b);assert(b>0n,"den");let d=gcd(a,b);return [a/d,b/d]}
const add=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const neg=a=>[-a[0],a[1]];
const sub=(a,b)=>add(a,neg(b));
const mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]);
const div=(a,b)=>R(a[0]*b[1],a[1]*b[0]);
function pow(a,n){if(n<0)return pow(div(R(1),a),-n);return [a[0]**BigInt(n),a[1]**BigInt(n)]}
const lt=(a,b)=>a[0]*b[1]<a[1]*b[0];
const min=(a,b)=>lt(a,b)?a:b,max=(a,b)=>lt(a,b)?b:a;
const ceil=(a,b)=>(a+b-1n)/b;

// Exact rational comparison, no sampled polynomial rows or weights.
const gt=(a,b)=>lt(b,a);
const sq=a=>pow(a,2);
const ltF=(a,b,c)=>lt(a,R(b,c));
const gtF=(a,b,c)=>gt(a,R(b,c));
function expLower(x,m=36){
 let t=R(1),s=t;
 for(let k=1;k<=m;k++){t=div(mul(t,x),R(k));s=add(s,t)}
 return [s,t];
}
const en=x=>div(R(1),expLower(x)[0]);
function ep(x,m=36){
 const [s,t]=expLower(x,m);
 assert(lt(x,R(m+2)),"exp Taylor tail");
 return add(s,div(div(mul(t,x),R(m+1)),sub(R(1),div(x,R(m+2)))));
}
function slog(x){
 const z=div(sub(x,R(1)),add(x,R(1))), z2=sq(z), n=16;
 let s=R(0),t=z;
 for(let k=0;k<n;k++){s=add(s,mul(R(2,2*k+1),t));t=mul(t,z2);}
 return [s,add(s,div(mul(R(2,2*n+1),t),sub(R(1),z2)))];
}
const l2=slog(R(2));
function ln(x){
 assert(!lt(x,R(1)),"log reduction");
 let k=0;
 while(!lt(x,R(2))){x=div(x,R(2));k++;}
 const [a,b]=slog(x);return [add(a,mul(R(k),l2[0])),add(b,mul(R(k),l2[1]))];
}
// Outer negative window (weights 2/3 to 3/2).
assert(gtF(ln(R(1121,18))[0],41,10),"minimum L");
assert(ltF(ln(R(99,4))[1],161,50),"maximum shifted L");
assert(ltF(R(200,159**2),8,1000),"slope correction");
assert(ltF(mul(R(18018,1000),en(R(9368,1000))),1,500),"Eulerian relative core factor");
assert(ltF(add(sub(R(1),mul(R(43,100),R(161,10))),ln(R(161,5))[1]),-2,1),"outer far tilt");
const p=R(157,50),mass=R(665,1000);
assert(gt(sub(sub(R(1),R(1,1121)),div(R(53,10),R(159,10))),mass),"outer base loss mass");
assert(gtF(sub(div(mul(mul(R(11,25),mass),sq(p)),R(5,4)),mul(R(27,2),R(11,80))),9,20),"outer near loss");
assert(gtF(ln(R(167,15))[0],12,5)&&gtF(ln(R(1121,24))[0],37,10),"outer large L");
assert(gt(sub(sub(R(1),R(1,1121)),div(R(53,10),R(111,5))),R(19,25)),"large-v loss mass");
const db=R(191,50);
function loss(b,v){return div(mul(mul(mul(R(11,25),mass),R(b*b-1)),sq(p)),add(R(v*v),mul(R(b*b),sq(p))));}
const gain=(a,B)=>div(mul(R(27,4),a),sq(B));
const G=R(11,10);
assert(gtF(sub(mul(mul(R(11,25),R(19,25)),R(9,50)),gain(db,R(111,5))),1,200),"outer high v");
assert(gtF(sub(loss(5,20),gain(db,R(159,10))),1,200),"outer low v b>=5");
assert(gtF(sub(loss(3,16),gain(mul(R(2),G),R(159,10))),1,200),"outer low v b3");
assert(gtF(sub(loss(3,20),gain(mul(R(2),G),R(39,2))),1,200),"outer higher v b3");
assert(ltF(mul(R(68),en(R(1121,200))),13,50),"outer far sum");
console.log("outer negative: near mass < .50, far mass < .26, weights [2/3,3/2]");
// Central negative window, weights 999/1000 to 1001/1000.
const lam=R(1001,1000);
assert(gt(expLower(R(1279,1000))[0],R(1000,279))&&ltF(mul(lam,R(279,1000)),7,25),"weighted max T");
assert(gtF(ln(R(28025,7))[0],829,100),"central lower L");
const shift=R(101,100000);
assert(lt(ln(R(1000,999))[1],shift),"central negative log shift");
assert(ltF(div(add(R(16511,1000),shift),R(33)),501,1000),"central upper L");
assert(ltF(div(add(R(7314,1000),shift),R(33)),222,1000),"central upper L-v");
assert(ltF(div(add(R(9629,1000),shift),R(33)),3,10),"small-v upper L");
assert(ltF(mul(mul(R(4),sq(lam)),en(R(2678,1000))),7,25),"Eulerian factor 4..12");
assert(ltF(mul(mul(R(2),lam),en(R(1868,1000))),8,25),"Eulerian factor 2..4");
assert(ltF(mul(R(7,25),ep(R(132,1000))),8,25),"Eulerian factor 1..2");
let smallest=R(1);
for(let i=2;i<24;i++){
 const a=R(i,2),b=R(i+1,2),B=max(R(809,100),sub(add(a,ln(div(R(1121),a))[0]),R(201,1000)));
 const m=sub(sub(R(1),R(1,1121)),div(R(107,20),B));
 const l=div(div(mul(m,R(i*i)),add(mul(R(9),sq(a)),R(10))),add(R(1),div(sq(b),mul(R(9),sq(p)))));
 const g=div(mul(R(9*(i<8?5:3),4),ln(add(R(1),div(sq(b),sq(p))))[1]),sq(B));
 const gap=sub(l,g);
 assert(gtF(gap,9,1000),"central gap "+i);
 smallest=min(smallest,gap);
}
console.log("central negative: all 22 half-unit cells pass; lower gap millionths "+String(smallest[0]*1000000n/smallest[1]));
console.log("central weights [999/1000,1001/1000]; all inherited variance constants retained");


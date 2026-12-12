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

const om=R(167,5), p=R(157,50);
// All shape bounds in the weighted central range.
assert(gtF(ln(R(56050,21))[0],197,25),"L>7.88");
assert(ltF(ln(div(sq(om),R(12)))[1],227,50),"L at 12");
assert(ltF(ln(div(sq(om),R(4)))[1],141,25),"L at 4");
assert(ltF(ln(sq(om))[1],351,50),"L-v");
assert(ltF(ln(R(3,2))[1],203,500),"weight log");
assert(ltF(div(R(16947,1000),om),51,100),"L/omega");
assert(ltF(div(R(774,100),om),47,200),"L-v");
assert(ltF(div(R(10065,1000),om),151,500),"small-v L/omega");
assert(gtF(sub(R(100,51),div(R(1),om)),19,10),"sigma");
assert(gtF(sub(R(500,151),div(R(1),om)),82,25),"small-v sigma");
assert(ltF(div(add(R(5),R(5,19)),om),158,1000),"outer shape x+1");
assert(ltF(div(add(R(5),R(15,19)),om),174,1000),"outer shape x+2");
assert(gtF(sub(R(1000000,1158*1174),div(R(2),sq(R(192,25)))),7,10),"lower shape");
assert(ltF(div(R(1),sq(sub(R(1),div(add(R(3),R(5,19)),om)))),5,4),"upper shape");
assert(ltF(div(R(1),sq(sub(R(1),div(add(R(2),R(25,164)),om)))),29,25),"small-v upper shape");
assert(ltF(add(R(1,5),mul(R(2153,1000),R(47,200))),71,100),"small-v core offset");
assert(ltF(div(R(2153,1000),om),66,1000),"small-v core slope");
assert(ltF(add(R(1,5),div(R(151,500),R(164,25))),247,1000),"left core offset");
assert(ltF(add(R(1,5),mul(R(3264,1000),R(47,200))),968,1000),"large-v core offset");
assert(ltF(div(R(3264,1000),om),99,1000),"large-v core slope");
assert(gtF(sub(R(500,151),div(add(R(1000,151),R(7,2)),om)),3,1),"Bonferroni core k-2>3sqrt(n)");
assert(gtF(mul(R(1121,2244),div(R(1),ep(R(1,9)))),11,25),"Bonferroni quadratic coefficient");
assert(ltF(add(sub(R(1),mul(R(173,200),R(197,25))),ln(R(394,25))[1]),-3,1),"factorial far tail");
assert(ltF(add(add(R(131,1000),div(R(655,1000),om)),R(1,2242)),152,1000),"first far-core point");
assert(gtF(div(mul(R(7,2),R(347,1000)),R(131,1000)),9,1),"far bootstrap");
assert(ltF(add(mul(R(43,10),ep(div(R(7,80),sq(R(19,10))))),R(1,100)),221,50),"upper second moment");
const Fpois=sub(R(1),div(mul(R(2),en(R(14))),sub(R(1),en(R(42)))));
assert(gtF(sub(mul(R(2326,1000),Fpois),mul(mul(R(2),en(R(58,25))),add(R(25,58),R(25,82)))),217,100),"two-sided lower Gaussian small v");
assert(gtF(sub(sub(R(2326,2000),mul(en(R(58,25)),R(25,58))),R(25,82)),81,100),"left Gaussian small v");
const Bf=x=>sub(add(sub(R(1),x),mul(R(11,25),sq(x))),div(pow(x,3),R(6)));
let maxV=R(0),gapmin=R(1);
for(let i=2;i<24;i++){
 const a=R(i,2),b=R(i+1,2);
 const B=max(R(192,25),sub(add(a,ln(div(R(1121),a))[0]),R(303,500)));
 const T=min(R(21,50),i===2?R(21,50):div(mul(R(3,2),a),add(R(1),expLower(a)[0])));
 let den;
 if(i<8){
  const x=mul(mul(R(1001,1000),T),ep(add(R(71,100),mul(R(33,500),b))));
  const y=mul(mul(R(1001,1000),T),ep(R(247,1000)));
  assert(lt(x,R(1))&&lt(y,x),"Bonferroni core factors");
  den=add(mul(R(217,100),Bf(x)),mul(R(81,100),sub(Bf(y),Bf(x))));
 }else{
  const x=mul(mul(R(1001,1000),T),ep(add(R(121,125),mul(R(99,1000),b))));
  assert(lt(x,R(1)),"usual lower core factor");
  den=mul(R(223,100),sub(R(1),x));
 }
 const V=div(R(221,50),den);maxV=max(maxV,V);
 const m=sub(sub(R(1),R(1,1121)),div(R(107,20),B));
 const l=div(div(mul(m,R(i*i)),add(mul(R(9),sq(a)),R(10))),add(R(1),div(sq(b),mul(R(9),sq(p)))));
 const g=div(mul(mul(R(9,4),V),ln(add(R(1),div(sq(b),sq(p))))[1]),sq(B));
 const gap=sub(l,g);gapmin=min(gap,gapmin);
 assert(gtF(gap,9,1000),"half-unit gap "+i);
}
assert(ltF(maxV,53,10)&&ltF(div(R(53,10),sq(om)),49,10000),"variance and tilt mean");
assert(ltF(div(R(107,100),R(192,25)),14,100),"small-v mean");
assert(gtF(sub(sub(R(1),R(1,1121)),R(7,10)),29,100),"small-v suppressing mass");
assert(gt(div(mul(R(29,100),R(4,19)),add(R(1),R(1,81))),mul(R(9,4),div(R(14,100),R(9)))),"small-v loss");
console.log("broad central negative, variance bound (ceil millionths):",String(ceil(maxV[0]*1000000n,maxV[1])));
console.log("all 22 half-unit cells, minimum loss-gap lower millionths:",String(gapmin[0]*1000000n/gapmin[1]));
console.log("nearest-pair threshold persists on [2/3,3/2]");


"use strict";
// Exact rational arithmetic for the slice integral; positive denominators.
const abs=a=>a<0n?-a:a, gcd=(a,b)=>b?gcd(b,a%b):abs(a);
const q=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b;}const d=gcd(a,b);return [a/d,b/d];};
const add=(a,b)=>q(a[0]*b[1]+a[1]*b[0],a[1]*b[1]);const neg=a=>[-a[0],a[1]];
const sub=(a,b)=>add(a,neg(b));const mul=(a,b)=>q(a[0]*b[0],a[1]*b[1]);
const div=(a,b)=>q(a[0]*b[1],a[1]*b[0]);const cmp=(a,b)=>a[0]*b[1]-a[1]*b[0];
const Q0=q(0),Q1=q(1),half=q(1,2);
const eq=(a,b)=>cmp(a,b)===0n;
const mn=(a,b)=>cmp(a,b)<0?a:b, mx=(a,b)=>cmp(a,b)>0?a:b;
let lines=0,directions=0,primeCurves=0,primeSelections=0;
for(let A0=1;A0<=64;A0++) for(let B0=1;B0<=A0;B0++) {
 const A=BigInt(A0),B=BigInt(B0),D=A+B;
 if(gcd(A,B)!==1n)continue;
 for(const C of [B,-B]){
   directions++;
   let prev=Q0, tv=Q0,opp=Q0;
   for(let h=-B-1n;h<=D+1n;h++){
     // Intersect y with 0<=y<=1, x=(h-Cy)/A>=0, x<=y.
     // Endpoints of the open segment have zero line measure.
     let lo=mx(Q0,q(h,A+C===0n?1n:A+C)),hi=Q1;
     let valid=true;
     if(A+C===0n){if(h>=0n)valid=false;lo=Q0;}
     if(C>0n)hi=mn(hi,q(h,C)); else lo=mx(lo,q(h,C));
     let actual=Q0;
     if(valid&&cmp(lo,hi)<0){
       if(C>0n&&h>0n&&h<D){
         const y=mul(add(lo,hi),half),x=div(sub(q(h),mul(q(C),y)),q(A));
         actual=mul(div(sub(hi,lo),q(A)),div(sub(y,x),q(h*(D-h))));
       } else if(C<0n&&h<0n)actual=div(sub(hi,lo),q(A*A*B));
     }
     let tgt=Q0;
     if(C>0n&&0n<h&&h<D)tgt=h<=B?q(h,2n*B*B*D*(D-h)):q(D-h,2n*A*A*D*h);
     if(C<0n&&-B<h&&h<0n)tgt=q(B+h,A*A*B*B);
     if(!eq(tgt,actual))throw Error([A,B,C,h,actual,tgt].join(","));
     const jump=sub(tgt,prev);tv=add(tv,cmp(jump,Q0)<0n?neg(jump):jump);prev=tgt;
     if(C<0n)opp=add(opp,tgt);lines++;
   }
   if(C>0n&&!eq(tv,q(1,A*B*D)))throw Error("variation");
   if(C<0n&&!eq(sub(opp,q(1,2n*A*A)),q(-1,2n*A*A*B)))throw Error("opposite discrepancy");
 }
}
// Independent exact congruence check of uniqueness of the cusp chart.
const prime=n=>n>1&&Array.from({length:Math.floor(Math.sqrt(n))-1},(_,i)=>i+2).every(d=>n%d!==0);
const igcd=(a,b)=>b?igcd(b,a%b):Math.abs(a);
for(let b=3;b<=71;b++)if(prime(b)){
  const V=[];
  for(let a=1;a*a<b;a++)for(let c=-Math.floor(Math.sqrt(b));c<=Math.floor(Math.sqrt(b));c++)
    if(c&&a*a+c*c<b&&igcd(a,c)===1)V.push([a,c]);
  for(let p=1;p<b;p++)for(let r=p+1;r<b;r++){
    let found=0; for(const [a,c] of V) if((a*p+c*r)%b===0)found++;
    if(found>1)throw Error("two cusp directions");
    primeCurves++;primeSelections+=found;
  }
}
console.log({directions,lines,primeCurves,primeSelections});

"use strict";
const gcd=(a,b)=>b===0n?(a<0n?-a:a):gcd(b,a%b);
const Q=(n,d=1n)=>{if(d<0n){n=-n;d=-d;} if(d===0n)throw Error("zero denominator");const g=gcd(n,d);return [n/g,d/g];};
const add=([a,b],[c,d])=>Q(a*d+c*b,b*d), sub=([a,b],[c,d])=>Q(a*d-c*b,b*d), mul=([a,b],[c,d])=>Q(a*c,b*d), div=([a,b],[c,d])=>Q(a*d,b*c);
const eq=([a,b],[c,d])=>a===c&&b===d, gt=([a,b],[c,d])=>a*d>b*c;
const zero=Q(0n), one=Q(1n), two=Q(2n), three=Q(3n), six=Q(6n);
function primitiveIntegral(lo,hi,q,r2){
  return add(div(mul(q,sub(mul(hi,hi),mul(lo,lo))),two),div(mul(r2,sub(mul(hi,mul(hi,hi)),mul(lo,mul(lo,lo)))),three));
}
function directTerm(r,S,X){
  const t=sub(S,div(X,r)),lo=gt(t,zero)?t:zero;
  return gt(r,lo)?primitiveIntegral(lo,r,sub(div(one,r),div(S,X)),div(one,X)):zero;
}
function closedJ(r,S,X){
  const r2=div(mul(r,r),X),q=sub(one,div(mul(r,S),X));
  if(!gt(add(q,r2),zero))return zero;
  const j=add(div(q,two),div(r2,three));
  return gt(zero,q)?sub(j,div(mul(q,mul(q,q)),mul(six,mul(r2,r2)))):j;
}
let charts=0,levelChecks=0,weightChecks=0;
for(let A=1n;A<=24n;A++)for(let B=1n;B<=24n;B++){
  const a=Q(A),b=Q(B),S=add(a,b);
  for(let C=1n;C<=100n;C++){
    const X=Q(C,1n+(A+B+C)%5n);
    const v=div(add(directTerm(a,S,X),directTerm(b,S,X)),S);
    const w=div(add(mul(a,closedJ(a,S,X)),mul(b,closedJ(b,S,X))),S);
    if(!eq(v,w)||((!gt(X,mul(a,b)))&&!eq(w,zero)))throw Error("area");
    if(gt(div(add(directTerm(add(a,one),add(S,one),X),directTerm(b,add(S,one),X)),add(S,one)),v))throw Error("monotonicity");
    charts++;
  }
}
for(let A=1n;A<=25n;A++)for(let B=1n;B<=A;B++)for(let g=1n;g<=30n;g++){
  let phi=0n,sum=0n;
  for(let h=1n;h<=g;h++)if(gcd(h,g)===1n)phi++;
  for(let h=1n;h<g*B;h++)if(gcd(h,g)===1n)sum+=g*B-h;
  if(!eq(Q(sum,phi*A*B*g),Q(B-(g===1n?1n:0n),2n*A)))throw Error("level");
  levelChecks++;
}
for(let p of [2n,3n,5n,7n,11n,13n])for(let alpha=1;alpha<=12;alpha++)for(let j=0;j<=alpha;j++){
 const phi=k=>k===0?1n:(p-1n)*p**BigInt(k-1);
 const b=p**BigInt(alpha);
 const w=Q(phi(j)*phi(alpha-j)*p*p,b*(p*p-1n));
 if(!eq(w,Q(j===0||j===alpha?p:p-1n,p+1n)))throw Error("divisor moment factor");
 weightChecks++;
}
console.log({charts,levelChecks,weightChecks});

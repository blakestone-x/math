// Exact diagnostics for the rational-face entropy value and binary MI gadget.
"use strict";
let checks=0;function ck(x){if(!x)throw Error("check "+checks);checks++}
const abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b){let t=a%b;a=b;b=t}return a}
function r(a,b=1n){if(!b)throw Error("zero");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]}
const a=(x,y)=>r(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);
const m=(x,y)=>r(x[0]*y[0],x[1]*y[1]);
const neg=x=>r(-x[0],x[1]),sub=(x,y)=>a(x,neg(y)),eq=(x,y)=>x[0]===y[0]&&x[1]===y[1];
const pow=(x,n)=>{let z=r(1n);while(n){if(n&1n)z=m(z,x);x=m(x,x);n>>=1n}return z};
const q2=(x,y)=>[x,y],Q=x=>q2(r(BigInt(x)),r(0n));
const qa=(x,y)=>q2(a(x[0],y[0]),a(x[1],y[1]));
const qm=(x,y)=>q2(a(m(x[0],y[0]),m(r(2n),m(x[1],y[1]))),a(m(x[0],y[1]),m(x[1],y[0])));
const qeq=(x,y)=>eq(x[0],y[0])&&eq(x[1],y[1]);
let x=q2(r(0n),r(1n,2n)),u=q2(r(-2n),r(2n));
ck(qeq(qm(Q(2),qm(x,x)),Q(1)));
ck(qeq(qm(u,x),qa(Q(2),qm(Q(-2),x))));
ck(qeq(qa(qa(qm(u,u),qm(Q(4),u)),Q(-4)),Q(0)));
// Binary symmetric channel crossover 1/3: exp(3C)=32/27 exactly.
ck(eq(m(pow(r(2n),3n),m(r(1n,3n),pow(r(2n,3n),2n))),r(32n,27n)));
// Every rational grid point in [1/4,1]^2: affine binary table determinant
// equals 1/4 - uv; for nonnegative tables this is precisely independence.
let feasible=0,independent=0;
for(let i=30n;i<=120n;i++)for(let j=30n;j<=120n;j++){
 let U=r(i,120n),V=r(j,120n),p11=r(1n,4n),p10=sub(U,p11),p01=sub(V,p11),p00=sub(sub(r(1n),U),p01);
 ck(eq(a(a(p11,p10),a(p01,p00)),r(1n)));
 ck(eq(sub(m(p00,p11),m(p01,p10)),sub(r(1n,4n),m(U,V))));
 if([p11,p10,p01,p00].every(z=>z[0]>=0n)){feasible++;if(eq(m(U,V),r(1n,4n)))independent++}
 if(eq(m(U,V),r(1n,4n)))ck([p11,p10,p01,p00].every(z=>z[0]>=0n));
}
// Weight shifting in auxiliary support: p1,p2,p3 have relation 1,-2,1.
const P=[[r(1n,5n),r(4n,5n)],[r(1n,2n),r(1n,2n)],[r(4n,5n),r(1n,5n)]];
let lam=[r(1n,3n),r(1n,3n),r(1n,3n)],c=[r(1n),r(-2n),r(1n)],g=[r(1n),r(2n),r(1n)];
const dot=(x,w)=>x.reduce((s,z,i)=>a(s,m(z,w[i])),r(0n));
let lam2=lam.map((z,i)=>a(z,m(r(1n,6n),c[i])));
ck(eq(lam2[1],r(0n)));ck(eq(lam2.reduce(a,r(0n)),r(1n)));
for(let j=0;j<2;j++)ck(eq(dot(P.map(row=>row[j]),lam),dot(P.map(row=>row[j]),lam2)));
ck(sub(dot(g,lam2),dot(g,lam))[0]<0n);
// Repeated squaring equals literal multiplication on small exact test inputs.
for(let i=1n;i<=7n;i++)for(let j=1n;j<=7n;j++)for(let k=0n;k<=30n;k++){
 let z=r(1n),b=r(i,j);for(let l=0n;l<k;l++)z=m(z,b);ck(eq(z,pow(b,k)));
}
console.log(JSON.stringify({status:"PASS",checks,binary_table_feasible:feasible,binary_table_independent:independent,irrational_entropy_exp_min_polynomial:[1,4,-4]},null,2));

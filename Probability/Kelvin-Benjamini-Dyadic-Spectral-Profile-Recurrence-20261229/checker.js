const assert=x=>{if(!x)throw Error("fail")};let seed=57831;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;const F=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]};const add=(a,b)=>F(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);const neg=a=>[-a[0],a[1]];const mul=(a,b)=>F(a[0]*b[0],a[1]*b[1]);const div=(a,b)=>F(a[0]*b[1],a[1]*b[0]);const le=(a,b)=>a[0]*b[1]<=b[0]*a[1];const eq=(a,b)=>le(a,b)&&le(b,a);const min=(a,b)=>le(a,b)?a:b;const max=(a,b)=>le(a,b)?b:a;
let vertexChecks=0,edgeChecks=0,tel=0;
for(let q=0;q<4000;q++){
 let z=F(rnd(101),100),delta=F(1+rnd(25),100),one=F(1),r=add(one,neg(delta));
 let S=min(one,div(mul(z,z),mul(r,r))),I=add(S,neg(mul(z,z)));
 assert(le(I,mul(F(2),mul(delta,S))));
 let a=z,b=F(rnd(201)-100,100),t=F(rnd(99)+1,100);
 let ramp=x=>min(one,max(F(0),div(add(x,neg(mul(r,t))),mul(delta,t))));
 let dg=add(ramp(a),neg(ramp(b))),dx=add(a,neg(b));assert(le(mul(dg,dg),div(mul(dg,dx),mul(delta,t))));vertexChecks++;edgeChecks++;
}
for(let i=0;i<1000;i++){let J=1+rnd(10),M=J+rnd(30),T=[F(rnd(20)+1)];for(let j=1;j<=M;j++)T.push(add(T[j-1],F(rnd(100),1+rnd(25))));let L=F(0),R=neg(div(T[J-1],F(2n**BigInt(J))));for(let j=J;j<=M;j++)L=add(L,div(add(T[j],neg(T[j-1])),F(2n**BigInt(j))));for(let j=J;j<M;j++)R=add(R,div(T[j],F(2n**BigInt(j+1))));R=add(R,div(T[M],F(2n**BigInt(M))));assert(eq(L,R));tel++}
console.log({vertexChecks,edgeChecks,tel});

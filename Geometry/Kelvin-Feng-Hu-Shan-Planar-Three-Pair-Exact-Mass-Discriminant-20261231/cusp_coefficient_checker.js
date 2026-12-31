// Exact rational replay for the cubic coefficient in the fixed-exponent cusp calculation.
// Supplemental check only; the proof works for every positive real r unequal to one.
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
function Q(a,b=1n){if(b<0n){a=-a;b=-b}const g=gcd(a,b);return[a/g,b/g]}
const add=(x,y)=>Q(x[0]*y[1]+y[0]*x[1],x[1]*y[1]),neg=x=>[-x[0],x[1]],mul=(x,y)=>Q(x[0]*y[0],x[1]*y[1]),inv=x=>Q(x[1],x[0]),div=(x,y)=>mul(x,inv(y)),sub=(x,y)=>add(x,neg(y)),pow=(x,n)=>{let z=Q(1n);while(n--)z=mul(z,x);return z},eq=(x,y)=>x[0]===y[0]&&x[1]===y[1];
let kchecks=0;
for(let i=1n;i<=45n;i++)for(let j=1n;j<=35n;j++){
 if(i===j)continue;
 const r=Q(i,j),R=add(r,Q(1n)),T=add(r,Q(2n)),t=inv(T),z=div(r,T),c=Q(1n),
 d3=sub(inv(z),div(R,sub(c,z))),
 d2=neg(add(inv(pow(t,2)),div(R,pow(sub(c,t),2)))),
 d33=mul(Q(2n),sub(inv(pow(t,3)),div(R,pow(sub(c,t),3)))),
 k=add(neg(div(pow(d2,2),mul(Q(4n),d3))),div(d33,Q(6n))),
 form=neg(div(mul(mul(r,pow(T,4)),add(c,mul(Q(2n),r))),mul(mul(Q(6n),pow(R,2)),sub(c,r))));
 if(!eq(k,form)||mul(k,d3)[0]>=0n)throw Error("failure");
 kchecks++;
}
console.log(JSON.stringify({kchecks,status:"PASS"}));

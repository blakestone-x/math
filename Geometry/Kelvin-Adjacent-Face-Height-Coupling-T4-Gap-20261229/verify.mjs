function f(a,b=1n){a=BigInt(a);b=BigInt(b);if(!b)throw Error("zero denominator");if(b<0n){a=-a;b=-b}let x=a<0n?-a:a,y=b;while(y){let r=x%y;x=y;y=r}return [a/x,b/x]}
const add=(a,b)=>f(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),sub=(a,b)=>f(a[0]*b[1]-b[0]*a[1],a[1]*b[1]),mul=(a,b)=>f(a[0]*b[0],a[1]*b[1]),div=(a,b)=>f(a[0]*b[1],a[1]*b[0]),sq=x=>mul(x,x),eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],one=f(1),two=f(2),zero=f(0);
const heights=p=>div(sub(sq(p),one),add(sq(p),one)),radius=p=>div(mul(two,p),add(sq(p),one));
let tested=0,unequal=0;
for(let i=2;i<=7;i++)for(let j=2;j<=7;j++)for(let t=1;t<=4;t++){
 const p=f(i),q=f(j),h=heights(p),hh=heights(q),H=div(sub(mul(p,q),one),add(mul(p,q),one));
 const hbar=div(add(h,hh),two),d=div(sub(h,hh),two),r=sub(one,div(hbar,H)),u=sq(H);
 const rho=div(sub(u,mul(h,hh)),add(one,u));
 const b=f(t,3),sin2b=div(mul(two,b),add(one,sq(b)));
 const g=mul(sub(one,u),div(sin2b,two)),G=mul(g,sub(one,r));
 const score=mul(mul(radius(p),radius(q)),sin2b);
 const checks=[eq(r,rho),eq(sq(d),add(mul(r,sub(one,u)),mul(u,sq(r)))),eq(div(add(h,hh),add(one,mul(h,hh))),div(mul(two,H),add(one,u))),eq(mul(two,G),score),sub(r,sq(d))[0]>=0n,r[0]>=0n,sub(div(u,add(one,u)),r)[0]>0n];
 if(!checks.every(Boolean))throw Error("identity mismatch");tested++;if(i!==j)unequal++;
}
const result={exact_facet_height_pairs_and_tangent_values:tested,unequal_height_cases:unequal,all_identities_pass:true};
console.log(JSON.stringify(result,null,2));

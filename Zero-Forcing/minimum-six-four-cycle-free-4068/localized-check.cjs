const assert=require('node:assert/strict');
const gcd=(a,b)=>{a=a<0n?-a:a;while(b)[a,b]=[b,a%b];return a};
const R=(a,b=1)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}const g=gcd(a,b);return [a/g,b/g]};
const A=(x,y)=>R(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);
const N=x=>[-x[0],x[1]], S=(x,y)=>A(x,N(y)), M=(x,y)=>R(x[0]*y[0],x[1]*y[1]), D=(x,y)=>R(x[0]*y[1],x[1]*y[0]), P=(x,j)=>R(x[0]**BigInt(j),x[1]**BigInt(j)), gt=(x,y)=>x[0]*y[1]>y[0]*x[1];
const z=R(0), one=R(1), grid=10n**24n, scale=R(grid);
function log(x){
 if(gt(one,x)){const [l,h]=log(D(one,x));return [N(h),N(l)]}
 const [a,b]=D(S(x,one),A(x,one));let lo=0n,aa=a,bb=b;const n=512;
 for(let j=0;j<n;j++){lo+=2n*grid*aa/(bb*BigInt(2*j+1));aa*=a*a;bb*=b*b;}
 assert(2n*grid*aa*b*b<bb*BigInt(2*n+1)*(b*b-a*a));
 return [R(lo,grid),R(lo+BigInt(n)+1n,grid)];
}
const wlog=(w,x)=>{const [l,h]=log(x);return gt(z,w)?[M(w,h),M(w,l)]:[M(w,l),M(w,h)]};
const ell=(...terms)=>terms.reduce((sum,[w,x])=>A(sum,wlog(w,x)[0]),z);
const p=R(41,50),mu=R(63,125), a=R(543,1000); // .82, .504, .543
const effective=R(251,500),rho=R(3,500);
assert(gt(S(mu,M(rho,M(R(6),M(S(one,p),P(p,6))))),effective));
for(const r of [R(457,1000),R(464,1000)])assert(gt(ell([effective,effective],[N(S(effective,r)),S(effective,r)],[N(a),a],[S(a,r),S(a,r)],[N(r),p]),z));
console.log("PASS sparse bad low-degree vertices and both weaker density endpoints");
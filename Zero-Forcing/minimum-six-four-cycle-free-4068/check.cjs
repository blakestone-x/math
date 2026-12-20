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
function f(d,e,t,h){
 const x=e>=11?D(mu,p):S(one,P(p,e-1-t));
 const avg=A(M(R(d-h-1+t,d-1),P(x,d-1)),M(R(h-2*t,d-2),P(x,d-2)));
 return S(D(S(p,P(p,d+1)),R(d)),M(M(S(one,p),P(p,d)),avg));
}
let cases=0;
for(let d=6;d<=10;d++)for(let e=d;e<=10;e++)for(let t=0;t<=1;t++)
 for(let h=2*t;h<=d-1+t;h+=2)for(let H=2*t;H<=e-1+t;H+=2){
  assert(gt(A(f(d,e,t,h),f(e,d,t,H)),M(mu,A(R(1,d),R(1,e)))));cases++;
 }
assert(gt(S(p,M(P(p,11),A(p,M(R(11),S(one,p))))),mu));
let mixed=0;
for(let d=6;d<=10;d++)for(let t=0;t<=1;t++)for(let h=2*t;h<=d-1+t;h+=2){
 assert(gt(f(d,11,t,h),D(mu,R(d))));mixed++;
}
for(const r of [R(457,1000),R(464,1000)])assert(gt(ell([mu,mu],[N(S(mu,r)),S(mu,r)],[N(a),a],[S(a,r),S(a,r)],[N(r),p]),z));
let orderChecks=0;
for(let n=7;n<150;n++){
 const k=Math.floor(457*n/1000)+1;
 if(2*k>=n)continue;
 let x=one,y=one;
 for(let i=0;i<k;i++){
  x=M(x,S(M(mu,R(n)),R(i)));
  y=M(y,M(p,R(n-k-1-i)));
 }
 assert(gt(x,y));orderChecks++;
}
console.log(JSON.stringify({cases,mixed,orderChecks}));
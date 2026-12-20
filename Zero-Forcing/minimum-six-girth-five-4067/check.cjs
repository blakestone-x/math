const assert=require('node:assert/strict');
const gcd=(a,b)=>{a=a<0n?-a:a;while(b)[a,b]=[b,a%b];return a};
const R=(a,b=1)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}const g=gcd(a,b);return [a/g,b/g]};
const A=(x,y)=>R(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);
const N=x=>[-x[0],x[1]], S=(x,y)=>A(x,N(y)), M=(x,y)=>R(x[0]*y[0],x[1]*y[1]), D=(x,y)=>R(x[0]*y[1],x[1]*y[0]), P=(x,j)=>R(x[0]**BigInt(j),x[1]**BigInt(j)), gt=(x,y)=>x[0]*y[1]>y[0]*x[1];
const one=R(1);
const p=R(317,500), q=R(9,50), mu=R(628,1250);
function certD(d){return M(P(p,d),S(R(d),M(R(d-1),p)));}
function guard(e){
 if(e===6)return P(p,5);
 if(e>=12)return q;
 return M(P(p,e-2),A(p,M(R(e-1),S(one,p))));
}
function f(d,e){
 if(d>=7)return D(M(d>=12?S(one,q):one,S(p,certD(d))),R(d));
 return S(D(S(p,P(p,7)),R(6)),M(M(S(one,p),P(p,6)),P(S(one,guard(e)),5)));
}
assert(gt(S(p,certD(7)),mu));
assert(gt(M(S(one,q),S(p,certD(12))),mu));
assert(gt(f(6,12),D(mu,R(6))));
let pairs=0;
for(let e=6;e<=11;e++){
 assert(gt(A(f(6,e),f(e,6)),M(mu,A(R(1,6),R(1,e)))));pairs++;
}
for(const r of [R(19,50),R(1,2)])assert(gt(M(mu,S(mu,r)),M(P(p,2),M(S(one,r),S(one,M(R(2),r))))));
console.log(JSON.stringify({pairs,analyticGuards:5}));
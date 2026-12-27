// Exact rational certificate for p=2.610 and p=2.611. No floating point.
const R=(n,d=1n)=>({n:BigInt(n),d:BigInt(d)});
const add=(a,b)=>R(a.n*b.d+b.n*a.d,a.d*b.d);
const neg=a=>R(-a.n,a.d), sub=(a,b)=>add(a,neg(b));
const mul=(a,b)=>R(a.n*b.n,a.d*b.d);
const div=(a,b)=>{if(b.n<=0n)throw Error('positive divisor required');return R(a.n*b.d,a.d*b.n)};
const cmp=(a,b)=>a.n*b.d-b.n*a.d;
const I=x=>[x,x], plus=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])],
 minus=(a,b)=>[sub(a[0],b[1]),sub(a[1],b[0])];
const times=(a,b)=>{const q=[mul(a[0],b[0]),mul(a[0],b[1]),mul(a[1],b[0]),mul(a[1],b[1])];q.sort((x,y)=>cmp(x,y)<0n?-1:cmp(x,y)>0n?1:0);return [q[0],q[3]]};
const divide=(a,b)=>times(a,[div(R(1),b[1]),div(R(1),b[0])]);
const scale=(a,k)=>times(a,I(R(k)));
function powBounds(x,P,Q){
 const S=10n**12n,A=x.n**P*S**Q,B=x.d**P;
 let lo=0n,hi=S;
 while(hi-lo>1n){let m=(hi+lo)/2n;if(m**Q*B<=A)lo=m;else hi=m;}
 if(!(lo**Q*B<=A&&hi**Q*B>A))throw Error('bad enclosure');
 return [R(lo,S),R(hi,S)];
}
function evalBounds(P,x){
 const Q=1000n,p=I(R(P,Q)),X=I(x),q=powBounds(x,P,Q),q2=times(q,q);
 const G=minus(times(times(p,minus(I(R(1)),X)),plus(I(R(1)),scale(q,3))),scale(minus(I(R(1)),q2),2));
 // G'=-p+3p² q/x -3p(p+1)q +4p q²/x.
 const D=plus(minus(plus(scale(p,-1),scale(divide(times(times(p,p),q),X),3)),scale(times(times(p,plus(p,I(R(1)))),q),3)),scale(divide(times(p,q2),X),4));
 return {G,D};
}
const assert=(ok,label)=>{if(!ok)throw Error(label)};
const x=(k)=>R(k,1000000);
let a=evalBounds(2610n,x(493100));assert(cmp(a.G[1],R(0))<0n,'2.610 negative witness');
for(const [k,sign] of [[493516,-1],[493518,1],[757150,1],[757160,-1]]){
 const t=evalBounds(2611n,x(k));assert(sign<0?cmp(t.D[1],R(0))<0n:cmp(t.D[0],R(0))>0n,'derivative sign '+k);
}
a=evalBounds(2611n,x(493517));assert(cmp(a.G[0],R(1,10000))>0n,'midpoint G>0.0001');
const p=R(2611,1000),bound=add(add(p,mul(R(3),mul(p,p))),add(mul(R(3),mul(p,add(p,R(1)))),mul(R(4),p)));
assert(cmp(bound,R(64))<0n,'derivative absolute <64');
assert(cmp(R(1,10000),R(64,1000000))>0n,'positive local minimum');
console.log("Exact sign checks and global bounds PASS");

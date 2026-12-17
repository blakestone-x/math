// node check-guards.js
// Rational guard arithmetic for §5 only; no geometric step is replaced.
const Q=(a,b=1n)=>[a,b], add=([a,b],[c,d])=>[a*d+c*b,b*d],
 sub=([a,b],[c,d])=>[a*d-c*b,b*d], mul=([a,b],[c,d])=>[a*c,b*d],
 div=([a,b],[c,d])=>[a*d,b*c], gt=([a,b],[c,d])=>a*d>c*b;
const X=(n)=>Q(BigInt(n),1000n), one=Q(1n), sq=x=>mul(x,x);
for(const [a,b] of [[880,470],[650,750],[840,540],[950,310]])
 if(gt(add(sq(X(a)),sq(X(b))),one))throw Error("support vector");
if(!gt(mul(Q(4n),mul(X(230),X(94))),sq(X(290))))throw Error("two full projections");
if(!gt(sub(X(3450),X(2000)),mul(X(710),Q(2n))))throw Error("two full projections endpoint");
const left=sub(sub(X(840),div(X(950),Q(3n))),div(one,mul(Q(4n),X(556))));
if(!gt(left,Q(1n,15n)))throw Error("one full projection coefficient");
globalThis.console?.log("PASS: four support vectors and three strict guards");
"PASS";
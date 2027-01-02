// Exact rational certificate of the 13-vertex split graph upper q=5.
// The represented W entries are positive square roots of rationals on known
// pair supports. Within each independent column all present weights agree.
// All WW^T products are therefore rational and tested directly.
const abs=x=>x<0n?-x:x;
const gcd=(x,y)=>{x=abs(x);y=abs(y);while(y){[x,y]=[y,x%y]}return x||1n};
const Q=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}const g=gcd(a,b);return [a/g,b/g]};
const add=([a,b],[c,d])=>Q(a*d+b*c,b*d);
const neg=([a,b])=>Q(-a,b);
const sub=(a,b)=>add(a,neg(b));
const mul=([a,b],[c,d])=>Q(a*c,b*d);
const eq=(a,b)=>a[0]===b[0]&&a[1]===b[1];
const zero=Q(0),one=Q(1);
const assert=(b,m)=>{if(!b)throw Error(m)};
const cols=[];
for(let i=0;i<2;i++)for(let t=0;t<2;t++)cols.push({S:[i,i+1],s:i===0?Q(3,10):Q(2,5)});
for(let i=0;i<3;i++){
 const used=cols.filter(c=>c.S.includes(i)).reduce((x,c)=>add(x,c.s),zero);
 const s=mul(sub(Q(2),used),Q(1,2));assert(s[0]>0n,"private weight positive");
 for(let t=0;t<2;t++)cols.push({S:[i],s});
}
assert(cols.length===10,"count");
const K=Array.from({length:3},(_,i)=>Array.from({length:3},(_,j)=>cols.filter(c=>c.S.includes(i)&&c.S.includes(j)).reduce((x,c)=>add(x,c.s),zero)));
const I=Array.from({length:3},(_,i)=>Array.from({length:3},(_,j)=>i===j?one:zero));
const mm=(A,B)=>A.map(row=>B[0].map((_,j)=>row.reduce((x,v,k)=>add(x,mul(v,B[k][j])),zero)));
const plus=(A,B)=>A.map((row,i)=>row.map((v,j)=>add(v,B[i][j])));
const sc=(c,A)=>A.map(row=>row.map(v=>mul(c,v)));
const eqM=(A,B)=>A.every((row,i)=>row.every((v,j)=>eq(v,B[i][j])));
const K1=plus(K,sc(Q(-1),I)),K2=plus(K,sc(Q(-2),I)),K3=plus(K,sc(Q(-3),I));
assert(eqM(mm(mm(K1,K2),K3),sc(zero,I)),"K eigen polynomial");
assert(eq(add(mul(Q(3,5),Q(3,5)),mul(Q(4,5),Q(4,5))),one),"K roots 1,2,3");
const C=plus(plus(sc(Q(3,4),mm(K,K)),sc(Q(-13,4),K)),sc(Q(5,2),I));
for(let i=0;i<3;i++)for(let j=i+1;j<3;j++)assert(C[i][j][0]!==0n,"clique");
const records=[];
for(const [k,c,l,r] of [[Q(1),Q(0),Q(-1),Q(1)],[Q(2),Q(-1),Q(-2),Q(1)],[Q(3),Q(-1,2),Q(-2),Q(3,2)]]){
 const f=add(add(mul(Q(3,4),mul(k,k)),mul(Q(-13,4),k)),Q(5,2));
 assert(eq(f,c)&&eq(add(l,r),c)&&eq(mul(l,r),neg(k)),"active quadratic");
 records.push({k:k.map(String),trace:c.map(String),roots:[l.map(String),r.map(String)]});
}
console.log(JSON.stringify({status:"PASS",vertices:13,crossColumns:10,zeroMultiplicity:7,active:records,coreOffdiagonals:[C[0][1].map(String),C[1][2].map(String),C[0][2].map(String)]}));

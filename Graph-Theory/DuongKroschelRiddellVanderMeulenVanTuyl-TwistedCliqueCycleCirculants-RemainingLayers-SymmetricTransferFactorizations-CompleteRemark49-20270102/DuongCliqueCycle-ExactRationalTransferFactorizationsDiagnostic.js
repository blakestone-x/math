// Exact rational transfer identities; Node-compatible.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a}
function Q(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}if(b===0n)throw Error("zero denominator");const g=gcd(a,b);return[a/g,b/g]}
const z=Q(0),o=Q(1);
const add=(a,b)=>Q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const neg=a=>[-a[0],a[1]];
const sub=(a,b)=>add(a,neg(b));
const mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]);
const div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]);
const tr=A=>A[0].map((_,j)=>A.map(r=>r[j]));
const MM=(A,B)=>A.map(r=>B[0].map((_,j)=>r.reduce((v,x,i)=>add(v,mul(x,B[i][j])),z)));
const MA=(A,B)=>A.map((r,i)=>r.map((x,j)=>add(x,B[i][j])));
const MN=A=>A.map(r=>r.map(neg));
const MS=(A,B)=>MA(A,MN(B));
const SC=(a,A)=>A.map(r=>r.map(x=>mul(a,x)));
const Id=n=>Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?o:z));
const Zero=n=>Id(n).map(r=>r.map(()=>z));
const Eq=(A,B)=>A.length===B.length&&A.every((r,i)=>r.length===B[i].length&&r.every((x,j)=>x[0]===B[i][j][0]&&x[1]===B[i][j][1]));
const dense=A=>A.every((r,i)=>r.every((x,j)=>i===j||x[0]!==0n));
function assert(x,m){if(!x)throw Error(m)}
function transfer(D){let n=D.length,I=Id(n),Z=Zero(n);return [...D.map((r,i)=>r.concat(MN(I)[i])),...I.map((r,i)=>r.concat(Z[i]))]}
function diag(W){let n=W.length,Z=Zero(n);return [...W.map((r,i)=>r.concat(Z[i])),...Z.map((r,i)=>r.concat(W[i]))]}
function check(Ds,W){
 for(const D of Ds)assert(Eq(D,tr(D))&&dense(D),"not symmetric dense");
 let K=Id(2*W.length);for(const D of Ds)K=MM(K,transfer(D));
 assert(Eq(K,diag(W)),"wrong transfer product");
}
function four(W,A){const I=Id(W.length), b=MM(A,MS(I,W));return[A,b,MN(MM(tr(W),A)),MN(MM(tr(W),b))]}
let results=[];
for(let n=3;n<=8;n++){
 const I=Id(n),P=I.map((_,i)=>I[(i+n-1)%n].slice()),J=I.map(r=>r.map(()=>o));
 const den=(1n<<BigInt(n))-1n;
 const row=Array.from({length:n},(_,j)=>j===n-1?Q(-2n*((1n<<BigInt(n-2))-1n),den):Q(3n*(1n<<BigInt(j)),den));
 let A=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>row[(i+j)%n]));
 assert(Eq(MM(A,A),I)&&dense(A)&&dense(MS(A,MM(P,A))),"source Hankel");
 check(four(P,A),P);
 // five: choose beta and epsilon by exact rational small powers.
 let found=false;
 for(let k=2;k<20&&!found;k++){
  const beta=Q(1n,1n<<BigInt(k)),B0=MA(I,SC(beta,J)),
     B0i=MS(I,SC(div(beta,add(o,mul(Q(n),beta))),J));
  if(!dense(MM(B0i,MS(I,MM(P,A)))))continue;
  for(let l=2;l<20&&!found;l++){
   const eps=Q(1n,1n<<BigInt(l)),b=SC(eps,B0),bi=SC(div(o,eps),B0i);
   const e=MM(MS(I,MM(tr(P),b)),A),c=MM(bi,MS(I,MM(P,e))),a=MM(bi,MS(I,MM(P,A)));
   if(!dense(e)||!dense(c))continue;
   check([a,b,c,A,e],P);found=true;
  }
 }
 assert(found,"five not found");
 // six: two involutions.
 let B=A,C=MM(P,B);
 check([...Array(3).fill(MN(C)),...Array(3).fill(MN(B))],P);
 // seven: choose sign of B so + eigenspace rank≥2, project integer seeds.
 let plus=SC(Q(1,2),MA(I,B)),trace=plus.reduce((v,r,i)=>add(v,r[i]),z);
 if(trace[0]<2n*trace[1]){B=MN(B);plus=SC(Q(1,2),MA(I,B));C=MM(P,B)}
 let ok=false;
 for(let seed=2;seed<30&&!ok;seed++){
  const v=MM(plus,Array.from({length:n},(_,i)=>[Q(BigInt(seed)**BigInt(i))]));
  if(v.some(r=>r[0][0]===0n))continue;
  const norm=MM(tr(v),v)[0][0];
  const A1=MS(I,SC(div(Q(2),norm),MM(v,tr(v))));
  if(!dense(A1)||!dense(MM(B,A1)))continue;
  check([...Array(3).fill(MN(C)),...four(B,A1)],P);ok=true;
 }
 assert(ok,"seven not found");
 // identity length four, can insert at any point.
 const x=Array.from({length:n},()=>[o]),y=Array.from({length:n},(_,i)=>[Q(i===n-1?-(n-1):1)]);
 const a=MM(x,tr(x)),b=MM(y,tr(y));check([a,b,MN(a),MN(b)],I);
 results.push({n,checked:[4,5,6,7,"identity4"]});
}
console.log(JSON.stringify({status:"PASS",results}));

// Exact finite diagnostics for the reflection/line-defect and repair lemmas.
// Not an enumeration of the global extremal problem.
"use strict";
const assert=(x,m)=>{if(!x)throw Error(m)};
function field(n){
 const N=3**n, digits=Array.from({length:N},(_,x)=>Array.from({length:n},(_,i)=>Math.floor(x/3**i)%3));
 const neg=new Int32Array(N), add=Array.from({length:N},()=>new Int32Array(N));
 for(let a=0;a<N;a++){neg[a]=digits[a].reduce((s,d,i)=>s+((3-d)%3)*3**i,0);for(let b=0;b<N;b++)add[a][b]=digits[a].reduce((s,d,i)=>s+((d+digits[b][i])%3)*3**i,0);}
 return {N,neg,add,sub:(a,b)=>add[a][neg[b]],third:(a,b)=>neg[add[a][b]]};
}
let tests=0,pairChecks=0,stable=0,closureChecks=0,defectChecks=0,repairChecks=0,axisChecks=0,noMajorityChecks=0,dominantRepairChecks=0;
function inspect(F,A,M=null){
 tests++;const S=new Set(A),m=A.length;assert(S.size===m,"distinct");if(!m)return;
 let delta=0,lines=0;const B=[];
 for(const a of A){let d=0;for(const b of A){const z=F.third(a,b);pairChecks++;if(!S.has(z))d++;else if(a<b&&b<z)lines++;}
 delta+=d;if(12*d<=m)B.push(a);
 }
 assert(delta===m*m-m-6*lines,"defect count");defectChecks++;
 if(63*delta>m*m)return;
 stable++;
 assert(21*B.length>=17*m,"good set");
 const D=new Set();for(const a of B)for(const b of B)D.add(F.sub(a,b));
 assert(5*D.size<=6*m&&2*D.size<3*B.length,"small difference");
 for(const x of D)for(const y of D){assert(D.has(F.add[x][y]),"subgroup");closureChecks++;}
 const H=new Set([...D].map(x=>F.add[x][B[0]]));
 const inside=A.filter(x=>H.has(x)),out=A.filter(x=>!H.has(x)),holes=[...H].filter(x=>!S.has(x));
 assert(21*inside.length>=17*m&&44*m*(out.length+holes.length)<=105*delta,"stability");
 if(M!==null){
  assert(H.size===M,"power identification");
  if(out.length&&holes.length){
    const T=new Set(A);T.delete(out[0]);T.add(holes[0]);let L2=0;
    for(const a of T)for(const b of T){const z=F.third(a,b);if(a<b&&b<z&&T.has(z))L2++;}
    assert(L2>lines,"strict hole repair");repairChecks++;
  }
 }
}
let seed=23559;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function sample(N,k){const a=Array.from({length:N},(_,i)=>i);for(let i=0;i<k;i++){const j=i+rnd(N-i);[a[i],a[j]]=[a[j],a[i]];}return a.slice(0,k);}
const F2=field(2);for(let s=0;s<512;s++)inspect(F2,Array.from({length:9},(_,i)=>i).filter(i=>s>>i&1));
const F3=field(3);for(let k=0;k<1000;k++)inspect(F3,sample(27,1+rnd(27)));
for(const d of [3,4,5]){
 const F=field(d+1),M=3**d;
 if(d===5){const core=Array.from({length:M},(_,i)=>i).slice(1);inspect(F,core.concat(M),M);}
 for(let k=0;k<100;k++){
   const h=k%2===0?rnd(Math.floor(M/64)+1):-rnd(Math.floor(M/128)+1),r=rnd(4),m=M-h;
   const ractual=Math.min(r,m);const a=m-ractual;if(a<0||a>M)continue;
   const A=sample(M,a).concat(sample(2*M,ractual).map(x=>M+x));
   inspect(F,A,M);
 }
}
// Test the final quotient-direction argument on arbitrary H-full sets;
// h may be larger than the theorem band, to exercise each repair case.
const F5=field(5),M=27;
function count(F,A){const S=new Set(A);let L=0;for(const a of A)for(const b of A){const z=F.third(a,b);if(a<b&&b<z&&S.has(z))L++;}return L;}
for(let k=0;k<400;k++){
 let h=2+rnd(16),R=[];
 if(k%2===0)R=sample(F5.N-M,h).map(x=>x+M);
 else {
   const b=Math.floor(h/2)+1+ rnd(Math.ceil(h/2));const t=Math.min(b,h);
   R=sample(2*M,t).map(x=>x+M).concat(sample(F5.N-3*M,h-t).map(x=>x+3*M));
 }
 const A=Array.from({length:M},(_,i)=>i).concat(R);
 const L=count(F5,A),LH=M*(M-1)/6;
 const qF=field(2),classes=new Map();
 for(const x of R){const q=Math.floor(x/M),id=Math.min(q,qF.neg[q]);let z=classes.get(id);if(!z){z=[[],[]];classes.set(id,z);}z[q===id?0:1].push(x);}
 const sizes=[...classes.values()].map(z=>z[0].length+z[1].length);
 const sumAB=[...classes.values()].reduce((s,z)=>s+z[0].length*z[1].length,0);
 assert(6*(L-LH)<=h*h-h+4*sumAB,"axis bound");axisChecks++;
 const max=Math.max(...sizes);
 if(2*max<=h){assert(L-LH<Math.floor(h*h/4),"no majority strict");noMajorityChecks++;}
 else if(max<h){
   const [id,z]=[...classes.entries()].find(([id,z])=>z[0].length+z[1].length===max);
   const r=h-max,t=Math.floor(r/2),u=z[0].length,v=z[1].length;
   const plus=u<=v?r-t:t,minus=r-plus;
   const avail=(q,z)=>Array.from({length:M},(_,j)=>q*M+j).filter(x=>!z.includes(x));
   const P=Array.from({length:M},(_,i)=>i).concat(z[0],z[1],avail(id,z[0]).slice(0,plus),avail(qF.neg[id],z[1]).slice(0,minus));
   assert(P.length===A.length&&count(F5,P)>L,"dominant axis repair");dominantRepairChecks++;
 }
}
console.log(JSON.stringify({tests,pairChecks,stable,closureChecks,defectChecks,repairChecks,axisChecks,noMajorityChecks,dominantRepairChecks,status:"PASS"}));

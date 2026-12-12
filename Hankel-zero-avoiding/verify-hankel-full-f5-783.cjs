"use strict";
// node verify-hankel-full-f5-783.cjs
function check(b,m){if(!b)throw Error(m);}
function field(p,q){
 const digits=x=>{const d=[];for(let z=q;z>1;z/=p){d.push(x%p);x=Math.floor(x/p);}return d;};
 const mod=x=>(x%p+p)%p;
 const encode=d=>d.reduceRight((u,x)=>p*u+mod(x),0);
 const S=Array.from({length:q},(_,a)=>Array.from({length:q},(_,b)=>encode(digits(a).map((c,i)=>c-digits(b)[i]))));
 const M=Array.from({length:q},(_,a)=>Array.from({length:q},(_,b)=>{
  const u=digits(a),v=digits(b),n=u.length,w=Array(2*n-1).fill(0);
  for(let i=0;i<n;i++)for(let j=0;j<n;j++)w[i+j]+=u[i]*v[j];
  // x^3=x+1 in F8; x^2=-1 in F9; x^2=x+1 in F4.
  if(q===8){for(let j=4;j>=3;j--){w[j-2]+=w[j];w[j-3]+=w[j];}}
  if(q===9)w[0]-=w[2];
  if(q===4){w[0]+=w[2];w[1]+=w[2];}
  return encode(w.slice(0,n));
 }));
 const inv=M.map(r=>r.indexOf(1));
 for(let a=1;a<q;a++)check(inv[a]>0&&M[inv[a]][a]===1,"field inverses");
 for(let a=0;a<q;a++)for(let b=0;b<q;b++)for(let c=0;c<q;c++){
  check(M[M[a][b]][c]===M[a][M[b][c]],"associativity");
  check(M[a][S[b][c]]===S[M[a][b]][M[a][c]],"distributivity");
 }
 return {p,q,S,M,inv};
}
function classes(F){
 const {q,M}=F, classes=[], seen=new Set();
 for(let a=1;a<q;a++)for(let b=a+1;b<q;b++)for(let c=b+1;c<q;c++){
  const A=[a,b,c], key=A.join(",");
  if(seen.has(key))continue;
  const orbit=new Set();
  for(let t=1;t<q;t++)orbit.add(A.map(x=>M[t][x]).sort((a,b)=>a-b).join(","));
  for(const k of orbit){check(!seen.has(k),"duplicate orbit");seen.add(k);}
  classes.push({A,orbit:[...orbit]});
 }
 check(seen.size===(q-1)*(q-2)*(q-3)/6,"nonzero triples not covered");
 return classes;
}
function scan(F,A,method){
 const {S,M,inv}=F;
 const D=64,L=32, limit=3000000;
 const E=Array.from({length:D},()=>new Uint8Array(L+1).fill(1));
 const counts=new Uint32Array(D+1),w=new Uint8Array(D),G=new Uint8Array(L*L),cache=new Map();
 let seen=0,ncalls=0,max=0,example="",last=[];
 const tests=(end,n)=>{
  const start=end-2*n+2, len=2*n-1;
  let key=1;
  if(len<=13){
   for(let i=start;i<=end;i++)key=(key<<4)+w[i];
   // Use arithmetic rather than retaining the truncated bit shifts for keys above 7 digits.
   if(len>7){key=1;for(let i=start;i<=end;i++)key=key*16+w[i];}
   if(cache.has(key))return cache.get(key);
  }
  ncalls++;
  for(let i=0;i<n;i++)for(let j=0;j<n;j++)G[i*n+j]=w[start+i+j];
  let good=true;
  for(let j=0;j<n;j++){
   let a=j;while(a<n&&G[a*n+j]===0)a++;
   if(a===n){good=false;break;}
   if(a!==j)for(let k=j;k<n;k++)[G[a*n+k],G[j*n+k]]=[G[j*n+k],G[a*n+k]];
   const divisor=inv[G[j*n+j]];
   for(let i=j+1;i<n;i++)if(G[i*n+j]){
    const u=M[G[i*n+j]][divisor], row=M[u];
    for(let k=j+1;k<n;k++)G[i*n+k]=S[G[i*n+k]][row[G[j*n+k]]];
   }
  }
  if(len<=13)cache.set(key,good);
  return good;
 };
 function rec(t){
  check(t<D&&++seen<=limit,"resource guard reached; no exclusion claimed");
  counts[t]++;
  if(t>max){max=t;example=Array.from(w.slice(0,t)).join("");last=[];}
  if(t===max)last.push(Array.from(w.slice(0,t)).join(""));
  const nmax=(t+2)>>1,E0=E[t],a=E[t-2],b=E[t-1];
  for(const c of A){
   w[t]=c;let n=2;
   if(method==="condense"){
    E0[1]=c;
    for(;n<=nmax;n++){
     const d=S[M[a[n-1]][E0[n-1]]][M[b[n-1]][b[n-1]]];
     if(!d)break;
     E0[n]=M[d][inv[a[n-2]]];
    }
   }else{
    for(;n<=nmax;n++)if(!tests(t,n))break;
   }
   if(n>nmax)rec(t+1);
  }
 }
 rec(0);
 return {counts:Array.from(counts.slice(0,max+1)),max,longest:counts[max],total:seen-1,example,ncalls,last};
}

const expected=[
 [5,[1,2,3,4],22,32,40036],
 [7,[1,2,3,4],36,1,467004],
 [7,[1,2,3,5],33,2,2084116],
 [7,[2,3,4,5],34,4,1912976]
];
const covered=new Set();

for(const [p,A,max,longest,total] of expected){
 const F=field(p,p);
 if(p===7){
   const orbit=new Set();for(let a=1;a<7;a++)orbit.add(A.map(x=>F.M[a][x]).sort((a,b)=>a-b).join(","));
   for(const o of orbit){check(!covered.has(o),"overlapping F7 orbits");covered.add(o);}
   console.log("F7 scaling class "+A.join(",")+" size "+orbit.size);
 }
 const a=scan(F,A,"condense"),b=scan(F,A,"direct");
 check(JSON.stringify(a.counts)===JSON.stringify(b.counts)&&JSON.stringify(a.last)===JSON.stringify(b.last),"independent replays disagree");
 check(a.max===max&&a.longest===longest&&a.total===total,"unexpected cutoff");
 console.log("F"+p+" "+A.join(",")+" max "+a.max+" longest "+a.longest+" nonempty "+a.total+" direct "+b.ncalls+" example "+a.example);
 console.log(a.counts.join(" ")+" 0");
 if(p===5){
  const orbit=new Set();
  for(const w of [a.example,[...a.example].reverse().join("")])for(const u of A)for(const v of A){
   let k=u;orbit.add([...w].map(x=>{const r=F.M[k][+x];k=F.M[k][v];return r;}).join(""));
  }
  check(orbit.size===32&&JSON.stringify([...orbit].sort())===JSON.stringify(a.last),"F5 extremal symmetry");
 }
}
check(covered.size===15,"incomplete F7 scaling coverage");
"use strict";
function census(max=187, first=17){
 let results=[],total=0;
 const gcd=(a,b)=>{while(b){const t=a%b;a=b;b=t;}return a;};
 for(let n=first;n<=max;n++){
 const dd=Array.from({length:n},(_,i)=>Math.min(i,n-i)),
       gm=dd.map(d=>gcd(d,n)), g0=Array.from({length:n},(_,i)=>gcd(i,n));
 const units=Array.from({length:n},(_,i)=>i).filter(i=>g0[i]===1);
 const ds=units.filter(i=>i>0); // includes every possible dilation, not a symmetry of the ambient metric.
 const mids=Array.from({length:n},()=>[]);
 for(let x=0;x<n;x++)mids[2*x%n].push(x);
 const shapeMap=new Map(), affine=new Map(), rank0Map=new Map();
 let leaves=0, canonical=0, nodes=0;
 function key(A){return A.join(",");}
 function minShape(A,mults){
   let best=null;
   for(const u of mults){
    const B=A.map(x=>x*u%n);
    for(const w of B){
      const C=B.map(x=>(x+n-w)%n).sort((a,b)=>a-b);
      if(!best){best=C;continue;}
      for(let i=0;i<C.length;i++)if(C[i]!==best[i]){if(C[i]<best[i])best=C;break;}
    }
   }
   return best;
 }
 function fullRank(A) {
   // Modulo 251 detects rank 7 over Q because all full minors have |det|≤187.
   const p=251, reps=Array.from({length:n},()=>null), basis=Array(7).fill(null);
   const inv=Array(p).fill(0);inv[1]=1;for(let z=2;z<p;z++)inv[z]=(p-Math.floor(p/z)*inv[p%z]%p)%p;
   let rank=0;
   for(let i=0;i<8;i++)for(let j=0;j<8;j++)if(i!==j){
    const d=(A[i]+n-A[j])%n;
    if(!reps[d]){reps[d]=[i,j];continue;}
    const [k,l]=reps[d],v=Array(7).fill(0);
    if(i)v[i-1]++;if(j)v[j-1]--;if(k)v[k-1]--;if(l)v[l-1]++;
    for(let m=0;m<7;m++)v[m]=(v[m]+p)%p;
    for(let m=0;m<7;m++)if(v[m]){
     const h=basis[m], a=v[m];
     if(!h){for(let z=m;z<7;z++)v[z]=v[z]*inv[a]%p;basis[m]=v;if(++rank===7)return true;break;}
     for(let z=m;z<7;z++)v[z]=(v[z]+p*p-a*h[z])%p;
    }
   }
   return false;
 }
 const A=[],supp=[],used=new Uint8Array(n),present=new Uint8Array(n),
       stamp=Array.from({length:8},()=>new Int32Array(n));
 let tick=0;
 function leaf(){
   leaves++;
   let g=n;for(const v of A)g=gcd(g,v);if(g!==1)return;
   const di=minShape(A,[1,n-1]), id=key(di);
   if(shapeMap.has(id))return;
   // Filling the full dilation orbit means testing each such orbit only once.
   const af=minShape(di,units), id2=key(af);
   if(affine.has(id2))throw Error("already covered affine orbit");
   const rank=fullRank(af);affine.set(id2,{A:af,rank});canonical++;
   for(const u of units){
    const E=minShape(af.map(x=>x*u%n),[1,n-1]),k=key(E);shapeMap.set(k,E);
    if(rank)rank0Map.set(k,E);
   }
 }
 function visit(lo,div){
   nodes++;
   if(A.length===8){if(supp.length===8)leaf();return;}
   if(lo>=n)return;
   const nd=supp.length, k=A.length;
   function attempt(x){
    if(x<lo||used[x])return;
    let ok=true;
    for(let i=0;i<k;i++){
     const d=dd[Math.abs(A[i]-x)];
     if(2*d===n||gm[d]<div){ok=false;break;}
     if(!present[d]){
      if(supp.length===8){ok=false;break;}
      present[d]=1;supp.push(d);
     }
    }
    if(ok){A.push(x);used[x]=1;visit(x+1,div);used[x]=0;A.pop();}
    while(supp.length>nd)present[supp.pop()]=0;
   }
   if(k<=8-nd){for(let x=lo;x<n;x++)attempt(x);}
   else{
    const mark=stamp[k], seq=[], id=++tick;
    function offer(x){if(x>=lo&&!used[x]&&mark[x]!==id){mark[x]=id;seq.push(x);}}
    const ell=9-nd;
    for(let i=0;i<ell;i++)for(const d of supp){const y=A[i];offer((y+d)%n);offer((y+n-d)%n);}
    for(let i=0;i<ell;i++)for(let j=i+1;j<ell;j++)for(const x of mids[(A[i]+A[j])%n])offer(x);
    for(const x of seq)attempt(x);
   }
 }
 for(let div=1;div<n/2;div++)if(n%div===0){
  A.push(0,div);supp.push(div);used[0]=used[div]=present[div]=1;
  visit(1,div);
  A.length=supp.length=0;used[0]=used[div]=present[div]=0;
 }
 if(affine.size||leaves){results.push({n,nodes,leaves,affine:[...affine.values()],rank0:[...rank0Map.values()],all:shapeMap.size});}
 total+=nodes;
 }
 return {results,total};
}
function directCrosscheck(census){
 const rows=[];
 for(let n=17;n<=22;n++){
 const shapes=new Set(), g=(a,b)=>{while(b){const t=a%b;a=b;b=t;}return a;};
 function verify(A){
  let d=n;for(const x of A)d=g(d,x);if(d!==1)return;
  const S=new Set();
  for(let i=0;i<8;i++)for(let j=i+1;j<8;j++){
   let d=A[j]-A[i];d=Math.min(d,n-d);if(2*d===n)return;S.add(d);if(S.size>8)return;
  }
  if(S.size!==8)return;
  let best=null;
  for(const sign of [1,-1])for(const first of A){
   const C=A.map(x=>(n+sign*(x-first))%n).sort((x,y)=>x-y).join(",");
   if(best===null||best>C)best=C;
  }
  shapes.add(best);
 }
 function go(A,i){if(A.length===8){verify(A);return;}for(let j=i;j<=n-(8-A.length);j++)go(A.concat(j),j+1);}
 go([0],1);
 function exactFull(A){
   const reps=Array(n).fill(null),basis=Array(7).fill(null);
   const gcd=(x,y)=>{x=x<0n?-x:x;y=y<0n?-y:y;while(y){const t=x%y;x=y;y=t;}return x;};
   let r=0;
   for(let i=0;i<8;i++)for(let j=0;j<8;j++)if(i!==j){
    const d=(A[i]+n-A[j])%n;if(!reps[d]){reps[d]=[i,j];continue;}
    const [k,l]=reps[d];let v=Array(7).fill(0n);if(i)v[i-1]++;if(j)v[j-1]--;if(k)v[k-1]--;if(l)v[l-1]++;
    for(let t=0;t<7;t++)if(v[t]){
     const b=basis[t];if(!b){basis[t]=v;if(++r===7)return true;break;}
     const p=b[t],q=v[t];v=v.map((a,i)=>p*a-q*b[i]);const f=v.reduce((s,u)=>gcd(s,u),0n);if(f>1n)v=v.map(a=>a/f);
    }
   }
   return false;
 }
 const r0=[...shapes].filter(k=>exactFull(k.split(",").map(Number))).length;
 const table=census.results.find(x=>x.n===n);
 if(shapes.size!==table.all||r0!==table.rank0.length)throw Error([n,shapes.size,r0,table.all,table.rank0.length]);
 rows.push([n,shapes.size,r0]);
 }
 return rows;
}
function geometry(census, lows=0, highs=100000){
 function nextPrime(n,from=100001){
  let p=Math.ceil((from-1)/n)*n+1;
  for(;p<1000000;p+=n){let yes=p>2;if(p%2===0)yes=false;for(let d=3;yes&&d*d<=p;d+=2)if(p%d===0)yes=false;if(yes)return p;}
  throw Error("no compatible prime");
 }
 function factors(n){const a=[];for(let p=2;p*p<=n;p++)if(n%p===0){a.push(p);while(n%p===0)n/=p;}if(n>1)a.push(n);return a;}
 function roots(n,p){
  function power(x,m){let y=1;for(;m;m>>=1){if(m&1)y=y*x%p;x=x*x%p;}return y;}
  const fs=factors(n);
  for(let g=2;g<p;g++){const z=power(g,(p-1)/n);if(fs.every(q=>power(z,n/q)!==1)){
    const R=[1];for(let i=1;i<n;i++)R.push(R.at(-1)*z%p);return R;
  }}
  throw Error("no root");
 }
 const cache=new Map();
 function cyclo(n){
   function polyDiv(A,B){
    const C=Array(A.length-B.length+1).fill(0n);A=A.slice();
    for(let d=A.length-1;d>=B.length-1;d--){const x=A[d],i=d-B.length+1;C[i]=x;for(let j=0;j<B.length;j++)A[i+j]-=x*B[j];}
    if(!A.every(x=>x===0n))throw Error("nonexact division");return C;
   }
   if(cache.has(n))return cache.get(n);
   let A=Array(n+1).fill(0n);A[0]=-1n;A[n]=1n;
   for(let d=1;d<n;d++)if(n%d===0)A=polyDiv(A,cyclo(d));
   cache.set(n,A);return A;
 }
 function exactField(n){
  const F=cyclo(n),m=F.length-1, one=Array(m).fill(0n);one[0]=1n;
  const add=(A,B)=>A.map((x,i)=>x+B[i]), sub=(A,B)=>A.map((x,i)=>x-B[i]),zero=A=>A.every(x=>x===0n),eq=(A,B)=>zero(sub(A,B));
  function reduce(A){A=A.slice();for(let i=A.length-1;i>=m;i--){const x=A[i];if(x)for(let d=0;d<=m;d++)A[i-m+d]-=x*F[d];}
   while(A.length<m)A.push(0n);return A.slice(0,m);}
  function mul(A,B){const C=Array(2*m-1).fill(0n);for(let i=0;i<m;i++)if(A[i])for(let j=0;j<m;j++)if(B[j])C[i+j]+=A[i]*B[j];return reduce(C);}
  const z=Array.from({length:n},(_,i)=>{const X=Array(i+1).fill(0n);X[i]=1n;return reduce(X);});
  return {one,add,sub,zero,eq,mul,z};
 }
 const out=[];let index=0, totalMod=0,totalExact=0,totalOff=0,maxOff=0;
 for(const row of census.results){
  if(!row.rank0.length)continue;
  const n=row.n,p=nextPrime(n),root=roots(n,p),mm=x=>(x%p+p)%p;
  const {one,add,sub,zero,eq,mul,z}=exactField(n);
  const rank0=row.rank0, tab={n,p,total:0,mod:0,exact:0,off:0,max:0,offRecords:[],hist:{}};
  for(const A of rank0){
   if(index>=highs)return {out:out.concat([tab]),index,totalMod,totalExact,totalOff,maxOff};
   if(index++<lows)continue;
   const vals=[...new Set(A.flatMap(a=>A.filter(b=>a!==b).map(b=>Math.min(Math.abs(a-b),n-Math.abs(a-b)))))].sort((a,b)=>a-b);
   if(vals.length!==8)throw Error("bad palette");
   const md=vals.map(d=>mm(2-root[d]-root[n-d]));
   const P=root[A[1]],Q=root[A[2]],Pri=root[n-A[1]],Qri=root[n-A[2]];
   const a=mm(1-Pri),b=mm(1-P),c=mm(1-Qri),d=mm(1-Q),det=mm(a*d-b*c);
   if(!det)throw Error("singular modular triple");
   const Md=new Set(md.map(x=>mm(x*det)));
   const approx=[];
   for(let i=0;i<8;i++)for(let j=0;j<8;j++)for(let k=0;k<8;k++){
      const x=md[j]-md[i],y=md[k]-md[i],u=mm(x*d-b*y),v=mm(a*y-x*c),T=mm((md[i]-1)*det+u+v);
      if(mm(u*v-T*det)!==0)continue;
      if(!A.slice(3).every(t=>Md.has(mm(det+T-root[(n-t)%n]*u-root[t]*v))))continue;
      approx.push([i,j,k]);
   }
   totalMod+=approx.length;tab.mod+=approx.length;
   const aE=sub(one,z[n-A[1]]),bE=sub(one,z[A[1]]),cE=sub(one,z[n-A[2]]),dE=sub(one,z[A[2]]);
   const detE=sub(mul(aE,dE),mul(bE,cE));
   if(zero(detE))throw Error("singular exact triple");
   const two=add(one,one), DE=vals.map(t=>sub(sub(two,z[t]),z[n-t])), MdE=DE.map(t=>mul(t,detE));
   const off=[];
   for(const [i,j,k] of approx){
      const x=sub(DE[j],DE[i]),y=sub(DE[k],DE[i]),u=sub(mul(x,dE),mul(bE,y)),v=sub(mul(aE,y),mul(x,cE));
      const T=add(add(mul(sub(DE[i],one),detE),u),v);
      if(!eq(mul(u,v),mul(T,detE)))continue;
      if(!A.slice(3).every(t=>{const r=sub(sub(add(detE,T),mul(z[(n-t)%n],u)),mul(z[t],v));return MdE.some(ds=>eq(r,ds));}))continue;
      totalExact++; tab.exact++;
      if(!eq(T,detE)){if(!zero(u)||!zero(v))throw Error('noncentral off-circle point');off.push([i,j,k]);}
   }
   totalOff+=off.length;tab.off+=off.length;maxOff=Math.max(maxOff,off.length);tab.max=Math.max(tab.max,off.length);
   tab.hist[off.length]=(tab.hist[off.length]||0)+1;tab.total++;
   if(off.length)tab.offRecords.push({A,vals,off});
  }
  out.push(tab);
 }
 return {out,index,totalMod,totalExact,totalOff,maxOff};
}
// Default: exact proof plus independent short crosscheck. --periodic also checks n=17 geometry.
const censusResult=census(187);
const reduced=censusResult.results.filter(r=>r.rank0.length);
const counts=reduced.map(r=>[r.n,r.affine.filter(x=>x.rank).length,r.rank0.length]);
if(censusResult.total!==9226770||censusResult.results.length!==171||JSON.stringify(counts)!==JSON.stringify([[17,89,702],[18,18,52],[19,3,27],[20,2,4]]))throw Error(JSON.stringify({nodes:censusResult.total,counts}));
console.log("census",censusResult.total,censusResult.results.length);
for(const r of censusResult.results)console.log("order",r.n,r.nodes,r.leaves,r.affine.length,r.all,r.affine.filter(x=>x.rank).length,r.rank0.length);
for(const a of directCrosscheck(censusResult))console.log("direct",...a);
const periodic=typeof process!=="undefined"&&process.argv.includes("--periodic");
const x=geometry({results:reduced.filter(r=>periodic||r.n!==17)});
const got=x.out.map(r=>[r.n,r.total,r.mod,r.exact,r.off,r.max]);
const wanted=[[18,52,156,156,52,1],[19,27,0,0,0,0],[20,4,0,0,0,0]];
if(periodic)wanted.unshift([17,702,6318,6318,0,0]);
if(JSON.stringify(got)!==JSON.stringify(wanted))throw Error(JSON.stringify(got));
for(const a of got)console.log("geometry",...a);
if(typeof process!=="undefined"&&process.argv.includes("--classes"))
 for(const r of reduced)if(periodic||r.n!==17)for(const A of r.rank0)console.log("class",r.n,A.join(","));

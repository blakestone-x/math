// Exact exhaustive labeled subcubic sphere embeddings: Node.js.
const assert=(x,m)=>{if(!x)throw Error(m)};
let graphs=0,embeddings=0,accepted=0;
function pc(x){let n=0;while(x){n+=x&1;x>>=1}return n;}
for(let n=3;n<=6;n++){
 const universe=[];for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)universe.push([u,v]);
 for(let bits=0;bits<1<<universe.length;bits++){
  const E=universe.filter((_,i)=>bits>>i&1),m=E.length;
  if(m<n-1||2*m>3*n)continue;
  const D=Array.from({length:n},()=>[]);
  E.forEach(([u,v],i)=>{D[u].push(2*i);D[v].push(2*i+1)});
  if(D.some(a=>a.length>3||a.length===0))continue;
  const tail=d=>E[d>>1][d&1],head=d=>tail(d^1);
  function connected(excluded){
   let seen=1,queue=[0];
   for(let k=0;k<queue.length;k++)for(let d of D[queue[k]]){
    if(excluded>>(d>>1)&1)continue;let v=head(d);
    if(!(seen>>v&1)){seen|=1<<v;queue.push(v)}
   }
   return seen===(1<<n)-1;
  }
  if(!connected(0))continue;graphs++;
  const truth=new Set();
  for(let s=0;s<1<<m;s++){
   if(pc(s)<3)continue;
   const ds=Array(n).fill(0);
   E.forEach(([u,v],i)=>{if(s>>i&1){ds[u]++;ds[v]++}});
   if(ds.some(x=>x!==0&&x!==2))continue;
   let u=ds.findIndex(x=>x===2),seen=1<<u,q=[u];
   for(let k=0;k<q.length;k++)for(let d of D[q[k]])if(s>>(d>>1)&1){let v=head(d);if(!(seen>>v&1)){seen|=1<<v;q.push(v)}}
   if(q.length!==pc(s))continue;
   if(connected(s))truth.add(s);
  }
  const trivalent=D.map((a,v)=>a.length===3?v:-1).filter(v=>v>=0);
  for(let r=0;r<1<<trivalent.length;r++){
   const rot=D.map(a=>a.slice());
   trivalent.forEach((v,i)=>{if(r>>i&1)[rot[v][1],rot[v][2]]=[rot[v][2],rot[v][1]]});
   const F=Array(2*m).fill(-1),walks=[];
   for(let d=0;d<2*m;d++)if(F[d]<0){
    let p=d,w=[];do{assert(F[p]<0,"dart orbit");F[p]=walks.length;w.push(p);let a=rot[head(p)];p=a[(a.indexOf(p^1)+1)%a.length]}while(p!==d);walks.push(w);
   }
   if(n-m+walks.length!==2)continue;embeddings++;
   const actual=new Set();
   walks.forEach((w,f)=>{
    if(w.length<3)return;const verts=new Set(w.map(tail)),opps=new Set(w.map(d=>F[d^1]));
    if(verts.size!==w.length||opps.size!==w.length||opps.has(f))return;
    let s=0;w.forEach(d=>s|=1<<(d>>1));assert(!actual.has(s),"duplicate");actual.add(s);accepted++;
   });
   assert(actual.size===truth.size&&[...actual].every(s=>truth.has(s)),"mismatch n="+n+" bits="+bits+" rot="+r);
  }
 }
}
console.log(JSON.stringify({status:"PASS",connectedSubcubicGraphs:graphs,sphereRotationSystems:embeddings,acceptedCycleOccurrences:accepted}));
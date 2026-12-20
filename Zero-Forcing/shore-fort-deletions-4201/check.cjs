'use strict';
const assert=require('node:assert/strict');
let seed=17243;
const int=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return (seed>>>8)%n;};
const pc=x=>{let s=0;while(x){x&=x-1;s++;}return s;};
let templates=0,fortChecks=0,cutProfiles=0;
for(let t=0;t<700;t++){
 const b=3+int(7),a=b+int(5),n=a+b,g=Array.from({length:n},()=>new Set());
 const add=(u,v)=>{g[u].add(v);g[v].add(u);};
 for(let u=0;u<a;u++){
  while(g[u].size<3)add(u,a+int(b));
  for(let j=0;j<b;j++)if(int(5)===0)add(u,a+j);
 }
 for(let i=0;i<b;i++)for(let j=i+1;j<b;j++)if(int(5)===0)add(a+i,a+j);
 const d=Array.from({length:b},(_,i)=>[...g[a+i]].filter(j=>j>=a).length),e=Array(b).fill(0);
 const S=d.reduce((p,v,i)=>p|((v!==1?1:0)<<i),0);
 const clash=(i,j)=>{if((S>>i&1)&&(S>>j&1)){e[i]|=1<<j;e[j]|=1<<i;E++;}};
 const raw=(ns,k)=>ns.map(i=>i-a).sort((i,j)=>(d[i]!==1)-(d[j]!==1)).slice(0,k);
 let E=0,max=0;
 for(let u=0;u<a;u++){const q=raw([...g[u]],3);for(let i=0;i<3;i++)for(let j=i+1;j<3;j++)clash(q[i],q[j]);}
 for(let i=0;i<b;i++)if(d[i]>=2)for(const j of raw([...g[a+i]].filter(x=>x>=a),2))clash(i,j);
 assert(e.reduce((p,z)=>p+pc(z),0)<=2*E);
 for(let R=S;;R=(R-1)&S){
  if(!e.some((z,i)=>(R>>i&1)&&(z&R))){
   const F=((1<<b)-1)^R;max=Math.max(max,pc(R));
   if(F){
    for(let u=0;u<n;u++)if(u<a||!(F>>(u-a)&1)){
     let w=0;for(const v of g[u])if(v>=a&&(F>>(v-a)&1))w++;
     assert(w!==1);
    }
    fortChecks++;
   }
  }
  if(!R)break;
 }
 assert(max*(pc(S)+2*E)>=pc(S)**2);
 templates++;
}
for(let h=6;h<=100;h+=2){
 for(let x=0;x<=h;x++)for(let y=0;y<=h-x;y++){
  if(x+y>0)assert(h*(x+y)-2*x*y>x+y);
  cutProfiles++;
 }
 const n=10*h+1;
 assert(5000*h>468*n);assert(4000*h<400*n);assert(4000*h<410*n);
 assert(1000*h>58*n);assert(1000*h<136*n);
}
assert.equal((500n-136n)**2n-(500n-468n)*(3856n+3n*500n-9n*136n),272n);
assert(-4*468+7*136-2452<0);assert(7*500+2*136-4212<0);
console.log({templates,fortChecks,cutProfiles});
let blockTemplates=0,blockForts=0,dirtyTotal=0,twoPairCases=0;
for(let z=0;z<700;z++){
 const b=4+int(8),a=b+int(4),n=a+b,g=Array.from({length:n},()=>new Set());
 const add=(u,v)=>{g[u].add(v);g[v].add(u);};
 if(z%2)for(let i=0;i<b;i++)for(let j=i+1;j<b;j++){if(int(9)===0)add(a+i,a+j);}
 else for(let i=0;i+1<b;i+=2){if(int(4)!==0)add(a+i,a+i+1);}
 for(let u=0;u<a;u++){
  while(g[u].size<3)add(u,a+int(b));
  for(let j=0;j<b;j++)if(int(7)===0)add(u,a+j);
 }
 const within=i=>[...g[i]].filter(v=>v>=a),d=Array.from({length:b},(_,i)=>within(a+i).length);
 const dirty=new Set();
 for(let u=0;u<a;u++)if(g[u].size===3)for(const i of g[u]){
  const x=within(i);if(x.length===1&&d[x[0]-a]===1&&g[u].has(x[0]))dirty.add(Math.min(i,x[0]));
 }
 dirtyTotal+=dirty.size;
 const B=[],at=Array(n).fill(-1);
 for(let j=a;j<n;j++){
  if(at[j]>=0)continue;
  if(d[j-a]!==1){at[j]=B.length;B.push([j]);continue;}
  const [k]=within(j);
  if(d[k-a]===1&&!dirty.has(Math.min(j,k))){at[j]=at[k]=B.length;B.push([j,k]);}
 }
 const e=B.map(_=>0),edge=(i,j)=>{assert(i!==j&&i>=0&&j>=0);e[i]|=1<<j;e[j]|=1<<i;};
 for(let u=0;u<a;u++){
  const ns=[...g[u]],p=ns.filter(i=>at[i]<0).length;
  const ids=[...new Set(ns.map(i=>at[i]).filter(i=>i>=0))];
  if(p>=2)continue;
  if(p===1){assert(ids.length>=2);edge(ids[0],ids[1]);}
  else if(ids.length>=3){edge(ids[0],ids[1]);edge(ids[0],ids[2]);edge(ids[1],ids[2]);}
  else{assert.equal(ns.length,4);assert.equal(ids.length,2);edge(ids[0],ids[1]);twoPairCases++;}
 }
 for(let i=a;i<n;i++)if(d[i-a]>=2)for(const j of within(i).slice(0,2))if(at[j]>=0)edge(at[i],at[j]);
 const s=B.reduce((p,v)=>p+v.length,0),D=d.filter(v=>v>=2).length;
 let den=s,max=0;
 for(let i=0;i<B.length;i++)for(let j=i+1;j<B.length;j++)if(e[i]>>j&1)den+=B[i].length+B[j].length;
 assert(den<=s+12*a+6*D);
 for(let R=0;R<(1<<B.length);R++)if(!e.some((v,i)=>(R>>i&1)&&(v&R))){
  const off=new Set(B.flatMap((v,i)=>R>>i&1?v:[]));max=Math.max(max,off.size);
  if(off.size<b){
   for(let u=0;u<n;u++)if(u<a||off.has(u)){
    let w=0;for(const j of g[u])if(j>=a&&!off.has(j))w++;
    assert(w!==1);
   }
   blockForts++;
  }
 }
 assert(max*den>=s*s);blockTemplates++;
}
assert.equal(456n**2n-32n*6456n,1344n);
assert.equal(480n**2n-32n*7080n,3840n);
assert(24*500-17192<0);assert(24*500-17768<0);
assert(dirtyTotal>0&&twoPairCases>0);
console.log({blockTemplates,blockForts,dirtyTotal,twoPairCases});

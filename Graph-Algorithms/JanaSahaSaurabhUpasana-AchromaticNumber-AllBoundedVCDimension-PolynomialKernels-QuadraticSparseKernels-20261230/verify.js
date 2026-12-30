'use strict';
const assert=require('assert');
let twinChecks=0, graphs=0, capChecks=0, completions=0, sampleChecks=0, switchChecks=0;
function psi(adj){
 const n=adj.length, c=Array(n).fill(-1);let best=0;
 // independent direct complete-coloring partition checker
 function dfs(i,p){
  if(i===n){if(p<=best)return;for(let a=0;a<p;a++)for(let b=a+1;b<p;b++){
     let hit=false;for(let u=0;u<n;u++)if(c[u]===a)for(let v=0;v<n;v++)if(c[v]===b&&(adj[u]>>v&1))hit=true;
     if(!hit)return;
   }best=p;return;}
  for(let j=0;j<=p;j++){let ok=true;for(let v=0;v<i;v++)if(c[v]===j&&(adj[i]>>v&1)){ok=false;break;}
   if(ok){c[i]=j;dfs(i+1,p+(j===p));}}
 }
 dfs(0,0);return best;
}
function induced(adj,V){return V.map(u=>V.reduce((m,v,j)=>m|(((adj[u]>>v)&1)<<j),0));}
for(let n=1;n<=6;n++){
 const es=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)es.push([i,j]);
 for(let mask=0;mask<(1<<es.length);mask++){
  const adj=Array(n).fill(0);es.forEach(([u,v],i)=>{if(mask>>i&1){adj[u]|=1<<v;adj[v]|=1<<u;}});graphs++;
  const p=psi(adj);
  for(let k=1;k<=n;k++){let seen=new Map(),V=[];
   adj.forEach((a,i)=>{let z=seen.get(a)||0;if(z<k){V.push(i);seen.set(a,z+1);}});
   let a=induced(adj,V);assert.strictEqual(psi(a)>=k,p>=k);twinChecks++;
   let cap=new Map();a.forEach(x=>cap.set(x,(cap.get(x)||0)+1));assert([...cap.values()].every(z=>z<=k));
  }
 }
}
function greedyCapacity(a,k){
 const missing=Array.from({length:k},(_,i)=>new Set(Array.from({length:k},(_,j)=>j).filter(j=>j!==i)));
 let used=0,waste=0,wasteful=0,active=new Set(),pairs=new Set();
 for(const d of a){if(used===k*(k-1)/2)break;const cap=Math.min(d,k-1);
  let c=0;for(let j=1;j<k;j++)if(missing[j].size>missing[c].size)c=j;
  let D=missing[c].size, take=[...missing[c]].slice(0,Math.min(cap,D));
  if(cap>D){assert(!active.has(c));active.add(c);wasteful++;waste+=cap-D;}
  for(const b of take){assert.notStrictEqual(c,b);const key=[Math.min(c,b),Math.max(c,b)].join(':');assert(!pairs.has(key));pairs.add(key);
   missing[c].delete(b);missing[b].delete(c);used++;}
 }
 assert(wasteful<=k);assert(waste<=k*(k-1));assert(used===pairs.size);
 let T=k*(k-1)/2+k*(k-1),sum=a.reduce((u,x)=>u+Math.min(x,k-1),0);
 if(sum>=T){assert.strictEqual(used,k*(k-1)/2);completions++;}capChecks++;
}
let state=0x4318abe2;function rnd(n){state=(Math.imul(state,1664525)+1013904223)>>>0;return state%n;}
for(let k=3;k<=20;k++)for(let z=0;z<3000;z++){
 const n=rnd(k*k+1),a=Array.from({length:n},()=>1+rnd(3*k));greedyCapacity(a,k);
}
function pc(x){let n=0;while(x){n+=x&1;x>>>=1;}return n;}
for(let a=1;a<=4;a++)for(let b=1;b<=4;b++)for(let mask=0;mask<(1<<(a*b));mask++){
 const nb=Array.from({length:b},(_,j)=>(mask>>(a*j))&((1<<a)-1)),d=Math.max(1,...nb.map(pc)),D=Array(a).fill(0);
 for(const v of nb)for(let i=0;i<a;i++)if(v>>i&1)D[i]++;
 for(let k=3;k<=5;k++){
 let sum=0;
 for(let X=0;X<(1<<a);X++){let deg=Array(a).fill(0);for(const v of nb){let u=v&X;if(pc(u)===1)deg[Math.log2(u)]++;}
 sum+=deg.reduce((t,x)=>t+Math.min(x,k-1),0);}
 assert((1<<d)*sum >=(1<<a)*D.reduce((t,x)=>t+Math.min(x,k-1),0));sampleChecks++;
 }
}
// Independently exercise greedy switch construction, using full distinct column set of dimension d.
for(let d=1;d<=3;d++)for(let rows=3;rows<=12;rows++){
 const cols=[];for(let c=0;c<(1<<rows);c++)if(pc(c)<=d)cols.push(c);
 // Choose the smallest r guaranteed by integer threshold, and verify resulting paired matrix.
 const r=Math.floor((cols.length/3)**(1/d));if(!r)continue;
 if(3*r**d>cols.length)continue;
 const used=new Set(),R=[],P=[];
 for(let i=0;i<r;i++){
  let cand=new Map(),p=null;
  for(const c of cols)if(!used.has(c)){const t=R.reduce((z,j,h)=>z|(((c>>j)&1)<<h),0);
   if(cand.has(t)){p=[cand.get(t),c];break;}cand.set(t,c);}
  assert(p);let z=p[0]^p[1],j=Math.log2(z&-z);assert(!R.includes(j));
  if(p[0]>>j&1)p.reverse();R.push(j);P.push(p);used.add(p[0]);used.add(p[1]);
 }
 for(let i=0;i<r;i++){assert(!(P[i][0]>>R[i]&1));assert(P[i][1]>>R[i]&1);
  for(let j=i+1;j<r;j++)assert.strictEqual((P[j][0]>>R[i])&1,(P[j][1]>>R[i])&1);}
 switchChecks++;
}
console.log('all labeled graphs with 1..6 vertices:',graphs);
console.log('brute complete-coloring decision and stable twin cap:',twinChecks,'PASS');
console.log('greedy star-capacity sequences:',capChecks,'PASS (above guaranteed threshold:',completions,')');
console.log('exact exhaustive bipartite sampled-capacity inequalities:',sampleChecks,'PASS');
console.log('explicit switch construction and matrix structure:',switchChecks,'PASS');
console.log('Diagnostics test local proof mechanisms, not a substitute for the universal theorem or external Ramsey results.');

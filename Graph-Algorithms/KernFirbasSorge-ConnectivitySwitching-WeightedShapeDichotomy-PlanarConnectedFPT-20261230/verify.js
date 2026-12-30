'use strict';
const assert=require('assert');
function* partitions(n, a=[]){
 if(a.length===n){yield a;return;}
 for(let j=0;j<=1+Math.max(-1,...a);j++) yield* partitions(n,[...a,j]);
}
function perfect(adj,mask,memo){
 if(!mask)return true;
 if(memo.has(mask))return memo.get(mask);
 const low=mask&-mask,i=31-Math.clz32(low);
 for(let choices=adj[i]&mask&~low;choices;choices&=choices-1){
   const bit=choices&-choices;
   if(perfect(adj,mask^low^bit,memo)){memo.set(mask,true);return true;}
 }
 memo.set(mask,false);return false;
}
let local=0;
for(let d=0;d<=5;d++) for(const cls of partitions(d)) for(const terminal of [false,true]){
 const k=1+Math.max(-1,...cls), n=2*d+2*k+(terminal?1:2);
 const adj=Array(n).fill(0);function edge(a,b){adj[a]|=1<<b;adj[b]|=1<<a;}
 for(let i=0;i<d;i++){edge(i,d+i);edge(d+i,2*d+2*cls[i]);}
 for(let j=0;j<k;j++){edge(2*d+2*j,2*d+2*j+1);for(let h=0;h<(terminal?1:2);h++)edge(2*d+2*j+1,2*d+2*k+h);}
 if(!terminal)edge(n-2,n-1);
 const memo=new Map();
 for(let m=0;m<1<<d;m++){
  const ids=Array.from({length:d},(_,i)=>i).filter(i=>m>>i&1);
  const expect=terminal?ids.length===1:ids.length===0||(ids.length===2&&cls[ids[0]]!==cls[ids[1]]);
  assert.strictEqual(perfect(adj,((1<<n)-1)^m,memo),expect);local++;
 }
}
let seed=127935;
function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function pick(n,k){let a=[];while(a.length<k){let v=rand(n);if(!a.includes(v))a.push(v);}return a;}
function reachable(n,es){const a=Array.from({length:n},()=>[]);for(const [u,v] of es){a[u].push(v);a[v].push(u);}const q=[0], seen=new Set(q);for(const u of q)for(const v of a[u])if(!seen.has(v)){q.push(v);seen.add(v);}return seen.has(n-1);}
function brute(n,S,i=0,es=[],c=0){if(i===S.length)return reachable(n,es)?c:Infinity;
 let best=Infinity;for(const [e,w] of S[i])best=Math.min(best,brute(n,S,i+1,e?[...es,e]:es,c+w));return best;}
function pathopt(n,S){
 const bas=S.map(P=>Math.min(...P.map(x=>x[1]))),adj=Array.from({length:n},()=>[]);
 for(let i=0;i<S.length;i++){
   for(const [e,w] of S[i])if(e){const [u,v]=e;adj[u].push([v,i,w-bas[i]]);adj[v].push([u,i,w-bas[i]]);}
 }
 function dfs(v,vs,ss){if(v===n-1)return 0;let z=Infinity;for(const [u,i,w] of adj[v])if(!(vs>>u&1)&&!(ss>>i&1))z=Math.min(z,w+dfs(u,vs|1<<u,ss|1<<i));return z;}
 return bas.reduce((a,b)=>a+b,0)+dfs(0,1,0);
}
let instances=0, neg=0;
for(let z=0;z<1500;z++){
 const n=3+rand(4), s=2+rand(5), S=[];
 for(let i=0;i<s;i++){
  let P=[];
  if(rand(3)===0){
    const [u,v,w]=pick(n,3);P=[[[u,v],rand(11)-5],[[u,w],rand(11)-5],[[v,w],rand(11)-5]];
    const b=Math.min(...P.map(x=>x[1])),d=P.map(x=>x[1]-b);
    assert.strictEqual((d[0]+d[1]-d[2]+d[0]+d[2]-d[1])/2,d[0]);
    if(d[0]+d[1]<d[2]||d[0]+d[2]<d[1]||d[1]+d[2]<d[0])neg++;
  }else{
    const [u,...vv]=pick(n,2+rand(Math.min(2,n-1)));P=vv.map(v=>[[u,v],rand(11)-5]);
  }
  if(rand(3)===0)P.push([null,rand(11)-5]);
  if(rand(4)===0)P.push([P[0][0],rand(11)-5]);
  S.push(P);
 }
 assert.strictEqual(brute(n,S),pathopt(n,S));instances++;
}
console.log('Local gadget perfect-matching subset cases:',local);
console.log('Random signed-weight switch instances:',instances);
console.log('Triangle assignments with a negative incidence charge:',neg);
console.log('PASS');
// Independent check of the exact off-deletion/on-jump semantics after same-color support recovery.
function components(n,es,forbid=new Set()){
 const a=Array.from({length:n},()=>[]);for(const [u,v] of es)if(!forbid.has(u)&&!forbid.has(v)){a[u].push(v);a[v].push(u);}
 const c=Array(n).fill(-1);for(let i=0;i<n;i++)if(c[i]<0&&!forbid.has(i)){c[i]=i;const q=[i];for(const u of q)for(const v of a[u])if(c[v]<0){c[v]=i;q.push(v);}}
 return c;
}
function edkey(e){return [...e].sort((a,b)=>a-b).join(',');}
let configs=0,recovery=0,queries=0,caps=0;
for(let z=0;z<300;z++){
 const n=4+rand(4), s=3+rand(5), S=[];
 for(let j=0;j<s;j++){
   if(j>0&&rand(5)===0){S.push(S[rand(j)]);continue;}
   const [v,...vv]=pick(n,2+rand(Math.min(n-1,3)));
   const E=vv.map(w=>[v,w]);let off=[],on=[];
   for(const e of E){const flag=1+rand(3);if(flag&1)off.push(e);if(flag&2)on.push(e);}
   S.push({off,on});
 }
 const k=2, groups=new Map();
 for(let j=0;j<S.length;j++){const e=S[j],key=[e.off.map(edkey).sort().join(';'),e.on.map(edkey).sort().join(';')].join('|');if(!groups.has(key))groups.set(key,[]);groups.get(key).push(j);}
 const retained=[...groups.values()].flatMap(g=>g.slice(0,k+1));
 function realizations(ids){const out=new Set();for(let m=0;m<1<<ids.length;m++){if(m.toString(2).replace(/0/g,'').length>k)continue;const E=ids.flatMap((i,j)=>(m>>j&1)?S[i].on:S[i].off);out.add([...new Set(E.map(edkey))].sort().join(';'));}return [...out].sort();}
 assert.deepStrictEqual(realizations(S.map((_,i)=>i)),realizations(retained));caps++;
 const edges=retained.map(j=>[...new Set([...S[j].off,...S[j].on].map(edkey))].map(e=>e.split(',').map(Number)));
 const colors=[];
 for(let i=0;i<edges.length;i++){const used=new Set(),V=new Set(edges[i].flat());for(let j=0;j<i;j++)if(edges[j].flat().some(v=>V.has(v)))used.add(colors[j]);let c=0;while(used.has(c))c++;colors.push(c);}
 const nodes=edges.flatMap((ee,i)=>ee.map(e=>({i,e,c:colors[i]})));
 for(let a=0;a<nodes.length;a++)for(let b=0;b<nodes.length;b++){
   const q=[a],seen=new Set(q);for(const i of q)for(let j=0;j<nodes.length;j++)if(!seen.has(j)&&nodes[j].c===nodes[i].c&&nodes[i].e.some(v=>nodes[j].e.includes(v))){seen.add(j);q.push(j);}
   assert.strictEqual(seen.has(b),nodes[a].i===nodes[b].i);recovery++;
 }
 for(let m=0;m<1<<retained.length;m++){
  if(m.toString(2).replace(/0/g,'').length>k)continue;
  const off=retained.flatMap((i,j)=>m>>j&1?[]:S[i].off),on=retained.flatMap((i,j)=>m>>j&1?S[i].on:[]);
  for(const forbid of [new Set(),new Set([rand(n)])]){
   const base=components(n,off,forbid),final=components(n,[...off,...on],forbid);
   // Treat baseline components as zero-jump connectivity and close only along selected on edges.
   let jump=on.filter(([u,v])=>base[u]>=0&&base[v]>=0).map(([u,v])=>[base[u],base[v]]);
   let reach=components(n,jump);
   for(let a=0;a<n;a++)for(let b=0;b<n;b++){
    const got=base[a]>=0&&base[b]>=0&&reach[base[a]]===reach[base[b]];
    assert.strictEqual(got,final[a]>=0&&final[a]===final[b]);queries++;
   }
  }
  configs++;
 }
}
console.log('Exact duplicate cap realization families:',caps);
console.log('Same-color switch recovery pairs:',recovery);
console.log('Selected configurations:',configs);
console.log('Deletion and on-jump connectivity queries:',queries);
console.log('PASS');

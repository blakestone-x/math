function verify(n, E) {
 const origN=n, origE=E.map(e=>e.slice()); E=E.map(e=>e.slice());
 const fail=m=>{throw Error(m+' n='+origN+' E='+JSON.stringify(origE))};
 if(n%2){E.push([0,n]);n++}
 const adj=Array.from({length:n},()=>[]);
 E.forEach(([u,v],i)=>{adj[u].push([v,i]);adj[v].push([u,i])});
 const edgeId=(u,v)=>adj[u].find(x=>x[0]===v)?.[1];
 const live=new Set(Array.from({length:n},(_,i)=>i)), paths=[], reserved=new Set(), pairIndex=Array(n).fill(-1);
 while(live.size){
  const root=live.values().next().value, parent=Array(n).fill(-1), dep=Array(n).fill(-1), queue=[root];dep[root]=0;
  for(let i=0;i<queue.length;i++){const u=queue[i];for(const [v] of adj[u])if(live.has(v)&&dep[v]<0){dep[v]=dep[u]+1;parent[v]=u;queue.push(v)}}
  if(queue.length!==live.size)fail('skeleton disconnected');
  let x=queue.reduce((a,b)=>dep[a]>=dep[b]?a:b), z=parent[x];
  if(z<0)fail('single live');
  let y=queue.find(v=>v!==x&&parent[v]===z);
  let mid=null, ids;
  if(y===undefined){y=z;ids=[edgeId(x,y)]}
  else if(edgeId(x,y)!==undefined)ids=[edgeId(x,y)];
  else {mid=z;ids=[edgeId(x,z),edgeId(z,y)]}
  const i=paths.length;paths.push({x,y,mid,ids});pairIndex[x]=pairIndex[y]=i;for(const e of ids){if(reserved.has(e))fail('skeleton edge repeated');reserved.add(e)}live.delete(x);live.delete(y);
 }
 const D=Math.ceil((1+Math.sqrt(4*n-3))/4), remaining=E.map((_,i)=>i).filter(i=>!reserved.has(i));
 const slots=Array(n*D).fill(-1), chosen=Array(E.length).fill(-1);
 function aug(e,seen){for(const v of E[e])for(let k=0;k<D;k++){const s=v*D+k;if(seen[s])continue;seen[s]=1;
  if(slots[s]<0||aug(slots[s],seen)){slots[s]=e;chosen[e]=v;return true}
 }return false}
 for(const e of remaining)if(!aug(e,new Uint8Array(n*D)))fail('orientation failed');
 const trees=paths.map(p=>new Set(p.ids)), groups=new Map();
 for(const e of remaining){const u=chosen[e];trees[pairIndex[u]].add(e)}
 let conflicts=0;
 for(let i=0;i<paths.length;i++){
   const p=paths[i], seen=new Map();
   for(const e of trees[i])if(!reserved.has(e)){
      const u=chosen[e],v=E[e][0]===u?E[e][1]:E[e][0];
      if(v===p.mid||pairIndex[v]===i)fail('internal attachment');
      if(seen.has(v)){
       if(p.mid!==null)fail('length2 conflict');
       let list=groups.get(v);if(!list)groups.set(v,list=[]);list.push({i,e,u,z:v});conflicts++;
      } else seen.set(v,e)
   }
 }
 let singleton=0, multi=0;
 for(const group of groups.values())for(const g of group)trees[g.i].delete(g.e);
 const verts=trees.map(t=>new Set([...t].flatMap(e=>E[e])));
 for(const group of groups.values())for(let k=0;k<group.length;k++){
   const g=group[k], j=group.length===1?pairIndex[g.z]:group[(k+1)%group.length].i;
   if(group.length===1)singleton++;else multi++;
   if(j===g.i||!verts[j].has(g.z)||verts[j].has(g.u))fail('transfer absent violated');
   trees[j].add(g.e);verts[j].add(g.u);
 }
 const counts=Array(E.length).fill(0);let highest=0;
 for(const t of trees){const ds=new Map(), aa=new Map();
   for(const e of t){counts[e]++;const [u,v]=E[e];ds.set(u,(ds.get(u)||0)+1);ds.set(v,(ds.get(v)||0)+1);if(!aa.has(u))aa.set(u,[]);if(!aa.has(v))aa.set(v,[]);aa.get(u).push(v);aa.get(v).push(u)}
   if(!t.size)fail('empty before odd deletion');
   const seq=[ds.keys().next().value],vis=new Set(seq);
   for(let i=0;i<seq.length;i++)for(const v of aa.get(seq[i]))if(!vis.has(v)){vis.add(v);seq.push(v)}
   if(vis.size!==ds.size||t.size!==ds.size-1)fail('not tree');
   highest=Math.max(highest,...ds.values());if(highest>D+2)fail('degree bound');
 }
 if(counts.some(x=>x!==1))fail('edge partition');
 if(origN!==n){const e=E.length-1;let t=trees.find(t=>t.has(e));t.delete(e);if([...t].some(e=>E[e].includes(origN)))fail('odd leaf');}
 return {conflicts,singleton,multi,highest};
}
function noC4Connected(n,E){
 const a=Array.from({length:n},()=>new Set());for(const [u,v] of E){a[u].add(v);a[v].add(u)}
 for(let u=0;u<n;u++)for(let v=0;v<u;v++){let k=0;for(const w of a[u])if(a[v].has(w)&&++k>1)return false}
 const q=[0],s=new Set(q);for(let i=0;i<q.length;i++)for(const v of a[q[i]])if(!s.has(v)){s.add(v);q.push(v)}
 return q.length===n
}
let count=0,conflicts=0,singleton=0,multi=0,highest=0,byN=[];
for(let n=2;n<=6;n++){
 const pairs=[];for(let u=0;u<n;u++)for(let v=0;v<u;v++)pairs.push([u,v]);
 let c=0;
 for(let k=0;k<2**pairs.length;k++){const E=pairs.filter((_,i)=>(k>>>i)&1);if(!noC4Connected(n,E))continue;
  const r=verify(n,E);count++;c++;conflicts+=r.conflicts;singleton+=r.singleton;multi+=r.multi;highest=Math.max(highest,r.highest)
 }byN.push([n,c])
}
let rng=123456789;const rand=()=>{rng=(Math.imul(rng,1664525)+1013904223)>>>0;return rng/2**32};
let randomCount=0;
for(let n=7;n<=22;n++)for(let t=0;t<100;t++){
 const E=[];for(let v=1;v<n;v++)E.push([v,Math.floor(rand()*v)]);
 const edges=new Set(E.map(([u,v])=>u+','+v));
 for(let h=0;h<2*n*n;h++){let u=Math.floor(rand()*n),v=Math.floor(rand()*n);if(u===v)continue;if(u<v)[u,v]=[v,u];if(edges.has(u+','+v))continue;E.push([u,v]);if(!noC4Connected(n,E)){E.pop();continue}edges.add(u+','+v)}
 const r=verify(n,E);randomCount++;conflicts+=r.conflicts;singleton+=r.singleton;multi+=r.multi;highest=Math.max(highest,r.highest);
}
console.log(JSON.stringify({count,byN,randomCount,conflicts,singleton,multi,highest}));
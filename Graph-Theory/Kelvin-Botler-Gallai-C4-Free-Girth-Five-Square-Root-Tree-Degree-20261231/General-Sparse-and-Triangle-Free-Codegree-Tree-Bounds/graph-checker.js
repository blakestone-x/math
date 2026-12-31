function verify(n,E){
  const original=n;E=E.map(e=>e.slice());const fail=m=>{throw Error(m+' n='+original)};
  if(n%2){E.push([0,n]);n++}
  const m=E.length,D=Math.ceil(Math.sqrt(m/2)),T=Math.ceil(Math.sqrt(m)),M=2*D+4*T+2,adj=Array.from({length:n},()=>[]);
  for(let e=0;e<m;e++){const [u,v]=E[e];adj[u].push([v,e]);adj[v].push([u,e])}
  const id=(u,v)=>adj[u].find(x=>x[0]===v)?.[1],live=new Set(Array.from({length:n},(_,i)=>i)),paths=[],reserved=new Set(),pi=Array(n).fill(-1);
  while(live.size){
    const r=live.values().next().value,p=Array(n).fill(-1),d=Array(n).fill(-1),q=[r];d[r]=0;
    for(let a=0;a<q.length;a++)for(const [v] of adj[q[a]])if(live.has(v)&&d[v]<0){d[v]=d[q[a]]+1;p[v]=q[a];q.push(v)}
    if(q.length!==live.size)fail('skeleton disconnected');
    const x=q.reduce((a,b)=>d[a]>=d[b]?a:b),z=p[x];let y=q.find(v=>v!==x&&p[v]===z),mid=null,ids;
    if(y===undefined){y=z;ids=[id(x,y)]}else if(id(x,y)!==undefined)ids=[id(x,y)];else{mid=z;ids=[id(x,z),id(z,y)]}
    pi[x]=pi[y]=paths.length;paths.push({x,y,mid,ids});for(const e of ids){if(reserved.has(e))fail('repeated skeleton');reserved.add(e)}
    live.delete(x);live.delete(y)
  }
  const trees=paths.map(p=>new Set(p.ids)),assigned=Array(m).fill(-1),slots=Array(n*D).fill(-1),tails=Array(m).fill(-1);
  function aug(e,seen){for(const u of E[e])for(let i=0;i<D;i++){const s=u*D+i;if(seen[s])continue;seen[s]=1;
      if(slots[s]<0||aug(slots[s],seen)){slots[s]=e;tails[e]=u;return true}
   }return false}
  const iface=new Map(),key=(i,j)=>i<j?i+','+j:j+','+i;
  for(let e=0;e<m;e++)if(!reserved.has(e)){if(!aug(e,new Uint8Array(n*D)))fail('orientation');const [u,v]=E[e],i=pi[u],j=pi[v];if(i===j)fail('within pair');const k=key(i,j);if(!iface.has(k))iface.set(k,[]);iface.get(k).push(e)}
  for(let e=0;e<m;e++)if(!reserved.has(e)){const i=pi[tails[e]];trees[i].add(e);assigned[e]=i}
  function groups(){
    const I=Array.from({length:n},()=>[]),cap=Array(paths.length).fill(0);
    for(let i=0;i<paths.length;i++){const p=paths[i],a=new Map();
      for(const e of trees[i])if(!reserved.has(e)){const [u,v]=E[e],root=pi[u]===i?u:v,out=root===u?v:u;if(pi[root]!==i||pi[out]===i||out===p.mid)fail('attachment');let list=a.get(out);if(!list)a.set(out,list=[]);list.push({e,root})}
      for(const [z,list] of a){if(list.length>2)fail('triple attachment');if(list.length===2){const e=list.find(x=>x.root===p.x)?.e;if(e===undefined)fail('wrong conflict');I[z].push({i,z,e,u:p.x});cap[i]++}}
    }
    if(cap.some(x=>x>D))fail('conflict cap');return I
  }
  function reassign(marked){
    let markedDegree=Array(paths.length).fill(0);
    for(const k of marked){
      const [i,j]=k.split(',').map(Number),edges=iface.get(k);if(!edges)fail('missing interface');markedDegree[i]++;markedDegree[j]++;
      let mask=-1;
      for(let b=0;b<2**edges.length;b++){
       const seen=[new Set(),new Set()];let ok=true;
       for(let a=0;a<edges.length;a++){let s=seen[b>>a&1];const [u,v]=E[edges[a]];if(s.has(u)||s.has(v)){ok=false;break}s.add(u);s.add(v)}
       if(ok){mask=b;break}
      }
      if(mask<0)fail('interface no matchings');
      for(let a=0;a<edges.length;a++){const e=edges[a],p=(mask>>a&1)?j:i;trees[assigned[e]].delete(e);trees[p].add(e);assigned[e]=p}
    }return Math.max(...markedDegree)
  }
  let I=groups(),initial=I.reduce((a,b)=>a+b.length,0),bad=paths.map(p=>adj[p.x].length>T||adj[p.y].length>T),h=adj.filter(a=>a.length>T).length;
  const first=new Set();for(const gg of I)for(const g of gg)if(bad[g.i])first.add(key(g.i,pi[g.z]));if(reassign(first)>D+h)fail('first cap');
  I=groups();for(const gg of I)for(const g of gg)if(bad[g.i])fail('bad survivor');
  const second=new Set();for(let j=0;j<paths.length;j++){
    const {x,y}=paths[j],gx=I[x].length,gy=I[y].length;let sel=[];
    if(Math.min(gx,gy)>M+D){}
    else if(Math.max(gx,gy)<=2*M+2*D)sel=[x,y];
    else sel=[gx<gy?x:y];
    for(const z of sel)for(const g of I[z])second.add(key(g.i,j));
  }
  if(reassign(second)>4*M+5*D)fail('second cap');
  I=groups();let transfers=0,nonempty=0,maxgroup=0;
  for(const gg of I){if(gg.length&&gg.length<=M)fail('small survivor');if(gg.length)nonempty++;maxgroup=Math.max(maxgroup,gg.length);for(const g of gg){trees[g.i].delete(g.e);transfers++}}
  const verts=trees.map(t=>new Set([...t].flatMap(e=>E[e]))),used=Array.from({length:paths.length},()=>new Set());
  for(const gg of I)if(gg.length){
    const match=Array(gg.length).fill(-1),allowed=[];
    for(let a=0;a<gg.length;a++){const g=gg[a],choices=[];for(let b=0;b<gg.length;b++){
      const j=gg[b].i,p=paths[j];if(g.i!==j&&!used[g.i].has(j)&&g.u!==p.mid&&id(g.u,p.x)===undefined&&id(g.u,p.y)===undefined)choices.push(b)
    }allowed.push(choices)}
    function augment(a,seen){for(const b of allowed[a])if(!seen[b]){seen[b]=1;if(match[b]<0||augment(match[b],seen)){match[b]=a;return true}}return false}
    for(let a=0;a<gg.length;a++)if(!augment(a,new Uint8Array(gg.length)))fail('group Hall');
    for(let b=0;b<gg.length;b++){const g=gg[match[b]],j=gg[b].i;if(used[g.i].has(j)||!verts[j].has(g.z)||verts[j].has(g.u))fail('transfer invalid');used[g.i].add(j);trees[j].add(g.e);verts[j].add(g.u)}
  }
  const counts=Array(m).fill(0);let highest=0;
  for(const t of trees){let dd=new Map(),aa=new Map();for(const e of t){counts[e]++;const [u,v]=E[e];dd.set(u,(dd.get(u)||0)+1);dd.set(v,(dd.get(v)||0)+1);if(!aa.has(u))aa.set(u,[]);if(!aa.has(v))aa.set(v,[]);aa.get(u).push(v);aa.get(v).push(u)}
    const seq=[dd.keys().next().value],vis=new Set(seq);for(let i=0;i<seq.length;i++)for(const v of aa.get(seq[i]))if(!vis.has(v)){vis.add(v);seq.push(v)}
    if(vis.size!==dd.size||t.size!==dd.size-1)fail('not tree');highest=Math.max(highest,...dd.values());if(highest>15*D+18*T+9)fail('bound');
  }
  if(counts.some(x=>x!==1))fail('partition');return {initial,transfers,nonempty,maxgroup,highest,first:first.size,second:second.size}
}
function connected(n,E){const a=Array.from({length:n},()=>[]);for(const [u,v] of E){a[u].push(v);a[v].push(u)}const q=[0],s=new Set(q);for(let i=0;i<q.length;i++)for(const v of a[q[i]])if(!s.has(v)){s.add(v);q.push(v)}return q.length===n}
let out={cases:0,byN:[],random:0,special:0,initial:0,transfers:0,nonempty:0,maxgroup:0,highest:0,first:0,second:0};
function tally(r){for(const f of ['initial','transfers','nonempty','first','second'])out[f]+=r[f];for(const f of ['maxgroup','highest'])out[f]=Math.max(out[f],r[f]);out.cases++}
for(let n=2;n<=6;n++){let pairs=[];for(let u=0;u<n;u++)for(let v=0;v<u;v++)pairs.push([u,v]);let c=0;for(let k=0;k<2**pairs.length;k++){const E=pairs.filter((_,i)=>(k>>>i)&1);if(!connected(n,E))continue;tally(verify(n,E));c++}out.byN.push([n,c])}
let rng=1729751;const rand=()=>{rng=(Math.imul(rng,1664525)+1013904223)>>>0;return rng/2**32};
for(let n=7;n<=45;n++)for(let t=0;t<30;t++){let E=[];for(let v=1;v<n;v++)E.push([v,Math.floor(rand()*v)]);let seen=new Set(E.map(([u,v])=>u+','+v)),p=rand()*.8;
 for(let u=1;u<n;u++)for(let v=0;v<u;v++)if(!seen.has(u+','+v)&&rand()<p){E.push([u,v]);seen.add(u+','+v)}tally(verify(n,E));out.random++}
for(const k of [100,500,1000,2000]){let E=[];for(let i=0;i<k;i++){let u=2*i+1,v=u+1;E.push([u,0],[v,0],[u,v])}tally(verify(2*k+1,E));out.special++}
console.log(JSON.stringify(out));
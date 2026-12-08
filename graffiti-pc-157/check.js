/* Exhaustive sanity check for orders 2–6. Run: node check.js
   This is not a premise of the proof. */
const assert = require("node:assert/strict");
for (let n = 2; n <= 6; n++) {
  const edges = [], eid = Array.from({length:n},()=>Array(n));
  for(let i=0;i<n;i++) for(let j=i+1;j<n;j++){
    eid[i][j]=eid[j][i]=edges.length;
    edges.push([i,j]);
  }
  const full=(1<<edges.length)-1;
  const best=new Uint8Array(full+1);
  // Generate every labeled tree by its Prüfer code, then update every supergraph.
  for(let code=0;code<n**(n-2);code++){
    let x=code, seq=[], d=Array(n).fill(1);
    for(let j=0;j<n-2;j++){const p=x%n; x=Math.floor(x/n); seq.push(p);d[p]++;}
    const leaves=d.filter(t=>t===1).length;
    let tree=0;
    for(const p of seq){const q=d.indexOf(1);tree|=1<<eid[p][q];d[q]--;d[p]--;}
    const u=d.indexOf(1),v=d.lastIndexOf(1); tree|=1<<eid[u][v];
    const rest=full^tree;
    for(let b=rest;;b=(b-1)&rest){best[b|tree]=Math.max(best[b|tree],leaves);if(b===0)break;}
  }
  let checks=0,tight=0;
  for(let g=1;g<=full;g++){
    if(!best[g])continue;
    const adj=Array.from({length:n},()=>[]);
    edges.forEach(([u,v],i)=>{if(g>>i&1){adj[u].push(v);adj[v].push(u);}});
    const f1=adj.filter(a=>a.length===1).length;
    for(let root=0;root<n;root++){
      const dist=Array(n).fill(-1),q=[root];dist[root]=0;
      for(const u of q) for(const v of adj[u])if(dist[v]===-1){dist[v]=dist[u]+1;q.push(v);}
      const last=Math.max(...dist);
      const k=dist.filter((d,i)=>d===last&&adj[i].length!==1).length;
      const e=edges.filter(([u,v],i)=>(g>>i&1)&&dist[u]===last&&dist[v]===last).length;
      assert.ok(best[g]>=f1+k);
      assert.ok(2*e<=(best[g]-f1)*(best[g]-f1-1));
      if(e>0 && 2*e===(best[g]-f1)*(best[g]-f1-1))tight++;
      checks++;
    }
  }
  console.log({n, checks, tight});
}

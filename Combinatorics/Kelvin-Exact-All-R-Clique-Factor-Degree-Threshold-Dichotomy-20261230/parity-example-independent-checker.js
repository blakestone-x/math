
function test(k) {
 let r=3*k+1, n=8*r,mask=[[],[],[]];
 for(let c=0;c<r;c++)mask[c<k?0:c<2*k?1:2].push(c);
 const triples=[[0,0,0],[0,1,1],[1,0,1],[1,1,0]];
 let col=[],adj=[],label=[];
 function block(cs,name){let B=cs.map(c=>{let x=col.length;col.push(c);adj.push(new Set);label.push(name);return x});join(B,B);return B}
 function join(B,C){for(let x of B)for(let y of C)if(x!==y){if(col[x]===col[y])throw Error("bad coloring");adj[x].add(y);adj[y].add(x)}}
 let P=triples.map((_,e)=>mask.map((M,i)=>block(M,"private:"+e+":"+i)));
 for(let e=0;e<4;e++)for(let a=0;a<3;a++)for(let b=a+1;b<3;b++)join(P[e][a],P[e][b]);
 for(let i=0;i<3;i++)for(let bit=0;bit<2;bit++){
  let hub=block(mask.flatMap((M,j)=>i===j?[]:M),"hub:"+i+":"+bit);
  for(let e=0;e<4;e++)if(triples[e][i]===bit)join(hub,P[e][i]);
 }
 if(col.length!==n)throw Error("order");
 let C=Array.from({length:r},()=>[]);for(let x=0;x<n;x++)C[col[x]].push(x);
 if(C.some(a=>a.length!==8))throw Error("balance");
 let max=Math.max(...adj.map(a=>a.size));if(max!==5*k+1)throw Error("max degree");
 let seen=new Set([0]),todo=[0];while(todo.length){let x=todo.pop();for(let y of adj[x])if(!seen.has(y)){seen.add(y);todo.push(y)}}if(seen.size!==n)throw Error("disconnect");
 // Independent clique search: choose next color with fewest surviving candidates.
 let cliques=[],states=0;
 function dfs(P,remaining){states++;if(!remaining.length){cliques.push(P.slice());return}
  let pick=0;for(let i=1;i<remaining.length;i++)if(remaining[i].length<remaining[pick].length)pick=i;
  let B=remaining[pick],rest=remaining.filter((_,i)=>i!==pick);
  for(let x of B){let rr=rest.map(R=>R.filter(y=>adj[x].has(y)));if(rr.some(R=>!R.length))continue;P.push(x);dfs(P,rr);P.pop()}
 }
 dfs([],C);if(cliques.length!==16)throw Error("count");
 let rows=Array.from({length:n},()=>[]);for(let j=0;j<cliques.length;j++)for(let x of cliques[j])rows[x].push(j);
 if(rows.some(a=>a.length!==2))throw Error("rows");
 // Incidence constraints exact x_i+x_j=t; for every connected component,
 // 2-color propagation either yields bipartite family or an odd-cycle forcing t/2.
 let graph=Array.from({length:16},()=>new Set);for(let [i,j] of rows){graph[i].add(j);graph[j].add(i)}
 let parity=Array(16).fill(-1),components=0,odd=0;
 for(let s=0;s<16;s++)if(parity[s]===-1){components++;let bad=false;parity[s]=0;let q=[s];while(q.length){let x=q.pop();for(let y of graph[x]){if(parity[y]===-1){parity[y]=1-parity[x];q.push(y)}else if(parity[y]===parity[x])bad=true}}odd+=+bad}
 if(components!==1||odd!==1)throw Error("not uniquely t/2");
 // exact additional weight tests: enumerate seed x0 in 0..t; propagate xj=t-xi, reject inconsistencies.
 let trials=0,feas=0;
 for(let t=0;t<=16;t++){let count=0;for(let a=0;a<=t;a++){trials++;let x=Array(16).fill(-1);x[0]=a;let q=[0],ok=true;while(q.length&&ok){let i=q.pop();for(let j of graph[i]){let z=t-x[i];if(x[j]===-1){x[j]=z;q.push(j)}else if(x[j]!==z){ok=false;break}}}if(ok){count++;feas++;if(x.some(v=>2*v!==t))throw Error("not common t/2")}}
  if(count!==(t%2===0?1:0))throw Error("spectrum");
 }
 return {k,n,r,max,states,cliques:cliques.length,rows:n,edges:adj.reduce((s,a)=>s+a.size,0)/2,uniquePairs:graph.reduce((s,a)=>s+a.size,0)/2,components,odd,trials,feas};
}
let all=[];for(let k=2;k<=14;k++)all.push(test(k));let totals={};for(let z of all)for(let q of ["n","states","cliques","rows","edges","uniquePairs","components","odd","trials","feas"])totals[q]=(totals[q]||0)+z[q];console.log(JSON.stringify({all,totals}));
console.log((()=>{
function build(n,cs){
 const A=Math.max(2,...cs.map(c=>c.ys.length)), C=2*A+cs.reduce((s,c)=>s+c.ys.length+1,0), B=Math.max(2,C+1,...cs.map(c=>c.ys.length+1));let adj=[],side=[],f=[],type=[];
 function vertex(s,ff,t){let v=adj.length;adj.push([]);side.push(s);f.push(ff);type.push(t);return v}
 function edge(u,v){if(side[u]===side[v])throw Error("nonbip");adj[u].push(v);adj[v].push(u)}
 let la=[],ra=[];let aux=n;
 for(let j=0;j<A;j++){la.push(vertex(0,0,aux++));ra.push(vertex(1,0,aux++))}
 for(const u of la)for(const v of ra)edge(u,v);
 let gl=[],gr=[];for(let x=0;x<n;x++){gl.push([]);gr.push([]);let prev=-1;for(let j=0;j<2*B;j++){let v=vertex(j%2,1,x);if(j%2)gr[x].push(v);else gl[x].push(v);edge(v,j%2?la[0]:ra[0]);if(prev>=0)edge(prev,v);prev=v}}
 for(const c of cs){let ps=[];for(const y of c.ys){let v=vertex(0,2,aux++);ps.push(v);for(const w of gr[y])edge(v,w);edge(v,ra[0]);edge(v,ra[1])}let g=vertex(1,c.ys.length,aux++);for(const p of ps)edge(p,g);if(c.x>=0){for(const w of gl[c.x])edge(w,g);for(let j=0;j<c.ys.length;j++)edge(g,la[j])}}
 for(const v of [...la,...ra])f[v]=adj[v].length;
 return {adj,side,f,type,aux,B,C}
}
function sat(cs,mask){return cs.every(c=>(c.x>=0&&!(mask>>c.x&1))||c.ys.some(y=>mask>>y&1))}
function test(n,cs){
 const g=build(n,cs), {adj,side,f,type,aux,B,C}=g;const N=adj.length;
 for(let v=0;v<N;v++){if(!f[v]||f[v]>adj[v].length)throw Error("threshold");let ds=Array(N).fill(-1),q=[v];ds[v]=0;for(let k=0;k<q.length;k++)for(const w of adj[q[k]])if(ds[w]<0){ds[w]=ds[q[k]]+1;q.push(w)}if(ds.some(d=>d<0||d>4))throw Error("diam");}
 // All group vertices equal by path lemma; all other bits free. Evaluate actual adjacency constraints.
 // Identical compressed neighborhood constraints are deduplicated exactly.
 let con=new Map;for(let v=0;v<N;v++){let w=Array(aux).fill(0);for(const y of adj[v])w[type[y]]++;let obj={t:type[v],f:f[v],d:adj[v].length,w:w.map((a,i)=>[i,a]).filter(z=>z[1])};con.set(JSON.stringify(obj),obj)}
 let costs=Array(1<<n).fill(Infinity),count=0;
 for(let mask=0;mask<1<<aux;mask++){let yes=true;for(let c of con.values()){let tot=0;for(let [i,w] of c.w)if(mask>>i&1)tot+=w;if(tot<((mask>>c.t&1)?c.d-c.f+1:c.f)){yes=false;break}}if(!yes)continue;count++;let x=mask&((1<<n)-1),cost=0;for(let i=0;i<aux;i++)if(mask>>i&1)cost+=i<n?2*B:1;costs[x]=Math.min(costs[x],cost)}
 for(let x=0;x<1<<n;x++){let is=Number.isFinite(costs[x]),pc=0;for(let y=x;y;y&=y-1)pc++;if(is!==sat(cs,x))throw Error("projection");if(is&&(costs[x]<2*B*pc||costs[x]>2*B*pc+C))throw Error("cost")}
 return count
}
const choices=[{x:-1,ys:[0]},{x:-1,ys:[1]},{x:-1,ys:[0,1]},{x:0,ys:[1]},{x:1,ys:[0]}];let tests=0,feasible=0;
for(let m=1;m<1<<choices.length;m++){let cs=choices.filter((_,i)=>m>>i&1);feasible+=test(2,cs);tests++}
const extras=[[{x:0,ys:[1,2]},{x:-1,ys:[0]}],[{x:0,ys:[1,2]},{x:1,ys:[0,2]},{x:-1,ys:[1,2]}],[{x:0,ys:[1]},{x:1,ys:[2]},{x:2,ys:[0]}]];
for(let cs of extras){feasible+=test(3,cs);tests++}return {tests,feasible}

})());

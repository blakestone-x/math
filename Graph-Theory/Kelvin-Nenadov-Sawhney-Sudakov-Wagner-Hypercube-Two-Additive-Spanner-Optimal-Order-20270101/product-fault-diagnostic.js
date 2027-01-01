// Exact local route stress for cloned geodesic parking in bounded-degree Cartesian factors.
// Uses the prior uncompressed catalog to check actual data edges. Translated-catalog compression
// contains the same selected route and does not affect these tests.
let seed=1971;const rng=()=>seed=(Math.imul(seed,1664525)+1013904223)>>>0;
function graph(n,edges,q){
 let A=Array.from({length:n},()=>[]);
 for(let [i,j]of edges){A[i].push(j);A[j].push(i)}
 let depth=Array(n).fill(-1),parent=Array(n).fill(-1),queue=[0];depth[0]=0;
 for(let i=0;i<queue.length;i++){let v=queue[i];for(let w of A[v])if(depth[w]<0){depth[w]=depth[v]+1;parent[w]=v;queue.push(w)}}
 let chi=depth.map(x=>x%2),opp=A.map((a,v)=>a.find(w=>chi[w]!==chi[v]));
 let col=[];for(let i=0;i<n;i++){let used=new Set(A[i].filter(j=>j<i).map(j=>col[j]));let c=0;while(used.has(c))c++;if(c>=q)throw Error("color");col.push(c)}
 let paths=[];for(let x=0;x<n;x++){let row=[];for(let y=0;y<n;y++){let Q=[[x]],seen=new Set([x]),ans;for(let i=0;i<Q.length;i++){let p=Q[i],v=p.at(-1);if(v===y){ans=p;break}for(let w of A[v])if(!seen.has(w)){seen.add(w);Q.push([...p,w])}}row.push(ans)}paths.push(row)}
 return {n,A,chi,opp,col,paths}
}
const lib2=q=>[graph(2,[[0,1]],q),graph(6,[[0,1],[1,2],[2,3],[3,4],[4,5]],q),graph(3,[[0,1],[1,2],[2,0]],q),graph(5,[[0,1],[1,2],[2,3],[3,4],[4,0]],q)];
const lib3=q=>[...lib2(q),graph(5,[[0,1],[1,2],[2,0],[2,3],[3,4]],q),graph(4,[[0,1],[0,2],[0,3]],q),graph(6,[[0,1],[0,2],[0,3],[1,4],[1,5]],q)];
let pairs=0,routes=0,edges=0,off=0,on=0,exc=0,zero=0,short=0,nonbinary=0,multistep=0,nonbipartite=0;
for(let [D,t,f,r,sizes]of [[2,1,0,4,[3]],[2,1,1,4,[3]],[2,1,4,4,[4]],[3,1,2,5,[4]],[2,2,1,8,[2,3]],[2,2,3,8,[3,2]],[3,2,1,10,[2,3]]]){
 let q=D+1,C=2*f+1,b=C*(1<<r),N=sizes.reduce((a,b)=>a+b,0),n=b+N;
 if((q*(2*q-1))**t>2**r)throw Error("catalog too small");
 let lib=D===2?lib2(q):lib3(q),G=Array.from({length:n},(_,i)=>lib[i%lib.length]),blocks=[],next=b;
 for(let v of sizes){blocks.push(Array.from({length:v},(_,i)=>next+i));next+=v}
 let bj=Array.from({length:n},(_,i)=>blocks.findIndex(B=>B.includes(i))),label=i=>Math.floor(i/C);
 const mod=x=>((x%q)+q)%q;
 const synd=v=>{let s=0;for(let i=0;i<b;i++)if(G[i].chi[v[i]])s^=label(i);return s};
 const quotient=v=>blocks.map(B=>mod(B.reduce((sum,i)=>sum+G[i].col[v[i]],0)));
 const type=(x,y)=>{let p=quotient(x),wp=quotient(y),A=[],E=[],status=[],all=[];for(let j=0;j<t;j++){
  let moves=[];for(let i of blocks[j]){let P=G[i].paths[x[i]][y[i]];for(let k=1;k<P.length;k++)moves.push([i,P[k]])}
  let delta=mod(wp[j]-p[j]);all.push(moves);
  if(!moves.length)status.push(0);else if(delta){A.push(j);status.push(delta)}else{E.push(j);let [i,w]=moves.at(-1),prev=moves.filter(m=>m[0]===i).slice(-2,-1)[0]?.[1]??x[i];let last=mod(G[i].col[w]-G[i].col[prev]);if(!last)throw Error("proper");status.push((q-1)+last)}
 }let s=p.reduce((a,b)=>a*q+b,0)*(2*q-1)**t+status.reduce((a,b)=>a*(2*q-1)+b,0),lines=[];
 let state=[...p];for(let j of [...A,...E]){lines.push([j,[...state]]);state[j]=mod(state[j]+(status[j]<q?status[j]:-(status[j]-(q-1))))}
 let moves=[];for(let j of A)moves.push(...all[j]);for(let j of E)moves.push(...all[j].slice(0,-1));for(let j of [...E].reverse())moves.push(all[j].at(-1));return {s,moves,lines}
 };
 function check(x,y){
 if(x.every((v,i)=>v===y[i]))return;
 let data=type(x,y),delta=data.s^synd(y),clones=Array.from({length:C},(_,i)=>C*delta+i);
 let P=G.slice(0,b).map((g,i)=>g.paths[x[i]][y[i]]),L=P.map(p=>p.length-1),T=L.reduce((a,b)=>a+b,0),h=T+data.moves.length;
 let inside=clones.filter(i=>P[i].includes(G[i].opp[y[i]])),outside=clones.filter(i=>!inside.includes(i)),oncase=inside.length>f,chosen=(oncase?inside:outside).slice(0,f+1);
 if(chosen.length!==f+1)throw Error("majority");if(oncase)on++;else off++;if(delta===0)zero++;if(h===1)short++;if(G.some(g=>g.n>2))nonbinary++;if(G.some(g=>g.A.some((v,i)=>v.some(j=>g.chi[i]===g.chi[j]))))nonbipartite++;if(L.some(v=>v>=2))multistep++;
 let seenV=new Set(),seenE=new Set(),allsteps=[],last={};for(let i=0;i<b;i++)for(let k=1;k<P[i].length;k++){last[i]=allsteps.length;allsteps.push([i,P[i][k]])}
 const key=v=>v.join(","),X=key(x),Y=key(y);for(let e of chosen){
 let cur=[...x],V=[X],steps=0;
 const move=(i,v)=>{if(!G[i].A[cur[i]].includes(v))throw Error("missing factor edge");if(i>=b){if(synd(cur)!==data.s)throw Error("wrong slice");let p=quotient(cur);let ls=data.lines.find(L=>L[0]===bj[i]&&p.every((v,j)=>j===bj[i]||v===L[1][j]));if(!ls)throw Error("wrong data edge")}
 cur[i]=v;V.push(key(cur));steps++};
 let exceptional=!oncase&&data.moves.length===0&&L[e]===T&&T>0;
 if(exceptional){exc++;for(let v of P[e].slice(1))move(e,v)}
 else if(oncase){let l=last[e];for(let j=1;j<T;j++){let [i,v]=allsteps[(l+j)%T];move(i,v)}if(cur[e]!==G[e].opp[y[e]])throw Error("wrong predecessor");for(let [i,v]of data.moves)move(i,v);move(e,y[e])}
 else{for(let v of P[e].slice(1))move(e,v);move(e,G[e].opp[y[e]]);for(let i=0;i<b;i++)if(i!==e)for(let v of P[i].slice(1))move(i,v);for(let [i,v]of data.moves)move(i,v);move(e,y[e])}
 if(key(cur)!==Y||steps!==h+(!oncase&&!exceptional?2:0))throw Error("bad length/endpoint");if(new Set(V).size!==V.length)throw Error("nonsimple");
 for(let v of V.slice(1,-1)){if(seenV.has(v))throw Error("shared vertex");seenV.add(v)}
 for(let j=1;j<V.length;j++){let k=[V[j-1],V[j]].sort().join("|");if(seenE.has(k))throw Error("shared edge");seenE.add(k);edges++}routes++;
 }pairs++
 }
 // Force every majority cardinality, both zero and nonzero delta, off-path exceptions,
 // multiple-step paths, all symmetric/asymmetric control tuples and data equality.
 for(let trial=0;trial<Math.min(60,12*(C+1));trial++){
 let x=G.map(g=>rng()%g.n),y=[...x];for(let i=b;i<n;i++)if(trial%7!==0)y[i]=rng()%G[i].n;
 let s=type(x,y).s,delta=trial%2===0?0:rng()%(1<<r),desired=s^delta,cor=synd(y)^desired;
 if(cor)y[C*cor]=G[C*cor].opp[y[C*cor]];
 // fix controls equal then deliberately set chosen clone membership on or off.
 for(let i=0;i<b;i++)x[i]=y[i];
 let count=trial%(C+1);
 for(let j=0;j<C;j++){let i=C*delta+j,g=G[i];if(j<count){let opts=Array.from({length:g.n},(_,u)=>u).filter(u=>g.paths[u][y[i]].includes(g.opp[y[i]]));x[i]=opts.sort((a,b)=>g.paths[b][y[i]].length-g.paths[a][y[i]].length)[0]}else if(trial%3===0){let opts=Array.from({length:g.n},(_,u)=>u).filter(u=>!g.paths[u][y[i]].includes(g.opp[y[i]]));x[i]=opts.at(-1)}}
 for(let k=0;k<trial%6;k++){let i=rng()%b;if(label(i)!==delta)x[i]=rng()%G[i].n}
 check(x,y)
 }
 // single changed factor, no data, force label of i0 and off-path h_i; ensure direct fallback replay.
 for(let j=0;j<Math.min(12,b);j++){
 let y=G.map(g=>rng()%g.n),x=[...y],s=type(x,y).s,delta=label(j),cor=synd(y)^s^delta;
 if(cor)y[C*cor]=G[C*cor].opp[y[C*cor]];x=[...y];
 let g=G[j],opts=Array.from({length:g.n},(_,u)=>u).filter(u=>u!==y[j]&&!g.paths[u][y[j]].includes(g.opp[y[j]]));if(opts.length){x[j]=opts.at(-1);check(x,y)}
 // distance-one control pair
 x=[...y];x[j]=g.opp[y[j]];check(x,y)
 }
 for(let i=b;i<n;i++){let x=G.map(g=>0),y=[...x];y[i]=G[i].A[0][0];check(x,y)}
}
console.log(JSON.stringify({pairs,routes,edges,on,off,exc,zero,short,nonbinary,multistep,nonbipartite}));


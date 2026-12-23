// Exact integer replay of common threshold rounding and minimum-cut lex tie.
// Coordinates all have denominator Q; welfare values and capacities are scaled by Q.
const Q=100;let seed=93841297;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
function util(x,a,z){if(!a.length)return Math.max(x,Q-x);return Math.min(...a.map(j=>Math.abs(z[j]-x)))}
function welfare(xs,as,z){return xs.reduce((s,x,i)=>s+util(x,as[i],z),0)}
function solve(xs,as,k){
 const n=xs.length,sz=k+n+2,s=sz-2,t=sz-1,c=Array.from({length:sz},()=>Array(sz).fill(0));
 const b=xs.map(x=>Math.abs(Q-2*x)),H=b.reduce((a,v,i)=>a+(as[i].length?v:0),0)+Q;
 for(let i=0;i<n;i++){if(!as[i].length)continue;const a=k+i;if(2*xs[i]<=Q){c[s][a]=b[i];for(let j of as[i])c[a][j]=H}else{c[a][t]=b[i];for(let j of as[i])c[j][a]=H}}
 let p; function bfs(){p=Array(sz).fill(-1);p[s]=s;let q=[s];for(let h=0;h<q.length;h++){let u=q[h];for(let v=0;v<sz;v++)if(p[v]<0&&c[u][v]>0){p[v]=u;q.push(v)}}return p[t]>=0}
 while(bfs()){let f=Infinity;for(let v=t;v!==s;v=p[v])f=Math.min(f,c[p[v]][v]);for(let v=t;v!==s;v=p[v]){let u=p[v];c[u][v]-=f;c[v][u]+=f}}
 return Array.from({length:k},(_,j)=>p[j]>=0?Q:0);
}
let cases=0,ties=0,checks=0;
for(let rep=0;rep<1000;rep++){
 let k=1+rnd(10),n=1+rnd(16),xs=Array.from({length:n},()=>rnd(Q+1)),as=Array.from({length:n},()=>Array.from({length:k},(_,j)=>j).filter(()=>rnd(7)<3));
 if(rep%10===0)xs.fill(Q/2);if(rep%11===0)as.fill([]);
 let best=-1,zbest,count=0;for(let mask=0;mask<(1<<k);mask++){let z=Array.from({length:k},(_,j)=>((mask>>(k-1-j))&1)*Q),w=welfare(xs,as,z);if(w>best){best=w;zbest=z;count=1}else if(w===best)count++}
 let got=solve(xs,as,k);if(got.some((z,j)=>z!==zbest[j]))throw Error("lex mismatch");
 if(count>1)ties++;
 let y=Array.from({length:k},()=>rnd(Q+1));
 for(let i=0;i<n;i++){let E=0;for(let u=1;u<=Q;u++)E+=util(xs[i],as[i],y.map(v=>v>=u?Q:0));if(E<Q*util(xs[i],as[i],y))throw Error("threshold inequality");checks++}
 if(best<welfare(xs,as,y))throw Error("continuous exceeds optimal endpoint");cases++;
}
console.log(JSON.stringify({cases,lex_ties:ties,agent_threshold_checks:checks}));

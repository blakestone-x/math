
function exact(n,adj){
 const full=(1<<n)-1,memo=new Int8Array(1<<n);memo.fill(-1);memo[full]=0;
 function frontier(S){let f=0;for(let i=0;i<n;i++)if(S>>i&1)f|=adj[i];return f&~S&full}
 function win(S){if(memo[S]>=0)return memo[S];if(S===0){for(let i=0;i<n;i++)if(!win(1<<i))return memo[S]=1;return memo[S]=0}
  const F=frontier(S);for(let a=F;a;a=(a-1)&F)if(!win(S|a))return memo[S]=1;return memo[S]=0}
 return {win,frontier,full};
}
function predictedSplit(n,k,adj,S){
 const full=(1<<n)-1,C=(1<<k)-1,I=full^C;
 let Z=0;for(let c=0;c<k;c++)if(!(adj[c]&I))Z|=1<<c;
 const privateSet=v=>{let mask=0;for(let c=0;c<k;c++)if((adj[c]&I)===(1<<v))mask|=1<<c;return mask};
 if(S===0){if(n===1)return 1;if(I===0)return 0;if(Z)return 1;for(let v=k;v<n;v++)if(!privateSet(v))return 1;return 0}
 if(!(S&C)){const v=31-Math.clz32(S);return !Z&&privateSet(v)?1:0}
 let F=0;for(let v=0;v<n;v++)if(S>>v&1)F|=adj[v];F&=full^S;
 let W=full^S^F;
 for(let v=0;v<n;v++)if((F>>v&1)&&!(adj[v]&W))return 1;
 return 0;
}
function connected(n,adj,S){if(!S)return true;let R=S&-S;
 while(true){let R1=R;for(let i=0;i<n;i++)if(R>>i&1)R1|=adj[i]&S;if(R1===R)return R===S;R=R1}}
function checkSplit(N=7){let graphs=0,states=0;
 for(let n=1;n<=N;n++)for(let k=1;k<=n;k++)for(let edges=0;edges<(1<<(k*(n-k)));edges++){
  let adj=Array(n).fill(0),C=(1<<k)-1;for(let c=0;c<k;c++)adj[c]=C^(1<<c);
  for(let c=0;c<k;c++)for(let i=k;i<n;i++)if(edges>>(c*(n-k)+(i-k))&1){adj[c]|=1<<i;adj[i]|=1<<c}
  if(!connected(n,adj,(1<<n)-1))continue;graphs++;const ex=exact(n,adj);
  for(let S=0;S<=ex.full;S++)if(connected(n,adj,S)){states++;const a=ex.win(S),b=predictedSplit(n,k,adj,S);if(a!==b)throw Error("split mismatch "+JSON.stringify({n,k,edges,S,a,b}))}
 }return {graphs,states}
}
function blockResult(n,adj,S){
 if(S===0){for(let v=0;v<n;v++)if(!blockResult(n,adj,1<<v))return 1;return 0}
 const d=Array(n).fill(-1),q=[];for(let i=0;i<n;i++)if(S>>i&1){d[i]=0;q.push(i)}
 for(let j=0;j<q.length;j++)for(let i=0;i<n;i++)if((adj[q[j]]>>i&1)&&d[i]<0){d[i]=d[q[j]]+1;q.push(i)}
 const ch=Array.from({length:n},()=>[]);
 for(let v=0;v<n;v++)if(d[v]>=2){const parent=[];for(let u=0;u<n;u++)if((adj[v]>>u&1)&&d[u]===d[v]-1)parent.push(u);
  if(parent.length!==1)throw Error("multiple block predecessors");ch[parent[0]].push(v)}
 const w=Array(n).fill(0);for(let j=q.length-1;j>=0;j--){const v=q[j];if(d[v]>=1)w[v]=ch[v].every(u=>!w[u])?1:0}
 return q.some(v=>d[v]===1&&w[v])?1:0;
}
function checkBlock(N=8){let graphs=0,states=0,seen=new Set();
 function visit(n,adj){const key=n+":"+adj.join(",");if(seen.has(key))return;seen.add(key);graphs++;const ex=exact(n,adj);
  for(let S=0;S<=ex.full;S++)if(connected(n,adj,S)){states++;const a=ex.win(S),b=blockResult(n,adj,S);if(a!==b)throw Error("block mismatch "+JSON.stringify({n,adj,S,a,b}))}
  for(let p=0;p<n;p++)for(let t=1;n+t<=N;t++){const next=n+t,ad=adj.concat(Array(t).fill(0)),mask=(1<<p)|((1<<next)-(1<<n));ad[p]|=mask^(1<<p);for(let v=n;v<next;v++)ad[v]=mask^(1<<v);visit(next,ad)}
 }visit(1,[0]);return {graphs,states}
}

let rng=123456789;function rand(n){rng=(Math.imul(rng,1664525)+1013904223)>>>0;return rng%n}
function graph(n,p){let a=Array(n).fill(0);for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rand(100)<p){a[i]|=1<<j;a[j]|=1<<i}return a}
function comp(n,adj,S){const out=[];while(S){let R=S&-S;while(true){let U=R;for(let i=0;i<n;i++)if(R>>i&1)U|=S&adj[i];if(U===R)break;R=U}out.push(R);S^=R}return out}
function checkModular(trials=3000){
 let graphs=0,states=0;
 for(let t=0;t<trials;t++){
  let q=2+rand(4),Q;do{Q=graph(q,20+rand(70))}while(!connected(q,Q,(1<<q)-1));
  let H=[],starts=[],masks=[],n=0;
  for(let i=0;i<q;i++){let k=1+rand(Math.min(4,10-n-(q-i-1)));starts.push(n);masks.push(((1<<k)-1)<<n);H.push(graph(k,rand(101)));n+=k}
  let adj=[];for(let i=0;i<q;i++){let cross=0;for(let j=0;j<q;j++)if(Q[i]>>j&1)cross|=masks[j];for(let a of H[i])adj.push((a<<starts[i])|cross)}
  const ge=exact(n,adj),qe=exact(q,Q);
  const hs=H.map((a,i)=>comp(a.length,a,(1<<a.length)-1).map(J=>{
   let vs=[];for(let j=0;j<a.length;j++)if(J>>j&1)vs.push(j);
   let ad=vs.map(v=>vs.reduce((acc,u,k)=>acc|((a[v]>>u&1)<<k),0));return {J,vs,ex:exact(vs.length,ad)}
  }));
  function pred(S){if(S===0){for(let i=0;i<q;i++)if(H[i].length===1){if(!qe.win(1<<i))return 1}else if(hs[i].some(c=>c.ex.win(0)))return 1;return 0}
   let R=0,partial=0,idx=-1;for(let i=0;i<q;i++)if(S&masks[i]){R|=1<<i;idx=i;if((S&masks[i])!==masks[i])partial|=1<<i}
   if((R&(R-1))!==0)return partial?1:qe.win(R);
   if(!partial)return qe.win(R);
   let occ=S>>starts[idx]&((1<<H[idx].length)-1),c=hs[idx].find(c=>(c.J&occ)===occ);
   if(!c)throw Error("module component mismatch");
   let pos=c.vs.reduce((a,v,k)=>a|((occ>>v&1)<<k),0);return c.ex.win(pos);
  }
  graphs++;for(let S=0;S<=ge.full;S++)if(connected(n,adj,S)){states++;const a=ge.win(S),b=pred(S);if(a!==b)throw Error("substitution mismatch "+JSON.stringify({q,Q,H,S,a,b}))}
 }
 return {graphs,states}
}

const result=checkModular(3000);if(result.graphs!==3000||result.states!==1905592)throw Error("count mismatch");console.log(result);


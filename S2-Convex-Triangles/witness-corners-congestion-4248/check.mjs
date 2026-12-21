const combos=(arr,k)=>{const out=[];function run(i,v){if(v.length===k){out.push(v);return;}for(;i<=arr.length-(k-v.length);i++)run(i+1,[...v,arr[i]]);}run(0,[]);return out;};
function clockwise(n,v,a){return (a-v+n)%n;}
function conflict(n,p,q){const shared=p.filter(x=>q.includes(x));if(shared.length!==1)return false;const a=shared[0],sort=(x,y)=>x-y,[i,j]=p.filter(x=>x!==a).map(x=>clockwise(n,a,x)).sort(sort),[k,l]=q.filter(x=>x!==a).map(x=>clockwise(n,a,x)).sort(sort);return i<k&&l<j||k<i&&j<l;}
function verify(n,H){
 const vs=Array.from({length:n},(_,i)=>i),pairs=combos(vs,2),sets=Array.from({length:n},()=>Array.from({length:n},()=>new Set()));
 for(const edge of H)for(const [a,b] of combos(edge,2)){const c=edge.find(x=>x!==a&&x!==b);sets[a][b].add(c);sets[b][a].add(c);}
 let cert=0,red=[];
 for(const [u,v] of pairs){
   const w=[...sets[u][v]].sort((a,b)=>clockwise(n,u,a)-clockwise(n,u,b)),s=w.filter(x=>clockwise(n,u,x)<clockwise(n,u,v)),t=w.filter(x=>clockwise(n,u,x)>clockwise(n,u,v));
   if(!s.length||!t.length)continue;
   red.push([u,v]);cert+=Math.max(0,s.length*t.length-2);
   for(const y of s)for(const z of t)for(const e of sets[y][z]){
     if(e===u && y===s.at(-1) && z===t[0])continue;
     if(e===v && y===s[0] && z===t.at(-1))continue;
     throw Error(JSON.stringify({n,H,u,v,y,z,e}));
   }
 }
 const missing=pairs.filter(([a,b])=>!sets[a][b].size);
 if(cert>(n-3)*missing.length)throw Error("corner total");
 if(n>=6){
  let matchPairs=0;const map=new Map();
  for(const [a,b] of red){const h=(a+b)%n;if(!map.has(h))map.set(h,[]);map.get(h).push([a,b]);}
  for(const M of map.values())matchPairs+=M.length*(M.length-1)/2;
  if(matchPairs>(n-5)*missing.length)throw Error(JSON.stringify({n,H,matchPairs,missing:missing.length}));
 }
 return sets;
}
const counts={};
for(let n=3;n<=6;n++){
 const T=combos(Array.from({length:n},(_,i)=>i),3),m=T.length,adj=T.map((t,i)=>T.reduce((a,u,j)=>a|(i!==j&&conflict(n,t,u)?1<<j:0),0)),out=[];
 let count=0;function visit(state){verify(n,out);count++;while(state){const v=state&-state,j=31-Math.clz32(v);state^=v;out.push(T[j]);visit(state&~adj[j]);out.pop();}}
 visit((1<<m)-1);counts[n]=count;
}
for(let n=6;n<=100;n++){
 const H=[]; for(let b=4;b<n;b++)H.push([0,1,b],[1,2,b],[2,3,b]);
 if(H.some((t,i)=>H.slice(i+1).some(u=>conflict(n,t,u))))throw Error("construction");
 const sets=verify(n,H);if(sets[0][3].size)throw Error("shadow present");
 const residues=new Set();for(let c=4;c<n-1;c++){if(!sets[1][c+1].has(0)||!sets[2][c].has(3))throw Error("bad witness");residues.add((2+c)%n);}
 if(residues.size!==n-5)throw Error("not saturated");
}
console.log(counts);
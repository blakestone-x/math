// Exact signed flag involution, no inverse arrow reuse, face-count check.
function perm(a){if(a.length===0)return [[]];return a.flatMap((x,i)=>perm(a.slice(0,i).concat(a.slice(i+1))).map(b=>[x,...b]));}
function graph(n,edges){
 const adj=Array.from({length:n},()=>[]),idx=new Map(),darts=[];
 edges.forEach(([u,v],e)=>{adj[u].push(v);adj[v].push(u);idx.set(u+":"+v,darts.length);darts.push([u,v,e]);idx.set(v+":"+u,darts.length);darts.push([v,u,e]);});
 const rotations=adj.map(a=>perm(a.slice(1)).map(p=>[a[0],...p]));
 let checked=0,faces=0,flags=0;
 function run(ro,mask){
 const m=darts.length,phi=Array(2*m),rev=Array(2*m),arrow=Array(2*m);
 for(let j=0;j<m;j++)for(let b=0;b<2;b++){
   const [u,v,e]=darts[j],s=b?1:-1,rr=ro[v],x=rr[(rr.indexOf(u)+s+rr.length)%rr.length],k=idx.get(v+":"+x),e2=darts[k][2],tau=(mask>>e2&1)?1:-1,tau0=(mask>>e&1)?1:-1;
   const h=2*j+b;phi[h]=2*k+(s*tau===1?1:0);rev[h]=2*idx.get(v+":"+u)+(-s*tau0===1?1:0);
   arrow[h]=v+":"+(s===1?u:x)+":"+(s===1?x:u);
 }
 let visited=new Set(),used=new Set(),cnt=0;
 for(let h=0;h<phi.length;h++){
  if(rev[rev[h]]!==h||rev[h]===h||phi[rev[phi[h]]]!==rev[h])throw Error("reversal");
  if(visited.has(h))continue;
  let a=[],x=h;
  do{if(visited.has(x))throw Error("unexpected seen");a.push(x);visited.add(x);x=phi[x]}while(x!==h);
  let set=new Set(a);for(let y of a){if(set.has(rev[y]))throw Error("same cycle");if(used.has(arrow[y]))throw Error("local arrow reused");used.add(arrow[y]);}
  // Opposite orientation is now discarded with this face.
  for(let y of a){if(visited.has(rev[y]))throw Error("reverse already visited");visited.add(rev[y])}
  cnt++;
 }
 if(used.size!==m||visited.size!==2*m)throw Error("arrow total");
 checked++;faces+=cnt;flags+=2*m;
 }
 function rec(ro,i){
 if(i===n){for(let mask=0;mask<(1<<edges.length);mask++)run(ro,mask);return;}
 for(let p of rotations[i])rec(ro.concat([p]),i+1)
 }rec([],0);return {checked,faces,flags};
}
const K=n=>Array.from({length:n},(_,u)=>Array.from({length:n-u-1},(_,i)=>[u,u+i+1])).flat();
const K23=Array.from({length:2},(_,u)=>Array.from({length:3},(_,v)=>[u,v+2])).flat();
console.log(JSON.stringify({K3:graph(3,K(3)),K4:graph(4,K(4)),K23:graph(5,K23)}));

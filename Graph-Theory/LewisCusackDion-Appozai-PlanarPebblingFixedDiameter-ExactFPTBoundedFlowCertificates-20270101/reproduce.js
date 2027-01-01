// Exhaustive bounded-flow certificate diagnostic, independent of MSO.
let graphs=0,configs=0,queries=0,positive=0;
function perms(a){return !a.length?[[]]:a.flatMap((x,i)=>perms(a.filter((_,j)=>j!==i)).map(p=>[x,...p]));}
for(let n=1;n<=4;n++){
 let edges=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)edges.push([i,j]);
 let orders=perms([...Array(n).keys()]);
 for(let mask=0;mask<(1<<edges.length);mask++){
  let A=Array.from({length:n},()=>[]),dist=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?0:99));
  edges.forEach(([i,j],k)=>{if(mask>>k&1){A[i].push(j);A[j].push(i);dist[i][j]=dist[j][i]=1;}});
  for(let k=0;k<n;k++)for(let i=0;i<n;i++)for(let j=0;j<n;j++)dist[i][j]=Math.min(dist[i][j],dist[i][k]+dist[k][j]);
  let d=Math.max(...dist.flat());if(d===99)continue;graphs++;
  let D=[...Array(n).keys()].map(i=>Array.from({length:n},(_,j)=>+(i===j)));
  for(let i=0;i<n;i++)for(let j=i;j<n;j++)D.push(Array.from({length:n},(_,k)=>+(k===i)+ +(k===j)));
  let memo=new Map();
  function bfs(c){
   let key=c.join(',');if(memo.has(key))return memo.get(key);
   let out=0;D.forEach((z,k)=>{if(z.every((x,i)=>x<=c[i]))out|=1<<k;});
   for(let i=0;i<n;i++)if(c[i]>=2)for(let j of A[i]){
    let x=c.slice();x[i]-=2;x[j]++;out|=bfs(x);
   }
   memo.set(key,out);return out;
  }
  function cert(c,z){
   let B=2*z.reduce((a,b)=>a+b,0)*2**d;
   for(let p of orders){
    let rank=[];p.forEach((x,k)=>rank[x]=k);
    let incoming=Array(n).fill(0),future=p.map((v,k)=>A[v].filter(x=>rank[x]>k));
    function step(k){
     if(k===n)return true;
     let v=p[k],cap=Math.min(B,Math.floor((c[v]+incoming[v]-z[v])/2));
     if(cap<0)return false;
     function allocate(j,free){
      if(j===future[k].length)return step(k+1);
      let u=future[k][j];
      for(let x=0;x<=Math.min(free,B-incoming[u]);x++){
       incoming[u]+=x;let yes=allocate(j+1,free-x);incoming[u]-=x;if(yes)return true;
      }
      return false;
     }
     return allocate(0,cap);
    }
    if(step(0))return true;
   }
   return false;
  }
  for(let code=0;code<4**n;code++){
   let c=Array.from({length:n},(_,i)=>Math.floor(code/4**i)%4);configs++;let exact=bfs(c);
   D.forEach((z,k)=>{let yes=cert(c,z),want=Boolean(exact>>k&1);queries++;positive+=+yes;if(yes!==want)throw Error(JSON.stringify({n,mask,c,z,yes,want}));});
  }
 }
}
console.log("PASS", {graphs,configs,queries,positive});

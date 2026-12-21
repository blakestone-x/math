let checked=0;
for(const [a,b] of [[4,6],[4,8],[6,10],[10,14],[14,22]]){
 for(let h=3;h<=7;h++){
  const L=a*(h-1)+2;
  let edges=[], A=Array.from({length:L+1},(_,j)=>j), B=[L+1], next=L+2;
  const add=(u,v,ind)=>edges.push([u,v,ind]);
  for(let j=1;j<=L;j++)add(A[j-1],A[j],j===1?1:j);
  for(let t=1;t<h-1;t++)add(A[a*t],next++,a*t+1);
  for(let t=0;t<h-1;t++) for(let i=1;i<=a;i++){
   let j=1+t*a+i;
   if(i<=(b-a)/2){let u=B[B.length-1],v=next++,w=next++;B.push(v,w);add(u,v,j);add(v,w,j);}
   let u=B[B.length-1],v=next++;B.push(v);add(u,v,j);
  }
  if(B.length!==1+b*(h-1))throw Error('B length');
  for(let t=1;t<h-1;t++)add(B[b*t],next++,a*t+1);
  let v=B[B.length-1],w=next++,z=next++,leaf=next++;
  add(v,w,L);add(w,z,L);add(v,leaf,L);
  let weights=Array(L+1).fill(0);
  for(let [u,v,j] of edges)weights[j]++;
  if(Math.max(...weights)>6)throw Error('virtual weights');
  for(let m of [5,9,17,25,41]) for(let e=0;e<m;e++)for(let x of [e,e+1]){
   let y=2*e+1-x, sink=x%2===0?0:m;
   let d=Math.min(L-2,Math.abs(x-sink));let walk=[x];
   for(let i=0;i<(L-d)/2;i++)walk.push(y,x);
   for(let i=1;i<=d;i++)walk.push(x+i*Math.sign(sink-x));
   if(walk.length!==L+1||walk[1]!==y)throw Error('first step');
   const phi=Array(next);A.forEach((v,i)=>phi[v]=walk[i]);
   B[0]=L+1;phi[B[0]]=walk[1];let k=0;
   for(let t=0;t<h-1;t++)for(let i=1;i<=a;i++){let j=1+t*a+i;if(i<=(b-a)/2){phi[B[++k]]=walk[j];phi[B[++k]]=walk[j-1];}phi[B[++k]]=walk[j];}
   for(let t=0;t<h-2;t++)phi[edges[L+t][1]]=walk[a*(t+1)+1];
   for(let t=0;t<h-2;t++)phi[edges[L+(h-2)+b*(h-1)+t][1]]=walk[a*(t+1)];
   phi[w]=walk[L];phi[z]=walk[L-1];phi[leaf]=walk[L];
   let q=Array(m+1).fill(0),dsrc=Array(next).fill(0),ell=Array(m).fill(0),virt=Array(m).fill(0);
   for(let [u,v] of edges){dsrc[u]++;dsrc[v]++;if(Math.abs(phi[u]-phi[v])!==1)throw Error('not hom');ell[Math.min(phi[u],phi[v])]++;}
   for(let u=0;u<next;u++)if(u!==A[0]&&u!==B[0])q[phi[u]]+=dsrc[u]-2;
   if(q.some((v,j)=>v!==(j===walk[L]?-2:0)))throw Error('charge');
   for(let j=1;j<=L;j++)virt[Math.min(walk[j-1],walk[j])]+=weights[j];
   if(ell.some((v,j)=>v!==virt[j]))throw Error('load');checked++;
  }
 }
}
if (checked!==4850) throw Error('wrong test count');
console.log(`PASS ${checked} lifted-map comparisons`);

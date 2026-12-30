// Exact integer weighted graph orientation diagnostics for m=2..5.
function allPerms(v){if(!v.length)return [[]];return v.flatMap((x,i)=>allPerms(v.slice(0,i).concat(v.slice(i+1))).map(p=>[x,...p]))}
let totals={connected:0,orientations:0,orders:0,bipartite:0,uniformComplete:0};
for(let m=2;m<=5;m++){
 let es=[];for(let i=0;i<m;i++)for(let j=i+1;j<m;j++)es.push([i,j]);let orders=allPerms(Array.from({length:m},(_,i)=>i)),base=m<5?3:2;
 for(let k=0;k<base**es.length;k++){
  let x=k,edges=[],d=Array(m).fill(0),B=0;
  for(let [i,j] of es){let w=x%base;x=Math.floor(x/base);if(w){edges.push([i,j,w]);d[i]+=w;d[j]+=w;B+=w}}
  let seen=new Set([0]);for(let z=0;z<m;z++)for(let [i,j]of edges){if(seen.has(i)||seen.has(j)){seen.add(i);seen.add(j)}}if(seen.size!==m)continue;
  // denominator product, exact integer arithmetic within <2^53 for these fixtures.
  let D=d.reduce((a,b)=>a*b,1),coeff=d.map(a=>D/a),best=-1,bestOrder=-1;
  let val=b=>b.reduce((s,z,i)=>s+coeff[i]*z*z,0);
  for(let mask=0;mask<2**edges.length;mask++){let b=Array(m).fill(0);edges.forEach(([i,j,w],e)=>b[mask>>e&1?i:j]+=w);best=Math.max(best,val(b));totals.orientations++}
  for(let p of orders){let rank=Array(m);p.forEach((i,j)=>rank[i]=j);let b=Array(m).fill(0);for(let [i,j,w]of edges)b[rank[i]>rank[j]?i:j]+=w;bestOrder=Math.max(bestOrder,val(b));totals.orders++}
  if(best!==bestOrder)throw Error('acyclic');
  let bip=false;for(let mask=0;mask<2**m;mask++)if(edges.every(([i,j])=>(mask>>i&1)!==(mask>>j&1)))bip=true;
  let unif=edges.length===es.length&&edges.every(([i,j,w])=>w===edges[0][2]);
  if((best===B*D)!==bip||best>B*D)throw Error('bipartite');
  if(3*(m-1)*best < (2*m-1)*B*D||((3*(m-1)*best===(2*m-1)*B*D)!==unif))throw Error('sharp');
  totals.connected++;if(bip)totals.bipartite++;if(unif)totals.uniformComplete++;
 }
}
console.log(JSON.stringify(totals));
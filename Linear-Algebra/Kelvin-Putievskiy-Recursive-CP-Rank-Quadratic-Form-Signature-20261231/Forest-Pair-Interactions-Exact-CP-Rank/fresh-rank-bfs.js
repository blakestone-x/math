// Exhaustive actual CP rank over F2, all binary scalar forest profiles.
function audit(D){
const dim=1<<D, gens=[];
for(let t=0;t<3**D;t++){let v=1,k=t;for(let i=0;i<D;i++){let a=k%3+1;k=(k-a+1)/3;let z=0;for(let m=0;m<(1<<i);m++)if(v>>m&1){if(a&1)z|=1<<m;if(a&2)z|=1<<(m+(1<<i));}v=z;}gens.push(v)}
const dist=new Int8Array(1<<dim);dist.fill(-1);dist[0]=0;const Q=[0];for(let q=0;q<Q.length;q++){let x=Q[q];for(let g of gens){let y=x^g;if(dist[y]<0){dist[y]=dist[x]+1;Q.push(y)}}}
let pairs=[];for(let i=0;i<D;i++)for(let j=i+1;j<D;j++)pairs.push([i,j]);
let total=0,counts={},ambiguous=0,forestN=0,d0Count=0,miss=0;
for(let e=0;e<(1<<pairs.length);e++){
let edges=pairs.filter((_,k)=>(e>>k)&1),p=Array.from({length:D},(_,i)=>i),deg=Array(D).fill(0);function root(i){while(p[i]!=i)i=p[i];return i};let ok=true;for(let [i,j] of edges){if(root(i)==root(j)){ok=false;break};p[root(i)]=root(j);deg[i]++;deg[j]++}if(!ok)continue;
forestN++;for(let a=0;a<(1<<D);a++)for(let c=0;c<2;c++){
let d=0;for(let i=0;i<D;i++)if(!deg[i]&&(a>>i&1))d++;
let b=edges.length, C=new Set();if(!d){d0Count++;for(let k=0;k<(1<<(2*b));k++){let a2=0,s=0;edges.forEach(([i,j],q)=>{let x=k>>(2*q)&1,y=k>>(2*q+1)&1;a2^=x<<i;a2^=y<<j;s^=x&y});if(a2===a)C.add(s)}if(C.size===2)ambiguous++;if(!C.has(c))miss++}
let pred=b+(d||(+!C.has(c)));let v=c;for(let i=0;i<D;i++)v|=(a>>i&1)<<(1<<i);for(let [i,j] of edges)v|=1<<((1<<i)+(1<<j));if(dist[v]!==pred)throw Error(JSON.stringify({D,e,a,c,pred,trueRank:dist[v]}));total++;counts[pred]=(counts[pred]||0)+1;
}}
return {D,generators:gens.length,states:Q.length,forestN,total,d0Count,ambiguous,miss,counts}
}
console.log(JSON.stringify([audit(2),audit(3),audit(4)]));


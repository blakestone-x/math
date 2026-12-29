// Independent deterministic sample checks of the all-finite two-helper construction.
// These test the forward witnesses and every distance; they are not a hardness proof.
let result={cases:0,entries:0};let seed=603;
let rnd=()=>((seed=(seed*1664525+1013904223)>>>0)/2**32);
for(let p=1;p<=12;p++)for(let trial=0;trial<80;trial++)for(let interval of [false,true]){
 let N=2*p+10,b=p,a=p+1,sz=p+5;
 let I=Array.from({length:3},()=>{let a=Array.from({length:interval?2*p:p},(_,i)=>i+1);for(let i=a.length-1;i>0;i--){let j=Math.floor(rnd()*(i+1));[a[i],a[j]]=[a[j],a[i]]}return Array.from({length:p},(_,x)=>interval?[Math.min(a[2*x],a[2*x+1]),Math.max(a[2*x],a[2*x+1])]:[a[x],a[x]])});
 let less=(x,y)=>I.every(c=>c[x][1]<c[y][0]);
 let D=Array.from({length:sz},(_,i)=>Array.from({length:sz},(_,j)=>i===j?0:(i<p+2)!=(j<p+2)?1:i>=p||j>=p?2:less(j,i)?4:2));
 let edges=[];
 for(let c=0;c<3;c++){
  let col=p+2+c;
  edges.push([a,col,[5*N+3,5*N+2,1][c]],[b,col,[2*N-1,2*N+1,4*N-1][c]]);
  for(let i=0;i<p;i++) for(let t of new Set(I[c][i]))edges.push([i,col,(c+1)*N+t+(c===1?1:0)]);
 }
 let dist=Array.from({length:sz},(_,i)=>Array.from({length:sz},(_,j)=>i===j?0:Infinity));
 edges.sort((a,b)=>a[2]-b[2]);
 if(new Set(edges.map(e=>e[2])).size!==edges.length)throw Error('tie');
 for(let [a,b,t]of edges){for(let i=0;i<sz;i++){let da=dist[i][a],db=dist[i][b];dist[i][b]=Math.min(db,da+1);dist[i][a]=Math.min(da,db+1)}}
 for(let i=0;i<sz;i++)for(let j=0;j<sz;j++){if(D[i][j]!==dist[i][j])throw Error(`bad ${p} ${i} ${j} ${D[i][j]} ${dist[i][j]}`);result.entries++}
 result.cases++;
}
console.log(JSON.stringify(result));

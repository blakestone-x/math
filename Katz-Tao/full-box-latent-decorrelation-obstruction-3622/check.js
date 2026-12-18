console.log(JSON.stringify((()=>{
const rr = [[0]], ww = [7];
for (let i=1;i<=8;i++){rr.push([0,i]); ww.push(7);}
for (let i=1,e=9;i<=8;i++)for(let j=i+1;j<=8;j++,e++){
  rr.push([0,i,j],[e],[e,i],[e,j],[e,i,j]); ww.push(6,7,7,7,7);
}
const N=rr.length;
if(N!==149 || ww.reduce((a,b)=>a+b)!==145*7) throw Error("row data");
function pop(x){let r=0;for(;x;x>>=1)r+=x&1;return r;}
let pairs=0, minNumer=16, maxDiameter=0, maxSupport=0;
for(let i=0;i<N;i++)for(let j=0;j<i;j++){
  const u=[...new Set([...rr[i],...rr[j],1,9])];
  const ma=rr[i].reduce((a,b)=>a|(1<<u.indexOf(b)),0),
        mb=rr[j].reduce((a,b)=>a|(1<<u.indexOf(b)),0);
  const dist=Array(16).fill(0);
  for(let t=0;t<(1<<u.length);t++){
    const ba=(t>>u.indexOf(1))&1, bb=(t>>u.indexOf(9))&1;
    dist[4*pop(t&ma)+pop(t&mb)]+=(ba===bb?1:3)*(1<<(8-u.length));
  }
  if(dist.reduce((a,b)=>a+b)!==512)throw Error("probability");
  const status=dist.flatMap((n,k)=>n?[k]:[]); 
  maxSupport=Math.max(maxSupport,status.length);
  minNumer=Math.min(minNumer,...status.map(k=>dist[k]));
  for(const a of status){
    const d=Array(16).fill(-1), q=[a]; d[a]=0;
    for(let k=0;k<q.length;k++)for(const b of status){
      if(d[b]<0&&(Math.floor(q[k]/4)===Math.floor(b/4)||q[k]%4===b%4)){
        d[b]=d[q[k]]+1;q.push(b);
      }
    }
    if(q.length!==status.length)throw Error("disconnected");
    maxDiameter=Math.max(maxDiameter,...q.map(k=>d[k]));
  }
  pairs++;
}
return {N,pairs,maxSupport,maxDiameter,minNumer,denom:512};
})()));

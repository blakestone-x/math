// Exact integer minimal-event diagnostic for Glynn--Mandjes two-customer identification.
function check(){
let graphs=0, configs=0, pairChecks=0, selfChecks=0, paths=0;
for(let n=1;n<=3;n++){
 const specs=[];for(let i=0;i<n;i++){for(let j=0;j<n;j++)if(j!==i)specs.push([i,j]);specs.push([i,-1]);}
 for(let mask=0;mask<(1<<specs.length);mask++){
  const a=Array.from({length:n},()=>Array(n+1).fill(0n)); // exit at n
  for(let h=0;h<specs.length;h++)if(mask>>h&1){const [i,j]=specs[h];a[i][j<0?n:j]=BigInt(1+((mask+3*i+5*(j+1))%4));}
  const L=Array(n).fill(Infinity);
  for(let i=0;i<n;i++)if(a[i][n]>0n)L[i]=1;
  for(let t=0;t<n;t++)for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(i!==j&&a[i][j]>0n)L[i]=Math.min(L[i],1+L[j]);
  if(L.some(x=>!Number.isFinite(x)))continue;
  graphs++;
  const Ps=Array.from({length:n},(_,i)=>{const out=[];function rec(v,route,w){if(L[v]===1){if(a[v][n])out.push([route,w*a[v][n]]);return;}for(let j=0;j<n;j++)if(a[v][j]&&L[j]===L[v]-1)rec(j,[...route,j],w*a[v][j]);}rec(i,[i],1n);return out;});
  paths+=Ps.reduce((x,p)=>x+p.length,0);
  for(let sm=0;sm<(1<<n);sm++){
   configs++;for(let i=0;i<n;i++)a[i][i]=(sm>>i&1)?BigInt(1+((mask+i)%5)):0n;
   // State (A station or -1, B station, head flag 0=A /1=B when co-located).
   // Exact event products of all service sequences terminating B at precisely h events.
   function count(A,B,head,h){
    if(!h)return 0n;
    let out=0n;
    for(let lab=0;lab<2;lab++){
     const v=lab===0?A:B;
     if(v<0 || (A===B&&head!==lab))continue;
     for(let w=0;w<=n;w++)if(a[v][w]){
      if(lab===1&&w===n){if(h===1)out+=a[v][w];continue;}
      const dest=w===n?-1:w;
      const A1=lab===0?dest:A,B1=lab===1?dest:B;
      // Returning at same station or moving into other occupant's queue joins behind.
      const hd=A1===B1 ? 1-lab : 0;
      out+=a[v][w]*count(A1,B1,hd,h-1);
     }
    }
    return out;
   }
   for(let j=0;j<n;j++){
    const W=Ps[j].reduce((z,p)=>z+p[1],0n);
    if(count(-1,j,0,L[j])!==W)throw Error('isolated');
    for(let k=0;k<n;k++){
     const expected=Ps[j].filter(([path])=>!path.includes(k)).reduce((z,p)=>z+p[1],0n);
     const got=count(k,j,0,L[j]);if(expected!==got)throw Error('avoid path');
     if(k===j && W-got!==W)throw Error('diagonal');
     if(k!==j && L[k]>=L[j] && W!==got)throw Error('triangle');
     pairChecks++;
    }
    const expected=Ps[j].reduce((z,[path,w])=>{let r=a[j][j]+a[j][n];for(let k=0;k<n;k++)if(k!==j&&!path.includes(k))r+=a[j][k];return z+w*r;},0n);
    const got=count(j,j,0,L[j]+1);if(expected!==got)throw Error('self leading');
    selfChecks++;
   }
  }
 }
}
return {graphs,configs,pairChecks,selfChecks,paths,verdict:'PASS'};
}
console.log(JSON.stringify(check()));

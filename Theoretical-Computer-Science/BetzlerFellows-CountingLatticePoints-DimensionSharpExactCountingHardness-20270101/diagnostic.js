// Exhaustive finite check of equations (8),(12) for all simple graphs n<=4.
// Every actual integer tuple x and positive-slack mask is represented; the
// multiplicity of y for each positive slack is n^2+3-x_i^2, by (2)-(3).
// The forbidden-pair constraint for an actual forbidden pair is equivalent
// to at least one positive slack. Every other forbidden-pair inequality
// then holds by square-distance >=1. BigInt arithmetic is exact.
let processed=0,profiles=0,checks=0;
for(let n=1;n<=4;n++){
  const edges=[];
  for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)edges.push([u,v]);
  for(let mask=0;mask<(1<<edges.length);mask++){
    function adj(u,v){
      if(u===v)return false;
      const e=edges.findIndex(([a,b])=>a===Math.min(u,v)&&b===Math.max(u,v));
      return ((mask>>e)&1)!==0;
    }
    for(let k=1;k<=n;k++){
      const counts=Array(k+1).fill(0n);
      let modCount=0n,trueCount=0n,M=BigInt(n)**BigInt(k)+1n;
      for(let tuple=0;tuple<n**k;tuple++){
        let t=tuple,x=[];
        for(let i=0;i<k;i++){x.push(t%n);t=Math.floor(t/n);}
        let clique=true;
        for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)if(!adj(x[i],x[j]))clique=false;
        if(clique)trueCount++;
        for(let p=0;p<(1<<k);p++){
          profiles++;
          let ok=true,mult=1n,z=0;
          for(let i=0;i<k;i++){
            if(p>>i&1){z++;mult*=BigInt(n*n+3-(x[i]+1)**2);}
            for(let j=i+1;j<k;j++)if(!adj(x[i],x[j])&&!(p>>i&1)&&!(p>>j&1))ok=false;
          }
          if(!ok)continue;
          for(let l=0;l<=k;l++)if((p&((1<<l)-1))===((1<<l)-1))counts[l]+=mult;
          modCount+=mult*M**BigInt(z);
        }
      }
      let choose=1n,ie=0n;
      for(let l=0;l<=k;l++){
        ie+=(l%2?-1n:1n)*choose*counts[l];
        choose=choose*BigInt(k-l)/BigInt(l+1);
      }
      if(ie!==trueCount||modCount%M!==trueCount)throw new Error(n+" "+mask+" "+k);
      processed++;checks+=2;
    }
  }
}
console.log(JSON.stringify({processed,profiles,checks}));

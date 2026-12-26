const n=4,N=16;
const masks=Array.from({length:127},(_,j)=>2*(j+1));
// Lift each 8-bit component to a 16-bit truth table on all outputs.
const W=Array.from({length:n},(_,i)=>masks.map(m=>{
  let z=0;
  for(let a=0;a<N;a++){
    const k=(a&((1<<i)-1))|((a>>(i+1))<<i);
    z|=((m>>k)&1)<<a;
  }
  return z;
}));
const pairs=[];
for(let a=0;a<N;a++)for(let b=a+1;b<N;b++)pairs.push([a,b,a^b]);
const A=Array.from({length:n},()=>Array.from({length:n},()=>
  Array.from({length:127},()=>new Uint8Array(127))));
// Pairwise consistency prefilter (necessary at each differing pair of bits).
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)
for(let r=0;r<127;r++)for(let s=0;s<127;s++){
  const m=W[i][r],v=W[j][s];
  A[i][j][r][s]=pairs.every(([a,b,k])=>
    k!==((1<<i)|(1<<j))||
    !(((m>>a)^(m>>b))&((v>>a)^(v>>b))&1));
}
let ct=0,good=0;
for(let a=0;a<127;a++)for(let b=0;b<127;b++){
  if(!A[0][1][a][b])continue;
  for(let c=0;c<127;c++){
    if(!A[0][2][a][c]||!A[1][2][b][c])continue;
    for(let d=0;d<127;d++){
      if(!A[0][3][a][d]||!A[1][3][b][d]||!A[2][3][c][d])continue;
      const M=[W[0][a],W[1][b],W[2][c],W[3][d]];
      let valid=true;
      for(const [p,q,k] of pairs){
        let z=0;
        for(let i=0;i<n;i++)z|=(((M[i]>>p)^(M[i]>>q))&1)<<i;
        if((k&~z)===0){valid=false;break;}
      }
      if(!valid)continue;
      ct++;
      let robust=true;
      for(let i=0;i<n;i++)for(let v=0;v<2;v++){
        let ok=false;
        for(let p=0;p<N;p++){
          if(!(p>>i&1)&&((M[i]>>p)&1)===v){
            const q=p^(1<<i);
            if(M.some(m=>((m>>p)^(m>>q))&1)){ok=true;break;}
          }
        }
        if(!ok)robust=false;
      }
      if(robust)good++;
    }
  }
}
if(ct!==100184||good!==0)throw new Error("certificate failure");
console.log({normalizedValid:ct,robust:good,unnormalized:16*ct});

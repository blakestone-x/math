// Node.js: exact bounded-integer replay; all values below 15*2^13.
const C=Array.from({length:14},()=>Array(15).fill(0));
for(let n=0;n<=13;n++){C[n][0]=C[n][n]=1;for(let k=1;k<n;k++)C[n][k]=C[n-1][k-1]+C[n-1][k]}
let count=0,prefixes=0;
for(let m=1;m<=13;m++){
  let ord=[];
  for(let x=0;x<(1<<m);x++){
    let A=[];for(let i=0;i<m;i++)if((x>>i)&1)A.push(i+1);ord.push({x,A});
  }
  ord.sort((a,b)=>{if(a.A.length!==b.A.length)return a.A.length-b.A.length;for(let i=0;i<a.A.length;i++)if(a.A[i]!==b.A[i])return a.A[i]-b.A[i];return 0});
  const N=new Set(),seq=[];
  for(const {x} of ord){N.add(x);for(let i=0;i<m;i++)N.add(x^(1<<i));seq.push(N.size-seq.length-1)}
  prefixes+=seq.length;
  for(let b=2;b<=15;b++)for(let a=1;a<b;a++){
    let best=-Infinity,s0=[];
    for(let s=1;s<=seq.length;s++){const g=b*seq[s-1]-a*(s-1);if(g>best){best=g;s0=[s]}else if(g===best)s0.push(s)}
    let pred=[1],gg=b;
    for(let j=1;j<m;j++){
      const lo=Math.floor(((j+1)*b-1)/(2*b+a)),hi=Math.floor(((j+1)*b)/(2*b+a));
      let S=0;for(let i=0;i<lo;i++)S+=C[j][i];
      gg+=b*C[j][lo]-a*S;
      pred=pred.flatMap(x=>hi===lo?[x+S]:[x+S,x+S+C[j][lo]])
    }
    pred=[...new Set(pred)].sort((x,y)=>x-y);
    if(JSON.stringify(s0)!==JSON.stringify(pred)||gg!==best)throw Error(JSON.stringify({m,a,b,best,s0,pred,gg}));
    count++;
  }
}
console.log({count,prefixes,status:'PASS'});

// Exact finite diagnostics for sparse cubelike mixing restrictions, d=1..4.
// Run with node checker.js. No floating arithmetic is used.
function popcount(n) { let k=0; while(n) { n&=n-1; k++; } return k; }
for(let d=1;d<=4;d++){
  const N=1<<d;
  function rank(vs){let b=Array(d).fill(0),r=0;for(let v of vs){for(let i=d-1;i>=0&&v;i--)if(v&(1<<i)){if(b[i])v^=b[i];else{b[i]=v;r++;break}}}return r}
  let n=0,minbad=0,pi8=0,gramMix=0,mismatch=0,pi8bydeg={};
  for(let mask=1;mask<(1<<(N-1));mask++){
    let m=popcount(mask);if(m>2*d+1||m<d)continue;
    let S=[];for(let j=1;j<N;j++)if(mask&(1<<(j-1)))S.push(j);
    if(rank(S)!==d)continue;n++;
    let mn=Infinity,at8=true,at4=true;
    for(let u=1;u<N;u++){
      let T=S.filter(v=>popcount(v&u)%2);
      mn=Math.min(mn,T.length-rank(T));let z=0;for(let s of T)z^=s;if(z===0)at4=false;
      let sum=0;for(let a=0;a<(1<<T.length);a++){let x=0;for(let i=0;i<T.length;i++)if(a&(1<<i))x^=T[i];if(!x)sum+=popcount(a)%4===0?1:-1}
      if(sum!==0)at8=false;
    }
    if(mn>1)minbad++;
    if(at8){pi8++;pi8bydeg[m]=(pi8bydeg[m]||0)+1;if(m<=2*d)mismatch++}
    if(at4)gramMix++;
  }
  console.log(JSON.stringify({d,n,minbad,pi8,gramMix,mismatch,pi8bydeg}));
}

// Exact finite remainder of the Singer-character exclusion. Node.js.
// Large-parameter bounds are proved in the accompanying text.
let cases=0, comparisons=0, allowed=0;
for(let d=3;d<=16;d++)for(let q=2;q<=(d<=10?4*d:2);q++){
  if(q>2&&d>10)continue;
  const Q=BigInt(q), p=Array.from({length:2*d},(_,i)=>Q**BigInt(i));
  const N=(Q**BigInt(2*d)-1n)/(Q-1n);
  for(let h=1;h<=2*d;h++)if((2*d)%h===0&&N%BigInt(h)===0n){
    cases++; const M=N/BigInt(h);
    for(let j=0;j<2*d;j++)for(let k=j+1;k<2*d;k++)if(j%d!==k%d){
      comparisons++;
      const match=(p[j]+p[k]-2n-p[d])%M===0n;
      const expected=q===2&&j===1&&k===d;
      if(match!==expected)throw Error(JSON.stringify({d,q,h,j,k,match,expected}));
      if(match)allowed++;
    }
  }
}
console.log("PASS cases="+cases+" comparisons="+comparisons+" allowed="+allowed);

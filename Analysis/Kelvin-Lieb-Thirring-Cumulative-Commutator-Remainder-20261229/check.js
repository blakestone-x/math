// Node.js; exact integer checks, no packages.
// Checks the finite Gaussian trace/chaos identities, not the functional theorem.
// Integer weights are discrete Brownian interval variances; ordering allows ties.
'use strict';
let state=0x8c237ef1;
function rng(){state=(Math.imul(state,1664525)+1013904223)>>>0;return state}
function pick(n){return rng()%n}
function assert(b,msg){if(!b)throw new Error(msg)}
let triples=0,cutEntries=0,fixtures=0;
for(let trial=0;trial<2000;trial++){
  const n=2+pick(7), r=1+pick(n);
  const X=Array.from({length:n},()=>Array.from({length:r},()=>BigInt(pick(11)-5)));
  const C=X.map(x=>X.map(y=>x.reduce((a,z,j)=>a+z*y[j],0n)));
  const s=Array.from({length:n},()=>BigInt(pick(19)-9));
  const rank=Array.from({length:n},()=>pick(n));
  const weights=Array.from({length:n-1},()=>BigInt(1+pick(7)));
  const cuts=weights.map((_,l)=>rank.map(x=>BigInt(x>l)));
  const diff=(l,i,j)=>cuts[l][i]-cuts[l][j];
  let lhs=0n,rhs=0n,varDirect=0n,varCuts=0n;
  const fourth=d=>d*d*d*d;
  for(let i=0;i<n;i++)for(let j=0;j<n;j++)for(let k=0;k<n;k++){
    const cyc=C[i][j]*C[j][k]*C[k][i];
    lhs+=cyc*fourth(s[i]-s[k]);
    rhs+=2n*cyc*(s[j]-s[k])**2n*(s[k]-s[i])**2n;
    // Wick covariance of two squared increments.
    const cov=weights.reduce((z,w,l)=>z+w*diff(l,j,k)*diff(l,k,i),0n);
    varDirect+=2n*cyc*cov*cov;
    triples++;
  }
  assert(lhs===rhs && lhs>=0n,'fourth power identity');
  for(let l=0;l<n-1;l++)for(let h=0;h<n-1;h++){
    const B=C.map((row,i)=>row.map((x,j)=>{
      const factor=diff(l,i,j)*diff(h,i,j);
      const expected=BigInt((rank[i]<=Math.min(l,h)&&rank[j]>Math.max(l,h))||
                            (rank[j]<=Math.min(l,h)&&rank[i]>Math.max(l,h)));
      assert(factor===expected,'nested cut');
      cutEntries++;
      return x*factor;
    }));
    let tr=0n;
    for(let i=0;i<n;i++)for(let j=0;j<n;j++)for(let k=0;k<n;k++)
      tr+=C[i][j]*B[j][k]*B[k][i];
    assert(tr>=0n,'PSD trace-square');
    varCuts+=2n*weights[l]*weights[h]*tr;
  }
  assert(varDirect===varCuts && varDirect>=0n,'second chaos exact');
  fixtures++;
}
console.log(JSON.stringify({fixtures,triples,cutEntries,status:'PASS'}));


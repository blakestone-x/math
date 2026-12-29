"use strict";
function nu(n,b){let k=0;while(n>0&&n%b===0){n/=b;k++;}return k;}
function depth(r,b){let d=1;for(let s=0;s<r;s++)if(nu(r-s,b)===s)d++;return d;}
const counts={fixtures:0,directPreimageCounts:0,tailCounts:0,digitIdentities:0,varianceIdentities:0,shiftIdentities:0};
for(let b=2;b<=7;b++)for(let L=1;b**L<=12000;L++){
 const N=b**L, B=BigInt(b), pow=Array.from({length:L+2},(_,i)=>b**i), den=BigInt(N);
 const maxR=L+1;
 const ds=Array.from({length:maxR+1},(_,r)=>depth(r,b));let K=Math.max(...ds)+1;
 const direct=Array(N).fill(0);let bound=N+L+10;
 // n−ν_b(n)≥n−log_b(n), strictly increasing lower bound for n≥2;
 // at this explicit cutoff it exceeds N−1.
 let ell=0,pb=1;while(pb<bound){pb*=b;ell++;}if(bound-ell<=N-1)throw Error("bad cutoff");
 for(let n=1;n<=bound;n++){let a=n-nu(n,b);if(a>0&&a<N)direct[a]++;}
 const pref=Array(K+1).fill(0);
 let coef=Array.from({length:K+1},(_,k)=>Array.from({length:L},(_,j)=>{
  let c=ds[j]===k?den/B:0n;for(let r=j+1;r<L;r++)if(ds[r]===k)c-=(B-1n)*BigInt(pow[L+j-r-1]);return c;
 }));
 const sums=Array(K+1).fill(0n),sq=Array(K+1).fill(0n);
 for(let X=0;X<N;X++){
  let R=0;for(let r=0;r<=maxR;r++)if(nu(X+r,b)===r&&X>0)R++;
  if(X>0&&R!==direct[X])throw Error("preimage");if(X>0)counts.directPreimageCounts++;
  const digits=Array.from({length:L},(_,j)=>BigInt(Math.floor(X/pow[j])%b));
  for(let k=1;k<=K;k++){
   if(X>0&&direct[X]>=k)pref[k]++;
   let C=0;
   for(let r=0;r<=maxR;r++)if(ds[r]===k)C+=Math.floor((X+r)/b**r)-Math.floor((X+r)/b**(r+1));
   if(C!==pref[k])throw Error("tail");counts.tailCounts++;
   let Y=0n,D=0n,E=0n;
   for(let r=0;r<L;r++)if(ds[r]===k){
    Y+=BigInt(X%pow[r+1])*BigInt(pow[L-r-1])-BigInt(X%pow[r])*BigInt(pow[L-r]);
    let er=BigInt((X+r)%pow[r+1])*BigInt(pow[L-r-1])-BigInt((X+r)%pow[r])*BigInt(pow[L-r]);
    D+=er+BigInt(r*(b-1))*BigInt(pow[L-r-1]);
    E+=BigInt(Math.floor((X+r)/pow[r])-Math.floor((X+r)/pow[r+1]))*den-BigInt(X*(b-1))*BigInt(pow[L-r-1]);
   }
   if(D!==E)throw Error("shift");counts.shiftIdentities++;
   let Y2=digits.reduce((s,d,j)=>s+d*coef[k][j],0n);if(Y!==Y2)throw Error("digits");counts.digitIdentities++;
   sums[k]+=Y;sq[k]+=Y*Y;
  }
 }
 for(let k=1;k<=K;k++){
  let c2=coef[k].reduce((s,c)=>s+c*c,0n);
  if(12n*(den*sq[k]-sums[k]*sums[k])!==(B*B-1n)*den*den*c2)throw Error("variance");counts.varianceIdentities++;
 }
 counts.fixtures++;
}
console.log(JSON.stringify(counts));

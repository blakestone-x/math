// Exact rational finite checks for refined Alpers 2-adic catalecticant rank.
function binom(n,k){let c=1n;for(let j=1;j<=k;j++)c=c*BigInt(n-j+1)/BigInt(j);return c}
function v2(x){let v=0;while(x%2n===0n){x/=2n;v++}return v}
const lt=(a,b)=>a[0]*b[1]<b[0]*a[1];
let checked=0;
for(let m=7;m<=36;m++){
 if(m===8)continue; // independently covered by mod11 octic certificate
 let v=Array.from({length:m+1},(_,i)=>v2(binom(m,i)));
 for(let a=Math.ceil(m/3);a<=Math.floor(m/2);a++){
  let lo=[0,1],hi=[1,1];
  for(let i=0;i<3;i++){let x=[a-i-v[i]+v[a],a-i];if(lt(x,hi))hi=x}
  for(let i=m-2;i<=m;i++){let x=[v[i]-v[a],i-a];if(lt(lo,x))lo=x}
  if(!lt(lo,hi))throw Error("empty strict interval "+[m,a,lo,hi]);
  // arithmetic midpoint (exact small integers)
  const num=lo[0]*hi[1]+hi[0]*lo[1],den=2*lo[1]*hi[1];
  if(!(0<num&&num<den))throw Error("bad lambda");
  let wa=num*a-den*v[a];
  for(let i=0;i<=m;i++)if(i<3||i>m-3){
   let wi=den*(Math.max(a-i,0)-v[i])+num*i;
   if(!(wi>wa))throw Error("outside weight "+[m,a,i]);
  }
  checked++;
 }
}
console.log("PASS",checked,"(m,a) pairs");


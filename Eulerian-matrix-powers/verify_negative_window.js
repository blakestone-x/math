'use strict';

// Exact dyadic enclosure of v/(1+exp(v)) and positive coefficient sums.
// This certifies finite variance bounds without computing the H_n roots.
const B=112n, S=1n<<B;
function ceil(x,y){return (x+y-1n)/y;}
function coefficientRow(n){
  let row=[0n,1n];
  for(let i=2;i<=n;i++){
   let next=Array(i+1).fill(0n);
   for(let k=1;k<=i;k++) next[k]=BigInt(k)*(row[k]||0n)+BigInt(i-k+1)*row[k-1];
   row=next;
  }
  let f=1n,facts=[1n], a=[];
  for(let k=1;k<=n;k++) { f*=BigInt(k); facts.push(f); }
  for(let j=0;j<n;j++) a.push(facts[n-j]*row[j+1]);
  return a;
}
function tiltBounds(v){
  let vB=BigInt(v), pow=1n, fac=1n, expLo=S, m=8*v+200;
  for(let j=1;j<=m;j++){
   pow*=vB; fac*=BigInt(j);
   expLo+=S*pow/fac;
  }
  // The floors cost at most m ulps, and the remaining positive series is
  // at most twice its first term since v/(m+2)<1/2.
  const expHi=expLo+BigInt(m)+ceil(2n*S*pow*vB,fac*BigInt(m+1));
  return [vB*S*S/(S+expHi),ceil(vB*S*S,S+expLo)];
}
function evalScaled(a,x,m){
  const d=a.length-1;
  function term(j){return m===null?a[j]:a[j]*BigInt((j-m)**2);}
  let p=term(d);
  for(let j=d-1;j>=0;j--) p=p*x+(term(j)<<(B*BigInt(d-j)));
  return p;
}
function check(a,v){
  const [lo,hi]=tiltBounds(v), n=a.length;
  let center=0;
  while(center+1<n && a[center+1]*lo>a[center]*S)center++;
  const den=evalScaled(a,lo,null), num=evalScaled(a,hi,center);
  if (BigInt(v*v)*num>2n*BigInt(n)*den) throw new Error('variance bound failed: '+JSON.stringify({n,v,center}));
}
let count=0;
for(const n of [512,1024,1536]){
  const a=coefficientRow(n);
  for(const v of [4,8,12,16,24,32]){check(a,v);count++;}
}
console.log(count+' exact enclosed negative-u variance checks passed.');

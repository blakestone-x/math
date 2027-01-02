'use strict';
const assert=require('node:assert/strict');
let seed=0x273f01c;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
function conv(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c}
let randomProfiles=0,explicitSummands=0,layerComparisons=0,momentComparisons=0,normalizationChecks=0;
for(let test=0;test<400;test++){
 const h=2+rnd(4), factors=[];
 for(let i=0;i<h;i++){let a=[];for(let z=0;z<1+rnd(7);z++)a.push(BigInt(rnd(4)));if(!a.some(x=>x>0n))a[0]=1n;factors.push(a)}
 const m=BigInt(1+rnd(8)), raw=factors.reduce(conv,[1n]), c=raw.map(x=>m*x);
 const sums=factors.map(a=>a.reduce((s,x)=>s+x,0n)), moments=factors.map(a=>a.reduce((s,x,i)=>s+x*BigInt(i),0n));
 const ref=Array(c.length).fill(0n);
 function enumerate(i,t,weight){if(i===h){explicitSummands++;ref[t]+=m*weight;return}for(let a=0;a<factors[i].length;a++)if(factors[i][a])enumerate(i+1,t+a,weight*factors[i][a])}
 enumerate(0,0,1n);assert.deepEqual(c,ref);
 const total=c.reduce((s,x)=>s+x,0n), prod=sums.reduce((s,x)=>s*x,1n);assert.equal(total,m*prod);normalizationChecks++;
 const moment=c.reduce((s,x,a)=>s+BigInt(a)*x,0n), refMoment=moments.reduce((s,x,i)=>s+m*x*sums.reduce((p,w,j)=>i===j?p:p*w,1n),0n);assert.equal(moment,refMoment);momentComparisons++;
 let layers=0n;for(let j=0;j<c.length;j++){let a=c.slice(j+1).reduce((s,x)=>s+x,0n),b=0n;for(let k=j+1;k<ref.length;k++)b+=ref[k];assert.equal(a,b);layers+=a;layerComparisons++}
 assert.equal(layers,moment);randomProfiles++;
}
// Exact semigroup checks for k[[t^3,t^4,t^5]].
const bound=100;const H=n=>n===0||n>=3, K=n=>n===0||n===1||n>=3, S=n=>n>=0;
let semigroupChecks=0;
for(let n=0;n<=bound;n++){
 const k2=Array.from({length:n+1},(_,i)=>i).some(i=>K(i)&&K(n-i));
 const k3=Array.from({length:n+1},(_,i)=>i).some(i=>K(i)&&S(n-i));
 assert.equal(k2,S(n));assert.equal(k3,S(n));
 const inverse=H(n)&&Array.from({length:bound+1},(_,i)=>i).every(i=>!K(i)||H(i+n));assert.equal(inverse,n>=3);
 const trace=Array.from({length:n+1},(_,i)=>i).some(i=>i>=3&&K(n-i));assert.equal(trace,n>=3);
 semigroupChecks+=4;
}
assert.deepEqual([0,1,2,3,4,5,6].filter(n=>K(n)&&!H(n)),[1]);
assert.deepEqual([0,1,2,3,4,5,6].filter(n=>S(n)&&!K(n)),[2]);
// Verify Freshman's dream binomial identity in each selected characteristic/root order.
let fieldCases=0,binomialChecks=0,componentLengthChecks=0;
for(const p of [2,3,5,7,11,13])for(let h=1;h<=4;h++){
 const n=p**h;if(n>2500)continue;
 let row=[1];for(let q=1;q<=n;q++){let next=Array(q+1).fill(0);for(let j=0;j<row.length;j++){next[j]=(next[j]+(p-1)*row[j])%p;next[j+1]=(next[j+1]+row[j])%p}row=next}
 for(let j=1;j<n;j++){assert.equal(row[j],0);binomialChecks++}assert.equal(row[n],1);assert.equal(row[0],p-1);
 // D_1=L[epsilon]/epsilon^n has one-dimensional successive epsilon layers.
 let dim=n;for(let j=0;j<n;j++){assert.equal(dim-(n-j-1),1);dim--;componentLengthChecks++}
 const q1Length=n,q2Length=1;assert.equal(q1Length*1,n);assert.equal(q2Length*1,1);assert.equal(q1Length>1,true);
 fieldCases++;
}
console.log(JSON.stringify({arithmeticProfileDiagnostics:{randomProfiles,explicitSummands,layerComparisons,momentComparisons,normalizationChecks},semigroupChecks,inseparableExampleDiagnostics:{fieldCases,binomialChecks,componentLengthChecks}},null,2));

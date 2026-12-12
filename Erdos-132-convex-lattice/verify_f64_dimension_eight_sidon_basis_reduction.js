"use strict";
const assert=require("node:assert/strict");
const F=Array.from({length:256},(_,i)=>i);
const f=0x11b;
function mul(x,y){let z=0;for(;y;y>>=1){if(y&1)z^=x;x<<=1;if(x&256)x^=f;}return z;}
function pow(x,n){let z=1;for(;n;n>>=1){if(n&1)z=mul(z,x);x=mul(x,x);}return z;}
function deg(x){return x===0?-1:31-Math.clz32(x);}
function rem(x,y){while(deg(x)>=deg(y))x^=y<<(deg(x)-deg(y));return x;}
function gcd(x,y){return y?gcd(y,rem(x,y)):x;}
assert.equal(pow(2,256),2);
assert.equal(gcd(pow(2,16)^2,f),1); // Rabin criterion, degree 8 and sole prime divisor 2.
const C=F.filter(x=>pow(x,17)===1), A=[0,...C], Aset=new Set(A);
assert.deepEqual(C,[1,8,29,47,53,54,57,64,74,99,102,171,179,194,211,232,239]);
const pair=new Set;
for(let j=0;j<A.length;j++)for(let i=0;i<j;i++)pair.add(A[i]^A[j]);
assert.equal(pair.size,153);
const basis=[1,8,29,47,64,54,53,171], images=[1,9,178,52,238,98,46,75];
const vec=[0],lin=[0];
for(let j=0;j<8;j++){
  const b=vec.length;
  for(let i=0;i<b;i++){vec.push(vec[i]^basis[j]);lin.push(lin[i]^images[j]);}
}
assert.equal(new Set(vec).size,256);assert.equal(new Set(lin).size,256);
const phi=F.map(x=>lin[vec.indexOf(x)]^1);
assert.equal(phi[0],1);
assert(A.every(x=>Aset.has(phi[x]))); // Explicit affine automorphism moving 0 into C.
const indices=F.map(x=>C.indexOf(x));
const P=[];
for(const a of C)for(let j=0;j<8;j++)P.push(C.map(x=>indices[mul(a,pow(x,1<<j))]));
assert.equal(new Set(P.map(p=>p.join(","))).size,136);
const valid=new Set(),E=Array.from({length:17},()=>Array(17).fill(0));
function affbasis(S){
 const rows=Array(8).fill(0);
 for(let k=1;k<9;k++){
  let x=C[S[k]]^C[S[0]];
  for(let j=7;j>=0;j--)if(x>>j&1){if(rows[j])x^=rows[j];else{rows[j]=x;break;}}
  if(!x)return false;
 }
 return true;
}
function comb(i,S,b){
 if(S.length===9){
  if(!affbasis(S))return;
  valid.add(b);
  for(let i=0;i<9;i++)for(let j=0;j<i;j++)E[S[i]][S[j]]++;
  return;
 }
 for(let j=i;j<=17-(9-S.length);j++)comb(j+1,S.concat(j),b|(1<<j));
}
comb(0,[],0);
assert.equal(valid.size,12869);
const pairCounts={};
for(const row of E)for(const x of row)if(x)pairCounts[x]=(pairCounts[x]??0)+1;
assert.deepEqual(pairCounts,{3381:68,3432:68});
assert(28*3432<8*12869);
const remBasis=new Set(valid),orbits={};
while(remBasis.size){
 const key=remBasis.values().next().value,O=new Set;
 for(const p of P){let x=0;for(let j=0;j<17;j++)if(key>>j&1)x|=1<<p[j];O.add(x);}
 for(const x of O)assert(remBasis.delete(x),"invalid or overlapping orbit");
 orbits[O.size]=(orbits[O.size]??0)+1;
}
assert.deepEqual(orbits,{17:1,34:2,68:10,136:89});
let comb36=1,masks=1;
for(let j=1;j<=7;j++){comb36=comb36*(37-j)/j;masks+=comb36;}
assert.equal(masks,10739176);
console.log(JSON.stringify({circle:C,affineBasisCount:valid.size,pairCounts,orbits,orbitCount:Object.values(orbits).reduce((a,b)=>a+b,0),masksPerBasis:masks}));

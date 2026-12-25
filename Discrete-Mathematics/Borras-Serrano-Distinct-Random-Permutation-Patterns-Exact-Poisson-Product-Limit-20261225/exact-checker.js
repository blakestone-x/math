// Node.js or V8. Exact rank string (not hashes), seeded deterministic regression.
// Run with node. At n=20, enumerates each of 2^20 subsets per permutation.
function pop(x){x-=x>>>1&0x55555555;x=(x&0x33333333)+(x>>>2&0x33333333);return ((x+(x>>>4)&0x0f0f0f0f)*0x01010101)>>>24}
let seed=20261225;
function rng(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/4294967296}
function exact(n){
  let p=Array.from({length:n},(_,i)=>i);
  for(let i=n-1;i>0;i--){let j=Math.floor(rng()*(i+1));[p[i],p[j]]=[p[j],p[i]]}
  let lt=p.map(v=>p.reduce((a,w,i)=>a|(w<v?1<<i:0),0));
  let D=new Set();
  for(let m=0;m<1<<n;m++){
    let s="",v=m;
    while(v){let bit=v&-v,i=31-Math.clz32(bit);s+=String.fromCharCode(65+pop(m&lt[i]));v^=bit}
    if(n<=10){let A=p.filter((_,i)=>m>>i&1);let check=A.map(x=>String.fromCharCode(65+A.filter(y=>y<x).length)).join("");if(s!==check)throw Error("rank encoder discrepancy")}
    D.add(s)
  }
  return [D.size,p.join(",")]
}
const expected={16:[11933,10740,15677,10924,12536,12920,9109,19006],18:[33333,29467,40601,60952,84430,49950,70958,76780],20:[97607,114012,198732,191205,208369,177339,180174,110695]};
for(let n of [16,18,20]){
 let a=[];
 for(let j=0;j<8;j++){let v=exact(n);a.push(v[0]);console.log(n,j,v[0],v[0]/2**n,v[1]);if(v[0]!==expected[n][j])throw Error("seeded count mismatch")}
 console.log("mean",n,a.reduce((s,v)=>s+v,0)/a.length/2**n)
}
for(let n=1;n<=10;n++)for(let j=0;j<8;j++)exact(n);
console.log("exact rank-string regression completed");

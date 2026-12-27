// All arithmetic relevant to the certificate is exact BigInt.
const assert = require('node:assert/strict');
const P=[[1n,0n],[3n,1n],[5n,4n],[1n,4n],[0n,2n],[2n,2n]];
const E=[];
for(let i=0;i<6;i++) for(let j=i+1;j<6;j++){
 const dx=P[i][0]-P[j][0],dy=P[i][1]-P[j][1];
 E.push([i,j,dx*dx+dy*dy]);
}
E.sort((a,b)=>a[2]<b[2]?-1:a[2]>b[2]?1:a[0]-b[0]||a[1]-b[1]);
function mst(mask) {
 const parent=Array.from({length:6},(_,i)=>i);
 const root=i=>parent[i]===i?i:root(parent[i]);
 const result=[];
 for(const [i,j,d] of E) if((mask>>i&1)&&(mask>>j&1)&&root(i)!==root(j)){
  parent[root(i)]=root(j);result.push(d);
 }
 let count=0;for(let i=0;i<6;i++)count+=mask>>i&1;
 assert.equal(result.length,count-1);
 return result;
}
function floorsqrt(n){
 let lo=0n,hi=n+1n;
 while(hi-lo>1n){const m=(lo+hi)/2n;if(m*m<=n)lo=m;else hi=m;}
 assert(lo*lo<=n&&(lo+1n)*(lo+1n)>n);
 return lo;
}
const lower=d=>floorsqrt(d*1000000n);
const upper=d=>{const r=lower(d);return r*r===d*1000000n?r:r+1n;};
const sum=(es,f)=>es.reduce((a,d)=>a+f(d),0n);
const full=mst(63);
assert.deepEqual(full,[2n,4n,5n,5n,13n]);
assert.equal(sum(full,lower),11491n);
const winners=new Set([11,15,49,53]), expected=[9258,10080,11309,10080,11021,11449,11415,11449,9495,10317,11275,10317,9495,10317,9889,10317,11243,9889,11243,9495,11243,11275,11243,9495,11449,9652,11449,9258,10080,7889,10080];
for(let m=1;m<=61;m+=2){
 const es=mst(m).concat(mst(63^m)),ub=sum(es,upper);
 assert.equal(ub,BigInt(expected[(m-1)/2]));
 assert(ub<sum(full,lower));
 if(winners.has(m))assert.deepEqual(es.slice().sort((a,b)=>a<b?-1:a>b?1:0),[4n,5n,13n,13n]);
 else assert(ub<11446n);
 console.log(m,es.map(String).join(','),String(ub));
}
console.log('PASS: 31 unordered bipartitions, all upper bounds strictly below full lower bound; exact four-way maximum.');

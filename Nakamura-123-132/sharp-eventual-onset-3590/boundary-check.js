// Node.js >=16. Direct rank-word, permutation, and discrepancy checks.
const B=9, key=(...a)=>a.join(",");
function C(n,k){
  if(k<0)return 0n;
  if(n<0)return (k%2?-1n:1n)*C(k-n-1,k);
  if(k>n)return 0n;
  let z=1n;for(let i=1;i<=k;i++)z=z*BigInt(n-i+1)/BigInt(i);
  return z;
}
function counts(a){
  let r=0,s=0;
  for(let i=0;i<a.length;i++)for(let j=i+1;j<a.length;j++)if(a[i]<a[j])
    for(let k=j+1;k<a.length;k++)if(a[i]<a[k])a[j]<a[k]?r++:s++;
  return [r,s];
}
const clusters=new Map();
const add=(m,k,v)=>m.set(k,(m.get(k)||0n)+v);
function search(word,cost,q){
  if(q===1){
    // Decode a complete word as a literal complemented permutation.
    const avail=Array.from({length:word.length+1},(_,i)=>i);
    const a=word.concat(0).map(e=>avail.splice(e,1)[0]);
    if(a.includes(undefined))throw Error("bad rank word");
    const [r,s]=counts(a.map(x=>word.length-x));
    if(r+s!==cost)throw Error("cost mismatch");
    add(clusters,key(r,s,word.length),1n);
    return;
  }
  if(word.length>=B+1)throw Error("active beyond length bound");
  for(let e=0;cost+e*(e-1)/2<=B;e++)
    search(word.concat(e),cost+e*(e-1)/2,Math.max(e<q?q-1:q,e,1));
}
for(let e=2;e*(e-1)/2<=B;e++)search([e],e*(e-1)/2,e);
const T=Array.from({length:B+1},()=>new Map());T[0].set("0,0,0,0",1n);
for(let m=0;m<B;m++)for(const [a,u] of T[m]){
  const [r,s,L,j]=a.split(",").map(Number);
  for(const [b,v] of clusters){
    const [x,y,p]=b.split(",").map(Number);
    if(m+x+y<=B)add(T[m+x+y],key(r+x,s+y,L+p,j+1),u*v);
  }
}
function score(r,s,n,actual){
  if(actual&&n===0)return r+s===0?1n:0n;
  let z=0n;const k=r+s;
  for(const [a,u] of T[k]){
    const [x,y,L,j]=a.split(",").map(Number);
    if(x!==r||y!==s||actual!==(n>=L+1))continue;
    z+=u*(1n<<BigInt(actual?n-1-L:2*k-L))*C(n-1-L+j,j);
  }
  return z;
}
function H(r,s){ // coefficient multiplied by 2^(r+s)
  if(r<0||s<0)return 0n;
  const k=r+s,bin=(n,i)=>n<0?0n:C(n,i);
  return bin(k,r)-2n*bin(k-1,r-1)-2n*bin(k-1,r)+4n*bin(k-2,r-1);
}
function H2(r,s){
  let z=0n;
  for(let i=0;i<=r;i++)for(let j=0;j<=s;j++)z+=H(i,j)*H(r-i,s-j);
  return z;
}
let boundary=0;
for(let k=1;k<=B;k++)for(let r=0;r<=k;r++){
  const s=k-r;
  if(score(r,s,k,false)!==H(r,s))throw Error("first discrepancy "+[r,s]);
  const e=H2(r,s)-8n*(H2(r,s-1)-2n*H(r,s-1)+(k===1&&s===1?1n:0n));
  if(score(r,s,k-1,false)!==e)throw Error("second discrepancy "+[r,s]);
  boundary+=2;
}
function next(a){
  let i=a.length-2;while(i>=0&&a[i]>a[i+1])i--;if(i<0)return false;
  let j=a.length-1;while(a[j]<a[i])j--;
  [a[i],a[j]]=[a[j],a[i]];
  for(let u=i+1,v=a.length-1;u<v;u++,v--)[a[u],a[v]]=[a[v],a[u]];
  return true;
}
let permutations=0,literal=0,algebra=0;
for(let n=0;n<=8;n++){
  const a=Array.from({length:n},(_,i)=>i),m=new Map();
  do{add(m,key(...counts(a)),1n);permutations++;}while(next(a));
  for(let k=0;k<=B;k++)for(let r=0;r<=k;r++){
    const s=k-r;if(score(r,s,n,true)!==(m.get(key(r,s))||0n))throw Error("literal "+[r,s,n]);
    literal++;
  }
}
function numF(k,d){return d**4n-(6n*k-8n)*d*d+3n*k*(k-2n);}
function denF(k){return k*(k-1n)*(k-2n);}
for(let t=2;t<=50;t++)for(const d of [-t,t]){
  const D=BigInt(d),K=D*D,k=K-1n,e=D+1n;
  const den=K*(K-1n)*(K-2n)*(K-3n);
  const lhs=numF(K,D)*(K-3n)-4n*(K-D)*(numF(k,e)-2n*(k-e*e)*(k-2n));
  const num=6n*D**3n+8n*D**2n-26n*D-48n, simpleDen=D*(K-2n)*(K-3n);
  if(num===0n||lhs*simpleDen!==num*den)throw Error("square algebra "+d);
  algebra++;
}
console.log(JSON.stringify({clusterRecords:clusters.size,tupleSummaries:T.reduce((s,t)=>s+t.size,0),boundary,permutations,literal,algebra}));

'use strict';
const assert=require('node:assert/strict');
function* choose(n,k,off=0,p=[]){if(!k){yield p;return;}for(let i=off;i<=n-k;i++)yield*choose(n,k-1,i+1,[...p,i]);}
function* comp(n,k,p=[]){if(!k){if(!n)yield p;return;}for(let i=0;i<=n;i++)yield*comp(n-i,k-1,[...p,i]);}
const e=(a,b)=>a<b?a+','+b:b+','+a;
const key=E=>E.map(([a,b])=>e(a,b)).sort().join(';');
const canon=(E,h)=>{
 let ans=null;
 for(let i=0;i<h;i++)for(const s of [-1,1]){
  const perm=x=>(i+s*x+h)%h;
  const k=key(E.map(([a,b])=>[perm(a),perm(b)]));
  if(ans===null || k<ans)ans=k;
 }
 return ans;
};
const compat=([a,b],[c,d])=>a===c||a===d||b===c||b===d||(a<c&&c<b)!==(a<d&&d<b);
function* dfs(K,m,E=[]){if(!m){yield E;return;}for(let i=0;i<=K.length-m;i++)yield*dfs(K.slice(i+1).filter(x=>compat(K[i],x)),m-1,[...E,K[i]]);}
function cap(E,h){const s=h-10, S=new Set(E.map(([a,b])=>e(a,b)));
 for(let [u,v] of E){const g=v-u;if(Math.min(g,h-g)<s)return false;
  if(g!==s && h-g!==s)continue;if(g!==s)[u,v]=[v,u];
  if(!S.has(e(u,(v+1)%h))||!S.has(e((u+h-1)%h,v)))return false;
 }return true;}
function* active(m,k){
 for(const K of choose(m,k-m)){const x=new Set(K), p=Array.from({length:m},(_,j)=>j).filter(j=>!x.has(j));
  for(let s=0;s<1<<p.length;s++){
   const B=K.flatMap(j=>[j,j+m]).concat(p.map((j,i)=>j+((s>>i)&1)*m)).sort((a,b)=>a-b);
   if(B[0]!==0||B.some((v,i)=>(B[i+1]??2*m)-v>m))continue;
   const id=[];for(let i=0;i<B.length;i++)for(let t=B[i];t<(B[i+1]??2*m);t++)id[t]=i;
   yield Array.from({length:m},(_,i)=>[id[i],id[i+m]]);
  }
 }
}
const bin=(n,k)=>{let z=1;for(let i=1;i<=k;i++)z=z*(n-i+1)/i;return Math.round(z);};

function* pathActive(lengths){
 const m=lengths.reduce((a,b)=>a+b,0),n=2*m;
 const used=new Set();
 for(let g=0;g<m;g++)for(let mask=0;mask<1<<lengths.length;mask++){
  let cur=g;const missing=new Set();
  for(let j=0;j<lengths.length;j++){
   for(let t=1;t<lengths[j];t++){
    let sheet=((mask>>j)&1)^((t-1)&1);
    missing.add((cur+t+sheet*m)%n);
   }
   cur+=lengths[j];
  }
  if(missing.has(0))continue;
  const K=[...missing].sort((a,b)=>a-b).join(',');if(used.has(K))continue;
  used.add(K);
  let i=-1;const v=[];
  for(let s=0;s<n;s++){if(!missing.has(s))i++;v.push(i);}
  yield Array.from({length:m},(_,s)=>[v[s],v[s+m]]);
 }
}
function shapeKey(orders,h){
 const m=orders.reduce((a,b)=>a+b-1,0),k=m+orders.length,S=new Set();
 const A0=[...choose(h,k)];
 for(const U of pathActive(orders.map(x=>x-1)))for(const A of A0){
  const E=U.map(([u,v])=>[A[u],A[v]]);
  if(cap(E,h))S.add(canon(E,h));
 }
 return [...S].sort();
}
const O=[[2,7],[3,6],[4,5]], keys={};
for(const x of O)keys[x.join('+')]=shapeKey(x,15);
const out=Object.fromEntries(Object.entries(keys).map(([k,v])=>[k,v.length]));
assert.equal(out['2+7'],301);assert.equal(out['3+6'],441);assert.equal(out['4+5'],491);
console.log(JSON.stringify(keys));


if(process.argv.includes('--diff')){
 const h=15,m=7,C=new Set(), expected=new Set(Object.values(keys).flat());
 for(const E of dfs([...choose(h,2)].filter(([a,b])=>Math.min(b-a,h-b+a)>=5),m)){
  const d=Array(h).fill(0);for(const [a,b] of E){d[a]++;d[b]++;}
  if(d.some(x=>x>2)||d.filter(x=>x>0).length!==9||!cap(E,h))continue;
  C.add(canon(E,h));
 }
 assert.deepEqual(C,expected);
 console.error('Exact canonical graph-set comparison passed:',C.size);
}

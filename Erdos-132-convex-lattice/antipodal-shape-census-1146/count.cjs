'use strict';
const assert=require('node:assert/strict');
function* choose(n,k,off=0,p=[]){if(!k){yield p;return;}for(let i=off;i<=n-k;i++)yield*choose(n,k-1,i+1,[...p,i]);}
function* comp(n,k,p=[]){if(!k){if(!n)yield p;return;}for(let i=0;i<=n;i++)yield*comp(n-i,k-1,[...p,i]);}
const e=(a,b)=>a<b?a+','+b:b+','+a;
const key=E=>E.map(([a,b])=>e(a,b)).sort().join(';');
const canon=(E,h)=>{
 const d=Array(h).fill(0);for(const [u,v] of E){d[u]++;d[v]++;}
 let ans=Infinity;
 for(let i=0;i<h;i++){let a=0,b=0;for(let j=0;j<h;j++){a=a*10+d[(i+j)%h];b=b*10+d[(i+h-j)%h];}ans=Math.min(ans,a,b);}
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

function profile(E,h){
 const N=Array.from({length:h},()=>[]);
 for(const [a,b] of E){N[a].push(b);N[b].push(a);}
 const seen=new Set(), shapes=[], orders=[];
 let degree=Math.max(...N.map(x=>x.length));
 for(let i=0;i<h;i++)if(N[i].length&&!seen.has(i)){
  const q=[i];seen.add(i);
  for(const x of q)for(const y of N[x])if(!seen.has(y)){seen.add(y);q.push(y);}
  if(q.reduce((s,x)=>s+N[x].length,0)!==2*(q.length-1))return {sh:'cycle',degree};
  orders.push(q.length);
  const C=q.filter(x=>N[x].length>=2), S=new Set(C);
  if(!C.length){shapes.push('E');continue;}
  const start=C.find(x=>N[x].filter(y=>S.has(y)).length<=1), L=[];
  for(let u=start,v=-1;u!==undefined;){if(L.length>=C.length)throw Error('not a path');L.push(N[u].length-1);const w=N[u].find(y=>y!==v&&S.has(y));v=u;u=w;}
  assert.equal(L.length,C.length);
  const a=L.join(','),b=L.reverse().join(',');shapes.push(a<b?a:b);
 }
 return {sh:shapes.sort().join(';'),degree,path:orders.sort((a,b)=>a-b).join('+')};
}
const fac=n=>n<2?1:n*fac(n-1);
let F=0;
for(let m=1;m<=10;m++)for(let k=m+1;k<=2*m;k++){
 const C=new Map();for(const E of active(m,k)){const {sh}=profile(E,k);C.set(sh,1+(C.get(sh)||0));F++;}
 let total=0;
 for(const [sh,n] of C){
  if(sh==='cycle')throw Error('cycle in forest');
  const t=sh.split(';'),counts=new Map();let w=1;
  for(const s of t){counts.set(s,1+(counts.get(s)||0));if(s!=='E')w*=s===s.split(',').reverse().join(',')?2:4;}
  assert.equal(n,k*fac(t.length-1)*w/(2*[...counts.values()].reduce((a,f)=>a*fac(f),1)));
  total+=n;
 }
 assert.equal(total,k*bin(m,k-m)*2**(2*m-k)/(2*m));
}
console.log(JSON.stringify({forest:F}));
function upper(h,m,lo,hi){
 const S=new Map(), P={};
 for(let k=lo;k<=hi;k++)for(const U of active(m,k))for(const G of comp(h-k,k)){
  const A=[0];for(let i=0;i<k-1;i++)A.push(A.at(-1)+1+G[i]);
  const E=U.map(([u,v])=>[A[u],A[v]]);
  if(!cap(E,h))continue;
  const id=canon(E,h);if(S.has(id))continue;
  const p=P[k]??={n:0,path:{},degree:{}}, {sh,path,degree}=profile(E,h);
  p.n++;p.degree[degree]=(p.degree[degree]||0)+1;
  if(sh!=='cycle'&&degree<=2)p.path[path]=(p.path[path]||0)+1;
  S.set(id,E);
 }
 return {h,m,P};
}
if(process.argv.includes('--caps'))for(const [m,lo,hi] of [[7,9,9],[8,8,15],[9,9,10],[10,10,11]])console.log(JSON.stringify(upper(15,m,lo,hi)));

function cycleshape(E,h) {
 const N=Array.from({length:h},()=>[]);for(const [a,b] of E){N[a].push(b);N[b].push(a);}
 const S=new Set(N.flatMap((v,i)=>v.length>=2?[i]:[]));
 if(!S.size)throw Error('empty cycle');
 const u=[...S][0],L=[];let y=u,x=-1;
 do{
  const Q=N[y].filter(z=>S.has(z));assert.equal(Q.length,2);
  L.push(N[y].length-1);
  const z=Q.find(t=>t!==x);x=y;y=z;if(L.length>S.size)throw Error('broken cycle');
 }while(y!==u);
 assert.equal(L.length,S.size);assert.equal(L.length%2,1);
 const P=new Set();for(const a of [L,[...L].reverse()])for(let i=0;i<L.length;i++)P.add(a.slice(i).concat(a.slice(0,i)).join(','));
 return {id:[...P].sort()[0],d:P.size,l:L.length};
}
let cyclicMatched=0;
for(let m=3;m<=12;m++){
 const C=new Map();
 for(const E of active(m,m)){const z=cycleshape(E,m);if(!C.has(z.id))C.set(z.id,{...z,n:0});C.get(z.id).n++;cyclicMatched++;}
 for(const {l,d,n} of C.values())assert.equal(n,m*d/l);
 assert.equal([...C.values()].reduce((s,z)=>s+z.n,0),2**(m-1)-m);
}
console.log(JSON.stringify({cyclicMatched}));

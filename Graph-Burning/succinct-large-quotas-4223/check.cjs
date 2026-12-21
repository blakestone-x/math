'use strict';
const assert=require('node:assert/strict');
const seq=(lo,hi)=>Array.from({length:Math.max(0,hi-lo+1)},(_,j)=>lo+j);
const sum=a=>a.reduce((x,y)=>x+y,0);
function walkAtMost(a,k,target){
 const m=a.length, p=[0]; for(const x of a)p.push(p.at(-1)+x);
 const endpoint=j=>p[k-j]+p[m]-p[m-j];
 assert(target>=endpoint(0));
 let l=0,r=k;
 while(l<r){const d=Math.floor((l+r+1)/2);if(endpoint(d)<=target)l=d;else r=d-1;}
 const j=l, fixed=seq(0,k-j-2).concat(seq(m-j,m-1));
 if(j===k)return fixed.map(u=>a[u]);
 l=k-j-1;r=m-j-1;
 while(l<r){const d=Math.floor((l+r+1)/2);if(endpoint(j)+a[d]-a[k-j-1]<=target)l=d;else r=d-1;}
 return fixed.concat(l).map(u=>a[u]);
}
let walks=0,symmetry=0,binary=0,pairs=0;
for(let n=1;n<=10;n++)for(let mask=1;mask<2**n;mask++){
 const a=seq(1,n).filter(x=>mask>>(x-1)&1),m=a.length;
 for(let k=0;k<=m;k++){
  const visited=[...Array(k).keys()], ss=[sum(visited.map(u=>a[u]))];
  for(let j=k-1;j>=0;j--)while(visited[j]<m-k+j){visited[j]++;ss.push(sum(visited.map(u=>a[u])));}
  let last=0;
  for(let t=ss[0];t<=ss.at(-1);t++){
   while(ss[last+1]<=t)last++;
   const x=walkAtMost(a,k,t);
   assert.equal(x.length,k);assert.equal(new Set(x).size,k);
   assert.equal(sum(x),ss[last]);walks++;
  }
 }
}
for(let n=0;n<=60;n++)for(let u=0;u<=n;u++)for(let v=0;v<=n-u;v++){
 const qu=[u,v,n-u-v],k=qu.filter(x=>x%2).length;
 let p=1,s=(n-k)/2+1;
 const ans=qu.map(q=>{
  const a=[];
  for(let t=0;t<Math.floor(q/2);t++,p++)a.push(p,n+1-p);
  if(q%2)a.push(s++);
  return a;
 });
 assert.deepEqual(ans.flat().sort((a,b)=>a-b),seq(1,n));
 ans.forEach((a,j)=>{
  assert.equal(a.length,qu[j]);
  assert(Math.abs(2*sum(a)-qu[j]*(n+1))<=(qu[j]%2?k-1:0));
 });symmetry++;
}
for(let n=0;n<=33;n++)for(let k=0;k<=n;k++)for(let d=0;d<=k*(n-k);d++){
 const w=n-k, b=w===0?0:Math.floor(d/w), r=w===0?0:d-b*w;
 const a=seq(1,k-b).concat(seq(n-b+1,n));
 if(r!==0)a[k-b-1]+=r;
 assert.equal(a.length,k);
 assert.equal(new Set(a).size,k);
 assert(a.every(x=>x>=1&&x<=n));
 assert.equal(sum(a),k*(k+1)/2+d);binary++;
}
function runs(a){
 const out=[];
 for(const x of a){if(out.length&&out.at(-1)[1]+1===x)out.at(-1)[1]=x;else out.push([x,x]);}
 return out;
}
function reflectedPair(a,z){
 const rr=runs(a);
 for(const [l,u] of rr)for(const [v,w] of rr){
  const x=Math.max(l,z-w);
  if(x<=Math.min(u,z-v,Math.floor((z-1)/2)))return [x,z-x];
 }
 return null;
}
for(let n=1;n<=9;n++)for(let mask=0;mask<2**n;mask++){
 const a=seq(1,n).filter(x=>mask>>(x-1)&1);
 for(let z=1;z<=2*n;z++){
  const p=reflectedPair(a,z);
  assert.equal(!!p,a.some(x=>x<z-x&&a.includes(z-x)));
  if(p){assert(p[0]<p[1]&&p.every(x=>a.includes(x)));assert.equal(sum(p),z);}
  pairs++;
 }
}
console.log({walks,symmetry,binary,pairs});

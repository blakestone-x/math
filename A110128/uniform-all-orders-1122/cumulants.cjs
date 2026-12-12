'use strict';
const assert=require('node:assert/strict');
const f=(n)=>n<=1?1:n*f(n-1);
function* partitions(n){if(!n){yield [];return;}for(const p of partitions(n-1)){for(let j=0;j<p.length;j++){const q=p.map(a=>a.slice());q[j].push(n-1);yield q;}yield [...p,[n-1]];}}
function tuples(ls,n,handle){const st=[];const go=(i)=>{if(i===ls.length){handle(st);return;}for(let x=0;x+ls[i]<n;x++){st[i]=x;go(i+1)}};go(0);}
const hit=(a,b,i,j,ls)=>a<=b+ls[j]&&b<=a+ls[i];
function d(ls,n){let acc=0;tuples(ls,n,(x)=>{for(let j=0;j<ls.length;j++)for(let i=0;i<j;i++)if(hit(x[i],x[j],i,j,ls))return;acc++});return acc;}
function phi(m,edges){let acc=0;for(let mask=0;mask<1<<edges.length;mask++){
 const pa=Array.from({length:m},(_,i)=>i),find=(i)=>pa[i]===i?i:find(pa[i]);let num=m,nb=0;
 for(let j=0;j<edges.length;j++)if(mask>>j&1){nb++;const [a,b]=edges[j],u=find(a),v=find(b);if(u!==v){pa[u]=v;num--;}}
 if(num===1)acc+=(nb%2?-1:1);
}return acc;}
function weights(ls){const max=ls.reduce((x,y)=>x+y,0), out=Array(max+1).fill(0);
 tuples(ls,max+1,(x)=>{if(Math.min(...x)!==0)return;const edges=[];
  for(let j=0;j<ls.length;j++)for(let i=0;i<j;i++)if(hit(x[i],x[j],i,j,ls))edges.push([i,j]);
  const span=Math.max(...x.map((y,i)=>y+ls[i]));out[span]+=phi(ls.length,edges);
 });
 return out;}
function* types(k,a=[]){if(k===0){yield a;return;}for(let l=a.at(-1)||1;l<=3;l++)yield* types(k-1,[...a,l]);}
let checks=0, partitionsContrib=0;
for(let k=1;k<=4;k++)for(const ls of types(k)){
 const c=weights(ls);
 for(let n=2;n<=14;n++)for(let r=1;r<n;r++){
  const pd=Array.from({length:r},(_,j)=>Math.floor((n-1-j)/r)+1);
  // Independent multi-path direct enumeration of D(J), followed by set-partition cumulants.
  const starts=Array.from({length:k},(_,i)=>Array.from({length:Math.max(0,n-r*ls[i])},(_,j)=>j));
  const bit=(j,l)=>{let b=0;for(let t=0;t<=l;t++)b|=1<<(j+t*r);return b};
  const ds=(J,seen=0,i=0)=>{if(i===J.length)return 1;return starts[J[i]].reduce((s,j)=>{const b=bit(j,ls[J[i]]);return s+(b&seen?0:ds(J,seen|b,i+1))},0)};
  let literal=0;
  for(const p of partitions(k))literal+=(-1)**(p.length-1)*f(p.length-1)*p.reduce((t,J)=>t*ds(J),1);
  const pred=c.reduce((tot,v,j)=>tot+v*Math.max(n-j*r,0),0);
  assert.equal(literal,pred); checks++;
 }
}
console.log(JSON.stringify({multi_path_connected_coefficient_checks:checks}));


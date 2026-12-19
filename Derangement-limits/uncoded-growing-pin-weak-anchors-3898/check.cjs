"use strict";
// Selects the value-drop decoder, except for deliberately huge identical blocks.
let seed=12345;
const rand=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;};
const assert=q=>{if(!q)throw Error("decoder mismatch")};
const shuffle=a=>{for(let i=a.length-1;i>0;i--){const j=rand(i+1);[a[i],a[j]]=[a[j],a[i]];}return a;};
function make(w,c,G,k){
 const stages=Array.from({length:k},()=>[]);let v=0,h=0;
 for(let i=0;i<=w.length;i++){
  while(h<c.length&&c[h]===i){const blocks=Array.from({length:k},()=>[]);
   for(const j of G[h++])blocks[j].push(++v);
   for(let j=0;j<k;j++)stages[j].push(...blocks[j].reverse());
  }
  if(i<w.length)stages[w[i]].push(++v);
 }
 return stages.flat();
}
function read(p,G,k,P,s){
 const runs=[];
 for(let i=0;i+1<p.length;){
  if(p[i]<=p[i+1]){i++;continue;}
  const a=i;while(i+1<p.length&&p[i]>p[i+1])i++;
  runs.push([a,i]);
 }
 const seam=[],known=[],extra=[];
 if(s===null){
  for(let i=0;i+1<p.length;i++) if(p[i]-p[i+1]>=P)seam.push(i);
  const ss=new Set(seam);
  for(let i=0;i+1<p.length;){
   if(p[i]<=p[i+1]||ss.has(i)){i++;continue;}
   const a=i;while(i+1<p.length&&p[i]>p[i+1]&&!ss.has(i))i++;
   known.push([a,i]);
  }
 }else{
  const seq=[];
  for(const [a,b] of runs){
   const l=b-a;if(l===s-1){known.push([a,b]);continue;}
   assert([1,s,2*s-1].includes(l));seq.push([a,b,l]);
  }
  assert(seq.length===k-1);
  const target=new Array(k).fill(0), cur=new Array(k).fill(0);
  for(const level of G) for(const j of new Set(level))target[j]++;
  for(const [a,b] of known){assert(a<=b);cur[seq.filter(([x,y])=>y<a).length]++;}
  seq.forEach(([a,b,l],j)=>{if(l===2*s-1){cur[j]++;cur[j+1]++;}});
  seq.forEach(([a,b,l],j)=>{
   if(l===1)seam.push(a);
   else if(l===2*s-1){known.push([a,a+s-1],[a+s,b]);seam.push(a+s-1);}
   else{
    const take=target[j]-cur[j];assert(take===0||take===1);
    if(take){known.push([a,a+s-1]);seam.push(a+s-1);cur[j]++;}
    else{known.push([a+1,b]);seam.push(a);cur[j+1]++;}
    extra.push(take);
   }
   assert(cur[j]===target[j]);
  });
  assert(cur[k-1]===target[k-1]);
 }
 assert(seam.length===k-1);
 const inc=Array.from({length:k},()=>[]);
 G.forEach((g,h)=>{for(const j of new Set(g))inc[j].push(h);});
 const advance=new Array(k).fill(0), lows=new Array(G.length).fill(Infinity), gone=new Set();
 known.sort((a,b)=>a[0]-b[0]);
 for(const [a,b] of known){
  const j=seam.filter(x=>a>x).length,h=inc[j][advance[j]++];
  assert(h!==undefined&&G[h].filter(x=>x===j).length===b-a+1);
  for(let i=a;i<=b;i++){assert(!gone.has(i));gone.add(i);lows[h]=Math.min(lows[h],p[i]);}
 }
 const w=p.map((v,i)=>({v,i})).filter(q=>!gone.has(q.i)).sort((a,b)=>a.v-b.v).map(q=>seam.filter(x=>q.i>x).length);
 let prev=0;const c=lows.map((v,h)=>{const z=v-prev-1;prev+=G[h].length;return z;});
 return {w,c,extra};
}
let checked=0,valueDrop=0,constant=0,left=0,right=0,massive=0,giantVaried=0;
for(let rep=0;rep<8500;rep++){
 const k=2+rand(5),L=k+5,m=5*L,D=1+rand(70),same=rep%3===0,s=same?3+rand(23):null,giant=rep%3===1;
 const G=Array.from({length:D},()=>{
  const order=shuffle(Array.from({length:k},(_,i)=>i)).slice(0,1+rand(k));
  if(same)return shuffle(order.flatMap(j=>Array(s).fill(j)));
  if(giant){
   const A=order.map(j=>[j,17+rand(32)]), out=[];
   if(rep%2===0)return A.flatMap(([j,len])=>Array(len).fill(j));
   for(let i=0;i<48;i++)for(const [j,len] of A)if(i<len)out.push(j);
   return out;
  }
  const a=order.flatMap(j=>Array(2+rand(2)).fill(j));assert(a.length<m/2);
  return shuffle(a);
 });
 const totalP=Math.max(...G.map(g=>g.length));
 let P=1;
 for(const level of G){const prev=new Array(k).fill(-1);level.forEach((j,i)=>{if(prev[j]!==-1)P=Math.max(P,i-prev[j]+1);prev[j]=i;});}
 const half=()=>shuffle([...Array.from({length:k},(_,i)=>i),...Array.from({length:L-k},()=>rand(k))]);
 const w=[...half(),...Array.from({length:m-2*L},()=>rand(k)),...half()];
 const c=Array.from({length:D},()=>rand(m+1)).sort((a,b)=>a-b);
 const p=make(w,c,G,k),r=read(p,G,k,P,s);
 assert(r.w.join()===w.join()&&r.c.join()===c.join());checked++;
 if(same){constant++;if(totalP>m)massive++;for(const a of r.extra)a?left++:right++;}
 else{valueDrop++;if(giant&&totalP>m)giantVaried++;}
}
console.log({checked,valueDrop,constant,left,right,massive,giantVaried});

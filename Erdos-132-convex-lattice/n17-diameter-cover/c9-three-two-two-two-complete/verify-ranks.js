"use strict";
const assert=require("node:assert/strict");
const SUMMARY=process.argv.includes("--summary");
const N=9,R=4,ALL=127,sort2=(a,b)=>a<b?[a,b]:[b,a];
function canonical(w){
 const t=w.join(""),r=t.split("").reverse().join("");
 for(const s of [t,r])for(let i=0;i<N;i++)if(s.slice(i)+s.slice(0,i)<t)return false;
 return true;
}
const words=[];
function grow(w,counts){
 if(w.length===N){if(canonical(w))words.push(w);return;}
 for(let i=0;i<R;i++)if(counts[i]){counts[i]--;grow(w.concat(i),counts);counts[i]++;}
}
for(let k=0;k<R;k++){const C=[2,2,2,2];C[k]++;C[0]--;grow([0],C);}
const pop=Array.from({length:128},(_,m)=>m.toString(2).split("1").length-1);
const hi=Array.from({length:128},(_,m)=>31-Math.clz32(m));
const lo=Array.from({length:128},(_,m)=>hi[m&-m]);
const S=(a,b)=>a[0]<=b[0]&&a[1]<=b[1]&&(a[0]<b[0]||a[1]<b[1]);
const G=(a,b)=>a[0]<=b[0]&&a[2]<=b[2]&&a[1]>=b[1]&&(a[0]<b[0]||a[2]<b[2]||a[1]>b[1]);
function build(w,O){
 const F=[],T=[],fi=[],gi=[],ff=new Map(),gg=new Map(),bounds=[],edges=[],wings=[];
 for(let i=0;i<N;i++){
  const [a,b]=sort2(w[i],w[(i+1)%N]),c=w[(i+2)%N];
  const X=[a,b],Y=[Math.min(w[i],c),w[(i+1)%N],Math.max(w[i],c)];
  if(!ff.has(String(X))){ff.set(String(X),F.length);F.push(X);}
  if(!gg.has(String(Y))){gg.set(String(Y),T.length);T.push(Y);}
  fi.push(ff.get(String(X)));gi.push(gg.get(String(Y)));
 }
 for(let i=0;i<F.length;i++){
  const a=F[i];
  bounds.push(a[1]<=1?ALL^((1<<(O[a[1]]+1))-1):ALL);
  for(let j=0;j<F.length;j++)if(S(a,F[j]))edges.push([j,i]);
 }
 for(let i=0;i<T.length;i++){
  const a=T[i];
  bounds.push(ALL^((1<<(O[a[2]]+1))-1));
  for(let j=0;j<T.length;j++)if(G(a,T[j]))edges.push([F.length+i,F.length+j]);
 }
 for(let i=0;i<N;i++)wings.push([F.length+gi[i],fi[(i+4)%N],fi[(i+6)%N]]);
 return {F,T,bounds,edges,wings,fi,gi,w,O};
}
function clip(D,Q){
  const {edges,wings}=Q;
  let loop=true;
  function lt(i,j){
   const a=D[i],b=D[j];
   if(!a||!b)return false;
   const ap=a&((1<<hi[b])-1),bp=b&(ALL^((1<<(lo[a]+1))-1));
   if(!(ap&&bp))return false;
   if(ap!==a||bp!==b){D[i]=ap;D[j]=bp;loop=true;}
   return true;
  }
  while(loop){
   loop=false;
   for(const [i,j] of edges)if(!lt(i,j))return false;
   for(const [g,f,e] of wings){
    const x=lo[D[g]], y=Math.max(hi[D[f]],hi[D[e]]);
    if(y<=x)return false;
    if(hi[D[f]]<=x){if(!lt(g,e))return false;}
    else if(hi[D[e]]<=x){if(!lt(g,f))return false;}
    else if(hi[D[g]]>=y){D[g]&=(1<<y)-1;loop=true;}
   }
  }
  return true;
}

const z=(r)=>r.map(BigInt),add=(a,b)=>a.map((x,i)=>x+b[i]),sub=(a,b)=>a.map((x,i)=>x-b[i]),mul=(a,b)=>a.map(x=>x*BigInt(b));
function affine(P,Q){
 const {F,T,w,O,fi,gi}=Q,f=F.map((_,i)=>P[i]),g=T.map((_,i)=>P[F.length+i]);
 const h=O[3],typ=[0,0,0,0];for(const i of w)typ[i]++;
 const V=Array.from({length:7},(_,i)=>i).filter(i=>i!==h);
 const U=z([0,0,0,0,0,0,typ[3]]);
 const L=Array.from({length:7},(_,i)=>i===h?
   z(V.map(j=>O.includes(j)?-typ[O.indexOf(j)]:0).concat(3)):z(V.map(j=>i===j?typ[3]:0).concat(0)));
 L.push(U);
 const R=[L[0],sub(U,L[6])];
 for(let i=0;i<6;i++)R.push(sub(L[i+1],L[i]));
 for(let i=0;i<F.length;i++){
   const [a,b]=F[i].map(x=>O[x]), c=f[i];
   if(c<=b)R.push(sub(add(L[a],L[b]),U),sub(mul(L[b],44),mul(U,21)));
   if(c<=a)R.push(sub(mul(L[a],44),mul(U,21)));
   for(let j=0;j<i;j++){
    const [d,e]=F[j].map(x=>O[x]),h=f[j];
    if(a<d&&b>e&&c<=h)R.push(sub(add(L[a],L[b]),add(L[d],L[e])));
    if(d<a&&e>b&&h<=c)R.push(sub(add(L[d],L[e]),add(L[a],L[b])));
   }
 }
 for(let i=0;i<N;i++){
   const [a,b,c]=[w[i],w[(i+1)%N],w[(i+2)%N]].map(x=>O[x]),k=g[gi[i]];
   R.push(sub(mul(add(L[a],L[c]),22),mul(L[k],21)));
   if(k>=f[fi[i]]||k>=f[fi[(i+1)%N]])R.push(sub(add(add(L[a],L[b]),L[c]),U));
 }
 const pair=(i,j)=>{
  let a=i,t=j-i;if(t>4){a=j;t=N-t;}
  if(t===1)return 7;
  if(t===2)return O[w[(a+1)%N]];
  return t===3?f[fi[(a+1)%N]]:g[gi[(a+1)%N]];
 };
 for(let i=0;i<N;i++)for(let j=i+1;j<N;j++)for(let k=j+1;k<N;k++){
  const [a,b,c]=[pair(i,j),pair(i,k),pair(j,k)].sort((x,y)=>x-y);
  R.push(sub(mul(add(L[a],L[b]),22),mul(L[c],21)));
 }
 return R.map(r=>r.map(x=>{const y=Number(x);assert(Number.isSafeInteger(y));return y;}));
}

function seek(D,Q,counts,all=false){
 if(!clip(D,Q))return false;
 let i=-1,b=8;
 for(let j=0;j<D.length;j++)if(pop[D[j]]>1&&pop[D[j]]<b){b=pop[D[j]];i=j;}
 if(i<0){counts.v++;const P=D.map(k=>lo[k]);if(!SUMMARY)console.log(JSON.stringify([Q.w,Q.O,P,affine(P,Q)]));return true;}
 let z=false;
 for(let f=0;f<7;f++)if(D[i]&(1<<f)){
  const E=D.slice();E[i]=1<<f;
  if(seek(E,Q,counts,all)){z=true;if(!all)return true;}
 }
 return z;
}
const c=[],by=[0,0,0,0],degs={},records=[];let profiles=0,total=0,totalAff=0,affWords=0,affProfiles=0;
for(const w of words){
 let win=false;const list=[];
 for(let i=0;i<5;i++){
  const O=[0,1,2,3,4].filter(j=>i!==j),Q=build(w,O),t={v:0,aff:0};
  if(Q.bounds.every(Boolean)&&seek(Q.bounds.slice(),Q,t,true)){
   win=true;profiles++;total+=t.v;totalAff+=t.aff;if(t.aff)affProfiles++;list.push([i,t.v,t.aff]);
  }
 }
 if(win){
  if(list.some(x=>x[2]))affWords++;
  by[w.find((x,i)=>w.filter(t=>t===x).length===3)]++;
  c.push([w.join(""),list]);
 }
}
// The stdout stream consists only of the asserted rank assignments and exact affine rows.
assert.equal(words.length,1728);assert.equal(c.length,57);assert.equal(profiles,78);assert.equal(total,4236);
if(SUMMARY)console.log("canonical words / ordinal words / placements / complete assignments",words.length,c.length,profiles,total);

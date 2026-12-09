"use strict";

// Rank74 O72: ordinary cotree profiles, then only the fifteen isolated exceptions.
// Bounded integer maximizers for the ordinary Nebesky formula. Each tuple is
// [ordinary order, ambient K-boundary]. No host graph/mark layout is generated.
const cyclicMin={2:14,3:13,4:12,5:11};
function canHaveX(parts,X){
 if(X===0)return true;
 const caps=parts.filter(p=>p.odd).map(p=>p.b);
 if(caps.reduce((a,b)=>a+Math.min(b,caps.length-1),0)<2*X)return false;
 const pairs=[];
 for(let i=0;i<caps.length;i++)for(let j=i+1;j<caps.length;j++)pairs.push([i,j]);
 function rec(i,left){
  if(left===0)return true;
  if(pairs.length-i<left)return false;
  const [a,b]=pairs[i];
  if(caps[a]&&caps[b]){
   caps[a]--;caps[b]--;
   const good=rec(i+1,left-1);
   caps[a]++;caps[b]++;
   if(good)return true;
  }
  return rec(i+1,left);
 }
 return rec(0,X);
}
function obstructions(O,t){
 const n=O-t, cutoff=6-t, out=[];
 function rec(parts,V,B,oMin,bMin){
  if(V===0){
   const p=parts.filter(z=>z.odd).length,F=(3*t+B)/2,X=parts.length+p-F;
   if(F>=t+3&&F%2===(t+1)%2&&X>=0&&canHaveX(parts,X))
    out.push([F,X,parts.map(z=>[z.o,z.b])]);
   return;
  }
  if(B+2*Math.floor(V/14)<cutoff)return;
  for(let o=oMin;o<=V;o++)for(let b=(o===oMin?bMin:2);b<=o+2;b++){
   if((o-b)%2)continue;
   const tree=o===b-2, odd=(1+(o-b)/2)%2;
   if(tree?o<=4:o<(cyclicMin[b]||6))continue;
   if(!odd&&b>3*t)continue; // even parts are unsplit components
   const next=B+2+2*odd-b;
   if(next+2*Math.floor((V-o)/14)<cutoff)continue;
   rec([...parts,{o,b,odd}],V-o,next,o,b);
  }
 }
 rec([],n,0,1,2);return out;
}
function oddMin(rank){return rank===1?6:rank===3?10:rank===5?12:2*rank;}
const capMemo=new Map();
function localCap(o,r){
 const key=o*64+r;
 if(capMemo.has(key))return capMemo.get(key);
 let xi=r%2;
 function fits(k,sum,o){
  if(k===0)return sum===0&&o>=0;
  for(let a=1;a<=sum-1*(k-1);a+=2)
   if(oddMin(a)<=o&&fits(k-1,sum-a,o-oddMin(a)))return true;
  return false;
 }
 for(let k=2;k<=Math.floor(o/6);k++)for(let X=k-1;X<=k*(k-1)/2;X++)
  if(fits(k,r-X+k-1,o))xi=Math.max(xi,2*k-X-1);
 const cap=(r+xi)/2;capMemo.set(key,cap);return cap;
}
// Largest cycle rank of a feasible simple compression (or -1 if none).
function compressionRank(P, X, t) {
 const k=P.length, cap=P.map(([,b])=>b), degree=P.map(()=>0);
 const odd=P.map(([o,b])=>(1+(o-b)/2)%2);
 const edges=[];
 for(let a=0;a<k;a++)for(let b=a+1;b<k;b++)
  if(odd[a]&&odd[b])edges.push([a,b]);
 let max=-1;
 function visit(i,picked) {
  if(picked.length===X) {
   let labels=P.map((_,j)=>j);
   for(const [a,b] of picked) {
    const keep=labels[a], merge=labels[b];
    labels=labels.map(x=>x===merge?keep:x);
   }
   const c=new Set(labels).size;
   if(t<=1&&c!==1)return;
   max=Math.max(max,X-k+c);
   return;
  }
  if(edges.length-i<X-picked.length)return;
  const [a,b]=edges[i];
  visit(i+1,picked);
  if(degree[a]<cap[a]&&degree[b]<cap[b]) {
   degree[a]++;degree[b]++;picked.push([a,b]);
   visit(i+1,picked);
   picked.pop();degree[a]--;degree[b]--;
  }
 }
 visit(0,[]);
 return max;
}






// Verified proper-shore literal scores inherited from the rank72 ledger and its sources.
const strict={19:6,22:7,26:8,29:9,30:9,33:10,34:10,37:11,38:11,40:12,41:12,44:13,45:13,47:14,48:14,49:14,51:15,52:15,55:16,72:20,75:21,78:22,81:23,84:24};
function eligible(o,b){return b===2&&[14,18,22,26].includes(o)||b===3&&[15,19].includes(o);}
function localLoss(o,b,s){
 const m=(2*o+s-b)/2,n=(o+s)/2,a=4*n-m-1,r=1+(o-b)/2;
 if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))return null;
 if(m===2*n)throw Error('no proper literal shore here is 4-regular');
 return Math.min(localCap(o,r)-+eligible(o,b),n-Math.max(Math.ceil((a+1)/4),Math.ceil(5*a/19),strict[a]||0));
}
function packing(P,L){
 let bad=[],count=0;
 function loop(i,s,loss,S,Ls){
  if(i===P.length){if(!s){count++;if(loss>L)bad.push([S,Ls]);}return;}
  const [o,b]=P[i];
  for(let u=o%2;u<=Math.min(o,s);u+=2){
   if(i&&o===P[i-1][0]&&b===P[i-1][1]&&u<S.at(-1))continue;
   const ell=localLoss(o,b,u);
   if(ell!==null)loop(i+1,s-u,loss+ell,[...S,u],[...Ls,ell]);
  }
 }
 loop(0,37,0,[],[]);return [count,bad];
}
const expectedOrdinary=[[1,106,76,0],[3,388,376,7],[5,470,427,5],[7,192,192,3],[9,21,21,0],[11,0,0,0]];
const expectedPacking=[42,48,72,80,49,101,21,56,146,179,196,223,154,90,288];
const expectedExceptional=[[3,[[12,4],[23,3],[34,2]],[8,13,16],[3,6,9]]];
const exceptional=[];
let index=0,total=0;
for(const [t,wRaw,wKept,wShort] of expectedOrdinary){
 const raw=obstructions(72,t);let kept=0,short=0; const receipt=[];
 for(const [F,X,P] of raw){
  const rho=compressionRank(P,X,t);
  if(rho<0||P.some(([o,b])=>o===6&&b===6&&t+Math.min(P.length-1,X)<6))continue;
  kept++;
  const e=P.filter(([o,b])=>eligible(o,b)).length;
  const extra=P.reduce((s,[o,b])=>{const r=1+(o-b)/2;return s+localCap(o,r)-Math.ceil(r/2);},0);
  const deficit=(F-t-1)/2,margin=e-deficit-rho-extra;
  if(margin>=0)continue;
  if(X!==0||margin!==-1||rho!==0)throw Error(JSON.stringify([t,F,X,P,margin]));
  const [count,bad]=packing(P,(37-t)/2);
  if(count!==expectedPacking[index++])throw Error(JSON.stringify([t,P,count]));
  for(const [S,losses] of bad)exceptional.push([t,P,S,losses]);
  receipt.push([F,P,count,bad.length]);total+=count;short++;
 }
 if(raw.length!==wRaw||kept!==wKept||short!==wShort)throw Error(JSON.stringify([t,raw.length,kept,short]));
 console.log("ordinary",72,t,"raw",raw.length,"kept",kept,"packing",short);
 for(const row of receipt)console.log(JSON.stringify(row));
}
if(index!==expectedPacking.length||total!==1745||JSON.stringify(exceptional)!==JSON.stringify(expectedExceptional))
 throw Error(JSON.stringify([index,total,exceptional]));
console.log("scoped unit tuples",total);
console.log("unique deep23 repair",JSON.stringify(exceptional[0]));

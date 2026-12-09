"use strict";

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
function localCap(o,r){
 let xi=r%2;
 function fits(k,sum,o){
  if(k===0)return sum===0&&o>=0;
  for(let a=1;a<=sum-1*(k-1);a+=2)
   if(oddMin(a)<=o&&fits(k-1,sum-a,o-oddMin(a)))return true;
  return false;
 }
 for(let k=2;k<=Math.floor(o/6);k++)for(let X=k-1;X<=k*(k-1)/2;X++)
  if(fits(k,r-X+k-1,o))xi=Math.max(xi,2*k-X-1);
 return (r+xi)/2;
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

const lit={19:6,22:7,26:8,34:10,37:11,38:11,41:12,45:13};
const O=68,R=33;
function isDeep([o,b]) {
 return b===2&&[14,18,22,26].includes(o)||b===3&&[15,19].includes(o);
}
function unitLedger(P) {
 let checked=0,bad=[];
 function visit(i,left,score,allocation) {
  if(i===P.length) {
   if(left===0) {
    checked++;
    if(score<33)bad.push(allocation.map(s=>s));
   }
   return;
  }
  const [o,b]=P[i],r=1+(o-b)/2;
  for(let s=o%2;s<=Math.min(o,left);s+=2) {
   if(o===12&&b===4&&s>10)continue;
   const n=(o+s)/2,m=(2*o+s-b)/2,a=4*n-m-1;
   if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
   const best=Math.max(n-Math.ceil(r/2),Math.ceil((a+1)/4),
                       Math.ceil(5*a/19),lit[a]||0);
   visit(i+1,left-s,score+best,[...allocation,[s,best]]);
  }
 }
 visit(0,R,0,[]);
 return [checked,bad];
}
const rowCounts=[], exceptions=[];
for(const t of [3,5,7,9,11]){
 const raw=obstructions(O,t);
 let viable=0,local=0;
 for(const [F,X,P] of raw){
  const rho=compressionRank(P,X,t);
  if(rho<0||P.some(([o,b])=>o===6&&b===6&&t+Math.min(X,P.length-1)<6))
   continue;
  viable++;
  const needed=(F-t-1)/2+rho;
  if(P.filter(isDeep).length>=needed)continue;
  // The only remaining ordinary profiles are genuinely split actual components.
  if(X!==0||F!==t+3)throw Error(JSON.stringify([F,X,P]));
  const [checked,bad]=unitLedger(P);
  for(const a of bad){
   if(t!==3||JSON.stringify(P)!=="[[12,4],[23,3],[30,2]]"||
      a[1][0]>13||a.reduce((q,[s,z])=>q+z,0)!==32)
     throw Error(JSON.stringify([t,P,a]));
  }
  exceptions.push([t,P,checked,bad]);
  local++;
 }
 rowCounts.push([t,raw.length,viable,local]);
 console.log("row",...rowCounts.at(-1));
}
const expect=[[3,212,203,1],[5,218,189,2],[7,70,70,1],[9,3,3,0],[11,0,0,0]];
if(JSON.stringify(rowCounts)!==JSON.stringify(expect))throw Error(JSON.stringify(rowCounts));
const [first]=exceptions;
if(JSON.stringify(first[3])!=="[[[8,7],[11,11],[14,14]],[[8,7],[13,12],[12,13]],[[10,8],[11,11],[12,13]]]")throw Error(JSON.stringify(first));
for(const row of exceptions)console.log("allocation",JSON.stringify(row));

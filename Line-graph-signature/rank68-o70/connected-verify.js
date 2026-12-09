"use strict";

// Rank68 O70: connected ordinary residual for t=2,4,6,8,10.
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
   if(c!==1)return;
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



const expected=[[2,191,74],[4,358,1],[6,170,0],[8,10,0],[10,0,0]];
for(const [t,N,K] of expected){
 const raw=obstructions(70,t), rows=[];
 for(const [F,X,P] of raw){
  const rho=compressionRank(P,X,t);
  if(rho<0)continue;
  if(P.some(([o,b])=>o===6&&b===6&&t+Math.min(P.length-1,X)<6))continue;
  const elig=P.filter(([o,b])=>b===2&&[14,18,22,26].includes(o)||b===3&&[15,19].includes(o)).length;
  const extra=P.reduce((s,[o,b])=>{const r=1+(o-b)/2;return s+localCap(o,r)-Math.ceil(r/2);},0);
  const deficit=(F-t-1)/2, margin=elig-deficit-rho-extra;
  if(margin<0)throw Error(JSON.stringify([t,F,X,P,elig,deficit,rho,extra]));
  rows.push([F,X,P,elig,deficit,rho,extra,margin]);
 }
 if(raw.length!==N||rows.length!==K)throw Error(JSON.stringify([t,raw.length,rows.length]));
 console.log("connected",70,t,raw.length,rows.length,rows.length?Math.min(...rows.map(r=>r.at(-1))):"none");
 for(const row of rows)console.log(JSON.stringify(row));
}

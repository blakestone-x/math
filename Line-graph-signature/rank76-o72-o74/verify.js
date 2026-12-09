"use strict";

// Rank76 O74 ordinary proof. O72 is analytical and uses no executable census.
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
const strict={19:6,22:7,26:8,29:9,30:9,34:10,37:11,40:12,45:13,48:14,49:14,51:15,52:15,53:15,54:16,55:16,56:16,59:17,62:18};
function eligible(o,b){return b===2&&[14,18,22,26].includes(o)||b===3&&[15,19].includes(o);}
function localLoss(o,b,s){
 const m=(2*o+s-b)/2,n=(o+s)/2,a=4*n-m-1,r=1+(o-b)/2;
 if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))return null;
 if(m===2*n)throw Error('no proper literal shore here is 4-regular');
 const ordinary=b===2&&[28,42,46].includes(o)?Math.ceil(r/2):localCap(o,r)-+eligible(o,b);
 return Math.min(ordinary,n-Math.max(Math.ceil((a+1)/4),Math.ceil(5*a/19),strict[a]||0));
}
function packing(P,L,R){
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
 loop(0,R,0,[],[]);return [count,bad];
}

function intrinsic(o,b){return b===2&&[28,42,46].includes(o);}
function robust(o,b){return o===6&&b===6 || b===4&&[12,16,20].includes(o) || o===23&&b===3 || b===2&&[30,34].includes(o);}
function macros(P,X,t,callback){
 const k=P.length, cap=P.map(([,b])=>b), degree=P.map(()=>0);
 const odd=P.map(([o,b])=>(1+(o-b)/2)%2===1), all=[],taken=[];
 for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)if(odd[i]&&odd[j])all.push([i,j]);
 const indices=P.map((_,i)=>i);
 function comps(edges){
  const lab=indices.slice();
  for(const [a,b] of edges){const f=lab[a],g=lab[b];for(const i of indices)if(lab[i]===g)lab[i]=f;}
  return lab;
 }
 function scan(i){
  if(taken.length===X){
   const lab=comps(taken),c=new Set(lab).size;
   if(t<=1&&c!==1)return;
   if(t>0&&[...new Set(lab)].some(x=>indices.reduce((a,i)=>a+(lab[i]===x?cap[i]-degree[i]:0),0)<2))return;
   if(indices.some(i=>P[i][0]===6&&P[i][1]===6&&t+degree[i]<6))return;
   const rho=X-k+c,maxBreak=taken.some(([a,b],i)=>(robust(...P[a])||robust(...P[b]))&&new Set(comps(taken.filter((_,j)=>j!==i))).size===c);
   callback(rho,maxBreak,taken.slice());
   return;
  }
  if(all.length-i<X-taken.length)return;
  const [a,b]=all[i];scan(i+1);
  if(degree[a]<cap[a]&&degree[b]<cap[b]){taken.push([a,b]);degree[a]++;degree[b]++;scan(i+1);degree[a]--;degree[b]--;taken.pop();}
 }
 scan(0);
}
const expected=[
 [74,0,34,34,9,9,2,7,0,0,9,9],
 [74,2,328,321,16,16,5,10,1,45,946,89],
 [74,4,692,648,12,12,2,5,5,683,1756,89],
 [74,6,475,475,5,5,0,1,4,743,467,42],
 [74,8,51,51,1,1,0,0,1,59,15,15],
 [74,10,1,1,0,0,0,0,0,0,0,0],
 [74,12,0,0,0,0,0,0,0,0,0,0]
];
const caps=[[6,6,1,0],[12,4,3,2],[16,4,4,3],[20,4,5,4],[23,3,6,5],[30,2,8,8],[34,2,9,9],[16,2,4,4],[20,2,5,5]];
for(const [o,b,cap,post] of caps){
 const r=1+(o-b)/2;
 if(localCap(o,r)!==cap||localCap(o-1,r-1)!==post)throw Error(JSON.stringify([o,b,cap,post]));
}
console.log("ordinary port-cap verification",JSON.stringify(caps));
for(const expect of expected){
 const t=expect[1];
 const raw=obstructions(74,t);let kept=0,short=0,realShort=0,rhoRows=0, iRows=0,packRows=0,packCount=0,macrosCount=0, repairs=0;
 for(const [F,X,P] of raw){
  const rho=compressionRank(P,X,t);
  if(rho<0||P.some(([o,b])=>o===6&&b===6&&t+Math.min(P.length-1,X)<6))continue;
  kept++;
  const e=P.filter(([o,b])=>eligible(o,b)).length;
  const extra=P.reduce((s,[o,b])=>{const r=1+(o-b)/2;return s+localCap(o,r)-Math.ceil(r/2);},0);
  const deficit=(F-t-1)/2,margin=e-deficit-rho-extra;
  if(margin>=0)continue; short++;
  let needed=0;
  macros(P,X,t,(trueRho,br,edges)=>{
   macrosCount++;
   const need=deficit+trueRho+extra-e;
   if(need<=0)return;
   if(need!==1)throw Error(JSON.stringify([t,F,X,P,edges,need]));
   needed++;
   if(P.some(([o,b])=>intrinsic(o,b)))return;
   if(X>1&&!br)throw Error(JSON.stringify([t,F,X,P,edges,need,'no robust cycle edge']));
   if(X===1&&!edges[0].every(j=>robust(...P[j])))throw Error(JSON.stringify([t,F,X,P,edges,need,'not two robust ports']));
  });
  if(!needed)continue;
  realShort++;
  if(P.some(([o,b])=>intrinsic(o,b)))iRows++;
  else if(X>1)rhoRows++;
  else{
   const [count,bad]=packing(P,(38-t)/2,38);
   if(bad.length)throw Error(JSON.stringify([t,F,X,P,count,bad]));
   packRows++;packCount+=count;
  }
  repairs+=needed;
  console.log(JSON.stringify([t,F,X,P,needed,P.some(([o,b])=>intrinsic(o,b))?'deep-inner':X>1?'cycle':'packing']));
 }
 const row=[74,t,raw.length,kept,short,realShort,iRows,rhoRows,packRows,packCount,macrosCount,repairs];
 if(JSON.stringify(row)!==JSON.stringify(expect))throw Error(JSON.stringify([row,expect]));
 console.log("row summary",JSON.stringify(row));
}


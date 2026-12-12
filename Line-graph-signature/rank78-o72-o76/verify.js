"use strict";

// Rank78 O76 ordinary cotree proof. O72 and O74 are analytic.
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
const strict={15:5,18:6,19:6,22:7,26:8,29:9,30:9,33:10,34:10,37:11,38:11,40:12,41:12,44:13,45:13,47:14,48:14,49:14,51:15,52:15,53:15,54:16,55:16,56:16,58:17,59:17,62:18,72:20,75:21,76:22,78:22,79:22,81:23,82:23,84:24,85:24,87:25,88:25,91:26};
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
 [76,1,180,127,1,0,1,0,0,45,45],
 [76,3,689,673,19,6,2,11,858,1079,91],
 [76,5,965,902,12,0,0,12,2532,56,56],
 [76,7,481,481,7,0,0,7,2189,7,7],
 [76,9,80,80,2,0,0,2,298,2,2],
 [76,11,3,3,0,0,0,0,0,0,0],
 [76,13,0,0,0,0,0,0,0,0,0]
];
const exceptionalWant=[[3,[[12,4],[23,3],[38,2]],[8,13,18],[3,6,10]]];
const fs=[],exceptional=[];
function ordinary(){
 for(const expect of expected){
  const [O,t]=expect,R=39,raw=obstructions(O,t);
  let kept=0,short=0,deep=0,cyclic=0,widthTwo=0,macrosCount=0,neededCount=0;
  const picked=[];
  for(const [F,X,P] of raw){
   const rho=compressionRank(P,X,t);
   if(rho<0||P.some(([o,b])=>o===6&&b===6&&t+Math.min(P.length-1,X)<6))continue;
   kept++;
   const e=P.filter(([o,b])=>eligible(o,b)).length;
   const extra=P.reduce((s,[o,b])=>{const r=1+(o-b)/2;return s+localCap(o,r)-Math.ceil(r/2);},0);
   const deficit=(F-t-1)/2,margin=e-deficit-rho-extra;
   if(margin>=0)continue; short++;
   if(margin!==-1)throw Error(JSON.stringify([O,t,F,X,P,margin]));
   const hasDeep=P.some(([o,b])=>intrinsic(o,b));
   let needed=0;
   macros(P,X,t,(trueRho,breakAtPort,edges)=>{
    macrosCount++;
    const need=deficit+trueRho+extra-e;
    if(need<=0)return;
    if(need!==1)throw Error(JSON.stringify([O,t,F,X,P,edges,need]));
    needed++;
    if(hasDeep)return;
    if(X>2){
     if(trueRho<=0||!breakAtPort)throw Error(JSON.stringify([O,t,F,X,P,edges,"no certified cycle port"]));
    } else {
     if(trueRho!==0||edges.some(edge=>!edge.every(j=>robust(...P[j]))))
      throw Error(JSON.stringify([O,t,F,X,P,edges,"not a flexible width-two forest"]));
    }
   });
   if(!needed)throw Error(JSON.stringify([t,F,X,P,"no needed macros"]));neededCount+=needed;
   const style=hasDeep?"intrinsic":X>2?"cycle":"packing";
   if(hasDeep)deep++;
   else if(X>2)cyclic++;
   else if(X===2)widthTwo++;
   picked.push([F,X,P,needed,style]);
  }
  const W=widthTwo?[t,1]:[t,0];
  if((t===5)!==(widthTwo===1)||widthTwo>1)throw Error(JSON.stringify(W));
  fs.push([expect,[O,t,raw.length,kept,short,deep,cyclic,macrosCount,neededCount],picked]);
 }
}
ordinary();

for(const [expect,row,picked] of fs){
 const [,t]=expect;let pack=0,packCount=0;
 for(const [F,X,P,needed,style] of picked){
  let count=0,bad=[];
  if(style==="packing"){[count,bad]=packing(P,(39-t)/2,39);pack++;packCount+=count;}
  for(const [S,Ls] of bad)exceptional.push([t,P,S,Ls]);
  console.log(JSON.stringify([t,F,X,P,needed,style,count,bad.length]));
 }
 const result=[...row.slice(0,7),pack,packCount,...row.slice(7)];
 if(JSON.stringify(result)!==JSON.stringify(expect))throw Error(JSON.stringify([result,expect]));
 console.log("row summary",JSON.stringify(result));
}
if(JSON.stringify(exceptional)!==JSON.stringify(exceptionalWant))throw Error(JSON.stringify(exceptional));
console.log("scoped unit tuples",expected.reduce((s,r)=>s+r[8],0));
console.log("unique deep23 row",JSON.stringify(exceptional[0]));

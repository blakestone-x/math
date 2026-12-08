"use strict";
// Prefix certificates for circular two- and three-deletion comparisons.
const row=[12,25,4,17,9,22,14,1,27,6,19,11,24,16,3,8,21,13,26,5,18,10,23,2,15,7,20];
function choose(n,r,visit){
 function gen(a,i){if(a.length===r){visit(a);return;}
  for(;i<=n-r+a.length+1;i++)gen(a.concat(i),i+1);
 }
 gen([],1);
}
function canonical(w){const s=w.indexOf(1);if(s<0)throw Error("non-standardized word");return w.slice(s).concat(w.slice(0,s)).join(",");}
function signature(prefix,removed,length){
 const remain=Array.from({length:prefix.length},(_,i)=>i+1).filter(x=>!removed.includes(x)).slice(0,length);
 const rank=new Map(remain.map((x,i)=>[x,i+1]));
 return {removed,remain,word:canonical(prefix.filter(x=>rank.has(x)).map(x=>rank.get(x)))};
}
function project(L,d){
 const p=row.filter(x=>x<=L),groups=new Map();let masks=0;
 for(let k=0;k<=d;k++)choose(L,k,a=>{
  const s=signature(p,a,L-d);if(!groups.has(s.word))groups.set(s.word,[]);
  groups.get(s.word).push(s);masks++;
 });
 const pairs=[];
 for(const g of groups.values())for(let i=0;i<g.length;i++)for(let j=i+1;j<g.length;j++){
  const a=g[i],b=g[j];
  if(a.removed.length===d&&b.removed.length===d)continue;
  if(a.remain.some((v,r)=>b.remain[r]===v))continue;
  pairs.push([a.removed.join(","),b.removed.join(",")].sort().join("|"));
 }
 return {L,d,masks,pairs:pairs.sort()};
}
const a=project(18,2),b=project(27,3);
const exp=["1,2,5|3","1,2,5|3,26","1,2,5|3,27","1,2,18|16","1,2,18|16,26","1,2,18|16,27"].sort();
if(a.masks!==172||a.pairs.length||b.masks!==3304||String(b.pairs)!==String(exp))throw Error("prefix certificate mismatch");
console.log(a,b);
const p=row.filter(x=>x<=18),seen=new Set();
choose(18,2,d=>seen.add(signature(p,d,16).word));
if(seen.size!==153)throw Error("row 18 circular two-deletion check");
console.log("row 18 distinct circular two-deletion patterns",seen.size);

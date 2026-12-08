"use strict";
// Prefix certificates for circular two- and three-deletion comparisons.
let row=[9,22,14,1,27,6,19,11,24,16,3,8,21,13,26,5,18,10,23,2,15,28,7,20,12,25,4,17];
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

const p=row;
function breadth(q){let b=Infinity;for(let j=0;j<q.length;j++)for(let i=0;i<j;i++)b=Math.min(b,Math.abs(q[i]-q[j])+Math.min(j-i,q.length-j+i));return b;}
function collisions(q,d){const t=new Map();choose(q.length,d,a=>{const k=signature(q,a,q.length-d).word;if(!t.has(k))t.set(k,[]);t.get(k).push(a.join(","));});return [...t.values()].filter(x=>x.length>1).map(x=>x.sort());}

const expected=[[0,6,2,2],[1,6,0,0],[2,5,0,0],[3,4,1,0],[4,3,26,0],[5,3,26,0],[6,4,1,0],[7,5,0,0],[8,6,0,0],[9,6,0,0],[10,6,0,0],[11,6,2,6],[12,6,0,0],[13,5,0,0],[14,4,1,0],[15,4,1,0],[16,5,0,0],[17,6,0,0],[18,5,0,0],[19,4,1,0],[20,3,26,0],[21,2,351,0],[22,2,351,0],[23,3,26,0],[24,4,1,0],[25,5,0,0],[26,5,0,0],[27,6,0,0]];
for(let e=0;e<p.length;e++){
 row=p.slice(0,e).concat(29,p.slice(e));
 const B=breadth(row),ca=collisions(row,3),pr=project(29,3),lost=ca.reduce((a,b)=>a+b.length-1,0);
 if(String([e,B,lost,pr.pairs.length])!==String(expected[e]))throw Error("edge "+e+" disagrees with certificate");
 if(e===0||e===11){
  const expect=e===0?
    ["1,2,18|16,27,29","1,2,5|3,27,29"].sort():
    ["1,2,18|16,28,29","1,2,5|3,28,29"].sort();
  const future=e===0?["1,2,18|16,27","1,2,5|3,27"].sort():
    ["1,2,18|16","1,2,18|16,28","1,2,18|16,29","1,2,5|3","1,2,5|3,28","1,2,5|3,29"].sort();
  if(String(ca.map(x=>x.join("|")).sort())!==String(expect)||
      String(pr.pairs)!==String(future))throw Error("edge "+e+" collision-pair mismatch");
 }
 console.log({e,edge:[p[(e+27)%28],p[e]],B,circularDeficit:lost,futurePairs:pr.pairs.length});
}

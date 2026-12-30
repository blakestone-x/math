"use strict";
const assert=require("assert");let seed=20261230;
function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
let tests=0,checks=0,leaves=0,nodes=0;
const inside=(x,I)=>I.some(([a,b,l,r])=>(x>a||x===a&&l)&&(x<b||x===b&&r));
function aggregate(vals,mode){if(vals.length===0)return mode==='count'?0:mode==='min'?Infinity:-Infinity;return mode==='count'?vals.reduce((a,b)=>a+b,0):mode==='min'?Math.min(...vals):Math.max(...vals);}
function total(P,Q,rounds,mode,funcs){
 let vs=[];
 for(const p of P)for(const q of Q){
   let truth=[],blocked=false;
   for(let j=0;j<p.v.length;j++){
     const f=rounds[j];
     if(f){const k=f.blocks.get(p.i);if(f.bad.get(q.i).has(k)){if(mode==='count'){blocked=true;break;}truth.push(mode==='max');}else truth.push(f.good.get(q.i).get(k));}
     else truth.push(inside(p.v[j],q.I[j]));
   }
   if(blocked)continue;
   if(mode==='count')vs.push(Number(funcs.every(([is,F])=>F(is.map(i=>truth[i])))));
   else vs.push(truth.filter(x=>!x).length);
 }
 return aggregate(vs,mode);
}
function solve(P,Q,rounds,mode,funcs,s){
 nodes++;
 if(!P.length||!Q.length||P.length+Q.length<6||rounds.every(Boolean)){leaves++;return total(P,Q,rounds,mode,funcs);}
 const j=rounds.findIndex(x=>!x),ev=[];
 P.forEach(p=>ev.push({x:p.v[j],tag:0,p}));
 Q.forEach(q=>q.I[j].forEach(([a,b,l,r])=>{ev.push({x:a,tag:l?-1:1,q});ev.push({x:b,tag:r?1:-1,q});}));
 ev.sort((a,b)=>a.x-b.x||a.tag-b.tag);
 const block=Array.from({length:s},()=>({P:[],Q:new Map()})),blocks=new Map(),bad=new Map(Q.map(q=>[q.i,new Set()])),good=new Map(Q.map(q=>[q.i,new Map()]));
 ev.forEach((e,k)=>{let b=Math.min(s-1,Math.floor(k*s/ev.length));if(e.p){block[b].P.push(e.p);blocks.set(e.p.i,b);}else{block[b].Q.set(e.q.i,e.q);bad.get(e.q.i).add(b);}});
 for(const q of Q)for(let b=0;b<s;b++)if(block[b].P.length&&!bad.get(q.i).has(b)){
   const v=inside(block[b].P[0].v[j],q.I[j]);good.get(q.i).set(b,v);
   for(const p of block[b].P){assert.equal(inside(p.v[j],q.I[j]),v);checks++;}
 }
 const next=rounds.slice();next[j]={blocks,bad,good};let outcomes=[solve(P,Q,next,mode,funcs,s)];
 for(const b of block){
   const data=b.P,queries=[...b.Q.values()];
   if(!data.length||!queries.length)continue;
   if(data.length===P.length&&queries.length===Q.length)outcomes.push(total(data,queries,rounds,mode,funcs));
   else outcomes.push(solve(data,queries,rounds,mode,funcs,s));
 }
 return aggregate(outcomes,mode);
}
// Direct table evaluation vs rank-block recursion; random open/closed endpoints, ties,
// nonmonotone Boolean constraints with repeated/overlapping atom occurrences.
for(let it=0;it<1600;it++){
 const np=2+rnd(8),nq=2+rnd(8),d=1+rnd(4),s=2+rnd(4);
 const P=Array.from({length:np},(_,i)=>({i,v:Array.from({length:d},()=>rnd(11)-5)}));
 const Q=Array.from({length:nq},(_,i)=>({i,I:Array.from({length:d},()=>Array.from({length:rnd(4)},()=>{let a=rnd(13)-6,b=rnd(13)-6;if(a>b)[a,b]=[b,a];return[a,b,!!rnd(2),!!rnd(2)]}))}));
 const rounds=Array(d).fill(null),funcs=[];
 for(let k=0;k<d;k++){const indices=Array.from({length:1+rnd(3)},()=>rnd(d)),table=Array.from({length:1<<indices.length},()=>!!rnd(2));funcs.push([indices,A=>table[A.reduce((v,x,i)=>v+(x?1<<i:0),0)]]);}
 for(const mode of ["count","min","max"]){const f=mode==="count"?funcs:[];assert.equal(solve(P,Q,rounds,mode,f,s),total(P,Q,rounds,mode,f));tests++;}
 // exact full satisfaction of all atoms, not arbitrary Boolean formula
 const atoms=Array.from({length:d},(_,i)=>[[i],x=>x[0]]);
 assert.equal(solve(P,Q,rounds,"count",atoms,s),total(P,Q,rounds,"count",atoms));tests++;
}
console.log("PASS exact recursive count/min/max and Boolean-constraint cases:",tests);
console.log("PASS nonboundary status comparisons:",checks);
console.log("Recursion nodes:",nodes,"terminal nodes:",leaves);

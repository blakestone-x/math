"use strict";
// Exact 2413 check, runnable with Node.
const pi=[2,4,1,3], a=pi.map((v,i)=>pi.map((w,j)=>[w,j]).filter(([w,j])=>(j<i)!=(w<v)).map(x=>x[1]));
const f=(a,b=1n)=>{const g=(u,v)=>v?g(v,u%v):u<0n?-u:u;const d=g(a,b);return[a/d,b/d];};
const plus=(x,y)=>f(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);
const times=(x,y)=>f(x[0]*y[0],x[1]*y[1]);
const S=Array.from({length:5},()=>f(0n));
for(let m=0;m<16;m++){
 const I=pi.map((_,i)=>i).filter(i=>m>>i&1);
 if(I.some(i=>I.some(j=>a[i].includes(j)&&a[j].includes(i))))continue;
 if(I.some(i=>I.some(j=>a[i].includes(j))))throw Error("unexpected internal incidence");
 let P=f(1n);for(let j=0;j<4;j++)if(!(m>>j&1))P=times(P,f(1n,1n+2n*BigInt(I.filter(i=>a[i].includes(j)).length)));
 S[I.length]=plus(S[I.length],P);
}
const two=S[2],one=plus(S[1],times(f(-2n),two)),zero=plus(f(1n),times(f(-1n),plus(one,two)));
if(S.slice(3).some(x=>x[0]))throw Error("unexpected triple");
const result=[zero,one,two,plus(zero,plus(times(f(1n,2n),one),times(f(1n,4n),two)))].map(x=>x.join("/"));
if(result.join(",")!=="16/45,2/5,11/45,37/60")throw Error(result);
console.log(JSON.stringify({qualifyingMasks:a,law:result.slice(0,3),derangements:result[3]}));

const range=n=>Array.from({length:n},(_,i)=>i+1);
function* perm(a,p=[]){if(!a.length)yield p;else for(let i=0;i<a.length;i++)yield* perm(a.filter((_,j)=>i!==j),[...p,a[i]]);}
const desc=p=>p.findIndex((v,i)=>i+1<p.length&&v>p[i+1])+1;
const dcount=p=>p.reduce((s,v,i)=>s+(i+1<p.length&&v>p[i+1]),0);
const inv=p=>range(p.length).map(v=>p.indexOf(v)+1);
const std=p=>{const s=[...p].sort((i,j)=>i-j);return p.map(v=>s.indexOf(v)+1);};
const word=p=>range(p.length).map(v=>p.indexOf(v)<desc(p)?"L":"R").join("");
function isSub(q,p){let i=0;for(const c of p)if(q[i]===c)i++;return i===q.length;}
function accepts(q,p){
 if(!q.length)return true;
 if(!dcount(p))return !dcount(q)&&q.length<=p.length;
 if(dcount(p)>1){p=inv(p);q=inv(q);}
 if(dcount(q)>1)return false;
 return dcount(q)===1?isSub(word(q),word(p)):
 Array.from({length:q.length+1},(_,j)=>j).some(j=>isSub("L".repeat(j)+"R".repeat(q.length-j),word(p)));
}
const inflate=(sig,blocks)=>blocks.flatMap((b,i)=>{const off=blocks.reduce((s,c,j)=>s+(sig[j]<sig[i]?c.length:0),0);return b.map(v=>v+off);});
function compiled(sig,blocks,q,i=0,pos=0,used=[]){
 if(i===sig.length)return pos===q.length;
 for(let j=pos;j<=q.length;j++){
  const here=q.slice(pos,j);
  const ok=used.every((u,z)=>here.every(v=>u.every(w=>sig[z]<sig[i]?w<v:w>v)));
  if(ok&&accepts(std(here),blocks[i])&&compiled(sig,blocks,q,i+1,j,[...used,here]))return true;
 }
 return false;
}
function masks(p,r){const set=new Set;for(let m=0;m<(1<<p.length);m++){const a=p.filter((_,i)=>m>>i&1);if(a.length<=r)set.add(std(a).join());}return set;}
const pp=range(4).flatMap(n=>[...perm(range(n))]),input=pp.filter(p=>dcount(p)<=1||dcount(inv(p))<=1),query=[[],...pp];let hosts=0,cases=0,inverseOnly=0;
for(const sig of [[2,4,1,3],[3,1,4,2],[2,4,1,5,3]]){
 function walk(blocks){
  if(blocks.length===sig.length){
   const host=inflate(sig,blocks);if(host.length>8)return;hosts++;inverseOnly+=+(blocks.some(p=>dcount(p)>1));
   const occ=masks(host,4);
   for(const q of query){cases++;if(compiled(sig,blocks,q)!==occ.has(q.join()))throw Error(JSON.stringify({sig,blocks,q}));}
  }else for(const v of input)if(blocks.reduce((s,u)=>s+u.length,0)+v.length+(sig.length-blocks.length-1)<=8)walk([...blocks,v]);
 }
 walk([]);
}
console.log(JSON.stringify({hosts,cases,inverseOnly,literalContainment:true}));

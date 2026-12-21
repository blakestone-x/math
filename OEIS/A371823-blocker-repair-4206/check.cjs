'use strict';
const assert=require('node:assert/strict');
function short(P){
 const n=P.length,Q=new Map();
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){
  const f=j-i,d=Math.abs(P[i]-P[j]);
  if(d+Math.min(f,n-f)>3) continue;
  const start=f<n-f?i:j, k=Math.min(f,n-f);
  Q.set([Math.min(P[i],P[j]),Math.max(P[i],P[j])].join(','),Array.from({length:k},(_,t)=>(start+t)%n));
 }
 return Q;
}
function breadth(P){
 let b=1e9;
 for(let i=0;i<P.length;i++)for(let j=i+1;j<P.length;j++)b=Math.min(b,j-i+Math.abs(P[i]-P[j]));
 return b;
}
function eachPerm(A,P,f){
 if(!A.length){f(P);return;}
 for(let i=0;i<A.length;i++)eachPerm(A.filter((_,j)=>i!==j),P.concat(A[i]),f);
}
function std(a){const rank=new Map(a.slice().sort((x,y)=>x-y).map((v,i)=>[v,i])); return a.map(x=>rank.get(x)).join(',');}
function exactTwo(P){
 const seen=new Set(),n=P.length;
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)seen.add(std(P.filter((_,k)=>k!==i&&k!==j)));
 return seen.size===n*(n-1)/2;
}
let words=0,cuts=0,twoChecks=0,insertions=0,noCut=0,commonCounts=[0,0,0,0];
for(let n=5;n<=8;n++) eachPerm(Array.from({length:n},(_,i)=>i+1),[],P=>{
 words++;
 const Q=[...short(P).values()],safe=[];
 for(let g=0;g<n;g++){
   const rotated=P.slice(g+1).concat(P.slice(0,g+1)), ok=Q.every(x=>x.includes(g));
   assert.equal(ok,breadth(rotated)>=4);cuts++;if(ok)safe.push(g);
   if(n<=6){assert.equal(ok,exactTwo(rotated));twoChecks++;}
   const q=Q.filter(x=>x.includes(g)).length;assert(q<=3);commonCounts[q]++;
 }
 if(!safe.length){noCut++;assert(Q.some(a=>Q.some(b=>a.every(x=>!b.includes(x)))));}
 if(n<=7){
  const old=short(P);
  for(let g=0;g<n;g++){
    const next=P.slice(0,g+1).concat(n+1,P.slice(g+1)),curr=short(next);
    for(const [pair,arcs] of old){
      const split=arcs.flatMap(h=>h===g?[h,h+1]:[h+(h>g?1:0)]);
      const dv=pair.split(',').map(Number).reduce((a,b)=>b-a);
      if(dv+split.length<=3)assert.deepEqual(curr.get(pair),split);
      else assert(!curr.has(pair));
    }
    for(const [pair] of curr)assert(pair.endsWith(','+(n+1))||old.has(pair));
    insertions++;
  }
 }
});
let W=[4,1,8,11,6,9,3,7,10,5,2], sharpRows=0;
while(W.length<=250){
 const n=W.length,Q=short(W);assert.equal(Q.size,3);assert(breadth(W)>=4);
 assert([...Q.values()].every(ar=>ar.includes(n-1)));sharpRows++;
 const next=Array.from({length:n},(_,g)=>g).filter(g=>g>0&&g<n-2)
  .map(g=>W.slice(0,g+1).concat(n+1,W.slice(g+1)))
  .find(T=>{const t=short(T);return t.size===3&&[...Q.keys()].every(k=>t.has(k));});
 assert(next);W=next;
}
console.log({words,cuts,twoChecks,insertions,noCut,commonCounts,sharpRows});
let generations=0;
for(let n=5;n<=8;n++)eachPerm(Array.from({length:n},(_,i)=>i+1),[],P=>{
 const Q=short(P);
 for(const [k,A] of Q){
   const [x,y]=k.split(',').map(Number);
   if(y>n-3)continue;
   for(const [v,B] of Q){
     if(!v.endsWith(','+n)||!B.some(h=>A.includes(h)))continue;
     assert.equal(A.length,2);
     const z=P[A[1]];
     assert(z===n||z===n-1);assert.equal(v,(n-1)+','+n);generations++;
   }
 }
});
assert(generations>0);console.log({generations});

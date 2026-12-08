'use strict';
const assert=require('node:assert/strict'),n=7,N=17;
const V=Array.from({length:n},(_,i)=>i), P=Array.from({length:N},(_,i)=>i);
function pop(x){let z=0;while(x){x&=x-1;z++;}return z;}
function* choose(A,k,j=0,U=[]){if(!k){yield U;return;}for(let i=j;i<=A.length-k;i++)yield* choose(A,k-1,i+1,[...U,A[i]]);}
function union(A){return A.reduce((a,x)=>a|1<<x,0);}
const E=[...choose(V,2)], four=[...choose(P,4)].map(union);
function canon(E){
 const a=V.map(i=>E.flatMap(([u,v])=>u===i?[v]:v===i?[u]:[]));
 const vis=new Set,parts=[];
 function bfs(i,p,C){if(vis.has(i))return false;vis.add(i);C.push(i);for(const j of a[i])if(j!==p&&!bfs(j,i,C))return false;return true;}
 const code=(i,p)=>'('+a[i].filter(j=>j!==p).map(j=>code(j,i)).sort().join('')+')';
 if(a.some(v=>v.length>3)||E.some(([u,v])=>a[u].length+a[v].length>5))return null;
 for(const i of V)if(!vis.has(i)){const C=[];if(!bfs(i,-1,C))return null;parts.push(C.map(j=>code(j,-1)).sort()[0]);}
 return parts.sort().join('.');
}
const shapes=new Map();
for(let m=4;m<=6;m++)for(const F of choose(E,m)){const c=canon(F);if(c!==null&&!shapes.has(c))shapes.set(c,F);}
function make(F){
 let t=Array(n).fill(0),k=0;
 for(const [u,v] of F){t[u]|=1<<k;t[v]|=1<<k;k++;}
 for(const i of V)while(pop(t[i])<3)t[i]|=1<<k++;
 const b=F.map(([u,v])=>t[u]^t[v]);
 assert(k===21-F.length);
 return {t,b};
}
function masks(b){
 return P.map(j=>b.reduce((r,x,i)=>r|((x>>j&1)<<i),0));
}
function initial(t){
 let a=[0];
 for(const j of t)if(!a.includes(j))a=a.concat(a.map(x=>x^j));
 return a;
}

function costs(M){
 return M.map((m,i)=>{
  let dp=Array(256).fill(Infinity);dp[0]=0;
  for(let j=0;j<N;j++)if(j!==i&&!(M[j]&m)){
    const z=M[j];dp=dp.map((x,q)=>Math.min(x,1+dp[q^z]));
  }
  return dp[255^m];
 });
}
const output=[];
for(const [id,F] of shapes){
 const {t,b}=make(F),T=new Set(t),base=initial([...t,(1<<17)-1]);
 const allow=new Set(four.filter(q=>t.every(w=>pop(w&q)<=1)&&b.every(w=>pop(w&q)<=1)));
 const seen=new Set,finals=[];
 let visited=0,badSmall=0,badBlock=0,badRank=0,badCount=0;
 function sift(B,S){
  visited++;assert(visited<=10000,'prefix hard cap: no conclusion');
  if(S.length>1024){badRank++;return;}
  let full=new Set(B);
  for(const w of S){const c=pop(w);if(c===1||c===2||c===3&&!T.has(w)){badSmall++;return;}if(c===4)full.add(w);}
  if(full.size>8){badCount++;return;}
  full=[...full].sort((a,b)=>a-b);
  const id=full.join();if(seen.has(id))return;seen.add(id);
  const M=masks(full);
  if(full.some((x,i)=>(!b.includes(x)&&!allow.has(x))||full.slice(0,i).some(y=>pop(x&y)>1))||M.some(m=>pop(m)>3)){badBlock++;return;}
  if(full.length===8){
   const d=costs(M),sum=d.reduce((a,b)=>a+b,0);
   const d2=M.map((m,i)=>{
    let P=[[0,0]];for(let j=0;j<N;j++)if(j!==i&&!(M[j]&m))P=P.concat(P.map(([r,s])=>[r^M[j],s+1]));
    let best=Infinity;for(const [r,v] of P)if(r===(255^m))best=Math.min(best,v);
    return best;
   });
   assert.deepEqual(d,d2);
   assert(sum>40,'unexpected 20-edge budget candidate');
   finals.push({full,d,sum});return;
  }
  for(const x of allow)if(!full.includes(x)&&full.every(y=>pop(x&y)<=1)&&M.every((m,j)=>!(x>>j&1)||pop(m)<3)){
   assert(!S.includes(x));
   sift([...full,x],S.concat(S.map(y=>y^x)));
  }
 }
 sift(b,base);
 output.push({id,F,t,b,visited,badSmall,badBlock,badRank,badCount,finals});
}
const hist=[];
for(let a=0;a<=63;a++)for(let b=0;b<=12;b++)for(let c=0;c<=3;c++)for(let d=0;d<=1;d++){
 if(192*a+960*b+4032*c+10752*d!==12096)continue;
 const n=127-a-b-c-d,z=1887-a-49*b-81*c-121*d,x=(z-9*n)/16,y=n-x;
 if(x<0||x%1||y<0)continue;
 const f=[1,-3,5,-7,9,-11],h=[a,y,x,b,c,d];
 const M=j=>f.reduce((s,r,i)=>s+r**j*h[i],0);
 assert.equal(M(0),127);assert.equal(M(2),1887);assert.equal(M(4),23103+3072*8);
 if(M(1)!==-17)continue;
 hist.push([h,(17**3+M(3))/(6*128)]);
}
assert.deepEqual(hist,[
 [[7,76,43,0,0,1],9],[[11,74,38,2,2,0],11],[[17,66,38,5,1,0],9],[[23,58,38,8,0,0],7],
]);
const summary=output.map(x=>[x.F.length,x.id,x.visited,x.badSmall,x.badBlock,x.badRank,x.badCount,x.finals.length,
 Object.fromEntries([...new Set(x.finals.map(z=>z.sum))].sort((a,b)=>a-b).map(v=>[v,x.finals.filter(z=>z.sum===v).length]))]);
assert.deepEqual(summary,[[4,"(((()()))).().()",1,1,0,0,0,0,{}],[4,"((()())).(()).()",1,1,0,0,0,0,{}],[4,"((((())))).().()",1,1,0,0,0,0,{}],[4,"(((()))).(()).()",1,1,0,0,0,0,{}],[4,"((())).((())).()",1,1,0,0,0,0,{}],[4,"((())).(()).(())",1,1,0,0,0,0,{}],[5,"((((())()))).()",1,1,0,0,0,0,{}],[5,"((((()())))).()",1,1,0,0,0,0,{}],[5,"(((()()))).(())",1,1,0,0,0,0,{}],[5,"((()())).((()))",1,1,0,0,0,0,{}],[5,"(((((()))))).()",1,0,1,0,0,0,{}],[5,"((((())))).(())",93,44,0,0,16,16,{"55":16}],[5,"(((()))).((()))",1,0,1,0,0,0,{}],[6,"((((())(()))))",177,136,24,0,0,8,{"56":8}],[6,"(((((())()))))",109,12,0,0,56,40,{"54":32,"56":8}],[6,"((((()()))()))",1,1,0,0,0,0,{}],[6,"(((((()())))))",1,0,1,0,0,0,{}],[6,"((((((()))))))",2593,2408,0,0,136,12,{"56":12}]]);
console.log(JSON.stringify({hist,summary},null,2));
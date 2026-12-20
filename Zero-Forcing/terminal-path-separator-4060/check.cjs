"use strict";
const assert=require("node:assert/strict");
function pc(x){let n=0;for(;x;x&=x-1)n++;return n;}
function closure(A,S,suppressed=0){
  let old;
  do{old=S;for(let i=0;i<A.length;i++)if(!(suppressed>>i&1)&&(S>>i&1)){
    const w=A[i]&~S;if(w&&!(w&(w-1)))S|=w;
  }}while(S!==old);
  return S;
}
function add(A,i,j){A[i]|=1<<j;A[j]|=1<<i;}
function powers(E,callback){
  for(let s=0;s<1<<E.length;s++)callback(E.filter((_,j)=>(s>>j)&1));
}
let cases=0,seeds=0;
for(let m=2;m<=4;m++)for(let b=1;b<=3;b++){
  const optional=[];
  for(let i=0;i<m;i++)for(let j=i+2;j<m;j++)optional.push([i,j]);
  const outside=[];
  for(let i=m;i<m+b;i++){
    outside.push([0,i],[m-1,i]);
    for(let j=i+1;j<m+b;j++)outside.push([i,j]);
  }
  const roots=[-1,0,m-1,...Array.from({length:b},(_,i)=>m+i)];
  powers(optional,chords=>powers(outside,edges=>{
    const A=Array(m+b).fill(0);
    for(let j=0;j+1<m;j++)add(A,j,j+1);
    for(const [i,j] of edges)add(A,i,j);
    const G=A.slice();
    for(const [i,j] of chords)add(G,i,j);
    for(const root of roots){
      cases++;
      for(let s=0;s<1<<G.length;s++){
        seeds++;
        const mask=root<0?0:1<<root;
        assert((closure(G,s,mask)&~closure(A,s,mask))===0);
      }
    }
  }));
}
console.log("PASS",cases,"ordinary/root-marked terminal-path closure inclusions;",seeds,"seeds");
function cubic(n,cb){
  const d=Array(n).fill(3),A=Array(n).fill(0);
  function rec(i){
    if(i===n){cb(A.slice());return;}
    if(d[i]===0){rec(i+1);return;}
    function choose(j,left){
      if(!left){rec(i+1);return;}
      if(n-j<left)return;
      for(let x=j;x<n;x++)if(d[x]>0){
        d[x]--;add(A,x,i);choose(x+1,left-1);d[x]++;A[x]^=1<<i;A[i]^=1<<x;
      }
    }
    choose(i+1,d[i]);
  }
  rec(0);
}
function connected(A,drop){
  let s=drop===0?2:1;
  while(true){
    let t=s;
    for(let i=0;i<A.length;i++)if(t>>i&1)t|=A[i]&~(1<<drop);
    if(s===t)return s===(((1<<A.length)-1)&~(1<<drop));s=t;
  }
}
function hamilton(A,u,v){
  const full=(1<<A.length)-1;
  function go(m,s){
    if(s===v)return m===full;
    for(let i=0;i<A.length;i++)if(((A[s]&~m)>>i&1)&&go(m|(1<<i),i))return true;
    return false;
  }
  return go(1<<u,u);
}
for(const n of [4,6,8]){
  let all=0,g=0,e=0;
  cubic(n,A=>{all++;if(A.some((_,i)=>!connected(A,i)))return;g++;
    for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(A[i]>>j&1){e++;assert(hamilton(A,i,j));}
  });
  console.log("PASS labeled cubic",n,all,g,e);
}

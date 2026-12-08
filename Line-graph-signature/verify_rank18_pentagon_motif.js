"use strict";
const assert=require("node:assert/strict");
const pc=x=>{let c=0;for(;x;x&=x-1)c++;return c;};
function profile(B,n,E){
 const d=Array(n).fill(0);for(const [u,v] of E){d[u]|=1<<v;d[v]|=1<<u;}
 const S=Array.from({length:1<<B},()=>new Map),seen=new Uint8Array(1<<n),C=B*(B-1)/2,pm=(1<<B)-1;
 function go(f,u){
  if(f){const x=f&-f,i=31-Math.clz32(x);f^=x;go(f,u);
    for(let t=f&d[i];t;t&=t-1){const y=t&-t;go(f^y,u|x|y);}
    return;}
  if(seen[u])return;seen[u]=1;
  const k=pc(u)/2,pms=u&pm,bound=pm&~u;
  for(let ex=bound;;ex=(ex-1)&bound){
   const sel=ex|u,p=Array.from({length:n},(_,i)=>i);
   function rt(v){return p[v]===v?v:rt(p[v]);}
   let forest=true;
   for(let[a,b]of E)if((sel>>a&1)&&(sel>>b&1)){let x=rt(a),y=rt(b);if(x===y){forest=false;break;}p[x]=y;}
   if(forest){
    let key=pms<<C,i=0;
    for(let a=0;a<B;a++)for(let b=a+1;b<B;b++){
     if((sel>>a&1)&&(sel>>b&1)&&rt(a)===rt(b))key|=1<<i;i++;
    }
    S[ex].set(key,Math.max(S[ex].get(key)??-1,k));
   }
   if(ex===0)break;
  }
 }
 go((1<<n)-1,0);return S.map(m=>[...m]);
}
function gains(A,N){
 for(let ex=0;ex<A.length;ex++)for(const[a,x]of A[ex])if(!N[ex].some(([b,y])=>(b&~a)===0&&y>=x+1))return false;
 return true;
}
function decor(B,E,n,v){
 let F=[];
 for(let i=0;i<E.length;i++){let[a,b]=E[i];for(let j=0;j<v[i];j++){F.push([a,n]);a=n++;}F.push([a,b]);}
 return profile(B,n,F);
}

function* distribute(n,k,p=[]){
 if(k===1){yield [...p,n];return;}
 for(let j=0;j<=n;j++)yield* distribute(n-j,k-1,[...p,j]);
}
function* treeGeometries(q){
 for(let x=0;x<5;x++){
  let rem=[0,1,2,3,4].filter(i=>i!==x),a=rem.shift();
  for(let b of rem){
   const E=[[5,6],[6,7],[x,6],[a,5],[b,5],...rem.filter(i=>i!==b).map(i=>[i,7])];
   for(const v of distribute(q,E.length))yield [E,v];
  }
 }
}
const pools=new Map;
function matchTree(q,N){
 if(!pools.has(q))pools.set(q,{used:[],remaining:treeGeometries(q)});
 const P=pools.get(q);
 for(const T of P.used)if(gains(T,N))return true;
 for(let it=P.remaining.next();!it.done;it=P.remaining.next()){
  const [E,v]=it.value;
  const T=decor(5,E,8,v);
  P.used.push(T);
  if(gains(T,N))return true;
 }
 return false;
}
const E=[[5,6],[6,7],[7,8],[8,9],[9,5],[5,0],[6,1],[7,2],[8,3],[9,4]];

let inside16=0,inside17=0,mixed=0;
const extras=[];
for(let I=0;I<32;I++){
 const w=pc(I);
 if(w>=2){
  const N=decor(5,E,10,Array.from({length:10},(_,i)=>I>>i&1));
  if(matchTree(w-1,N))inside16++;
  else{assert(matchTree(w,N));inside17++;}
 }
}
const noncert=[];
for(let i=0;i<5;i++)for(let j=0;j<5;j++){
 const mask=(1<<i)|(1<<(5+j));
 const N=decor(5,E,10,Array.from({length:10},(_,k)=>mask>>k&1));
 const pass16=matchTree(1,N);
 const expected=[0,1,3].includes((j-i+5)%5);
 if(expected)assert(pass16);
 if(!expected&&pass16)extras.push([i,j,16]);
 if(pass16)mixed++;
 else{
  if(matchTree(2,N))extras.push([i,j,17]);
  else noncert.push(mask);
 }
}
assert.equal(inside16,26);
assert.equal(inside17,0);
assert.equal(mixed,15);
assert.deepEqual(extras,[]);
assert.deepEqual(noncert.sort((a,b)=>a-b),[34,40,68,80,129,136,258,272,513,516]);
console.log({inside16,inside17,mixed,extras,noncert});

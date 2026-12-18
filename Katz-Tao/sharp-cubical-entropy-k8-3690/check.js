// Node.js exact checker: weighted binary trie charges and dense-syndrome basis.
'use strict';
const assert=require('node:assert/strict');
function rows(n){
 const edges=[];for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)edges.push([a,b]);
 const S=[[0n,n-1]], one=j=>1n<<BigInt(j);
 for(let a=0;a<n;a++) S.push([one(a),n-1]);
 edges.forEach(([a,b],i)=>{
  const u=one(a),v=one(b),w=one(n+i);S.push([u|v,6]);
  for(const x of [0n,u,v,u|v]) S.push([w|x,n-1]);
 });
 return {S,m:edges.length};
}
function charges(S,order){
 const Q=order.map(()=>0);let nodes=[S];
 for(const i of order){
   const bit=1n<<BigInt(i), next=[];
   for(const node of nodes){
     const lo=node.filter(x=>!(x[0]&bit)),hi=node.filter(x=>x[0]&bit);
     if(lo.length && hi.length)Q[i]+=Math.min(Math.max(...lo.map(x=>x[1])),Math.max(...hi.map(x=>x[1])));
     if(lo.length)next.push(lo);if(hi.length)next.push(hi);
   }
   nodes=next;
 }
 return Q;
}
let state=92417;function pick(n){state^=state<<13;state^=state>>>17;state^=state<<5;return (state>>>0)%n;}
function shuffle(L){let a=L.slice();for(let i=a.length-1;i>0;i--){const j=pick(i+1);[a[i],a[j]]=[a[j],a[i]];}return a;}
for(const n of [7,8,9,10]){
 const {S,m}=rows(n),v=Array.from({length:n},(_,i)=>i),t=Array.from({length:m},(_,i)=>n+i),N=n+m;
 for(let rep=0;rep<60;rep++){
   const order=rep<30?[...shuffle(v),...shuffle(t)]:shuffle([...v,...t]);
   const a=charges(S,order);
   assert.equal(a.reduce((x,y)=>x+y,0),(n-1)*4*N);
   for(const i of t)assert.ok(a[i]<=3*(n-1)+6);
   if(rep<30){
     const vv=order.slice(0,n);
     for(let j=0;j<n;j++)assert.equal(a[vv[j]],(j+1)*(n-1));
     for(const i of t)assert.equal(a[i],3*(n-1)+6);
   }
 }
}
function rank0(M,p){
 M=M.map(a=>a.slice());let k=0;
 for(let j=0;j<M[0].length;j++){
   let h=M.findIndex((a,r)=>r>=k&&a[j]!==0);if(h<0)continue;
   [M[k],M[h]]=[M[h],M[k]];
   let inv=1;while(M[k][j]*inv%p!==1)inv++;
   M[k]=M[k].map(x=>x*inv%p);
   for(let r=k+1;r<M.length;r++){
     let c=M[r][j];if(c)M[r]=M[r].map((x,i)=>(x-c*M[k][i]+p*p)%p);
   }
   k++;
 }
 return k;
}
for(const p of [2,3,5,7,11,13,17,19,23]){
 const m=28,V=[];for(let i=0;i<m-1;i++){
   const C=Array.from({length:m},(_,j)=>j).filter(j=>j!==i&&j!==m-1).slice(0,p-1);
   for(const a of [i,m-1]) V.push(Array.from({length:m},(_,j)=>Number(j===a||C.includes(j))));
 }
 assert.ok(V.every(a=>a.reduce((x,y)=>x+y,0)%p===0));
 assert.equal(rank0(V,p),m-1);
}
console.log('PASS: 240 exact trie orders and 9 dense hyperplane spanning checks.');

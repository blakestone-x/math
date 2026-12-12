'use strict';
const assert=require('node:assert/strict');
const nodes=[0,1,2,3,4,5,6,7];
function sum(v){return v.reduce((x,y)=>x+y,0);}
function pop(x){let z=0;while(x){x&=x-1;z++;}return z;}
function make(name,centerPath,arms){
 const T=[];let n=1;
 function addPath(u,length){for(let k=0;k<length;k++){T.push([u,n]);u=n++;}return u;}
 const v=addPath(0,centerPath);
 for(const len of arms[0])addPath(0,len);
 for(const len of arms[1])addPath(v,len);
 assert.equal(n,8);
 return {name,T};
}
const shapes=[
 make('path',7,[[],[]]),
 make('fork(1,1,5)',0,[[1,1,5],[]]),
 make('fork(1,2,4)',0,[[1,2,4],[]]),
 make('fork(1,3,3)',0,[[1,3,3],[]]),
 make('fork(2,2,3)',0,[[2,2,3],[]]),
 make('double fork bridge 2',2,[[1,2],[1,1]]),
 make('double fork bridge 3',3,[[1,1],[1,1]]),
];
const expectedMeasure=[51,50,52,47,51,52,57];
function slowCosts(M){
 return M.map((m,i)=>{
   // Independent audit: enumerate every subset of allowable distinct neighbors.
   const cand=M.filter((s,j)=>j!==i&&!(s&m));
   let V=[[0,0]];
   for(const s of cand)V=V.concat(V.map(([r,t])=>[r^s,t+1]));
   let best=Infinity;
   for(const [r,t] of V)if(r===(127^m))best=Math.min(best,t);
   return best;
 });
}
const out=[];
for(const {name,T} of shapes){
 const inc=nodes.map(v=>T.reduce((s,[a,b],j)=>s|((a===v||b===v)?1<<j:0),0));
 assert.equal(T.length,7);
 assert(inc.every(m=>pop(m)<=3));
 assert(T.every(([a,b])=>pop(inc[a])+pop(inc[b])-2<=3));
 const M=T.map(([a,b])=>inc[a]^inc[b]);
 for(const v of nodes)for(let i=pop(inc[v]);i<3;i++)M.push(inc[v]);
 assert.equal(M.length,17);
 assert(M.every(m=>0<m&&pop(m)<=3));
 assert.deepEqual(nodes.slice(0,7).map(i=>M.filter(m=>m>>i&1).length),[4,4,4,4,4,4,4]);

 // Cost for a 0/1 subset of neighbors having the indicated xor.
 const row=M.map((m,i)=>{
   let dp=Array(128).fill(Infinity);dp[0]=0;
   for(let j=0;j<M.length;j++)if(i!==j&&!(m&M[j])){
     const s=M[j];
     dp=dp.map((c,r)=>Math.min(c,1+dp[r^s]));
   }
   return dp[127^m];
 });
 assert.deepEqual(row,slowCosts(M));
 const total=sum(row);
 assert(total>42);
 out.push({name,M,row,total,edgesAtLeast:Math.ceil(total/2)});
}
assert.deepEqual(out.map(x=>x.total),expectedMeasure);
const hist=[];
for(let u=0;u<=9;u++)for(let v=0;v<=2;v++){
 const n=[47-5*u-21*v,10+9*u+35*v,70-5*u-15*v,u,v];
 if(n.some(k=>k<0))continue;
 const f=[1,-3,5,-7,9];
 function moment(j){return sum(f.map((x,i)=>x**j*n[i]));}
 assert.equal(moment(0),127);assert.equal(moment(2),1887);
 assert.equal(moment(4),23103+3072*7);
 if(moment(1)!==-17)continue;
 const N=(17**3+moment(3))/(6*128);
 hist.push({u,v,n,N});
}
assert.deepEqual(hist,[
 {u:0,v:2,n:[5,80,40,0,2],N:12},
 {u:3,v:1,n:[11,72,40,3,1],N:10},
 {u:6,v:0,n:[17,64,40,6,0],N:8},
]);
console.log(JSON.stringify({hist,shapes:out},null,2));

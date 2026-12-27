"use strict";
const assert=require("node:assert/strict");
const V=15,E=[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]];
const S=[3,7,56,60],w=[1,2,1,1];
function edges(X){return E.reduce((s,[i,j],e)=>s+((X>>i&1)&&(X>>j&1)?1<<e:0),0)}
function complete(g,X){return (g&edges(X))===edges(X)}
function decomp(g,A,B){return !E.some(([i,j],e)=>(g>>e&1)&&(((A&~B)>>i&1)&&((B&~A)>>j&1)||((A&~B)>>j&1)&&((B&~A)>>i&1)))&&complete(g,A&B)}
function chordal(g){let X=V;while(X){let good=-1;for(let i=0;i<4;i++)if(X>>i&1){let N=0;E.forEach(([a,b],e)=>{if(g>>e&1){if(a===i)N|=1<<b;if(b===i)N|=1<<a}});if(complete(g,N&X)){good=i;break}}if(good<0)return false;X^=1<<good}return true}
assert(S.every(chordal));
let checked=0,nonempty=0,nonconstantBoth=0;
for(let A=0;A<=V;A++)for(let B=0;B<=V;B++)if((A|B)===V){
 checked++;let T=S.filter(g=>decomp(g,A,B));if(!T.length)continue;nonempty++;
 let U=[...new Set(T.map(g=>g&edges(A)))],W=[...new Set(T.map(g=>g&edges(B)))];
 if(U.length>1&&W.length>1)nonconstantBoth++;
 assert.equal(T.length,U.length*W.length);
 for(let a of U)for(let b of W)assert(T.includes(a|b));
 const p=g=>w[S.indexOf(g)];for(let a of U)for(let a2 of U)for(let b of W)for(let b2 of W)
  assert.equal(p(a|b)*p(a2|b2),p(a|b2)*p(a2|b));
}
assert.equal(checked,81);assert.equal(nonconstantBoth,0);
for(let X=0;X<=V;X++)assert.equal(+complete(S[1],X)+ +complete(S[2],X),+complete(S[0],X)+ +complete(S[3],X));
assert.notEqual(w[1]*w[2],w[0]*w[3]);
console.log({checked,nonempty,nonconstantBoth,cliqueCoordinates:16,structuralWeights:true,exponentialWeights:false});

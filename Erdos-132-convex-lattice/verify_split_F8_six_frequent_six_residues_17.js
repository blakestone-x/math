'use strict';
const assert=require('node:assert/strict');
function mul(a,b){let z=0;while(b){if(b&1)z^=a;a<<=1;if(a&8)a^=11;b>>=1;}return z;}
const H=[0,1,2,3,4,5,6,7],M=H.map(x=>H.map(y=>mul(x,y))),prod=(P,Q)=>M[P[0]^Q[0]][P[1]^Q[1]];
function main(t){
 const stats={t,pal:0,seeds:0,maxC:0,nodes:0,boards:0,freq:0},witness=[];
 for(let a=2;a<8;a++){
  const orbit=[a,M[a][a],M[M[a][a]][M[a][a]]];if(a!==Math.min(...orbit))continue;stats.pal++;
  for(let s=2;s<8;s++)for(const b of t===12?[2,3,4,5,6,7]:[0]){
   const B=[[0,0],[0,1],[0,s],[1,0],...(b?[[b,0]]:[])];
   if(B.some((Q,i)=>B.slice(i+1).some(P=>prod(Q,P)===a)))continue;stats.seeds++;
   const O=H.slice(1).flatMap(x=>H.slice(1).map(y=>[x,y])).filter(Q=>B.every(P=>prod(Q,P)!==a));
   stats.maxC=Math.max(stats.maxC,O.length);
   const W=B.slice(),r=H.map(x=>B.filter(V=>V[0]===x).length),c=H.map(x=>B.filter(V=>V[1]===x).length);let d=0;
   const E=H.map(()=>0);for(let i=0;i<B.length;i++)for(let j=0;j<i;j++){const z=prod(B[i],B[j]);if(z)E[z]++;else d++;}
   function go(L,dep){
    stats.nodes++;
    if(W.length===17){
     if(dep<22||dep>28||W.some(([x,y])=>r[x]+c[y]-2>16-t))return;
     stats.boards++;if(E.some((e,k)=>k!==0&&k!==a&&e<18))return;stats.freq++;
     if(witness.length<20)witness.push({a,s,b,W:W.slice(),E:E.slice(),dep});return;
    }
    if(L.length<17-W.length)return;
    const F=L.filter(([x,y])=>r[x]<3&&c[y]<3&&r[x]+c[y]<=16-t&&dep+r[x]+c[y]<=28);
    if(F.length<17-W.length)return;
    const rx=H.map(x=>Math.min(3-r[x],F.filter(Q=>Q[0]===x).length)), cy=H.map(y=>Math.min(3-c[y],F.filter(Q=>Q[1]===y).length));
    if(Math.min(rx.reduce((a,b)=>a+b),cy.reduce((a,b)=>a+b))<17-W.length)return;
    for(let j=0;j<=F.length-(17-W.length);j++){
     const Q=F[j],[x,y]=Q,add=H.map(()=>0);for(let P of W)add[prod(P,Q)]++;
     if(E.some((e,k)=>k!==0&&k!==a&&e+add[k]>24))continue;
     r[x]++;c[y]++;W.push(Q);E.forEach((_,k)=>{E[k]+=add[k];});
     go(F.slice(j+1).filter(P=>prod(P,Q)!==a),dep+add[0]);
     E.forEach((_,k)=>{E[k]-=add[k];});W.pop();r[x]--;c[y]--;
    }
   }
   go(O,d);
  }
 }
 return {stats,witness};
}

for(const a of H)for(const b of H)for(const c of H){
 assert.equal(M[a][b],M[b][a]);assert.equal(M[M[a][b]][c],M[a][M[b][c]]);assert.equal(M[a][b^c],M[a][b]^M[a][c]);}
for(const a of H.slice(1)){assert.equal(M[a][1],a);assert(M[a].includes(1));}
const result=[12,13].map(main).map(x=>x.stats);
assert.deepEqual(result,[{t:12,pal:2,seeds:40,maxC:24,nodes:157831,boards:4580,freq:0},{t:13,pal:2,seeds:10,maxC:28,nodes:74762,boards:0,freq:0}]);
console.log(JSON.stringify(result));

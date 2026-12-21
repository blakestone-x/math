'use strict';
const assert=require('node:assert/strict');
let state=99871245;
const rng=n=>((state=Math.imul(state,1664525)+1013904223|0)>>>8)%n;
let trees=0,maps=0;
for(let m=3;m<=13;m+=2)for(let it=0;it<35;it++){
 const a=(m-1)/2,E=Math.max(m*(m+1)/2,4*m)+rng(20),par=[-1],col=[0],deg=Array(E+1).fill(0);
 for(let i=1;i<=E;i++){const j=it%4===0?0:rng(i);par.push(j);col.push(1-col[j]);deg[i]++;deg[j]++}
 const L=deg.filter(d=>d===1).length,P=L-2,B=deg.filter(d=>d>=3).length;
 if(L<m+1)continue;
 let d=BigInt(m*(E*P+B)),q=[BigInt(E*P+B*m),BigInt(E*P-B*m)];
 let A=q[1]*BigInt(L),C=q[0]*BigInt(P),scale=2n*d*A*A*C;
 let load=Array(m).fill(0n),charge=Array(m+1).fill(0n),sw=0n;
 const links=[];for(let j=1;j<=a;j++){links.push([2*j-1,2*j+1,j],[2*j,2*j-2,a-j+1])}
 function outcome(e,o,moves,w){
  if(!w)return;sw+=w;maps++;
  const f=col.map((c,i)=>{const v=e+(c^o);const M=moves.find(([u,x,leaf])=>u===v&&(leaf?deg[i]===1:deg[i]>=3));return M?M[1]:v});
  for(let i=0;i<=E;i++){charge[f[i]]+=BigInt(deg[i]-2)*w;if(i){assert.equal(Math.abs(f[i]-f[par[i]]),1);load[Math.min(f[i],f[par[i]])]+=w}}
 }
 for(let e=0;e<m;e++)for(let o=0;o<2;o++){
  const qn=q[e%2],base=qn*A*A*C;
  if(e%2){const K=links.filter(([u,v])=>Math.min(u,(u+v)/2)===e);assert.equal(K.length,2);
   for(let mask=0;mask<4;mask++){let w=base/A/A;const M=[];for(let j=0;j<2;j++){const [u,v,k]=K[j];const num=BigInt(2*E*P*k);assert(num<=A);if(mask>>j&1){w*=num;M.push([u,v,true]);}else w*=A-num;}outcome(e,o,M,w)}
  }else{const K=links.filter(([u,v])=>Math.min(v,(u+v)/2)===e);let rem=C;
   for(const [u,v,k] of K){const num=BigInt(2*E*P*k);rem-=num;outcome(e,o,[[v,u,false]],base/C*num);}
   assert(rem>=0n);outcome(e,o,[],base/C*rem);
  }
 }
 assert.equal(sw,scale);
 for(const u of load)assert.equal(u*BigInt(m),sw*BigInt(E));
 assert.equal(charge[0],-sw);assert.equal(charge[m],-sw);for(let i=1;i<m;i++)assert.equal(charge[i],0n);
 trees++;
}
console.log({trees,maps});

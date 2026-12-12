"use strict";
const ts = [
  {n:12,e:[[0,1],[1,2],[1,3],[3,4],[3,5],[5,6],[5,7],[7,8],[7,9],[9,10],[9,11]],sub:[1,3,5,7].map(x=>[x,x+2]),extra:-1},
  {n:13,e:[[0,1],[1,2],[2,3],[3,4],[4,5],[4,6],[6,7],[6,8],[8,9],[8,10],[10,11],[10,12]],sub:[[0,1],[4,6],[6,8],[8,10]],extra:2}
];
function gcd(a,b) {a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;}
function reduce(a) {
  let g=0n;
  for(let i=0;i<a.length&&g!==1n;i++)for(let j=i;j<a.length&&g!==1n;j++)g=gcd(g,a[i][j]);
  return g>1n?a.map(r=>r.map(x=>x/g)):a;
}
function inertia(a) {
  const n=a.length,i=a.findIndex((r,k)=>r[k]!==0n);
  if(i>=0) {
    const v=a[i][i],s=v>0n?1n:-1n,I=Array.from({length:n},(_,k)=>k).filter(k=>k!==i);
    const out=inertia(reduce(I.map(k=>I.map(l=>s*(v*a[k][l]-a[k][i]*a[i][l])))));out[s>0n?0:1]++;return out;
  }
  for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(a[i][j]!==0n) {
    const v=a[i][j],s=v>0n?1n:-1n,I=Array.from({length:n},(_,k)=>k).filter(k=>k!==i&&k!==j);
    const out=inertia(reduce(I.map(k=>I.map(l=>s*(v*a[k][l]-a[k][i]*a[j][l]-a[k][j]*a[i][l])))));out[0]++;out[1]++;return out;
  }
  return [0,0,n];
}
for(const {n,e,sub,extra} of ts) {
  let V=n;const E=[],deg=Array(n).fill(0);
  const add=(u,v,cut)=>{if(!cut)E.push([u,v]);else{const w=V++;E.push([u,w],[w,v]);}};
  for(const [u,v] of e) {deg[u]++;deg[v]++;add(u,v,sub.some(([a,b])=>a===u&&b===v));}
  for(let u=0;u<n;u++)for(let j=0;j<3-deg[u];j++){
    const v=V++;add(u,v,u===extra);
    const c=[v,V++,V++,V++,V++];
    for(let i=0;i<5;i++)E.push([c[i],c[(i+1)%5]]);
  }
  if(E.some(([u,v])=>u===v)||new Set(E.map(e=>[...e].sort().join(","))).size!==E.length)throw Error("not simple");
  const A=E.map(([u,v],i)=>E.map(([x,y],j)=>i!==j&&(u===x||u===y||v===x||v===y)?1n:0n));
  const c=E.length-V+1,I=inertia(A),s=I[0]-I[1];
  if(c!==n+2||s!==7)throw Error([n,c,s]);
  console.log({vertices:V,edges:E.length,cycleRank:c,lineGraphSignature:s,inertiaPositiveNegativeZero:I});
}

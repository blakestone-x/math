const assert=require("node:assert/strict");
let state=822619,hit=0;
function det(a){let n=a.length;for(let j=0;j<n;j++){
 let k=j;while(k<n&&!((a[k]>>j)&1))k++;
 if(k===n)return 0;
 [a[j],a[k]]=[a[k],a[j]];
 for(let i=j+1;i<n;i++)if((a[i]>>j)&1)a[i]^=a[j];
}return 1;}
const pop=x=>{let z=0;while(x){x&=x-1;z++}return z;};
function matrixCheck(row,r){
 const m=row.length,R=Array.from({length:r},(_,i)=>3*i+1), L=R.flatMap(z=>[z-1,z+1]);
 const M0=Array.from({length:r},(_,i)=>[2*i+1,2*((i+1)%r)]);
 const W=L.map((u,i)=>L.map((v,j)=>{
   if(i===j)return 0;
   return (pop(row[u]&row[v])&1)^Number((i^j)===1&&(i>>1)===(j>>1));
 }));
 function d(S){return det(S.map(u=>S.reduce((bits,v,j)=>bits|(W[u][v]<<j),0)));}
 let paritySum=0;
 for(let mask=0;mask<(1<<(r-1));mask++){const pp=[[],[]];M0.forEach((p,i)=>pp[(mask>>i)&1].push(...p));paritySum^=d(pp[0])&d(pp[1]);}
 let exact=0,req=(1<<m)-1;for(const z of R)req^=1<<z;
 function dfs(v,seen,j){
  if(v===m-1){if((req&seen)===req&&j===m-pop(seen&((1<<m)-1)))exact^=1;return;}
  const go=u=>{if(!(seen&(1<<u)))dfs(u,seen|(1<<u),j+Number(u>=m));};
  if(v<m){if(v>0)go(v-1);if(v<m-1)go(v+1);if(j<r)for(let a=0;a<3;a++)if(row[v]>>a&1)go(m+a);}
  else for(let u=0;u<m;u++)if(row[u]>>(v-m)&1)go(u);
 }
 dfs(0,1,0);assert.equal(paritySum,exact);hit+=exact;
}
for(let r=1;r<=5;r++)for(let sample=0;sample<350;sample++){let row=Array.from({length:3*r},()=>{state=(Math.imul(state,1664525)+1013904223)>>>0;return state>>>29;});matrixCheck(row,r);}
assert.equal(hit,781);console.log("1750 direct DFS parity checks, 781 parity-one cases");

// Squarefree evaluation matrix replay for r=2, all operations exact.
const basis=[[0,0],[1,0],[0,1],[1,1]];
function reduce(exps,A){
 const i=exps.findIndex(x=>x>=2), out=Array(4).fill(0n);
 if(i<0){out[exps[0]+2*exps[1]]=1n;return out;}
 const e=exps.slice();e[i]-=2;
 for(let j=0;j<3;j++){
   const f=e.slice();if(j<2)f[j]++;
   const v=reduce(f,A); for(let k=0;k<4;k++)out[k]+=A[i][j]*v[k];
 }
 return out;
}
function eigen(A,r){
 const v=[1n,r[0],r[1],r[0]*r[1]];
 for(let j=0;j<2;j++)for(let k=0;k<4;k++){
  const u=basis[k].slice();u[j]++;
  const col=reduce(u,A), ans=col.reduce((s,x,i)=>s+x*v[i],0n);
  if(ans!==r[j]*v[k])throw Error("mat");
 }
}
let checks=0;
for(let a=-2;a<=2;a++)for(let b=-2;b<=2;b++)
for(let c=-2;c<=2;c++)for(let d=-2;d<=2;d++)
for(let x=-3;x<=3;x++)for(let y=-3;y<=3;y++){
 eigen([[BigInt(a),BigInt(b),BigInt(x*x-a*x-b*y)],[BigInt(c),BigInt(d),BigInt(y*y-c*x-d*y)]],[BigInt(x),BigInt(y)]);
 checks++;
}
if(checks!==30625)throw Error(checks);
console.log(checks);

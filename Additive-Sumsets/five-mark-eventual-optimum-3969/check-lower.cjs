"use strict";
const A=[[6,4,1,4,-4,-6,2,4,-4],[0,5,5,8,2,-2,-2,-4,4]].map(v=>v.map(BigInt));
const W=[[[48,24,30],[48,24,40],[46,24,40],[46,24,30]],[[46,22,30],[46,22,40],[46,22,40],[46,22,30]]].map(v=>v.map(w=>w.map(BigInt)));
const E=[[9,8,7,7],[8,6,6,8]];
const det=([a,b,c,d,e,f,g,h,i])=>a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g);
const abs=x=>x<0n?-x:x;
for(let j=0;j<2;j++)for(let k=0;k<4;k++){
 const a=A[j].map((x,i)=>x*(i<3?1n:i<6?(k>=2?-1n:1n):(k%2?-1n:1n)));
 const M=[0,1,2].flatMap(i=>[-2n*a[i]-a[i+3],-2n*a[i+3],2n*a[i+6]]);
 for(let i=0;i<3;i++)if(abs(M[3*i])>16n||abs(M[3*i+1])>16n||abs(M[3*i+2])>8n)throw Error("row bounds");
 const D=det(M), d=abs(D);if(d!==2240n)throw Error("determinant");
 let best=null,witness=null; const global=[];
 for(let x=-7n;x<=7n;x++)for(let y=-7n;y<=7n;y++)for(let z=-7n;z<=7n;z++){
  if(!x&&!y&&!z)continue;
  const n=[x,y,z],v=[0,1,2].map(i=>det(M.map((w,r)=>r%3===i?20n*n[Math.floor(r/3)]:w))*(D>0n?1n:-1n));
  if(v.some(q=>q<0n))continue;
  const cost=v.reduce((p,q,i)=>p+q*W[j][k][i],0n);
  if(cost===60n*d)global.push(n); if(best===null||cost<best){best=cost;witness=[n,v];}
 }
 if(best!==10n*d*BigInt(E[j][k]))throw Error("minimum mismatch");
 const wanted=j===1&&k===1?[[-1n,0n,0n]]:j===1&&k===2?[[1n,0n,0n]]:[];
 if(String(global)!==String(wanted))throw Error("global minimizer list mismatch");
 console.log("class "+(j+1)+", reflection "+k+", min="+E[j][k]+"/25, witness n="+witness[0]+", triple numerator="+witness[1]+"/"+d);
}
console.log("All eight exact quadratic cost checks passed.");
'use strict';
// All fractions are represented by doubled T and eightfold J.
// Matrices use row-major ordering for the unscaled A=10B coordinates.
const A0=[[6,4,1,4,-4,-6,2,4,-4],[0,5,5,8,2,-2,-2,-4,4]].map(a=>a.map(BigInt));
const Js=[[
[-3,-3,2,-3,2,3],[0,2,0,0,0,0],[5,6,-4,6,-2,-4],[2,2,0,2,0,-2],[0,0,0,0,0,0],[-2,0,0,0,0,0],[2,2,-2,2,0,-2],[0,0,0,0,0,0],[0,0,0,0,0,0]],[
[1,3,-3,3,-1,-1],[2,4,-2,3,-1,-2],[2,0,0,0,0,0],[-2,-2,2,-2,2,2],[-4,-4,4,-6,2,4],[0,0,0,0,0,0],[-2,-2,2,-2,0,2],[0,0,0,0,0,0],[0,0,0,0,0,0]]].map(a=>a.map(b=>b.map(BigInt)));
const Ts=[[[-1,1,2,2,2,0,0,0,0],[4,-2,-8,-4,0,0,-2,2,0],[-3,0,7,2,0,-2,2,0,2]],
[[-2,-1,1,0,2,2,0,0,0],[3,5,0,-2,-6,0,-2,2,0],[-3,-3,-2,2,6,0,2,0,2]]].map(a=>a.map(b=>b.map(BigInt)));
const free=[[4,7,8],[5,7,8]], ms=[[0,0,1],[0,1,0],[1,-1,0],[1,-1,1],[1,0,0],[1,0,1]].map(m=>m.map(BigInt));
const mu=[4n,4n,3n,3n,4n,3n], S=[-1n,1n], fs=[], abs=x=>x<0n?-x:x, sumAbs=a=>a.reduce((s,x)=>s+abs(x),0n);
for(const a of S)for(const b of S)for(const c of S)fs.push([[4n*a,2n*b,4n*c],[0n,0n,0n]]);
for(const a of S)for(const b of S)fs.push([[4n*a,2n*b,0n],[0n,b,0n]]);
for(const b of S)for(const c of S)fs.push([[0n,4n*b,4n*c],[0n,-b,0n]]);
for(const b of S)fs.push([[0n,4n*b,0n],[0n,0n,0n]]);
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0n), labs=(f,m)=>f.flatMap(x=>m.map(y=>x*y));
const det=([a,b,c,d,e,f,g,h,i])=>a*(e*i-f*h)-b*(d*i-g*f)+c*(d*h-e*g);
const mixed=(a,b,c)=>[a,b,c].reduce((s,A,i)=>s+[a,b,c].reduce((t,B,j)=>{if(i===j)return t;const C=[a,b,c][3-i-j];return t+det(A.flatMap((x,k)=>k%3===0?[x,B[k+1],C[k+2]]:[]));},0n),0n);
const unit=j=>Array(9).fill(0n).map((_,i)=>i===j?1n:0n);
for(let k=0;k<2;k++){
 const A=A0[k],U=Js[k],T=Ts[k], sign=k? -1n:1n, F=free[k], J=ms.map((_,i)=>U.map(r=>r[i]));
 const iF=ms.map(m=>{
   const a=fs.map(([f],i)=>[dot(labs(f,m),A),i]).sort(([u],[v])=>u>v?-1:u<v?1:0);
   if(a[0][0]!==40n||a[1][0]>32n)throw Error('nonunique contact');
   return a[0][1];
 });
 const L=iF.map((i,j)=>labs(fs[i][0],ms[j])), L1=iF.map((i,j)=>labs(fs[i][1],ms[j]));
 if(!L.every((l,i)=>J.every((j,k)=>dot(l,j)===(i===k?8n:0n))&&T.every(t=>dot(l,t)===0n)))throw Error('right inverse or tangent');
 if(F.some((v,i)=>U[v].some(x=>x)||T.some((t,j)=>t[v]!== (i===j?2n:0n))))throw Error('free coordinates');
 if(det(A)*sign!==280n||unit(0).some((_,i)=>sign*mixed(A,A,unit(i))!==2n*dot(mu,L.map(l=>l[i]))))throw Error('linear term');
 const ds=-dot(mu,L1.map(l=>dot(l,A)));
 if(ds!==[48n,44n][k]||sumAbs(L1.map(l=>dot(l,A)))>14n||L1.reduce((s,l)=>s+sumAbs(l),0n)>4n)throw Error('parameter bounds');
 if(J.some(j=>sumAbs(j)>16n)||U.some((row,i)=>sumAbs(row)>32n||sumAbs(T.map(t=>t[i]))>18n))throw Error('matrix bounds');
 for(const j of J){
  const g=unit(0).map((_,i)=>mixed(A,j,unit(i)));
  if(2n*sumAbs(g)+sumAbs(T.map(t=>dot(g,t)))>704n)throw Error('quadratic error');
 }
 let min=[null,null,null];
 for(const a of S)for(const b of S)for(const c of S){
  const A40=A.map((x,i)=>40n*x+a*T[0][i]+b*T[1][i]+c*T[2][i]);
  const H=T.map(x=>T.map(y=>sign*mixed(A40,x,y)));
  const m=[H[0][0],H[0][0]*H[1][1]-H[0][1]**2n,det(H.flat())];
  if(m.some(x=>x<=0n))throw Error('Hessian at corner');
  min=min.map((x,i)=>x===null||m[i]<x?m[i]:x);
 }
 console.log({class:k+1,free:F,active:iF,slope:String(ds),scaledHessianMinorMin:min.map(String)});
}
// r=1/20, t<=1/12. A contact form moves <=30r+3(8+r)/12 <4.
// Error bound E=(22r+324r²)=191/100; E(14+4r)+16r=13961/500 <28.
if(30n*12n+3n*161n>=4n*20n*12n||191n*71n+400n>=28n*500n||191n>=2n*100n)throw Error('final exact inequalities');

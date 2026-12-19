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

// Sharper global-in-the-box coefficient bounds, and negative shape residual.
const rn=11n,rd=80n,td=12n, n=9;
let global2=0n,global3=0n,globalGap=null;
for(let k=0;k<2;k++){
 const A=A0[k],J=ms.map((_,i)=>Js[k].map(r=>r[i])),T=Ts[k],F=free[k];
 const U=Array.from({length:n},(_,i)=>unit(i)), V=U.map((_,i)=>F.includes(i)?T[F.indexOf(i)]:Array(n).fill(0n));
 for(const j of J){
  const c2=sumAbs(U.map((e,i)=>mixed(A,j,e.map((x,l)=>2n*x+V[i][l]))));
  let c3=0n;
  const f=(i,l)=>4n*mixed(U[i],U[l],j)+2n*mixed(U[i],V[l],j)+mixed(V[i],V[l],j);
  for(let i=0;i<n;i++)for(let l=i;l<n;l++)c3+=abs(f(i,l)+(i===l?0n:f(l,i)));
  global2=global2>c2?global2:c2;global3=global3>c3?global3:c3;
 }
 let moving=0;
 for(const m of ms){
  const forms=fs.map(([f,b])=>[labs(f,m),labs(b,m)]), values=forms.map(([f])=>dot(f,A));
  const j=values.indexOf(40n);
  if(j<0||values.lastIndexOf(40n)!==j)throw Error('active endpoint facet');
  if(sumAbs(forms[j][1])){
   moving++;
   if(dot(forms[j][1],A)*rd+rn*sumAbs(forms[j][1])>=0n)throw Error('moving residual sign');
  }
  for(let i=0;i<forms.length;i++)if(i!==j){
   const a=forms[j][0].map((x,l)=>x-forms[i][0][l]),b=forms[j][1].map((x,l)=>x-forms[i][1][l]);
   const gap=(values[j]-values[i])*rd*td-rn*td*sumAbs(a)-rd*abs(dot(b,A))-rn*sumAbs(b);
   if(gap<=0n)throw Error('unique facet in enlarged box');
   globalGap=globalGap===null||gap<globalGap?gap:globalGap;
  }
 }
 if(moving!==2)throw Error('number of moving residuals');
}
if(global2!==660n||global3!==1384n||rn*20n>3n*rd)throw Error('polarization bounds');
const den=192n*rd*rd;
const cNum=6n*global2*rn*rd+global3*rn*rn;
if(cNum>=3n*den)throw Error('residual positivity');
console.log({radius:'11/800 in physical units',facetGap:[String(globalGap),String(rd*td)],quadratic:[String(global2),'32'],cubic:[String(global3),'192'],coefficient:[String(cNum),String(den)]});

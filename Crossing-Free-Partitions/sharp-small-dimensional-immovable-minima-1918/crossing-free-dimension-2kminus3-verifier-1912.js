// Exact rational checker: crossing-free isolated partition in dimension 2k-3.
"use strict";
const abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a||1n;}
function F(n,d=1n){n=BigInt(n);d=BigInt(d);if(!d)throw Error("zero denominator");if(d<0n){n=-n;d=-d}let g=gcd(n,d);return[n/g,d/g]}
const zero=F(0),one=F(1),add=(a,b)=>F(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>F(a[0]*b[0],a[1]*b[1]),div=(a,b)=>F(a[0]*b[1],a[1]*b[0]),ab=a=>[abs(a[0]),a[1]],eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],lt=(a,b)=>a[0]*b[1]<b[0]*a[1],sum=a=>a.reduce(add,zero),max=a=>a.reduce((x,y)=>lt(x,y)?y:x,zero),min=a=>a.reduce((x,y)=>lt(x,y)?x:y),V=(x,n)=>Array(n).fill(x),norm=a=>max(a.map(ab)),scale=(a,x)=>a.map(y=>mul(y,x)),plus=(a,b)=>a.map((x,i)=>add(x,b[i])),minus=(a,b)=>a.map((x,i)=>sub(x,b[i])),ceil=a=>F((a[0]+a[1]-1n)/a[1]),require=(ok,msg)=>{if(!ok)throw Error(msg)};
function solve(A,b){let n=A.length,M=A.map((a,i)=>[...a,b[i]]);for(let j=0;j<n;j++){let h=M.findIndex((a,i)=>i>=j&&a[j][0]!==0n);require(h>=0,"singular");[M[j],M[h]]=[M[h],M[j]];let q=M[j][j];M[j]=M[j].map(x=>div(x,q));for(let h=0;h<n;h++)if(h!==j){let q=M[h][j];M[h]=M[h].map((x,i)=>sub(x,mul(q,M[j][i])));}}return M.map(a=>a[n]);}
function construct(k){
 let pairs=[];for(let a=0;a<k;a++)for(let b=a+1;b<k;b++)pairs.push([a,b]);let N=pairs.length,E=(k-2)*(k-3)/2,D=(k-1)*(k-2)/2,l=k-2;
 const idx=Array.from({length:k},()=>Array(k).fill(-1));pairs.forEach(([a,b],e)=>idx[a][b]=idx[b][a]=e);
 const get=(p,a,b)=>a<b?p[idx[a][b]]:neg(p[idx[a][b]]),set=(p,a,b,x)=>p[idx[a][b]]=a<b?x:neg(x);
 const A=Array.from({length:E},(_,a)=>pairs.map((_,e)=>F(BigInt(e)**BigInt(a))));
 const mat=J=>A.map(row=>J.map(e=>row[e])),moment=x=>A.map(row=>sum(row.map((v,e)=>mul(v,x[e]))));
 const Ktokens=[];
 for(let j=0;j<k;j++)for(let m=j+1;m<k;m++){
  let J=pairs.flatMap(([a,b],e)=>a!==j&&a!==m&&b!==j&&b!==m?[e]:[]),R=pairs.flatMap(([a,b],e)=>J.includes(e)?[]:[e]),A0=mat(J);
  require(J.length===E,"adjustment count");
  let cols=R.map(e=>solve(A0,A.map(row=>row[e])));
  for(let h=0;h<E;h++)Ktokens.push(sum(cols.map(c=>ab(c[h]))));
 }
 let K=max(Ktokens),data=[];
 for(let i=0;i<k;i++){
  let J=pairs.flatMap(([a,b],e)=>a!==i&&b!==i?[e]:[]),P=J.slice(0,E),Q=J.slice(E),A0=mat(P),fixed=V(zero,N);
  require(Q.length===l&&J.length===D,"class dim");
  for(let j=0;j<k;j++)if(j!==i)set(fixed,i,j,one);
  let c=solve(A0,moment(fixed).map(neg));P.forEach((e,h)=>fixed[e]=c[h]);require(moment(fixed).every(a=>eq(a,zero)),"center slice");
  let u=V(zero,N);
  for(let e of J){let prod=J.filter(f=>f!==e).reduce((z,f)=>z*BigInt(e-f),1n);u[e]=F(1n,prod);}
  u=scale(u,div(one,min(J.map(e=>ab(u[e])))));
  require(moment(u).every(a=>eq(a,zero)),"Vandermonde null");
  for(let j=0;j<k;j++)if(j!==i){
   const vals=Array.from({length:k},(_,m)=>m).filter(m=>m!==i&&m!==j).map(m=>get(u,j,m));
   require(vals.some(a=>a[0]>0n)&&vals.some(a=>a[0]<0n),"alternating tournament");
  }
  let h0=Q[0],H=Q.slice(1),ws=[];
  for(let h of H){let w=V(zero,N);w[h]=one;let wP=solve(A0,A.map(row=>neg(row[h])));P.forEach((e,a)=>w[e]=wP[a]);ws.push(w);require(moment(w).every(a=>eq(a,zero)),"basis");}
  let wstar=V(zero,N);for(let w of ws)wstar=minus(wstar,w);
  data.push({J,P,Q,fixed,u,h0,H,ws,wstar});
 }
 let U=max(data.map(a=>norm(a.u))),C=max(data.map(a=>norm(a.fixed))),W=max(data.flatMap(a=>[norm(a.wstar),...a.ws.map(norm)]));
 let Q0=mul(F(2),add(one,mul(F(8),U))),Qbound=mul(add(one,K),Q0),T=add(add(add(Qbound,mul(F(8),U)),C),one);
 let R=ceil(mul(F(100*l),mul(T,add(one,U)))),B=ceil(max([F(8),mul(F(10),T),mul(F(2),add(C,mul(R,W)))]));
 for(let a of data){
  a.pts=[plus(a.fixed,scale(a.u,B)),...a.ws.concat([a.wstar]).map(w=>plus(minus(a.fixed,scale(a.u,B)),scale(w,R)))];
  require(a.pts.length===k-1,"size");
  for(let p of a.pts){require(moment(p).every(x=>eq(x,zero)),"slice");require(lt(norm(p),mul(F(2),mul(B,U)))||eq(norm(p),mul(F(2),mul(B,U))),"p bound");}
 }
 function check(i,p){let a=data[i],x=minus(p,a.fixed);require(moment(x).every(v=>eq(v,zero)),"difference slice");
   for(let j=0;j<k;j++)if(j!==i)require(eq(get(p,i,j),one),"incident");
   require(lt(norm(x),T),"cube radius");
   let alpha=div(x[a.h0],mul(B,a.u[a.h0])),z=minus(x,scale(a.u,mul(alpha,B))),s=div(sub(one,alpha),F(2)),lambdaPlus=div(add(one,alpha),F(2));
   let star=div(sub(s,sum(a.H.map(h=>div(z[h],R)))),F(l)),lambdas=[lambdaPlus,...a.H.map(h=>add(star,div(z[h],R))),star];
   require(lambdas.every(v=>v[0]>0n),"strict interior");
   require(eq(sum(lambdas),one),"sum");
   let reconstruct=V(zero,N);a.pts.forEach((v,h)=>reconstruct=plus(reconstruct,scale(v,lambdas[h])));
   require(reconstruct.every((v,e)=>eq(v,p[e])),"barycentric");
 }
 let moves=0;
 for(let i=0;i<k;i++)for(let p of data[i].pts)for(let j=0;j<k;j++)if(j!==i){
  let m=Array.from({length:k},(_,v)=>v).find(m=>m!==i&&m!==j&&get(p,j,m)[0]<0n);require(m!==undefined,"blocker");
  let s=neg(get(p,j,m)),t=div(F(2),add(s,one)),q=V(zero,N);
  for(let v=0;v<k;v++)if(v!==j)set(q,j,v,one);
  for(let v=0;v<k;v++)if(v!==j&&v!==m)set(q,m,v,div(sub(one,mul(t,get(p,m,v))),sub(one,t)));
  let J=pairs.flatMap(([a,b],e)=>a!==j&&b!==j&&a!==m&&b!==m?[e]:[]),adj=solve(mat(J),moment(q).map(neg));J.forEach((e,h)=>q[e]=adj[h]);
  let r=plus(scale(p,t),scale(q,sub(one,t)));check(j,q);check(m,r);moves++;
 }
 return {k,N,E,ambient:N-E,points:k*(k-1),moves,R,B,data};
}
for(let k=4;k<=6;k++){let a=construct(k);console.log("PASS",a.k,a.ambient,a.points,a.moves,"R",a.R[0].toString(),"B",a.B[0].toString());}

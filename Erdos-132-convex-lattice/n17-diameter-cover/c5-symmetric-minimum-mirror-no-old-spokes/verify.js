"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,zero,min,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,zero,min,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull})",{console:{log(){}}});

const CM=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))],
 cj=a=>[a[0],neg(a[1])];
const H0=div(sub(sqrt(K(5)),K(1)),K(4));
function trunk(T){
 const C=sqrt(sub(K(1),sq(T))),w=sqrt(sub(K(1),sq(add(ratI(1,2),T))));
 if(!C||!w)return 0;
 const h=sub(C,w),old=[times(sq(T),4),add(sq(h),ratI(1,4)),sub(K(1),times(T,2)),K(1)],theta=[C,T];
 const s=div(sqrt(old[1]),K(2)),c=sqrt(sub(K(1),sq(s))), half=[c,s];
 const F=[[K(0),K(0)],[C,T],[h,ratI(-1,2)],[h,ratI(1,2)],[C,neg(T)]];
 return {old,theta,half,gamma:CM(half,half),F};
}




const perp=(x,side)=>[times(neg(x[1]),side),times(x[0],side)];
function fit(F,P,Q){const d=ds(P,Q);return d[0]<=S&&F.some(p=>meets(d,p));}
function countSupport(F,P,L){
 const lo=min(...P.map(a=>a[0]));if(lo<=0n)return false;
 const heap=[];
 function push(a){
  for(let i=0;i<heap.length;i++){
   const U=a.map((x,j)=>hull(x,heap[i][j]));
   if(U.reduce((z,s)=>z+(s[1]-s[0])**2n,0n)<lo*S){heap[i]=U;return;}
  }heap.push(a);
 }
 for(const r of P)for(const s of P){
  const x=div(add(K(1),sub(r,s)),K(2)), v=sqrt(sub(r,sq(x)));
  if(!v)continue;
  for(const y of [v,neg(v)]){
   const q=CM(L,[x,y]);
   if(F.every(z=>fit(P,q,z)))push(q);
   if(heap.length>=9)return false;
  }
 }
 return true;
}

function bandGuard(P){
 const Smin=ratI(1,100)[0], bd=[[ratI(376966,1000000)[0],ratI(386966,1000000)[1]],[ratI(995,1000)[0],ratI(1005,1000)[1]]];
 const small=P.filter(x=>x[1]<Smin);
 return small.length===1&&P.every(x=>x===small[0]||bd.some(b=>inside(x,b)));
}
function classSupport(F,P,L){
 const levels=P.slice().sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0),a=levels[0];
 const lo=min(...levels.slice(1).map(x=>x[0]));
 if(lo<=4n*a[1]||lo<=0n)return false;
 const heap=[];
 function push(q){
  for(let i=0;i<heap.length;i++){
   const U=q.map((x,j)=>hull(x,heap[i][j]));
   if(U.reduce((z,t)=>z+(t[1]-t[0])**2n,0n)<lo*S){heap[i]=U;return;}
  }heap.push(q);
 }
 for(const q of F)push(q);
 if(heap.length>=6)return false;
 for(const r of P)for(const s of P){
  const x=div(add(K(1),sub(r,s)),K(2)), v=sqrt(sub(r,sq(x)));
  if(!v)continue;
  for(const y of [v,neg(v)]){
   const q=CM(L,[x,y]);
   if(F.every(z=>fit(P,q,z)))push(q);
   if(heap.length>=6)return false;
  }
 }
 return true;
}




const mnSq=ratI(1,16384),matOld=[[-1,3,1,1,3],[3,-1,3,2,0],[1,3,-1,3,2],[1,2,3,-1,3],[3,0,2,3,-1]];
const unitp=(c)=>[c,sqrt(sub(K(1),sq(c)))];
function rrCos(T,old,F,k){
 const h=F[2][0],A=add(old[1],K(1)), lo=k[0],hi=S;
 const f=x=>{const X=[x,x],y=sqrt(sub(K(1),sq(X)));return sub(sub(add(A,times(mul(h,y),2)),X),sq(sub(times(X,2),K(1))));};
 let ret0=lo,ret1=hi;
 {
 let a=lo,b=hi;for(let i=0;i<34;i++){const m=(a+b)/2n;if(m<=a||m>=b)break;
 if(f(m)[0]>0n)a=m;else b=m;}ret0=a;
 }
 {
 let a=ret0,b=hi;for(let i=0;i<34;i++){const m=(a+b)/2n;if(m<=a||m>=b)break;
 if(f(m)[1]<0n)b=m;else a=m;}ret1=b;
 }
 return [ret0,ret1];
}
function mirrorShape(T,j){
 const {F,theta,old}=trunk(T),k=add(ratI(1,2),T),w=sqrt(sub(K(1),sq(k))),β=[k,w],B=old[2],Dc=old[1];
 let X;
 if(j===0||j===5){
  const a=div(j===0?sub(K(1),Dc):sub(B,Dc),K(2)),p=[sqrt(sub(K(1),sq(a))),a];
  X=CM(p,j===0?cj(theta):theta);
 }else if(j===1){
  const p=sqrt(sub(times(B,4),K(1))),q=times(B,4);
  X=[div(add(B,times(mul(w,p),2)),q),div(sub(times(w,2),mul(B,p)),q)];
 }else if(j===2||j===3){X=unitp(div(add(K(1),sqrt(j===2?Dc:B)),K(2)));}
 else X=unitp(rrCos(T,old,F,k));
 if(!X||!X[1])return;
 const Y=CM(β,cj(X));if(!pos(X[1])||!pos(Y[1]))return;
 const M=[add(F[2][0],X[1]),sub(X[0],ratI(1,2))],N=[M[0],neg(M[1])],A=F.concat([M,N]);
 const sx=times(sub(K(1),X[0]),2),sy=times(sub(K(1),Y[0]),2),rv=ds(M,F[0]),lv=ds(M,F[4]),dv=ds(M,N),
 P=old.concat([sx,sy,rv,lv,dv]),skip=[6,7,8,8,-1,7,8][j], V=P.flatMap((x,i)=>i===skip?[]:[{x,id:i}]);
 if(P.some(r=>r[1]<mnSq[0]||r[0]>S))return;
 return {F,A,P,V,j};
}
function pickMir(V,n){
 const N=V.length,F=Array(N).fill(0);
 for(let i=0;i<N;i++)for(let j=i+1;j<N;j++)if(!meets(V[i].x,V[j].x)||V[i].id<6&&V[j].id<6&&V[i].id!==V[j].id)F[i]|=1<<j;
 const count=L=>{let t=0;while(L){L&=L-1;t++;}return t;};
 function dive(L,n){while(L){if(count(L)<n)return;const j=31-Math.clz32(L&(-L));if(n===1)return [V[j]];L&=L-1;const a=dive(L&F[j],n-1);if(a)return [V[j],...a];}}
 return dive((1<<N)-1,n);
}
function ratioMir(P){
 const Q=P.slice().sort((a,b)=>a.x[0]<b.x[0]?-1:a.x[0]>b.x[0]?1:0);
 // Only use ordered groups with no interval overlap. In a justified
 // full eight clique, any gap >4 between such groups is fatal.
 if(Q.some((a,i)=>i<Q.length-1&&4n*a.x[1]<Q[i+1].x[0]&&Q.slice(0,i).every(z=>4n*z.x[1]<Q[i+1].x[0])))return true;
 return false;
}
function mFullPack(F,P,V){
 if(ratioMir(V))return true;
 const A=V.map(x=>x.x),X0=F[2],heap=[];
 for(const r of A)for(const s of A){
  const y=div(add(K(1),sub(r,s)),K(2)),b=sqrt(sub(r,sq(y)));if(!b)continue;
  for(const v of [b,neg(b)]){
   const Q=plus(X0,[v,y]);
   if(P.some(Z=>{const a=ds(Z,Q);return a[1]<mnSq[0]||!fit(A,Z,Q);}))continue;
   let hit=false;
   for(let i=0;i<heap.length;i++){
    const B=Q.map((x,j)=>hull(x,heap[i][j]));
    if(B.reduce((z,x)=>z+(x[1]-x[0])**2n,0n)<mnSq[0]*S){heap[i]=B;hit=true;break;}
   }
   if(!hit)heap.push(Q);
   if(heap.length>=9)return false;
  }
 }
 return true;
}
function mirrorTest(T,j){
 const shape=mirrorShape(T,j);if(!shape)return false;
 const {F,A,V}=shape,S0=pickMir(V,8)||pickMir(V,7)||pickMir(V,6), Y=F[1], I=[0,2,3],E=minus(F[0],Y),W=minus(F[2],Y);
 if(!S0)throw Error("six known labels missing "+j);
 function line(N,r){
  const n=dot(N,N);if(n[0]<=0n)throw Error("fixed line norm");
  const b=sqrt(div(sub(K(1),div(sq(r),n)),n));if(!b)return false;
  const Q=vscale(N,div(r,n)),v=vscale([neg(N[1]),N[0]],b);
  for(const Z of [plus(Q,v),minus(Q,v)]){
   if(!pos(area(E,Z))||!pos(area(Z,W)))continue;
   const G=plus(Y,Z),D=A.flatMap((z,i)=>i===1?[]:[ds(G,z)]);
   if(D.some(r=>r[0]>S||r[1]<mnSq[0]))continue;
   const L=V.concat(D.map(x=>({x,id:9})));
   if(pickMir(L,9))continue;
   const Q=pickMir(L,8);
   if(Q&&(L.some(r=>Q.every(s=>!meets(r.x,s.x)))||mFullPack(F,A.concat([G]),Q)))continue;
   return true;
  }return false;
 }
 for(const i of I){
  const N=minus(F[i],Y),n=dot(N,N);
  for(const {x} of S0)if(line(N,div(sub(add(K(1),n),x),K(2))))return true;
  for(const j of I)if(j>i&&line(minus(F[j],F[i]),div(sub(ds(F[j],Y),n),K(2))))return true;
 }
 return false;
}
function mirrorCover(j,lim,cap=10000){
 const todo=[[[ratI(1,256)[0],H0[1]],0]],L=[];let n=0,d=0;
 while(todo.length){const [T,k]=todo.pop();n++;d=Math.max(d,k);if(!mirrorTest(T,j))continue;
 if(k>=lim){if(L.push(T)>=cap)break;continue;}const m=(T[0]+T[1])/2n;todo.push([[T[0],m],k+1],[[m,T[1]],k+1]);}
 return [n,d,L];
}
for(const [j,n,d] of [[0,627,14],[1,2367,17],[2,121,14],[3,179,14],[5,107,8],[6,99,7]]){
 const [x,y,L]=mirrorCover(j,22,1);
 if(x!==n||y!==d||L.length)throw Error("unresolved mirror chart "+j);
 console.log(JSON.stringify([j,x,y,L.length]));
}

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




const mnSq=ratI(1,16384);
function pickMir(V,n){
 const N=V.length,F=Array(N).fill(0);
 for(let i=0;i<N;i++)for(let j=i+1;j<N;j++)if(!meets(V[i].x,V[j].x)||V[i].id<4&&V[j].id<4&&V[i].id!==V[j].id)F[i]|=1<<j;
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
const oldHosts=[1,4,3],oldSpoke0=[0,0,4],oldSpoke1=[2,3,2],oldTurn=[1,-1,-1];
function gapBudget(A){
 const X=A.slice().sort((p,q)=>p.x[0]<q.x[0]?-1:p.x[0]>q.x[0]?1:0);
 let r=X[0].x[1],need=0;
 for(let i=1;i<X.length;i++){
  let b=r;while(4n*b<X[i].x[0]){need++;b*=4n;}
  r=max(r,X[i].x[1]);
 }return need<=8-X.length;
}
function oldAnyDirect(T,j){
 const {F,old,theta}=trunk(T),k=add(ratI(1,2),T),w=sqrt(sub(K(1),sq(k))),β=[k,w],v=CM(theta,β),γ=[v[1],v[0]],th2=CM(theta,theta),
 X=j===0?th2:j===1?γ:j===2?CM(β,cj(th2)):CM(β,cj(γ)),Y=CM(β,cj(X)),
 M=[add(F[2][0],X[1]),sub(X[0],ratI(1,2))], A=F.concat([M]),P=old.concat([times(sub(K(1),X[0]),2),times(sub(K(1),Y[0]),2),ds(M,F[0]),ds(M,F[4])]),
 skip=[[4],[4,7],[5,6],[5]][j], V=P.flatMap((x,i)=>skip.includes(i)?[]:[{x,id:i}]);
 if(!pos(X[1])||!pos(Y[1])||P.some(r=>r[0]>S||r[1]<mnSq[0]))return;
 return {F,A,V};
}
function caOldHost(s,S0,k){
 const {A}=s,H=oldHosts[k],Y=A[H],E=minus(A[oldSpoke0[k]],Y),W=minus(A[oldSpoke1[k]],Y),sg=oldTurn[k],
 I=[0,1,2,3,4,5].filter(i=>i!==H).slice(0,9-S0.length), L=[];
 function cut(N,n,r){
  n=[max(n[0],mnSq[0]),n[1]];
  if(n[0]>n[1])return;
  const w=sqrt(div(sub(K(1),div(sq(r),n)),n));if(!w)return;
  const Q=vscale(N,div(r,n)),v=vscale([neg(N[1]),N[0]],w);
  for(const Z of [plus(Q,v),minus(Q,v)]){
   if(!pos(times(area(E,Z),sg))||!pos(times(area(Z,W),sg)))continue;
   const P=plus(Y,Z),D=A.flatMap((a,i)=>i===H?[]:[ds(a,P)]);
   if(D.some(v=>v[0]>S||v[1]<mnSq[0]))continue;
   const V=s.V.concat(D.map(x=>({x,id:9})));
   if(pickMir(V,9))continue;
   const SC=pickMir(V,8)||pickMir(V,7)||pickMir(V,6)||S0;
   if(!gapBudget(SC))continue;
   L.push([P,V]);
  }
 }
 for(const i of I){
  const U=minus(A[i],Y),n=dot(U,U);
  for(const {x} of S0)cut(U,n,div(add(K(1),sub(n,x)),K(2)));
  for(const j of I)if(j>i){const X=minus(A[j],A[i]);cut(X,dot(X,X),div(sub(ds(A[j],Y),n),K(2)));}
 }
 return L;
}
function oldAnyTest(T,j,dbg=false){
 const s=oldAnyDirect(T,j);if(!s)return false;
 const {F,A,V}=s;
 const S0=pickMir(V,8)||pickMir(V,7)||pickMir(V,6)||pickMir(V,5)||pickMir(V,4);
 if(!gapBudget(S0))return false;
 const N=caOldHost(s,S0,2);
 if(!N.length)return false;
 for(const k of [0,1]){
  const G=caOldHost(s,S0,k);
  for(const [g,Vg] of G)for(const [n,Vn] of N){
   const rn=ds(g,n);
   if(rn[0]>S||rn[1]<mnSq[0])continue;
   const Q=Vg.concat(Vn.slice(V.length),[{x:rn,id:9}]);
   if(pickMir(Q,9))continue;
   const f=pickMir(Q,8)||pickMir(Q,7)||pickMir(Q,6)||S0;
   if(!gapBudget(f))continue;
   if(f.length===8&&(Q.some(r=>f.every(v=>!meets(r.x,v.x)))||mFullPack(F,A.concat([g,n]),f)))continue;
   if(dbg)text({T:num(T),j,n:n.map(num),g:g.map(num),flags:f.map(v=>num(v.x))});
   return true;
  }
 }
 return false;
}
function oldAnyCover(j,lim,cap=10000){
 const todo=[[[ratI(1,256)[0],H0[1]],0]],L=[];let n=0,d=0;
 while(todo.length){const [T,k]=todo.pop();n++;d=Math.max(d,k);if(!oldAnyTest(T,j))continue;
 if(k>=lim){if(L.push(T)>=cap)break;continue;}const m=(T[0]+T[1])/2n;todo.push([[T[0],m],k+1],[[m,T[1]],k+1]);}
 return [n,d,L];
}
for(const [j,n,d] of [[0,201,10],[1,473,11],[2,461,11],[3,343,11]]){
 const [x,y,L]=oldAnyCover(j,20,1);
 if(x!==n||y!==d||L.length)throw Error("unresolved old gap chart "+j);
 console.log(JSON.stringify([j,x,y,L.length]));
}

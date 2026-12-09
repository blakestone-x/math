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




function compPhase(T,j){
 const {F,old}=trunk(T),k=add(ratI(1,2),T),w=sqrt(sub(K(1),sq(k))),B=old[2],
  u=sqrt(sub(times(B,4),K(1))), d=times(B,4),
  b=[div(add(B,times(mul(w,u),2)),d),div(sub(times(w,2),mul(B,u)),d)], c=CM([k,w],cj(b)), [x,y]=j===0?[b,c]:[c,b],
  M=[add(F[2][0],x[1]),sub(x[0],ratI(1,2))],N=[add(F[3][0],y[1]),sub(ratI(1,2),y[0])],
  R=ds(M,F[0]), L=ds(M,F[4]),Ly=ds(N,F[1]),Ry=ds(N,F[0]),
  Sx=times(sub(K(1),x[0]),2),Sy=times(sub(K(1),y[0]),2),
  P=old.concat([Sx,Sy,j===0?Ly:L,Ry]), D=ds(M,N), eq=sub(R,j===2?L:Sy);
 return {eq,P,D,x,y};
}
function compCover(j,A,B,lim){
 const todo=[[[A,B],0]],L=[];let n=0,d=0;
 while(todo.length){
  const [T,k]=todo.pop();n++;d=Math.max(d,k);
  const {eq,P,D}=compPhase(T,j);if(!zero(eq)||j!==1&&P.every(r=>!meets(D,r)))continue;
  if(k>=lim){L.push(T);continue;}
  const a=(T[0]+T[1])/2n;todo.push([[T[0],a],k+1],[[a,T[1]],k+1]);}
 return [n,d,L];
}

{
 for(const [j,a,n,d] of [[0,0n,61,9],[2,ratI(23129,100000)[0],33,5]]){
  const [x,y,L]=compCover(j,a,H0[1],20);
  if(x!==n||y!==d||L.length)throw Error("complementary unresolved "+j);
  console.log(JSON.stringify([j,x,y,L.length]));
 }
}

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



function coreMin(T){
 const {F,old,gamma}=trunk(T),C=F[1][0],h=F[2][0],k=add(ratI(1,2),T),w=sqrt(sub(K(1),sq(k))),
 p=sqrt(div(add(K(1),k),K(2))),s=div(w,times(p,2)),M=[add(h,s),sub(p,ratI(1,2))],N=[M[0],neg(M[1])],
 Sh=times(sub(K(1),p),2),R=ds(M,F[0]),L=ds(M,F[4]),D=ds(M,N),P=old.concat([Sh,R,L,D]);
 return {F,old,gamma,M,N,P,k,w,C,p,s};
}
function axial8(T){
 const {F,old,gamma,M,N,P}=coreMin(T),F0=F.concat([M,N]);
 const ang=P.flatMap((p,i)=>{
  if(i===1||i===2||i===3||!pos(sub(old[1],p)))return [];
  const c=sub(K(1),div(p,K(2))),s=sqrt(sub(K(1),sq(c)));
  return s&&pos(s)?[[c,s,i]]:[];
 });
 return ang.some(a=>{
  if(!ang.some(b=>CM(a,b).every((v,j)=>meets(v,gamma[j]))))return false;
  const G=plus(F[1],CM(a,F[1].map(neg)));
  return F0.every(X=>fit(P,G,X));
 });
}
function minCover(l,dmax){
 const todo=[[[l,H0[1]],0]], L=[];let n=0,d=0;
 while(todo.length){const [T,k]=todo.pop();n++;d=Math.max(d,k);if(!axial8(T))continue;
 if(k===dmax){L.push(T);continue;}
 const a=(T[0]+T[1])/2n;todo.push([[T[0],a],k+1],[[a,T[1]],k+1]);}
 return [n,d,L];
}

function minDerivative(T){
 const {F,old,k,w,C,p,s}=coreMin(T),h=F[2][0],B=old[2],q=sub(times(p,2),K(1)),
 x=sub(C,mul(q,s)),xp=add(sub(neg(div(T,C)),div(s,times(p,2))),div(q,times(s,4))),
 rP=add(times(mul(x,xp),2),div(q,times(p,4))),lP=sub(sub(times(p,4),K(2)),div(B,times(p,2))),
 dP=div(q,p),dcP=times(mul(h,sub(div(k,w),div(T,C))),2);
 return [rP,lP,dP,dcP];
}
function dSigns(){
 const todo=[[[0n,H0[1]],0]],L=[];let n=0,d=0;
 while(todo.length){
  const [T,k]=todo.pop();n++;d=Math.max(d,k);
  const [Rp,Lp,Dp,Dc]=minDerivative(T);
  if([Rp,sub(Lp,Rp),sub(Lp,Dc),sub(Dp,Rp)].every(r=>r[0]>0n))continue;
  if(k>=20){L.push(T);continue;}
  const m=(T[0]+T[1])/2n;todo.push([[T[0],m],k+1],[[m,T[1]],k+1]);
 }
 return [n,d,L];
}

function exMin(T,c,dbg=false){
 const z=coreMin(T),{F,M,N,P}=z,K0=F.concat([M,N]),H=F[1],I=[0,2,3],K1=I.map(i=>F[i]),
  ids=(c===0?[0,1,2,3,6,7]:c===1?[0,1,2,3,4,5,7]:[0,1,2,3,4,5,6]),known=ids.map(i=>P[i]), n0=8-known.length,
 oldId=[[-1,3,1,1,3],[3,-1,3,2,0],[1,3,-1,3,2],[1,2,3,-1,3],[3,0,2,3,-1]];
 const E=minus(F[0],H),W=minus(F[2],H);
 function cut(U,r,i,j,kind){
  const n=dot(U,U);if(n[0]<=0n)throw Error("zero line normal");
  const a=div(r,n),b=sqrt(div(sub(K(1),div(sq(r),n)),n));if(!b)return false;
  const X=vscale(U,a),Y=vscale([neg(U[1]),U[0]],b);
  for(const sig of [1,-1]){
   if([0,2].some(p=>{
    const s=oldId[p][I[i]], match=kind>=0?s===kind:s===oldId[p][I[j]];
    return match&&times(area(U,minus(F[p],H)),sig)[0]>0n;
   }))continue;
   const V=sig>0?plus(X,Y):minus(X,Y);
   if(!pos(area(E,V))||!pos(area(V,W)))continue;
   const G=plus(H,V),D=K0.flatMap((Q,i)=>i===1?[]:[ds(G,Q)]);if(D.some(r=>r[0]>S))continue;
   const tail=D.filter(r=>known.every(v=>!meets(r,v))).sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0),pick=[];let d=-1n;
   for(const q of tail)if(q[0]>d){pick.push(q);d=q[1];}
   if(pick.length>n0)continue;
   if(pick.length===n0){
    const A=known.concat(pick);if(D.some(r=>A.every(p=>!meets(p,r))))continue;
    // Full palette: choose two unit-separated centers X2 and X3, then rotate/translate.
    const X2=F[2],X3=F[3],minimum=min(...A.map(a=>a[0]));
    if(minimum>0n){
     const heap=[];
     for(const p of A)for(const q of A){
      const y=div(add(K(1),sub(p,q)),K(2)),w=sqrt(sub(p,sq(y)));if(!w)continue;
      for(const x of [w,neg(w)]){
       const Q=plus(X2,[x,y]);if(K0.concat([G]).every(P=>fit(A,Q,P)))heap.push(Q);
      }
     }
     if(heap.length<=8)continue;
    }
   }
   if(dbg)text([c,num(T),G.map(num),D.map(num),known.map(num),pick.map(num)]);
   return true;
  }
  return false;
 }
 for(let i=0;i<K1.length;i++){
  const U=minus(K1[i],H),n=dot(U,U);
  for(const h of ids)if(cut(U,div(add(K(1),sub(n,P[h])),K(2)),i,-1,h))return true;
  for(let j=i+1;j<K1.length;j++)if(cut(minus(K1[j],K1[i]),div(sub(ds(K1[j],H),n),K(2)),i,j,-1))return true;
 }
 return false;
}

{
 const [m,z,E]=dSigns();
 if(m!==3||z!==1||E.length)throw Error("label derivative ordering");
 console.log(JSON.stringify(["label derivative ordering",m,z,E.length]));
 const sm=[0n,ratI(1,100)[1]], V=coreMin(sm), u=[V.C,sm],u2=CM(u,u),u4=CM(u2,u2), gp=div(minDerivative(sm)[3],times(V.gamma[1],2));
 const pprime=sub(sub(div(K(2),V.C),div(K(1),times(V.w,2))),gp);
 if(pprime[0]<=0n||times(sub(K(1),u4[0]),2)[1]>=V.old[1][0])throw Error("small T guard");
 console.log(JSON.stringify(["small T angle barrier",true]));
 const [n,d,L]=minCover(ratI(1,100)[0],25);
 if(n!==21||d!==5||L.length)throw Error("full palette unresolved");
 console.log(JSON.stringify(["full palette",n,d,L.length]));
 const boxes=[[ratI(19816925,100000000)[0],ratI(19816929,100000000)[1]],[ratI(23129919,100000000)[0],ratI(23129923,100000000)[1]],div(sub(sqrt(K(7)),K(2)),K(4))];
 for(const [i,T] of boxes.entries()){
  if(i<2){
   const a=coreMin([T[0],T[0]]).P,b=coreMin([T[1],T[1]]).P;
   const [j,k]=i===0?[0,4]:[6,2];
   if(sub(a[j],a[k])[1]>=0n||sub(b[j],b[k])[0]<=0n)throw Error("root bracket");
  }
  const bad=exMin(T,i);if(bad)throw Error("exceptional phase unresolved "+i);
  console.log(JSON.stringify(["exceptional phase",i,bad]));
 }
}

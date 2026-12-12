"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,zero,min,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,zero,min,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull})",{console:{log(){}}});

let activePrune=null;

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

const mxPack=(D,A)=>{const tail=D.filter(p=>A.every(y=>!meets(p,y))).sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0);let r=-1n,res=[];for(const a of tail)if(a[0]>r){res.push(a);r=a[1];}return res;};
function mixedMin(T,debug=false){
 const {F,old,M,P,k,w,gamma}=coreMin(T),base=P.slice(0,7), A=F.concat([M]), beta=[k,w];
 const ng=[0,1,5,6].flatMap(i=>{const d=base[i];if(!pos(sub(old[2],d)))return [];
  const c=sub(K(1),div(d,K(2))),s=sqrt(sub(K(1),sq(c)));if(!s||!pos(s))return [];
  const p=[c,s];return [[p,i],[CM(beta,cj(p)),-1-i]];
 });
 const c0=div(sqrt(old[1]),K(2)),p0=sqrt(sub(K(1),sq(c0))), ga=[[[p0,c0],8]];
 for(const i of [0,4]){const d=base[i];if(!pos(sub(old[1],d)))continue;
  const c=sub(K(1),div(d,K(2))),s=sqrt(sub(K(1),sq(c)));if(!s||!pos(s))continue;
  const a=[c,s];ga.push([a,i],[CM(gamma,cj(a)),-1-i]);}
 for(const [q,nt] of ng){
  if(!pos(q[1])||!pos(CM(beta,cj(q))[1]))continue;
  const N=plus(F[3],[q[1],neg(q[0])]), nd=A.flatMap((a,i)=>i===3?[]:[ds(a,N)]);
  if(nd.some(r=>r[0]>S)||mxPack(nd,base).length>1)continue;
  const A0=A.concat([N]);
  for(const u of [1,4])for(const [p,gt] of ga){
   if(!pos(p[1])||!pos(CM(gamma,cj(p))[1]))continue;
   const G=plus(F[u],CM([p[0],u===1?p[1]:neg(p[1])],F[u].map(neg))), d=A0.flatMap((a,i)=>i===u?[]:[ds(a,G)]);
   if(d.some(r=>r[0]>S))continue;
   const queue=nd.concat(d), q=mxPack(queue,base);
   if(q.length>1)continue;
   if(q.length===1){
    const palette=base.concat(q);
    if(queue.some(r=>palette.every(s=>!meets(s,r))))continue;
    let cnt=0;
    for(const a of palette)for(const b of palette){
     const y=div(add(K(1),sub(a,b)),K(2)),v=sqrt(sub(a,sq(y)));if(!v)continue;
     for(const x of [v,neg(v)]){const Z=plus(F[2],[x,y]);if(A0.concat([G]).every(P=>fit(palette,Z,P)))cnt++;}
    }
    if(cnt<9)continue;
   }
   if(activePrune&&activePrune(T,nt,gt,u))continue;
   if(debug)text({T:num(T),nt,u,gt,N:N.map(num),G:G.map(num),q:q.map(num),base:base.map(num)});
   return true;
  }
 }
 return false;
}
function mixCover(A,B,lim,cap=1000){
 const todo=[[[A,B],0]], L=[];let n=0,d=0;
 while(todo.length){const [T,k]=todo.pop();n++;d=Math.max(d,k);if(!mixedMin(T))continue;
 if(k===lim){if(L.push(T)>=cap)break;continue;}
 const a=(T[0]+T[1])/2n;todo.push([[T[0],a],k+1],[[a,T[1]],k+1]);}
 return [n,d,L];
}

const minOrd=[[-1,3,1,1,3,5],[3,-1,3,2,0,4],[1,3,-1,3,2,3],[1,2,3,-1,3,4],[3,0,2,3,-1,6],[5,4,3,4,6,-1]],
 mH=[1,4,3],mE0=[0,0,4],mE1=[2,3,2],mSense=[1,-1,-1];
const mkP=(U,s)=>[times(neg(U[1]),s),times(U[0],s)];
function aboveBudget(D,A,k){
 const Q=D.filter(p=>A.every(r=>!meets(p,r))).sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0),P=[];let r=-1n;
 for(const x of Q)if(x[0]>r){P.push(x);r=x[1];}
 return P.length>k?null:P;
}
function mixedExPrep(T,side){
 const z=coreMin(T),{F,M,P}=z,A=F.concat([M]),
 map=side?[0,1,2,3,4,5,2]:[0,1,2,3,0,2,6],idx=side?[0,1,2,3,4,5]:[0,1,2,3,6],K0=idx.map(i=>P[i]);
 return {...z,A,map,idx,K0,miss:8-K0.length};
}
function exHost(z,k){
 const {A,map,idx,K0,P,miss}=z, H=mH[k],E0=mE0[k],E1=mE1[k],sg=mSense[k],Y=A[H],
 E=minus(A[E0],Y),W=minus(A[E1],Y),Q=[0,1,2,3,4].filter(i=>i!==H),out=[];
 const mi=(i,j)=>map[minOrd[i][j]];
 function cut(U,n,r,a,b,kind){
  if(n[0]<=0n)throw Error("invalid fixed chord");
  const s=sqrt(div(sub(K(1),div(sq(r),n)),n));if(!s)return;
  const F=vscale(U,div(r,n));
  for(const dr of [-1,1]){
   if([E0,E1].some(i=>{
    const v=mi(i,a), match=kind>=0?v===kind:v===mi(i,b);
    return match&&times(area(U,minus(A[i],Y)),dr)[0]>0n;
   }))continue;
   const Z=plus(F,vscale(mkP(U,dr),s));
   if(!pos(times(area(E,Z),sg))||!pos(times(area(Z,W),sg)))continue;
   const X=plus(Y,Z),D=A.flatMap((a,i)=>i===H?[]:[ds(a,X)]);
   if(D.some(r=>r[0]>S)||aboveBudget(D,K0,miss)===null)continue;
   out.push([X,D]);
  }
 }
 for(const i of Q){
  const U=minus(A[i],Y),n=P[mi(i,H)];
  for(const k of idx)cut(U,n,div(add(K(1),sub(n,P[k])),K(2)),i,-1,k);
  for(const j of Q)if(j>i)cut(minus(A[j],A[i]),P[mi(i,j)],div(sub(P[mi(j,H)],n),K(2)),i,j,-1);
 }
 return out;
}
function exMixed(T,side,dbg=false){
 const p=mixedExPrep(T,side), V=[0,1,2].map(k=>exHost(p,k));
 for(const [N,D] of V[2])for(const g of [0,1])for(const [G,E] of V[g]){
  const r=ds(N,G);if(r[0]>S)continue;
  const Q=aboveBudget(D.concat(E,[r]),p.K0,p.miss);
  if(Q===null)continue;
  if(Q.length===p.miss){
   const palette=p.K0.concat(Q),ref=p.A.concat([N,G]);let cnt=0;
   if(D.concat(E,[r]).some(x=>palette.every(y=>!meets(y,x))))continue;
   for(const a of palette)for(const b of palette){
    const y=div(add(K(1),sub(a,b)),K(2)),s=sqrt(sub(a,sq(y)));
    if(!s)continue;
    for(const x of [s,neg(s)]){const z=plus(p.F[2],[x,y]);if(ref.every(p=>fit(palette,z,p)))cnt++;}
   }
   if(cnt<9)continue;
  }
  if(dbg)text({side,T:num(T),N:N.map(num),G:G.map(num),Q:Q.map(num),v:V.map(r=>r.length)});
  return true;
 }
 return false;
}

{
 const [n,d,L]=mixCover(ratI(1,10000)[0],ratI(30895,100000)[1],24);
 if(n!==107||d!==13||L.length)throw Error("compact mixed residual");
 console.log(JSON.stringify(["compact",n,d,L.length]));
 const boxes=[[ratI(19816925,100000000)[0],ratI(19816929,100000000)[1]],[ratI(23129919,100000000)[0],ratI(23129923,100000000)[1]]];
 for(const [i,T] of boxes.entries()){if(exMixed(T,i))throw Error("exceptional residual"); console.log(JSON.stringify(["exceptional",i,false]));}
}

{

const qa=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;};
function fn(q,A){if(!q)throw Error("field zero division");if(q<0n){q=-q;A=A.map(x=>-x);}const g=A.reduce((a,b)=>qa(a,b),q);return [q/g,...A.map(x=>x/g)];}
const FK=(n,d=1)=>fn(BigInt(d),[BigInt(n),0n,0n,0n]), FN=x=>[x[0],...x.slice(1).map(z=>-z)],
 FA=(x,y)=>fn(x[0]*y[0],x.slice(1).map((z,i)=>z*y[0]+x[0]*y[i+1])),
 FS=(x,y)=>FA(x,FN(y)), FE=(x,y)=>x.every((z,i)=>z===y[i]), FZ=x=>FE(x,FK(0));
function FM(x,y){
 const v=Array(7).fill(0n); x.slice(1).forEach((z,i)=>y.slice(1).forEach((t,j)=>v[i+j]+=z*t));
 let q=x[0]*y[0];
 for(let i=6;i>=4;i--){const c=v[i];if(!c)continue;
  for(let j=0;j<i;j++)v[j]*=16n; q*=16n; v[i-2]+=16n*c;v[i-4]-=c;
 }
 return fn(q,v.slice(0,4));
}
const rr=(x,y=1n)=>{const d=qa(x,y),s=y<0n?-d:d;return [x/s,y/s];},
 ra=(x,y)=>rr(x[0]*y[1]+y[0]*x[1],x[1]*y[1]), rn=x=>[-x[0],x[1]],
 rs=(x,y)=>ra(x,rn(y)), rm=(x,y)=>rr(x[0]*y[0],x[1]*y[1]), rd=(x,y)=>rr(x[0]*y[1],x[1]*y[0]);
const basis=Array.from({length:4},(_,i)=>[1n,...Array.from({length:4},(_,j)=>BigInt(i===j))]);
function FI(y){
 const A=basis.map(x=>FM(x,y)), M=basis.map((_,i)=>A.map(x=>rr(x[i+1],x[0])).concat([[i===0?1n:0n,1n]]));
 for(let i=0;i<4;i++){
  let j=i;while(j<4&&!M[j][i][0])j++;if(j===4)throw Error("noninvertible field element");
  [M[i],M[j]]=[M[j],M[i]];const x=M[i][i];M[i]=M[i].map(z=>rd(z,x));
  for(j=0;j<4;j++)if(j!==i){const s=M[j][i];M[j]=M[j].map((z,h)=>rs(z,rm(s,M[i][h])));}
 }
 const Q=M.reduce((a,r)=>a*r[4][1],1n);
 return fn(Q,M.map(r=>r[4][0]*(Q/r[4][1])));
}
const FD=(x,y)=>FM(x,FI(y)), CA=basis[1], FC=FK(1), FT=FK(0), FW=FS(FM(FK(2),FM(CA,CA)),FK(1));
const Fa=x=>x.slice(1).reduce((r,a,i)=>r+Number(a)*Math.cos(Math.PI/12)**i,0)/Number(x[0]);
const JORD=4;
function makeJetOps(bar){
 const exact=bar==="exact",[bk,ba,bs,bm,bd,bn]=exact?[FK,FA,FS,FM,FD,FN]:[(n,d=1)=>ratI(n,d),add,sub,mul,div,neg];
 const C=(n,d=1)=>[bk(n,d),...Array(JORD).fill(bk(0))],
 from=x=>[x,...Array(JORD).fill(bk(0))], addJ=(x,y)=>x.map((z,i)=>ba(z,y[i])),
 negJ=x=>x.map(bn), subJ=(x,y)=>x.map((z,i)=>bs(z,y[i])),
 sumL=L=>L.reduce(ba,bk(0)),
 mulJ=(x,y)=>x.map((_,i)=>sumL(x.slice(0,i+1).map((z,j)=>bm(z,y[i-j]))));
 function divJ(x,y){
  const r=[];for(let i=0;i<=JORD;i++)r.push(bd(bs(x[i],sumL(r.map((z,j)=>bm(z,y[i-j])))),y[0]));
  return r;
 }
 function rootJ(x,hint){
  let rt;
  if(exact){rt=hint;if(!rt||!FE(FM(rt,rt),x[0]))throw Error("wrong exact radical (arg:"+Fa(x[0])+", hint:"+String(rt&&Fa(rt))+")");}
  else {rt=sqrt(x[0]);if(!rt||rt[0]<=0n)throw Error("interval radicand not separated");}
  const r=[rt];for(let i=1;i<=JORD;i++)r.push(bd(bs(x[i],sumL(r.slice(1).map((z,j)=>bm(z,r[i-j-1])))),bm(bk(2),r[0])));
  return r;
 }
 return {C,from,addJ,negJ,subJ,mulJ,divJ,rootJ};
}

function mixJets(T,side,exact){
 const {C:J,from:f,addJ:a,negJ:b,subJ:c,mulJ:m,divJ:d,rootJ:r}=makeJetOps(exact?"exact":"interval"),
  t=f(exact?FT:T);t[1]=J(1)[0];
 const q=x=>m(x,x), lift=(x,y)=>x.map((z,i)=>a(z,y[i])),diff=(x,y)=>x.map((z,i)=>c(z,y[i])),
  sc=(x,y)=>x.map(z=>m(z,y)),
  dt=(x,y)=>a(m(x[0],y[0]),m(x[1],y[1])),
  dp=(x,y)=>{const z=diff(x,y);return dt(z,z);},
  cc=(x,y)=>[c(m(x[0],y[0]),m(x[1],y[1])),a(m(x[0],y[1]),m(x[1],y[0]))],
  cs=x=>[x[0],b(x[1])];
 const C=r(c(J(1),q(t)),FC),k=a(J(1,2),t),w=r(c(J(1),q(k)),FW), h=c(C,w),
  Dc=a(q(h),J(1,4)), B=c(J(1),m(J(2),t)), D0=m(J(4),q(t)), 
  F=[[J(0),J(0)],[C,t],[h,J(-1,2)],[h,J(1,2)],[C,b(t)]],β=[k,w],θ=[C,t],
  H=side?FC:CA,
  PH=side?FC:FW,
  // sin(pi/12)=cos(pi/12)*(2-sqrt(3)).
  S0=side?FT:FM(CA,FS(FK(2),FM(FK(2),FW))),
  p=r(d(a(J(1),k),J(2)),PH),s=d(w,m(J(2),p)),M=[a(h,s),c(p,J(1,2))],A=F.concat([M]),
  Ghalf=[r(c(J(1),d(Dc,J(4))),H),r(d(Dc,J(4)),S0)],Γ=cc(Ghalf,Ghalf),
  palette=[D0,Dc,B,J(1),m(J(2),c(J(1),p)),dp(M,F[0]),dp(M,F[4])];
 function nbuild(tag){
  const i=tag>=0?tag:-1-tag;
  let z;
  if(i===0)z=cc(θ,θ);else if(i===1)z=Γ;
  else if(i===6&&!side){const A=c(J(1),d(palette[i],J(2)));z=[A,r(c(J(1),q(A)),FK(1,2))];}
  else return null;
  if(tag<0)z=cc(β,cs(z));
  return {N:lift(F[3],[z[1],b(z[0])]),angle:z,comp:cc(β,cs(z))};
 }
 function gbuild(tag,host){
  let z;
  if(tag===8)z=Ghalf;
  else{
   const i=tag>=0?tag:-1-tag;
   if(i===0)z=cc(θ,θ);else if(i===4)z=[p,s];else return null;
   if(tag<0)z=cc(Γ,cs(z));
  }
  const Z=lift(F[host],cc([z[0],host===1?z[1]:b(z[1])],F[host].map(b)));
  return {G:Z,angle:z,comp:cc(Γ,cs(z))};
 }
 return {A,M,F,palette,nbuild,gbuild,dp,zero:J(0),one:J(1)};
}
function nearCmp(F,G,E,Q,dir){
 const z=sub(F[0],G[0]);if(z[0]>0n)return 1;if(z[1]<0n)return -1;
 if(!FE(E[0],Q[0]))return 0;
 for(let j=1;j<=JORD;j++){
  const z=sub(F[j],G[j]),s=j%2?dir:1;if(z[0]>0n)return s;if(z[1]<0n)return -s;
  if(!FE(E[j],Q[j]))return 0;
 }return 0;
}
function mixPrune(T,side,nt,gt,u,done){
 const [I,R]=done||(side?[mixJets(T,1,false),mixJets(null,1,true)]:[mixJets(T,0,false),mixJets(null,0,true)]),
  n=I.nbuild(nt),e=R.nbuild(nt), g=I.gbuild(gt,u),f=R.gbuild(gt,u);
 if(!n||!g)return false;
 const cmp=(p,q,x,y)=>nearCmp(p,q,x,y,side?-1:1);
 const pos2=(x,y)=>cmp(x,I.zero,y,R.zero)>=0,
  above=(x,y)=>cmp(x,I.one,y,R.one)>0;
 if(!pos2(n.angle[1],e.angle[1])||!pos2(n.comp[1],e.comp[1])||!pos2(g.angle[1],f.angle[1])||!pos2(g.comp[1],f.comp[1]))return true;
 const X=I.A.flatMap((Q,i)=>i===3?[]:[I.dp(Q,n.N)]).concat(I.A.concat([n.N]).flatMap((Q,i)=>i===u?[]:[I.dp(Q,g.G)])),
  Y=R.A.flatMap((Q,i)=>i===3?[]:[R.dp(Q,e.N)]).concat(R.A.concat([e.N]).flatMap((Q,i)=>i===u?[]:[R.dp(Q,f.G)]));
 if(X.some((r,i)=>above(r,Y[i])))return true;
 const novel=X.map((r,i)=>[r,Y[i]]).filter(([r,u])=>I.palette.every((q,i)=>cmp(r,q,u,R.palette[i])!==0));
 return novel.some(([r,u],i)=>novel.slice(i+1).some(([p,v])=>cmp(r,p,u,v)!==0));
}
 let u0=null,s0=null;activePrune=(T,nt,gt,u)=>{if(T!==u0){u0=T;s0=[mixJets(T,0,false),mixJets(null,0,true)];}return mixPrune(T,0,nt,gt,u,s0);};
 const R=[0n,ratI(1,10000)[1]]; if(mixedMin(R))throw Error("endpoint residual "+0);
 console.log(JSON.stringify(["endpoint",0,false])); activePrune=null;
}

{

const qa=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;};
function fn(q,A){if(!q)throw Error("field zero division");if(q<0n){q=-q;A=A.map(x=>-x);}const g=A.reduce((a,b)=>qa(a,b),q);return [q/g,...A.map(x=>x/g)];}
const FK=(n,d=1)=>fn(BigInt(d),[BigInt(n),0n,0n,0n]), FN=x=>[x[0],...x.slice(1).map(z=>-z)],
 FA=(x,y)=>fn(x[0]*y[0],x.slice(1).map((z,i)=>z*y[0]+x[0]*y[i+1])),
 FS=(x,y)=>FA(x,FN(y)), FE=(x,y)=>x.every((z,i)=>z===y[i]), FZ=x=>FE(x,FK(0));
function FM(x,y){
 const v=Array(7).fill(0n); x.slice(1).forEach((z,i)=>y.slice(1).forEach((t,j)=>v[i+j]+=z*t));
 let q=x[0]*y[0];
 for(let i=6;i>=4;i--){const c=v[i];if(!c)continue;
  for(let j=0;j<i;j++)v[j]*=16n; q*=16n; v[i-2]+=20n*c;v[i-4]-=5n*c;
 }
 return fn(q,v.slice(0,4));
}
const rr=(x,y=1n)=>{const d=qa(x,y),s=y<0n?-d:d;return [x/s,y/s];},
 ra=(x,y)=>rr(x[0]*y[1]+y[0]*x[1],x[1]*y[1]), rn=x=>[-x[0],x[1]],
 rs=(x,y)=>ra(x,rn(y)), rm=(x,y)=>rr(x[0]*y[0],x[1]*y[1]), rd=(x,y)=>rr(x[0]*y[1],x[1]*y[0]);
const basis=Array.from({length:4},(_,i)=>[1n,...Array.from({length:4},(_,j)=>BigInt(i===j))]);
function FI(y){
 const A=basis.map(x=>FM(x,y)), M=basis.map((_,i)=>A.map(x=>rr(x[i+1],x[0])).concat([[i===0?1n:0n,1n]]));
 for(let i=0;i<4;i++){
  let j=i;while(j<4&&!M[j][i][0])j++;if(j===4)throw Error("noninvertible field element");
  [M[i],M[j]]=[M[j],M[i]];const x=M[i][i];M[i]=M[i].map(z=>rd(z,x));
  for(j=0;j<4;j++)if(j!==i){const s=M[j][i];M[j]=M[j].map((z,h)=>rs(z,rm(s,M[i][h])));}
 }
 const Q=M.reduce((a,r)=>a*r[4][1],1n);
 return fn(Q,M.map(r=>r[4][0]*(Q/r[4][1])));
}
const FD=(x,y)=>FM(x,FI(y)), FC=basis[1], FT=FS(FM(FK(2),FM(FC,FC)),FK(3,2)), FW=FM(FK(2),FM(FC,FT));
const Fa=x=>x.slice(1).reduce((r,a,i)=>r+Number(a)*Math.cos(Math.PI/10)**i,0)/Number(x[0]);
const JORD=4;
function makeJetOps(bar){
 const exact=bar==="exact",[bk,ba,bs,bm,bd,bn]=exact?[FK,FA,FS,FM,FD,FN]:[(n,d=1)=>ratI(n,d),add,sub,mul,div,neg];
 const C=(n,d=1)=>[bk(n,d),...Array(JORD).fill(bk(0))],
 from=x=>[x,...Array(JORD).fill(bk(0))], addJ=(x,y)=>x.map((z,i)=>ba(z,y[i])),
 negJ=x=>x.map(bn), subJ=(x,y)=>x.map((z,i)=>bs(z,y[i])),
 sumL=L=>L.reduce(ba,bk(0)),
 mulJ=(x,y)=>x.map((_,i)=>sumL(x.slice(0,i+1).map((z,j)=>bm(z,y[i-j]))));
 function divJ(x,y){
  const r=[];for(let i=0;i<=JORD;i++)r.push(bd(bs(x[i],sumL(r.map((z,j)=>bm(z,y[i-j])))),y[0]));
  return r;
 }
 function rootJ(x,hint){
  let rt;
  if(exact){rt=hint;if(!rt||!FE(FM(rt,rt),x[0]))throw Error("wrong exact radical (arg:"+Fa(x[0])+", hint:"+String(rt&&Fa(rt))+")");}
  else {rt=sqrt(x[0]);if(!rt||rt[0]<=0n)throw Error("interval radicand not separated");}
  const r=[rt];for(let i=1;i<=JORD;i++)r.push(bd(bs(x[i],sumL(r.slice(1).map((z,j)=>bm(z,r[i-j-1])))),bm(bk(2),r[0])));
  return r;
 }
 return {C,from,addJ,negJ,subJ,mulJ,divJ,rootJ};
}

function mixJets(T,side,exact){
 const {C:J,from:f,addJ:a,negJ:b,subJ:c,mulJ:m,divJ:d,rootJ:r}=makeJetOps(exact?"exact":"interval"),
  t=f(exact?FT:T);t[1]=J(1)[0];
 const q=x=>m(x,x), lift=(x,y)=>x.map((z,i)=>a(z,y[i])),diff=(x,y)=>x.map((z,i)=>c(z,y[i])),
  sc=(x,y)=>x.map(z=>m(z,y)),
  dt=(x,y)=>a(m(x[0],y[0]),m(x[1],y[1])),
  dp=(x,y)=>{const z=diff(x,y);return dt(z,z);},
  cc=(x,y)=>[c(m(x[0],y[0]),m(x[1],y[1])),a(m(x[0],y[1]),m(x[1],y[0]))],
  cs=x=>[x[0],b(x[1])];
 const C=r(c(J(1),q(t)),FC),k=a(J(1,2),t),w=r(c(J(1),q(k)),FW), h=c(C,w),
  Dc=a(q(h),J(1,4)), B=c(J(1),m(J(2),t)), D0=m(J(4),q(t)), 
  F=[[J(0),J(0)],[C,t],[h,J(-1,2)],[h,J(1,2)],[C,b(t)]],β=[k,w],θ=[C,t],
  H=side?FC:CA,
  PH=side?FC:FW,
  // sin(pi/12)=cos(pi/12)*(2-sqrt(3)).
  S0=side?FT:FM(CA,FS(FK(2),FM(FK(2),FW))),
  p=r(d(a(J(1),k),J(2)),PH),s=d(w,m(J(2),p)),M=[a(h,s),c(p,J(1,2))],A=F.concat([M]),
  Ghalf=[r(c(J(1),d(Dc,J(4))),H),r(d(Dc,J(4)),S0)],Γ=cc(Ghalf,Ghalf),
  palette=[D0,Dc,B,J(1),m(J(2),c(J(1),p)),dp(M,F[0]),dp(M,F[4])];
 function nbuild(tag){
  const i=tag>=0?tag:-1-tag;
  let z;
  if(i===0)z=cc(θ,θ);else if(i===1)z=Γ;
  else if(i===6&&!side){const A=c(J(1),d(palette[i],J(2)));z=[A,r(c(J(1),q(A)),FK(1,2))];}
  else return null;
  if(tag<0)z=cc(β,cs(z));
  return {N:lift(F[3],[z[1],b(z[0])]),angle:z,comp:cc(β,cs(z))};
 }
 function gbuild(tag,host){
  let z;
  if(tag===8)z=Ghalf;
  else{
   const i=tag>=0?tag:-1-tag;
   if(i===0)z=cc(θ,θ);else if(i===4)z=[p,s];else return null;
   if(tag<0)z=cc(Γ,cs(z));
  }
  const Z=lift(F[host],cc([z[0],host===1?z[1]:b(z[1])],F[host].map(b)));
  return {G:Z,angle:z,comp:cc(Γ,cs(z))};
 }
 return {A,M,F,palette,nbuild,gbuild,dp,zero:J(0),one:J(1)};
}
function nearCmp(F,G,E,Q,dir){
 const z=sub(F[0],G[0]);if(z[0]>0n)return 1;if(z[1]<0n)return -1;
 if(!FE(E[0],Q[0]))return 0;
 for(let j=1;j<=JORD;j++){
  const z=sub(F[j],G[j]),s=j%2?dir:1;if(z[0]>0n)return s;if(z[1]<0n)return -s;
  if(!FE(E[j],Q[j]))return 0;
 }return 0;
}
function mixPrune(T,side,nt,gt,u,done){
 const [I,R]=done||(side?[mixJets(T,1,false),mixJets(null,1,true)]:[mixJets(T,0,false),mixJets(null,0,true)]),
  n=I.nbuild(nt),e=R.nbuild(nt), g=I.gbuild(gt,u),f=R.gbuild(gt,u);
 if(!n||!g)return false;
 const cmp=(p,q,x,y)=>nearCmp(p,q,x,y,side?-1:1);
 const pos2=(x,y)=>cmp(x,I.zero,y,R.zero)>=0,
  above=(x,y)=>cmp(x,I.one,y,R.one)>0;
 if(!pos2(n.angle[1],e.angle[1])||!pos2(n.comp[1],e.comp[1])||!pos2(g.angle[1],f.angle[1])||!pos2(g.comp[1],f.comp[1]))return true;
 const X=I.A.flatMap((Q,i)=>i===3?[]:[I.dp(Q,n.N)]).concat(I.A.concat([n.N]).flatMap((Q,i)=>i===u?[]:[I.dp(Q,g.G)])),
  Y=R.A.flatMap((Q,i)=>i===3?[]:[R.dp(Q,e.N)]).concat(R.A.concat([e.N]).flatMap((Q,i)=>i===u?[]:[R.dp(Q,f.G)]));
 if(X.some((r,i)=>above(r,Y[i])))return true;
 const novel=X.map((r,i)=>[r,Y[i]]).filter(([r,u])=>I.palette.every((q,i)=>cmp(r,q,u,R.palette[i])!==0));
 return novel.some(([r,u],i)=>novel.slice(i+1).some(([p,v])=>cmp(r,p,u,v)!==0));
}
 let u0=null,s0=null;activePrune=(T,nt,gt,u)=>{if(T!==u0){u0=T;s0=[mixJets(T,1,false),mixJets(null,1,true)];}return mixPrune(T,1,nt,gt,u,s0);};
 const R=[ratI(30895,100000)[0],H0[1]]; if(mixedMin(R))throw Error("endpoint residual "+1);
 console.log(JSON.stringify(["endpoint",1,false])); activePrune=null;
}

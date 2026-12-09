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




function oldComp(T,j){
 const z=trunk(T),{F,theta,old}=z, k=add(ratI(1,2),T),w=sqrt(sub(K(1),sq(k))),β=[k,w],a=CM(β,theta),γ=[a[1],a[0]],
  th2=CM(theta,theta),x=j?γ:th2,y=CM(β,cj(x)),M=[add(F[2][0],x[1]),sub(x[0],ratI(1,2))],N=[add(F[3][0],y[1]),sub(ratI(1,2),y[0])],
  K0=times(sub(K(1),y[0]),2),Rx=ds(M,F[0]),Ry=ds(N,F[0]),Lx=ds(M,F[4]),Ly=ds(N,F[1]),D=ds(M,N),
  P=old.concat(j?[K0,Rx,Ry,Ly]:[K0,Rx,Lx,Ly,D]);
 return {...z,β,γ,th2,x,y,M,N,P};
}
function gammaCompFull(T){
 const {F,th2,γ,x,y,M,N,P}=oldComp(T,1),A=F.concat([M,N]);if(P.some(p=>p[0]>S))return false;
 const V=[th2,y];
 if(pos(sub(P[1],P[7]))){
  const c=sub(K(1),div(P[7],K(2))),s=sqrt(sub(K(1),sq(c)));if(s)V.push([c,s]);
 }
 for(const a of V)if(pos(a[1])&&V.some(b=>pos(b[1])&&CM(a,b).every((v,j)=>meets(v,γ[j])))){
  for(const h of [1,4]){
   const G=plus(F[h],CM([a[0],h===1?a[1]:neg(a[1])],F[h].map(neg)));
   if(A.every(Q=>fit(P,G,Q)))return true;
  }
 }
 return false;
}
function oldComCover(f,l,r,lim,cap=1000){
 const todo=[[[l,r],0]],L=[];let n=0,d=0;
 while(todo.length){const [T,k]=todo.pop();n++;d=Math.max(d,k);
 if(!f(T))continue;if(k===lim){if(L.push(T)>=cap)break;continue;}
 const x=(T[0]+T[1])/2n;todo.push([[T[0],x],k+1],[[x,T[1]],k+1]);}
 return [n,d,L];
}
const CO_B=[ [11840642,11840646], [15138780,15138784], [17797473,17797477] ].map(([a,b])=>[ratI(a,100000000)[0],ratI(b,100000000)[1]]),
 CO_I=[[[6,7]],[[0,4],[2,5]],[[2,7]]];
function aliasCover(l,r,lim){
 const todo=[[[l,r],0]],L=[],counts=[0,0,0];let n=0,d=0;
 while(todo.length){
  const [T,k]=todo.pop();n++;d=Math.max(d,k);const P=oldComp(T,1).P, D=[];
  for(let i=0;i<P.length;i++)for(let j=i+1;j<P.length;j++)if(meets(P[i],P[j]))D.push([i,j]);if(!D.length)continue;
  const h=CO_B.findIndex(R=>inside(T,R));
  if(h>=0&&D.every(a=>CO_I[h].some(b=>a[0]===b[0]&&a[1]===b[1]))){counts[h]++;continue;}
  if(k>=lim){L.push([T,D]);continue;}
  const x=(T[0]+T[1])/2n;todo.push([[T[0],x],k+1],[[x,T[1]],k+1]);
 }return [n,d,counts,L];
}
function gammaEx(T,phase,g,dbg=false){
 const {F,M,N,P}=oldComp(T,1),K0=F.concat([M,N]),H=F[g],I=[0,2,3],K1=I.map(i=>F[i]),
 ids=(phase===0?[0,1,2,3,4,5,6]:phase===1?[0,1,2,3,6,7]:[0,1,2,3,4,5,6]),
 known=ids.map(i=>P[i]), n0=8-known.length,
 oldId=[[-1,3,1,1,3],[3,-1,3,2,0],[1,3,-1,3,2],[1,2,3,-1,3],[3,0,2,3,-1]],
 E0=0,E1=g===1?2:3,sg=g===1?1:-1,E=minus(F[E0],H),W=minus(F[E1],H);
 function cut(U,r,i,j,kind){
  const n=dot(U,U);if(n[0]<=0n)throw Error("zero line normal");
  const a=div(r,n),b=sqrt(div(sub(K(1),div(sq(r),n)),n));if(!b)return false;
  const X=vscale(U,a),Y=vscale([neg(U[1]),U[0]],b);
  for(const sig of [1,-1]){
   if([E0,E1].some(p=>{
    const s=oldId[p][I[i]],match=kind>=0?s===kind:s===oldId[p][I[j]];
    return match&&times(area(U,minus(F[p],H)),sig)[0]>0n;
   }))continue;
   const V=sig>0?plus(X,Y):minus(X,Y);
   if(!pos(times(area(E,V),sg))||!pos(times(area(V,W),sg)))continue;
   const G=plus(H,V),D=K0.flatMap((Q,i)=>i===g?[]:[ds(Q,G)]);if(D.some(r=>r[0]>S))continue;
   const tail=D.filter(r=>known.every(v=>!meets(r,v))).sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0),pick=[];let d=-1n;
   for(const q of tail)if(q[0]>d){pick.push(q);d=q[1];}
   if(pick.length>n0)continue;
   if(pick.length===n0){
    const A=known.concat(pick);let n=0;
    for(const p of A)for(const q of A){
     const y=div(add(K(1),sub(p,q)),K(2)),w=sqrt(sub(p,sq(y)));if(!w)continue;
     for(const x of [w,neg(w)]){const Q=plus(F[2],[x,y]);if(K0.concat([G]).every(P=>fit(A,Q,P)))n++;}
    }
    if(n<=8)continue;
   }
   if(dbg)text([phase,g,num(T),G.map(num),D.map(num),known.map(num),pick.map(num)]);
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
const co0Box=[[12008230,12008234],[15138780,15138784],[17250409,17250413],[19816925,19816929],[21570191,21570196]].map(([l,r])=>[ratI(l,100000000)[0],ratI(r,100000000)[1]]);
const co0Alias=[[[4,5]],[[1,4],[1,7],[2,8],[4,7]],[[5,6]],[[0,4],[2,5],[6,7]],[[2,7]]];
function co0Atlas(l,r,lim){
 const todo=[[[l,r],0]],L=[],cnt=Array(5).fill(0);let n=0,d=0;
 while(todo.length){const [T,k]=todo.pop();n++;d=Math.max(d,k);const z=oldComp(T,0).P,ps=[];
  for(let i=0;i<z.length;i++)for(let j=i+1;j<z.length;j++)if(meets(z[i],z[j]))ps.push([i,j]);if(!ps.length)continue;
  const q=co0Box.findIndex(R=>inside(T,R));
  if(q>=0&&ps.every(a=>co0Alias[q].some(b=>a[0]===b[0]&&a[1]===b[1]))){cnt[q]++;continue;}
  if(k===lim){L.push([T,ps]);continue;}
  const m=(T[0]+T[1])/2n;todo.push([[T[0],m],k+1],[[m,T[1]],k+1]);}
 return [n,d,cnt,L];
}
function co0Full(T,k){
 const {F,γ,M,N,P}=oldComp(T,0), A=F.concat([M,N]),skip=k===0?5:k===2?6:7, z=P.filter((_,i)=>i!==skip);
 const V=z.flatMap((r,i)=>{if(i===1||i===2||i===3||!pos(sub(P[1],r)))return[];
   const a=sub(K(1),div(r,K(2))),b=sqrt(sub(K(1),sq(a)));return b&&pos(b)?[[a,b]]:[];});
 for(const a of V)if(V.some(b=>CM(a,b).every((x,i)=>meets(x,γ[i]))))for(const h of [1,4]){
  const G=plus(F[h],CM([a[0],h===1?a[1]:neg(a[1])],F[h].map(neg)));
  if(A.every(Q=>fit(z,G,Q)))return true;
 }
 return false;
}
{
 const lo=ratI(1,1000)[0], hi=ratI(308,1000)[1];
 const [n,d,L]=oldComCover(gammaCompFull,lo,hi,24,1);
 if(n!==245||d!==12||L.length)throw Error("old gamma full palette");
 console.log(JSON.stringify(["gamma full palette",n,d,L.length]));
 const a=aliasCover(lo,hi,30), b=co0Atlas(lo,hi,30);
 if(JSON.stringify(a)!=="[4925,26,[3,2,2],[]]"||JSON.stringify(b)!=="[10623,26,[2,3,1,2,1],[]]")throw Error("coincidence atlas");
 console.log(JSON.stringify(["gamma coincidences",...a.slice(0,3)]));
 console.log(JSON.stringify(["2theta coincidences",...b.slice(0,3)]));
 for(const [i,[j,k,sg]] of [[6,7,1],[0,4,-1],[2,7,1]].entries()){
  const T=CO_B[i], a=oldComp([T[0],T[0]],1).P,b=oldComp([T[1],T[1]],1).P;
  if(times(sub(a[j],a[k]),sg)[0]<=0n||times(sub(b[j],b[k]),sg)[1]>=0n)throw Error("wrong root signs "+i);
  if(gammaEx(T,i,1)||gammaEx(T,i,4))throw Error("unresolved gamma exceptional phase "+i);
 }
 console.log(JSON.stringify(["gamma exceptional",false,false,false]));
 for(const i of [0,2,4])if(co0Full(co0Box[i],i))throw Error("unresolved 2theta exceptional phase "+i);
 console.log(JSON.stringify(["2theta exceptional",false,false,false]));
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
function nearCmp(F,G,E,Q,dir){
 const z=sub(F[0],G[0]);if(z[0]>0n)return 1;if(z[1]<0n)return -1;
 if(!FE(E[0],Q[0]))return 0;
 for(let j=1;j<=JORD;j++){
  const z=sub(F[j],G[j]),s=j%2?dir:1;if(z[0]>0n)return s;if(z[1]<0n)return -s;
  if(!FE(E[j],Q[j]))return 0;
 }return 0;
}

function compOldJet(T,phase,exact){
 const {C:J,from:f,addJ:a,negJ:b,subJ:c,mulJ:m,divJ:d,rootJ:r}=makeJetOps(exact?"exact":"interval"), t=f(exact?FT:T);t[1]=J(1)[0];
 const sq=x=>m(x,x), cc=(x,y)=>[c(m(x[0],y[0]),m(x[1],y[1])),a(m(x[0],y[1]),m(x[1],y[0]))], cj=x=>[x[0],b(x[1])];
 const C=r(c(J(1),sq(t)),FC),k=a(J(1,2),t),w=r(c(J(1),sq(k)),FW),h=c(C,w),D0=m(J(4),sq(t)),Dc=a(sq(h),J(1,4)),B=c(J(1),m(J(2),t));
 const θ=[C,t],β=[k,w],t0=cc(θ,β),γ=[t0[1],t0[0]], x=phase?γ:cc(θ,θ), y=cc(β,cj(x));
 const R=p=>c(a(a(Dc,J(1)),m(J(2),m(h,p[1]))),p[0]),
  L=p=>c(c(a(J(1),B),m(J(2),m(w,p[1]))),m(B,p[0])),
  D=a(sq(c(x[1],y[1])),sq(c(a(x[0],y[0]),J(1)))),
  K=m(J(2),c(J(1),y[0]));
 return [D0,Dc,B,J(1),K,R(x),phase?R(y):L(x),L(y),D];
}
function coShell(T,j,dir){
 const a=compOldJet(T,j,false), b=compOldJet(null,j,true), open=[];
 for(let i=0;i<a.length;i++)for(let k=i+1;k<a.length;k++)if(!nearCmp(a[i],a[k],b[i],b[k],dir))open.push([i,k]);
 return open;
}function gcAngle(T,j,exact){
 const {C:J,from:f,addJ:a,negJ:b,subJ:c,mulJ:m,divJ:d,rootJ:r}=makeJetOps(exact?"exact":"interval"),t=f(exact?FT:T);t[1]=J(1)[0];
 const q=x=>m(x,x),cc=(x,y)=>[c(m(x[0],y[0]),m(x[1],y[1])),a(m(x[0],y[1]),m(x[1],y[0]))],cj=x=>[x[0],b(x[1])];
 const C=r(c(J(1),q(t)),FC),k=a(J(1,2),t),w=r(c(J(1),q(k)),FW),h=c(C,w),B=c(J(1),m(J(2),t)),Dc=a(q(h),J(1,4)),
 θ=[C,t],β=[k,w],T0=cc(θ,β),γ=[T0[1],T0[0]],y=cc(β,cj(γ)),
 L=c(c(a(J(1),B),m(J(2),m(w,y[1]))),m(B,y[0]));
 const S=[cc(θ,θ),y];
 if(!j){const a=c(J(1),d(L,J(2)));S.push([a,r(c(J(1),q(a)),FK(1,2))]);}
 return {S,γ,L,Dc,cc};
}
function goCompShell(T,j){
 const A=gcAngle(T,j,false), B=gcAngle(null,j,true),r=[];
 if(j&&A.L[0][0]<=A.Dc[0][1])throw Error("upper should exclude large outer source");
 for(let i=0;i<A.S.length;i++)for(let u=i;u<A.S.length;u++){
  const x=A.cc(A.S[i],A.S[u]),y=B.cc(B.S[i],B.S[u]);
  if(x.every((v,s)=>nearCmp(v,A.γ[s],y[s],B.γ[s],j?-1:1)===0))r.push([i,u]);
 }
 return r;
}

 const T=[0n,ratI(1,1000)[1]];const x=coShell(T,0,1),y=coShell(T,1,1),z=goCompShell(T,0);
 if(x.length||JSON.stringify(y)!=="[[5,8]]"||z.length)throw Error("old complementary endpoint");
 console.log(JSON.stringify(["endpoint",0,x,y,z]));
 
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
function nearCmp(F,G,E,Q,dir){
 const z=sub(F[0],G[0]);if(z[0]>0n)return 1;if(z[1]<0n)return -1;
 if(!FE(E[0],Q[0]))return 0;
 for(let j=1;j<=JORD;j++){
  const z=sub(F[j],G[j]),s=j%2?dir:1;if(z[0]>0n)return s;if(z[1]<0n)return -s;
  if(!FE(E[j],Q[j]))return 0;
 }return 0;
}

function compOldJet(T,phase,exact){
 const {C:J,from:f,addJ:a,negJ:b,subJ:c,mulJ:m,divJ:d,rootJ:r}=makeJetOps(exact?"exact":"interval"), t=f(exact?FT:T);t[1]=J(1)[0];
 const sq=x=>m(x,x), cc=(x,y)=>[c(m(x[0],y[0]),m(x[1],y[1])),a(m(x[0],y[1]),m(x[1],y[0]))], cj=x=>[x[0],b(x[1])];
 const C=r(c(J(1),sq(t)),FC),k=a(J(1,2),t),w=r(c(J(1),sq(k)),FW),h=c(C,w),D0=m(J(4),sq(t)),Dc=a(sq(h),J(1,4)),B=c(J(1),m(J(2),t));
 const θ=[C,t],β=[k,w],t0=cc(θ,β),γ=[t0[1],t0[0]], x=phase?γ:cc(θ,θ), y=cc(β,cj(x));
 const R=p=>c(a(a(Dc,J(1)),m(J(2),m(h,p[1]))),p[0]),
  L=p=>c(c(a(J(1),B),m(J(2),m(w,p[1]))),m(B,p[0])),
  D=a(sq(c(x[1],y[1])),sq(c(a(x[0],y[0]),J(1)))),
  K=m(J(2),c(J(1),y[0]));
 return [D0,Dc,B,J(1),K,R(x),phase?R(y):L(x),L(y),D];
}
function coShell(T,j,dir){
 const a=compOldJet(T,j,false), b=compOldJet(null,j,true), open=[];
 for(let i=0;i<a.length;i++)for(let k=i+1;k<a.length;k++)if(!nearCmp(a[i],a[k],b[i],b[k],dir))open.push([i,k]);
 return open;
}function gcAngle(T,j,exact){
 const {C:J,from:f,addJ:a,negJ:b,subJ:c,mulJ:m,divJ:d,rootJ:r}=makeJetOps(exact?"exact":"interval"),t=f(exact?FT:T);t[1]=J(1)[0];
 const q=x=>m(x,x),cc=(x,y)=>[c(m(x[0],y[0]),m(x[1],y[1])),a(m(x[0],y[1]),m(x[1],y[0]))],cj=x=>[x[0],b(x[1])];
 const C=r(c(J(1),q(t)),FC),k=a(J(1,2),t),w=r(c(J(1),q(k)),FW),h=c(C,w),B=c(J(1),m(J(2),t)),Dc=a(q(h),J(1,4)),
 θ=[C,t],β=[k,w],T0=cc(θ,β),γ=[T0[1],T0[0]],y=cc(β,cj(γ)),
 L=c(c(a(J(1),B),m(J(2),m(w,y[1]))),m(B,y[0]));
 const S=[cc(θ,θ),y];
 if(!j){const a=c(J(1),d(L,J(2)));S.push([a,r(c(J(1),q(a)),FK(1,2))]);}
 return {S,γ,L,Dc,cc};
}
function goCompShell(T,j){
 const A=gcAngle(T,j,false), B=gcAngle(null,j,true),r=[];
 if(j&&A.L[0][0]<=A.Dc[0][1])throw Error("upper should exclude large outer source");
 for(let i=0;i<A.S.length;i++)for(let u=i;u<A.S.length;u++){
  const x=A.cc(A.S[i],A.S[u]),y=B.cc(B.S[i],B.S[u]);
  if(x.every((v,s)=>nearCmp(v,A.γ[s],y[s],B.γ[s],j?-1:1)===0))r.push([i,u]);
 }
 return r;
}

 const T=[ratI(308,1000)[0],H0[1]];const x=coShell(T,0,-1),y=coShell(T,1,-1),z=goCompShell(T,1);
 if(x.length||JSON.stringify(y)!=="[[5,8]]"||z.length)throw Error("old complementary endpoint");
 console.log(JSON.stringify(["endpoint",1,x,y,z]));
 const a=compOldJet(co0Box[1],0,false),b=compOldJet(CO_B[0],1,false);
 if(sub(a[8][1],a[2][1])[0]<=0n||sub(b[6][1],b[7][1])[1]>=0n)throw Error("unisolated coincidence");
 console.log(JSON.stringify(["strict isolate slopes",true]));
}

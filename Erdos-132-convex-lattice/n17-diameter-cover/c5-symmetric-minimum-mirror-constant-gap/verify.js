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




function xconst(T){
 const z=trunk(T),{F,old,gamma,theta}=z,k=add(ratI(1,2),T),w=sqrt(sub(K(1),sq(k))),
 a=div(add(sqrt(K(5)),K(1)),K(4)),b=sqrt(sub(K(1),sq(a))), X=[a,b],Y=CM([k,w],cj(X));
 const M=[add(F[2][0],b),sub(a,ratI(1,2))],N=[M[0],neg(M[1])], P=old.concat([times(sub(K(1),a),2),times(sub(K(1),Y[0]),2),ds(M,F[0]),ds(M,F[4])]);
 return {...z,P,M,N};
}
function const7test(T){
 const {F,old,gamma,M,N,P}=xconst(T), R=F.concat([M,N]); if(P.some(r=>r[0]>S))return false;
 const V=P.flatMap((r,i)=>{
  if(![0,5,7].includes(i)||!pos(sub(old[1],r)))return [];
  const a=sub(K(1),div(r,K(2))),b=sqrt(sub(K(1),sq(a)));
  return b&&pos(b)?[[a,b]]:[];
 });
 for(const q of V){
  if(!V.some(y=>CM(q,y).every((r,i)=>meets(r,gamma[i]))))continue;
  const G=plus(F[1],CM(q,F[1].map(neg)));
  if(R.every(r=>fit(P,G,r)))return true;
 }
 return false;
}
function ctCover(A,B,lim,cap=100){
 const todo=[[[A,B],0]],L=[];let n=0,d=0;
 while(todo.length){const [T,x]=todo.pop();n++;d=Math.max(d,x);if(!const7test(T))continue;
 if(x>=lim){if(L.push(T)>=cap)break;continue;}const m=(T[0]+T[1])/2n;todo.push([[T[0],m],x+1],[[m,T[1]],x+1]);}
 return [n,d,L];
}

function ctrDerivCover(){
 const todo=[[[0n,H0[1]],0]],left=[];let n=0,d=0;
 while(todo.length){
  const [T,j]=todo.pop();n++;d=Math.max(d,j);
  const {F}=trunk(T),k=add(ratI(1,2),T),w=sqrt(sub(K(1),sq(k))),a=div(add(sqrt(K(5)),K(1)),K(4)),b=sqrt(sub(K(1),sq(a))),
  u=times(sub(div(mul(b,k),w),sub(K(1),a)),2),v=times(mul(F[2][0],sub(div(k,w),div(T,F[1][0]))),2);
  if(sub(u,v)[0]>0n)continue;
  if(j>=20){left.push(T);continue;}
  const x=(T[0]+T[1])/2n;todo.push([[T[0],x],j+1],[[x,T[1]],j+1]);
 }
 return [n,d,left];
}
function exMin(T,c,dbg=false){
 const z=xconst(T),{F,M,N,P}=z,K0=F.concat([M,N]),H=F[1],I=[0,2,3],K1=I.map(i=>F[i]),
  ids=[0,1,2,3,4,7],known=ids.map(i=>P[i]), n0=8-known.length,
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

function ctJet(T,exact){
 const {C:J,from:f,addJ:a,negJ:b,subJ:c,mulJ:m,divJ:d,rootJ:r}=makeJetOps(exact?"exact":"interval"),t=f(exact?FT:T);t[1]=J(1)[0];
 const sq=x=>m(x,x),cc=(x,y)=>[c(m(x[0],y[0]),m(x[1],y[1])),a(m(x[0],y[1]),m(x[1],y[0]))];
 const C=r(c(J(1),sq(t)),FC),k=a(J(1,2),t),w=r(c(J(1),sq(k)),FW),h=c(C,w),B=c(J(1),m(J(2),t)),
  Dc=a(sq(h),J(1,4)),γh=[r(c(J(1),d(Dc,J(4))),FC),r(d(Dc,J(4)),FT)],γ=cc(γh,γh),K=f(FA(FK(1,2),FT)),W=f(FW),
  L=c(c(a(J(1),B),m(J(2),m(w,W))),m(B,K)),lc=c(J(1),d(L,J(2))),
  P=[cc([C,t],[C,t]),cc([k,w],[K,b(W)]),[lc,r(c(J(1),sq(lc)),FW)]];
 return {angles:P, gamma:γ,cc};
}
function ctUpper(T){
 const I=ctJet(T,false),R=ctJet(null,true), F=I.angles,U=R.angles,rest=[];
 for(let i=0;i<3;i++)for(let j=i;j<3;j++){
  const a=I.cc(F[i],F[j]),b=R.cc(U[i],U[j]);
  if(a.every((u,s)=>nearCmp(u,I.gamma[s],b[s],R.gamma[s],-1)===0))rest.push([i,j]);
 }return rest;
}

{
 const [m,z,E]=ctrDerivCover();if(m!==7||z!==2||E.length)throw Error("label derivative ordering");
 console.log(JSON.stringify(["outer slope",m,z,E.length]));
 const B=[ratI(13005645,100000000)[0],ratI(13005649,100000000)[1]], a=xconst([B[0],B[0]]).P,b=xconst([B[1],B[1]]).P;
 if(sub(a[0],a[5])[1]>=0n||sub(b[0],b[5])[0]<=0n||exMin(B,0))throw Error("exceptional baseline");
 console.log(JSON.stringify(["exception",false]));
 const [n,d,L]=ctCover(0n,ratI(308,1000)[1],25,1);if(n!==1613||d!==18||L.length)throw Error("compact full palette");
 console.log(JSON.stringify(["compact",n,d,L.length]));
 const R=ctUpper([ratI(308,1000)[0],H0[1]]);if(R.length)throw Error("regular shell");
 console.log(JSON.stringify(["upper regular",R]));
}

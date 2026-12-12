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



const hst=[1,4,2,3],sp0=[0,0,1,4],sp1=[2,3,3,2],sense=[1,-1,1,-1],
unitbase=[[-1,3,1,1,3,3],[3,-1,3,2,0,4],[1,3,-1,3,2,5],[1,2,3,-1,3,6],[3,0,2,3,-1,7],[3,4,5,6,7,-1]];
const turn=(x,sign)=>[times(neg(x[1]),sign),times(x[0],sign)];
const packed=M=>{let end=-1n,n=0;for(const z of M.slice().sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0))if(z[0]>end){n++;end=z[1];}return n;};
function pairShape(T,side){
 const {F,old,theta}=trunk(T),k=add(ratI(1,2),T),w=sqrt(sub(K(1),sq(k))), beta=[k,w],
 L=side?CM(beta,cj(theta)):CM(theta,cj(beta));
 if(!pos(L[0])||!pos(L[1])||!pos(sub(T,L[1])))return;
 const M=F.concat([L]),A=old.concat(F.slice(1).map(Q=>ds(L,Q))),
 map=side?[0,1,2,3,4,5,1,2]:[0,1,2,3,2,1,6,7],
 ids=side?[0,1,2,3,4,5]:[0,1,2,3,6,7],known=ids.map(i=>A[i]);
 return {M,A,map,ids,known,key:side,T};
}

function pairStub(p,sg,G,Z){
 const {M,A,known,ids}=p;
 if(p.key==null||known.length!==6||sg>1)return false;
 const H=hst[sg],plusSide=p.key===0,choices=[[0,sg===0?4:1,sense[sg]],
 [sp1[sg],sg===0?3:2,-sense[sg]]],
 baseHi=max(...known.slice(0,3).concat(known.slice(4)).map(x=>x[1])),
 baseLo=min(...known.map(x=>x[0]));
 for(const [P,U,turn] of choices){
  const E=minus(M[P],M[H]), v0=add(K(1),dot(E,Z));
  if(v0[0]<=0n)continue;
  const t=div(times(area(E,Z),turn),v0), O=[times(neg(E[1]),turn),times(E[0],turn)], W=minus(O,vscale(E,t)),
   d=i=>add(dot(W,minus(M[P],M[i])),t), r0=ds(G,M[P]),r1=ds(G,M[U]),rL=ds(G,M[5]),rO=ds(G,M[0]);
  if(!(r0[1]<baseLo&&r1[0]>baseHi&&d(U)[1]<0n))continue;
  if(P===0){if(rL[0]>baseHi&&d(5)[1]<0n&&!zero(sub(d(5),d(U))))return true;continue;}
  if(d(0)[1]>=0n||d(5)[0]<=0n)continue;
  const except=plusSide?[0,2,3,7]:[0,2,3,4], excl=except.map(i=>A[i]).concat([r0,r1]);
  if(![rL,rO].every(r=>excl.every(q=>!meets(q,r))))continue;
  if(!plusSide||P===2||!zero(add(d(0),d(5))))return true;
 }
 return false;
}


function leaveOptions(p,sg){
 const {M,A,map,ids,known}=p, H=hst[sg], E0=sp0[sg], E1=sp1[sg],dir=sense[sg], Y=M[H],
  E=minus(M[E0],Y),W=minus(M[E1],Y),ret=[],ref=[0,1,2,3,4].filter(x=>x!==H);
 const lookup=(i,j)=>map[unitbase[i][j]];
 // sqrt circle-line intersections with exact known endpoint roots removed.
 function cut(N,n,r,i,j,kind){
  if(n[0]<=0n)return [[null,null]];
  const ax=p.key===1&&kind===4&&(i===E0||i===E1), as=ax?CM(M[1],cj(M[5])):null,
   s=ax?as[1]:sqrt(div(sub(K(1),div(sq(r),n)),n));if(!s)return;
  const f=vscale(N,ax?as[0]:div(r,n));
  for(const sig of [-1,1]){
   if(ax&&sig!==(i===E0?dir:-dir))continue;
   if([E0,E1].some(J=>{
    if(J===i||J===j&&kind<0)return false;
    const id=lookup(i,J);
    if(kind>=0?id!==kind:id!==lookup(j,J))return false;
    return times(area(N,minus(M[J],Y)),sig)[0]>0n;
   }))continue;
   const Z=plus(f,vscale(turn(N,sig),s)), G=plus(Y,Z);
   if(!pos(times(area(E,Z),dir))||!pos(times(area(Z,W),dir)))continue;
   const dd=M.flatMap((Q,k)=>k===H?[]:[ds(Q,G)]), unexpected=dd.filter(x=>known.every(y=>!meets(x,y)));
   if(dd.some(x=>x[0]>S)||packed(unexpected)>8-known.length||pairStub(p,sg,G,Z))continue;
   const model=regularModel(p,sg,i,j,kind,sig);if(model&&model.reject)continue;
   ret.push([G,dd,model]);
  }
 }
 for(const i of ref){
  const N=minus(M[i],Y),n=A[lookup(i,H)];
  for(const j of ids)if(cut(N,n,div(add(K(1),sub(n,A[j])),K(2)),i,-1,j))return [[null,null]];
  for(const j of ref)if(j>i){
   const V=minus(M[j],M[i]),nn=A[lookup(i,j)],s=div(sub(A[lookup(j,H)],n),K(2)); 
   if(cut(V,nn,s,i,j,-1))return [[null,null]];
  }
 }
 return ret;
}
function paired(T,side,debug=false){const p=makeAnyShape(T,side);if(!p)return false;
 const {M,A,map,ids,known}=p,L=M[5],V=[0,1,2,3].map(i=>leaveOptions(p,i));
 for(const [i,j] of [[0,1],[0,2],[1,3]])if(V[i].length&&V[j].length){
  if(!V[i][0][0]||!V[j][0][0])return true;
  for(const [G,a,X] of V[i])for(const [Q,b,Y] of V[j]){
   const r=ds(G,Q);if(r[0]>S)continue;
   const u=a.concat(b,[r]),fresh=u.filter(a=>known.every(b=>!meets(a,b))).sort((x,y)=>x[1]<y[1]?-1:x[1]>y[1]?1:0),
    picks=[];let e=-1n;
   for(const z of fresh)if(z[0]>e){picks.push(z);e=z[1];}
   if(picks.length>8-known.length)continue;
   if(X&&Y){const [I,R]=p.jet;if(jetNovel(p,X.C.concat(Y.C,[I.dp(X.A,Y.A)]),X.D.concat(Y.D,[R.dp(X.B,Y.B)])))continue;}
   if(picks.length===8-known.length){const P=known.concat(picks);
    if(u.some(z=>P.every(p=>!meets(p,z))))continue;
    if(countSupport(M.concat([G,Q]),P,L)||classSupport(M.concat([G,Q]),P,L))continue;
   }
   if(debug)text({side,T:num(T),i,j,G:G.map(num),Q:Q.map(num),known:known.map(num),picks:picks.map(num)});
   return true;
  }
 }
 return false;
}
function phase6(side,lim,N=1000){
 const range=side?[ratI(30903,100000)[0],ratI(41142,100000)[1]]:[ratI(41145,100000)[0],ratI(49998,100000)[1]], todo=[[range,0]],left=[];let n=0,d=0;
 while(todo.length){
  const [T,k]=todo.pop();n++;d=Math.max(d,k);
  if(!paired(T,side))continue;
  if(k>=lim){if(left.push(T)>=N)break;continue;}
  const x=(T[0]+T[1])/2n;todo.push([[T[0],x],k+1],[[x,T[1]],k+1]);
 }return [n,d,left];
}
function makeAnyShape(T,side){
 if(side<2)return pairShape(T,side);
 if(side<4){
  const {F,old,theta,gamma}=trunk(T),k=add(ratI(1,2),T),w=sqrt(sub(K(1),sq(k)));
  let L;
  if(side===2)L=CM(gamma,cj(theta));
  else {const q=div(sub(old[1],K(1)),K(2)),z=sqrt(sub(K(1),sq(q)));
   L=[sub(mul(k,z),mul(w,q)),add(mul(k,q),mul(w,z))];}
  const M=F.concat([L]),A=old.concat(F.slice(1).map(Q=>ds(L,Q))),
    map=side===2?[0,1,2,3,4,0,6,1]:[0,1,2,3,4,0,6,6],ids=[0,1,2,3,4,6],known=ids.map(i=>A[i]);
  return {M,A,map,ids,known};
 }
 const p=pairShape(T,side-4);
 if(p){
  p.map=side===4?[0,1,2,3,2,1,6,6]:[0,1,2,3,4,0,1,2];
  p.ids=side===4?[0,1,2,3,6]:[0,1,2,3,4];p.known=p.ids.map(i=>p.A[i]);
 }
 return p;
}

function coverR(side,range,limit,cap=1000){
 const todo=[[range,0]],left=[];let n=0,d=0;
 while(todo.length){const [T,k]=todo.pop();n++;d=Math.max(d,k);if(!paired(T,side))continue;
 if(k===limit){if(left.push(T)>=cap)break;continue;}
 const a=(T[0]+T[1])/2n;todo.push([[T[0],a],k+1],[[a,T[1]],k+1]);}
 return [n,d,left];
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

function evalField(a){const W=sqrt(sub(K(1),sq(H0))),q=a[0];let r=K(0);
 for(let j=4;j>0;j--)r=add(mul(r,W),ratI(a[j],q));return r;
}
function mreg(T,exact){
 const {C:J,from:f,addJ:a,negJ:b,subJ:c,mulJ:m,divJ:d,rootJ:r}=makeJetOps(exact?"exact":"interval"),
  t=f(exact?FT:T);t[1]=J(1)[0];
 const q=x=>m(x,x), lift=(x,y)=>x.map((z,i)=>a(z,y[i])),diff=(x,y)=>x.map((z,i)=>c(z,y[i])),
  sc=(x,y)=>x.map(z=>m(z,y)), turn=(x,s)=>[m(b(x[1]),J(s)),m(x[0],J(s))],
  dt=(x,y)=>a(m(x[0],y[0]),m(x[1],y[1])), av=(x,y)=>c(m(x[0],y[1]),m(x[1],y[0])),
  dp=(x,y)=>{const z=diff(x,y);return dt(z,z);},
  cc=(x,y)=>[c(m(x[0],y[0]),m(x[1],y[1])),a(m(x[0],y[1]),m(x[1],y[0]))], cs=x=>[x[0],b(x[1])];
 const C=r(c(J(1),q(t)),FC),k=a(J(1,2),t),w=r(c(J(1),q(k)),FW), h=c(C,w),
 Dc=a(q(h),J(1,4)), B=c(J(1),m(J(2),t)), D0=m(J(4),q(t)),old=[D0,Dc,B,J(1)],
 F=[[J(0),J(0)],[C,t],[h,J(-1,2)],[h,J(1,2)],[C,b(t)]],
 L=cc([k,w],cs([C,t])),M=F.concat([L]), P=old.concat(F.slice(1).map(Q=>dp(L,Q))), th=[C,t];
 function params(H,i,j,kind){
  const Y=F[H], U=diff(F[i],Y),n=dt(U,U);
  if(kind>=0)return [U,n,d(a(J(1),c(n,P[kind])),J(2))];
  const V=diff(F[j],F[i]);
  return [V,dt(V,V),d(c(dp(F[j],Y),n),J(2))];
 }
 function cut(H,i,j,kind,sig,special,hint){
  const [N,n,z]=params(H,i,j,kind);
  if(special){const [u,v]=cc(th,cs(L));return lift(F[H],lift(sc(N,u),sc(turn(N,sig),v)));}
  const rt=r(d(c(J(1),d(q(z),n)),n),hint);
  return lift(F[H],lift(sc(N,d(z,n)),sc(turn(N,sig),rt)));
 }
 function ax(g){
  const H=hst[g],E=diff(F[sp0[g]],F[H]), A= g<2?Dc:B, s=r(d(A,J(4)),FT),z=r(c(J(1),q(s)),FC);
  return lift(F[H],cc(E,[z,m(s,J(sense[g]))]));
 }
 return {J,F,M,P,L,cut,params,ax,dp,dt,av,a,b,c,m,d,diff,sc,zero:J(0),one:J(1)};
}
function nearCmp(F,G,E,Q){
 const z=sub(F[0],G[0]);if(z[0]>0n)return 1;if(z[1]<0n)return -1;
 if(!FE(E[0],Q[0]))return 0;
 for(let j=1;j<=JORD;j++){
  const z=sub(F[j],G[j]);if(z[0]>0n)return 1;if(z[1]<0n)return -1;
  if(!FE(E[j],Q[j]))return 0;
 }return 0;
}
function regularModel(p,sg,i,j,kind,sig){
 if(p.key!==1||p.known.length!==6||p.T[1]>ratI(30903,100000)[1])return null;
 if(!p.jet)p.jet=[mreg(p.T,false),mreg(null,true)];
 const [I,R]=p.jet,H=hst[sg],spec=kind===4&&(i===sp0[sg]||i===sp1[sg]);
 const [N,n,q]=R.params(H,i,j,kind),X=[R.F[sp0[sg]],R.F[sp1[sg]],R.ax(sg)];
 let seed=null;
 if(!spec){
  for(const U of X){
   const B=R.diff(U,R.F[H]), cross=R.av(N,B)[0];
   if(!FE(R.dt(N,B)[0],q[0]))continue;
   const v=evalField(cross);if(sig>0?v[0]<=0n:v[1]>=0n)continue;
   seed=FM(FK(sig),FD(cross,n[0]));break;
  }
  if(!seed)return null;
 }
 let A,B;
 try{A=I.cut(H,i,j,kind,sig,spec,seed);B=R.cut(H,i,j,kind,sig,spec,seed);}catch(e){
  if(String(e).includes("interval radicand")||String(e).includes("zero division"))return null;throw e;}
 const ar=(V,M,sg)=>{
  const H=hst[sg],E=V.diff(V.F[sp0[sg]],V.F[H]),F=V.diff(V.F[sp1[sg]],V.F[H]),W=V.diff(M,V.F[H]),d=V.J(sense[sg]);
  return [V.m(V.av(E,W),d),V.m(V.av(W,F),d)];
 };
 const x=ar(I,A,sg),y=ar(R,B,sg), C=I.M.flatMap((Q,i)=>i===H?[]:[I.dp(A,Q)]),D=R.M.flatMap((Q,i)=>i===H?[]:[R.dp(B,Q)]);
 const model={A,B,C,D};
 if(x.some((z,i)=>nearCmp(z,I.zero,y[i],R.zero)<0)||
    C.some((z,i)=>nearCmp(z,I.one,D[i],R.one)>0)||jetNovel(p,C,D))return {reject:true};
 return model;
}
function jetNovel(p,X,Y){
 if(!p.jet)return false;
 const [I,R]=p.jet,A=p.ids.map(i=>I.P[i]),B=p.ids.map(i=>R.P[i]);
 const S=X.map((x,i)=>[x,Y[i]]).filter(([v,t])=>A.every((r,i)=>nearCmp(v,r,t,B[i])!==0));
 return S.some(([v,t],i)=>S.slice(i+1).some(([q,r],j)=>nearCmp(v,q,t,r)!==0&&
   S.slice(i+j+2).some(([e,f])=>nearCmp(v,e,t,f)!==0&&nearCmp(q,e,r,f)!==0)));
}

for(const i of [0,1]){
 const [n,d,L]=phase6(i,25,1);if(L.length)throw Error("compact residual "+i);
 console.log(JSON.stringify(["compact",i,n,d,L.length]));
 const [x,y,Z]=coverR(i,[ratI(41142,100000)[0],ratI(41145,100000)[1]],18,1);
 if(Z.length)throw Error("axial limit residual "+i);
 console.log(JSON.stringify(["axial limit",i,x,y,Z.length]));
}
const [n,d,L]=coverR(1,[H0[0],ratI(30903,100000)[1]],18,1);
if(L.length)throw Error("minus regular residual");
console.log(JSON.stringify(["minus regular",n,d,L.length]));
const roots=[[ratI(44737795,100000000)[0],ratI(44737800,100000000)[1]],[ratI(41262430,100000000)[0],ratI(41262435,100000000)[1]],[ratI(44330480,100000000)[0],ratI(44330485,100000000)[1]],div(sub(sqrt(K(17)),K(1)),K(8))];
for(const [i,R] of roots.entries()){
 const ok=paired(R,i+2);
 if(ok)throw Error("isolated geometry residual "+i);
 console.log(JSON.stringify(["isolated",i,ok]));
}

{

const qa=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;};
function fn(q,A){if(!q)throw Error("field zero division");if(q<0n){q=-q;A=A.map(x=>-x);}const g=A.reduce((a,b)=>qa(a,b),q);return [q/g,...A.map(x=>x/g)];}
const FK=(n,d=1)=>fn(BigInt(d),[BigInt(n),0n]), FN=x=>[x[0],-x[1],-x[2]],
 FA=(x,y)=>fn(x[0]*y[0],x.slice(1).map((z,i)=>z*y[0]+x[0]*y[i+1])),
 FS=(x,y)=>FA(x,FN(y)), FE=(x,y)=>x.every((z,i)=>z===y[i]), FZ=x=>FE(x,FK(0)),
 FM=(x,y)=>fn(4n*x[0]*y[0],[4n*x[1]*y[1]+3n*x[2]*y[2],4n*(x[1]*y[2]+x[2]*y[1])]),
 FI=y=>fn(4n*y[1]**2n-3n*y[2]**2n,[4n*y[0]*y[1],-4n*y[0]*y[2]]), FD=(x,y)=>FM(x,FI(y)),
 FC=[1n,0n,1n],FT=FK(1,2),FW=FK(0),rt3=FM(FK(2),FC);
const Fa=x=>(Number(x[1])+Number(x[2])*Math.sqrt(3)/2)/Number(x[0]);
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

function plusUpperJets(W,exact){
 const {C:J,from:f,addJ:a,negJ:b,subJ:c,mulJ:m,divJ:d,rootJ:r}=makeJetOps(exact?"exact":"interval"),
  w=f(exact?FW:W);w[1]=J(1)[0];
 const q=x=>m(x,x), lift=(x,y)=>x.map((z,i)=>a(z,y[i])),diff=(x,y)=>x.map((z,i)=>c(z,y[i])),
  scale=(x,y)=>x.map(z=>m(z,y)),
  dt=(x,y)=>a(m(x[0],y[0]),m(x[1],y[1])),
  dp=(x,y)=>{const v=diff(x,y);return dt(v,v);},
  cc=(x,y)=>[c(m(x[0],y[0]),m(x[1],y[1])),a(m(x[0],y[1]),m(x[1],y[0]))],
  cs=x=>[x[0],b(x[1])];
 const k=r(c(J(1),q(w)),FK(1)),t=c(k,J(1,2)), e=d(q(w),a(J(1),k)), R=d(w,a(J(1),k)),
  C=r(c(J(1),q(t)),FC), h=c(C,w), Dc=a(q(h),J(1,4)), B=m(J(2),e), D0=m(J(4),q(t)),
  F=[[J(0),J(0)],[C,t],[h,J(-1,2)],[h,J(1,2)],[C,b(t)]],
  beta=[k,w], th=[C,t], L=cc(th,cs(beta)), M=F.concat([L]), sm=cc(th,L),
  hmr=d(c(J(6),m(J(4),e)),a(J(1),k)), hm=m(q(w),hmr), nu=[c(J(1),d(hm,J(2))),m(w,r(m(hmr,c(J(1),d(hm,J(4)))),rt3))],
  γh=[r(c(J(1),d(Dc,J(4))),FC),r(d(Dc,J(4)),FT)], γ=cc(γh,γh),
  known=[D0,Dc,B,J(1),hm,dp(L,F[4])], opts=[];
 const ang=[[0,γh],[1,beta],[-1,cc(γ,cs(beta))],[2,nu],[-2,cc(γ,cs(nu))],[3,sm],[-3,cc(γ,cs(sm))]];
 for(const [i,z] of ang){
  const X=lift(F[1],cc(z,scale(F[1],J(-1)))), rad=M.flatMap((Y,k)=>k===1?[]:[dp(X,Y)]);
  opts.push({i,z,rad,other:cc(γ,cs(z))});
 }
 return {opts,known,M,nil:J(0),unit:J(1),w,R,e,h,p:r(d(a(J(1),k),J(2)),FK(1)),U:c(m(J(2),C),m(R,a(J(1),m(J(2),k)))),J0:m(J(4),m(k,R))};
}
function plusUpperShell(W){
 const x=plusUpperJets(W,false), y=plusUpperJets(null,true), out=[];
 if([x.known[2],x.known[4]].some(r=>times(r[0],4)[1]>=x.known[1][0][0]))throw Error("small-label cutoff");
 const gamHalf=times(sub(K(1),sqrt(sub(K(1),div(x.known[1][0],K(4))))),2);
 if(x.known[5][0][0]<=gamHalf[1]||x.R[0][1]>=ratI(1,5)[0])throw Error("large-angle or radial cutoff");
 const B=add(div(x.R[0],times(add(K(1),x.p[0]),2)),div(x.h[0],x.p[0]));
 if(B[1]>=sub(x.U[0],x.J0[0])[0])throw Error("axial minimum R not below D0");
 for(const [i,a] of x.opts.entries()){
  const b=y.opts[i], cmp=(f,g,e,k)=>nearCmp(f,g,e,k);
  if(cmp(a.z[1],x.nil,b.z[1],y.nil)<0||cmp(a.other[1],x.nil,b.other[1],y.nil)<0)continue;
  if(a.rad.some((r,k)=>cmp(r,x.unit,b.rad[k],y.unit)>0))continue;
  const S=a.rad.map((r,i)=>[r,b.rad[i],i]).filter(([v,t])=>x.known.every((a,k)=>cmp(v,a,t,y.known[k])!==0));
  if(S.some(([v,t],i)=>S.slice(i+1).some(([q,r],j)=>cmp(v,q,t,r)!==0&&S.slice(i+j+2).some(([e,f])=>cmp(v,e,t,f)!==0&&cmp(q,e,r,f)!==0))))continue;
  out.push([a.i,S.map(z=>z[2])]);
 }
 return out;
}

function nearCmp(F,G,E,Q){
 const z=sub(F[0],G[0]);if(z[0]>0n)return 1;if(z[1]<0n)return -1;
 if(!FE(E[0],Q[0]))return 0;
 for(let j=1;j<=JORD;j++){
  const z=sub(F[j],G[j]);if(z[0]>0n)return 1;if(z[1]<0n)return -1;
  if(!FE(E[j],Q[j]))return 0;
 }return 0;
}

const left=plusUpperShell([0n,ratI(1,150)[1]]);if(left.length)throw Error('upper plus residual');console.log(JSON.stringify(['upper plus angles left',left]));
}

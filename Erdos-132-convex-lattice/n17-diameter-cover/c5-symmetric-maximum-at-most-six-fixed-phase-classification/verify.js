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



function diffPair(T,i){
 const z=trunk(T), {F,old,theta,gamma}=z, k=add(ratI(1,2),T),w=sqrt(sub(K(1),sq(k)));
 let L;
 if(i<2)L=CM(gamma,cj(theta));
 else {const q=div(sub(old[1],K(1)),K(2)),u=sqrt(sub(K(1),sq(q)));
  L=[sub(mul(k,u),mul(w,q)),add(mul(k,q),mul(w,u))];}
 return sub(ds(L,F[i===0?3:2]),old[0]);
}
function numRoots(i){
 const D=[[ratI(31,100)[0],ratI(49999,100000)[1]],0], todo=[D],left=[];let n=0,d=0;
 while(todo.length){
  const [T,j]=todo.pop();n++;d=Math.max(d,j);const z=diffPair(T,i);
  if(!zero(z))continue;
  if(j===26){left.push(T);continue;}
  const a=(T[0]+T[1])/2n;todo.push([[T[0],a],j+1],[[a,T[1]],j+1]);
 }
 return [n,d,left];
}
const bb=[[44737795,44737800],[41262430,41262435]], specs=[[0,17,7,0],[1,203,26,4],[2,103,26,2]];
for(const [i,n,d,m] of specs){
 const [x,y,L]=numRoots(i);
 if(x!==n||y!==d||L.length!==m)throw Error("changed split ledger");
 if(i){
   const [a,b]=bb[i-1], A=ratI(a,100000000),B=ratI(b,100000000);
   if(diffPair(A,i)[0]<=0n||diffPair(B,i)[1]>=0n||L.some(T=>T[0]<=A[1]||T[1]>=B[0]))throw Error("isolating brackets failed");
 }
 console.log(JSON.stringify(["compact roots",i,x,y,L.length]));
}
function pplus(T){
 const {F}=trunk(T), C=F[1][0],k=add(ratI(1,2),T),w=sqrt(sub(K(1),sq(k)));
 return sub(sub(add(times(mul(sq(T),T),4),times(sq(T),6)),K(1)),times(mul(mul(C,T),w),4));
}
if(pplus(ratI(44330480,100000000))[1]>=0n||pplus(ratI(44330485,100000000))[0]<=0n)throw Error("paired plus bracket");
console.log(JSON.stringify(["paired plus root",44330480,44330485]));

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
const JORD=3;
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

function evalField(a){const q=a[0],w=sqrt(sub(K(1),sq(H0)));let R=K(0);
for(let i=4;i>0;i--)R=add(mul(R,w),ratI(a[i],q));return R;}
const fV=(x,y)=>x.map((a,i)=>FA(a,y[i])), fS=(x,y)=>x.map((a,i)=>FS(a,y[i])), fScale=(x,y)=>x.map(a=>FM(a,y)),
 fDot=(x,y)=>x.reduce((s,a,i)=>FA(s,FM(a,y[i])),FK(0)), fOrth=x=>[FN(x[1]),x[0]];
const fFs=[[FK(0),FK(0)],[FC,FT],[FS(FC,FW),FK(-1,2)],[FS(FC,FW),FK(1,2)],[FC,FN(FT)]];
const regularRows=[2,3,5], Jpairs=[[2,4],[2,7],[1,7],[6,7],[1,6],[0,6],[1,5],[0,5]];
function getHint(row){
 const c0=FM(FK(4),FM(FT,FT)), N=[fFs[4],fS(fFs[3],fFs[4]),fFs[3]][regularRows.indexOf(row)],
 n=fDot(N,N), r=row===3?FD(FS(c0,FK(1)),FK(2)):FD(FA(FK(1),FS(n,c0)),FK(2)),
 z=FD(r,n), B=fS(fFs[1],fScale(N,z)), rt=FD(fDot(B,fOrth(N)),n), s=evalField(rt);
 if(zero(s))throw Error("chart radical sign not certified");return [s[0]>0n?1:-1,s[0]>0n?rt:FN(rt)];
}
function fullJet(row,T,exact){
 const {C:J,from:f,addJ:a,negJ:b,subJ:c,mulJ:m,divJ:d,rootJ:r}=makeJetOps(exact?"exact":"interval"),
 constT=exact?FT:T,t=f(constT);t[1]=J(1)[0];
 const q=x=>m(x,x),
  lift=(x,y)=>x.map((z,i)=>a(z,y[i])),diff=(x,y)=>x.map((z,i)=>c(z,y[i])),
  scale=(x,y)=>x.map(z=>m(z,y)), nw=x=>[b(x[1]),x[0]],
  dt=(x,y)=>a(m(x[0],y[0]),m(x[1],y[1])),
  dp=(x,y)=>{const z=diff(x,y);return dt(z,z);},
  cc=(x,y)=>[c(m(x[0],y[0]),m(x[1],y[1])),a(m(x[0],y[1]),m(x[1],y[0]))],
  cs=x=>[x[0],b(x[1])];
 const z=r(c(J(1),q(t)),FC), k=a(J(1,2),t), w=r(c(J(1),q(k)),FW), h=c(z,w),
  Dc=a(q(h),J(1,4)), B=c(J(1),m(J(2),t)), D0=m(J(4),q(t)), old=[D0,Dc,B,J(1)],
  F=[[J(0),J(0)],[z,t],[h,J(-1,2)],[h,J(1,2)],[z,b(t)]];
 const [sg,root0]=getHint(row);
 const N=row===2?F[4]:row===3?diff(F[3],F[4]):F[3], n=row===5?Dc:J(1),
  s=row===2?d(c(J(2),Dc),J(2)):row===3?d(c(Dc,J(1)),J(2)):d(a(J(1),c(Dc,D0)),J(2)),
  X=scale(N,d(s,n)),Y=scale(nw(N),m(J(sg),r(d(c(J(1),d(q(s),n)),n),root0))), L=lift(X,Y), Lother=diff(X,Y),
  P=old.concat(F.slice(1).map(Q=>dp(Q,L))), ids=P.map((_,j)=>j).filter(j=>j!==Jpairs[row][1]), M=F.concat([L]);
 if(exact&&!(FE(L[0][0],FC)&&FE(L[1][0],FT)))throw Error("wrong regular chart branch");
 const gapSq=i=>P[i], gammaHalf=[r(c(J(1),d(Dc,J(4))),FC),r(d(Dc,J(4)),FT)], betaHalf=[r(c(J(1),d(B,J(4))),FC),r(d(B,J(4)),FT)],
 gamma=cc(gammaHalf,gammaHalf),beta=[k,w];
 const hst=[1,4,2,3], st=[0,0,1,4], orient=[1,-1,1,-1], W0=[];
 function mkAng(i){
  if(i===2)return beta;
  if(i===4)return cc([z,t],cs(L));
  if(i===7)return cc([z,t],L);
  const u=c(J(1),d(P[i],J(2)));
  return [u,r(c(J(1),q(u)),FW)];
 }
 for(let j=0;j<4;j++){
  const half=j<2?gammaHalf:betaHalf, deficit=j<2?gamma:beta, qq=[[-1,half]];
  for(const i of ids)if(j<2?[2,4,6,7].includes(i):[4,7].includes(i)){
   const v=mkAng(i);qq.push([i,v],[-i,cc(deficit,cs(v))]);
  }
  const [host,start]=[F[hst[j]],F[st[j]]],E=diff(start,host), ll=hst[j];
  W0.push(qq.map(([i,p])=>{
   const W=lift(host,cc(E,[p[0],m(p[1],J(orient[j]))])),
   rad=M.flatMap((q,k)=>k===ll?[]:[dp(W,q)]), comp=cc(deficit,cs(p));
   return {i,p,comp, W,rad};
  }));
 }
 return {L,Lother,old,F,P,ids,M,W0,dp,unit:J(1),nil:J(0)};
}
function nearCmp(F,G,E,Q){
 const z=sub(F[0],G[0]);if(z[0]>0n)return 1;if(z[1]<0n)return -1;
 if(!FE(E[0],Q[0]))return 0;
 for(let j=1;j<=JORD;j++){
  const z=sub(F[j],G[j]);if(z[0]>0n)return 1;if(z[1]<0n)return -1;
  if(!FE(E[j],Q[j]))return 0;
 }return 0;
}
function shell(row,T){
 const a=fullJet(row,T,false), b=fullJet(row,null,true),
  cmp=(x,y,r,s)=>nearCmp(x,y,r,s),
  ok=(u,v)=>cmp(u.p[1],a.nil,v.p[1],b.nil)!==-1&&cmp(u.comp[1],a.nil,v.comp[1],b.nil)!==-1&&
             u.rad.every((r,i)=>cmp(r,a.unit,v.rad[i],b.unit)!==1),
  t=a.F[1][1][0], z=a.Lother.map(x=>x[0]);
 if(z[0][1]>0n&&z[1][1]>0n&&z[1][0]<t[1])throw Error("other chart may survive");
 const opts=a.W0.map((S,i)=>S.map((u,j)=>[u,b.W0[i][j]]).filter(([u,v])=>ok(u,v)));
 const known=a.ids.map(i=>[a.P[i],b.P[i]]);
 function clas(xs,ys){
  const extra=xs.map((x,i)=>[x,ys[i]]).filter(([x,y])=>known.every(([n,r])=>cmp(x,n,y,r)!==0));
  return [extra.some(([x,y],i)=>extra.slice(i+1).some(([n,r])=>cmp(x,n,y,r)!==0)),extra];
 }
 const ret=[];
 for(const [i,j] of [[0,1],[0,2],[1,3]])for(const [U,I] of opts[i])for(const [V,J] of opts[j]){
  const g=a.dp(U.W,V.W),e=b.dp(I.W,J.W);if(cmp(g,a.unit,e,b.unit)===1)continue;
  const [out,ex]=clas(U.rad.concat(V.rad,[g]),I.rad.concat(J.rad,[e]));if(out)continue;
  ret.push([i,j,U.i,V.i,ex.length]);
 }
 return [ret,opts.map(a=>a.length)];
}

for(const [i,row,p,sgn] of [[0,2,6,-1],[1,2,5,1],[2,3,5,1]]){
 const a=fullJet(row,[H0[0],ratI(31,100)[1]],false),b=fullJet(row,null,true);
 if(nearCmp(a.P[p],a.old[0],b.P[p],b.old[0])!==sgn)throw Error("regular shell sign");
 console.log(JSON.stringify(["regular sign",i,sgn]));
 if(i){const [lo,hi]=bb[i-1],x=fullJet(row,[ratI(lo,100000000)[0],ratI(hi,100000000)[1]],false);
  if(sub(x.P[p][1],x.old[0][1])[1]>=0n)throw Error("root uniqueness derivative");
  console.log(JSON.stringify(["root strictly decreasing",i]));
 }
}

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

const Jpairs=[[2,4],[2,7],[1,7],[6,7],[1,6],[0,6],[1,5],[0,5]];
function upJet(row,W,exact){
 const {C:J,from:f,addJ:a,negJ:b,subJ:c,mulJ:m,divJ:d,rootJ:r}=makeJetOps(exact?"exact":"interval"),
  w=f(exact?FW:W);w[1]=J(1)[0];
 const q=x=>m(x,x), lift=(x,y)=>x.map((z,i)=>a(z,y[i])),diff=(x,y)=>x.map((z,i)=>c(z,y[i])),
  scale=(x,y)=>x.map(z=>m(z,y)), nw=x=>[b(x[1]),x[0]],
  dt=(x,y)=>a(m(x[0],y[0]),m(x[1],y[1])),
  dp=(x,y)=>{const z=diff(x,y);return dt(z,z);},
  cc=(x,y)=>[c(m(x[0],y[0]),m(x[1],y[1])),a(m(x[0],y[1]),m(x[1],y[0]))],
  cs=x=>[x[0],b(x[1])];
 const k=r(c(J(1),q(w)),FK(1)),t=c(k,J(1,2)), W1=d(w,a(J(1),k)), z=r(c(J(1),q(t)),FC), h=c(z,w),
  Dc=a(q(h),J(1,4)), B=m(J(2),m(w,W1)), D0=m(J(4),q(t)), old=[D0,Dc,B,J(1)],
  F=[[J(0),J(0)],[z,t],[h,J(-1,2)],[h,J(1,2)],[z,b(t)]],
  half=[r(c(J(1),d(Dc,J(4))),FC),r(d(Dc,J(4)),FT)], gamma=cc(half,half),
  pc=r(d(a(J(1),k),J(2)),FK(1)), bh=[pc,d(w,m(J(2),pc))], beta=[k,w], th=[z,t], th2=cc(th,th);
 let L,Lother;
 if(row===2){L=cc(gamma,cs(th));Lother=[J(-1),J(0)];}
 else {
  const N=row===3?diff(F[3],F[4]):F[2], n=row===3?J(1):Dc,
   s=row===3?d(c(Dc,J(1)),J(2)):d(a(J(1),c(Dc,D0)),J(2)),
   X=scale(N,d(s,n)),Y=scale(nw(N),m(J(row===3?-1:1),r(d(c(J(1),d(q(s),n)),n),row===3?FK(1):FC)));
  L=lift(X,Y);Lother=diff(X,Y);
 }
 const P=old.concat(F.slice(1).map(Q=>dp(Q,L))), ids=P.map((_,j)=>j).filter(j=>j!==Jpairs[row][1]), M=F.concat([L]),
  U=c(m(J(2),z),m(W1,a(J(1),m(J(2),k)))),J0=m(J(4),m(k,W1)),
  u=cc(th,cs(L)),v=d(u[1],a(J(1),u[0]));
 function normHminus(){
  const uw=row===2?m(d(c(U,J0),J(2)),a(th2[1],d(m(th2[0],a(gamma[0],th2[0])),a(gamma[1],th2[1])))):
   d(d(m(J(2),m(k,w)),a(J(1),k)),c(gamma[1],m(v,c(J(1),gamma[0]))));
  const u0=lift([J(1),b(W1)],scale([c(t,m(z,v)),b(a(z,m(t,v)))],uw)),
    d2=dt(u0,u0);
  return m(w,r(m(d2,c(J(1),d(P[6],J(4)))),row===2?rt3:FK(1)));
 }
 function mkAng(i){
  if(i===2)return beta;
  if(i===4)return u;
  if(i===7)return cc(th,L);
  const co=c(J(1),d(P[i],J(2)));
  if(i===6&&row!==3)return [co,normHminus()];
  return [co,r(c(J(1),q(co)),FT)];
 }
 const hst=[1,4,2,3], st=[0,0,1,4], orient=[1,-1,1,-1], W0=[];
 for(let j=0;j<4;j++){
  const m1=j<2?half:bh, deficit=j<2?gamma:beta, qq=[[-1,m1]];
  for(const i of ids)if(j<2?(row===3?[2,4,5,6,7]:[2,4,6,7]).includes(i):[4,7].includes(i)){
   const x=mkAng(i);qq.push([i,x],[-i,cc(deficit,cs(x))]);
  }
  const [host,start]=[F[hst[j]],F[st[j]]],E=diff(start,host), ll=hst[j];
  W0.push(qq.map(([i,p])=>{
   const W=lift(host,cc(E,[p[0],m(p[1],J(orient[j]))])),
   rad=M.flatMap((q,k)=>k===ll?[]:[dp(W,q)]), comp=cc(deficit,cs(p));
   return {i,p,comp,W,rad};
  }));
 }
 return {L,Lother,old,F,P,ids,M,W0,dp,unit:J(1),nil:J(0)};
}
function nearCmp(F,G,E,Q){
 const z=sub(F[0],G[0]);if(z[0]>0n)return 1;if(z[1]<0n)return -1;
 if(!FE(E[0],Q[0]))return 0;
 for(let j=1;j<=JORD;j++){
  const z=sub(F[j],G[j]);if(z[0]>0n)return 1;if(z[1]<0n)return -1;
  if(!FE(E[j],Q[j]))return 0;
 }return 0;
}
function upShell(row,T){
 const a=upJet(row,T,false), b=upJet(row,null,true),
  cmp=(x,y,r,s)=>nearCmp(x,y,r,s),
  ok=(u,v)=>cmp(u.p[1],a.nil,v.p[1],b.nil)!==-1&&cmp(u.comp[1],a.nil,v.comp[1],b.nil)!==-1&&
             u.rad.every((r,i)=>cmp(r,a.unit,v.rad[i],b.unit)!==1),
  t=a.F[1][1][0], z=a.Lother.map(x=>x[0]);
 if(z[0][1]>0n&&z[1][1]>0n&&z[1][0]<t[1])throw Error("other chart may survive");
 if(row===2&&cmp(a.P[5],a.old[1],b.P[5],b.old[1])!==1)throw Error("uncovered H+ angle");
 const opts=a.W0.map((S,i)=>S.map((u,j)=>[u,b.W0[i][j]]).filter(([u,v])=>ok(u,v)));
 if(row===7){
  const t=a.F[1][1][0],k=add(ratI(1,2),t),W1=div(T,add(K(1),k)),C=a.F[1][0][0],
   U=sub(times(C,2),mul(W1,add(K(1),times(k,2)))),J0=times(mul(k,W1),4),
   [x,y]=a.L.map(a=>a[0]),scale=sub(sub(times(U,2),J0),times(add(x,mul(W1,y)),2));
  if(scale[0]>0n&&[2,4,6].every(i=>times(a.P[i][0],4)[1]<a.P[1][0][0]))opts[0]=[];
 }

 const known=a.ids.map(i=>[a.P[i],b.P[i]]);
 function clas(xs,ys){
  const extra=xs.map((x,i)=>[x,ys[i]]).filter(([x,y])=>known.every(([n,r])=>cmp(x,n,y,r)!==0));
  return [extra.some(([x,y],i)=>extra.slice(i+1).some(([n,r])=>cmp(x,n,y,r)!==0)),extra];
 }
 const ret=[];
 for(const [i,j] of [[0,1],[0,2],[1,3]])for(const [U,I] of opts[i])for(const [V,J] of opts[j]){
  const g=a.dp(U.W,V.W),e=b.dp(I.W,J.W);if(cmp(g,a.unit,e,b.unit)===1)continue;
  const [out,ex]=clas(U.rad.concat(V.rad,[g]),I.rad.concat(J.rad,[e]));if(out)continue;
  ret.push([i,j,U.i,V.i,ex.length]);
 }
 return [ret,opts.map(a=>a.length)];
}

for(const [i,row,p] of [[0,2,6],[1,2,5],[2,3,5]]){
 const a=upJet(row,[0n,ratI(1,200)[1]],false),b=upJet(row,null,true);
 if(nearCmp(a.P[p],a.old[0],b.P[p],b.old[0])!==-1)throw Error("upper shell sign");
 console.log(JSON.stringify(["upper sign",i,-1]));
}

}

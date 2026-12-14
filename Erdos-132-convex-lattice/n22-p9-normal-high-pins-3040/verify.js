// Batch 3040: original 22-site P9 no-cut normal high-pin cases.
// Standard Node: node verify.js omissions pins. Unresolved terminals cause failure.
"use strict";
const assert = require("node:assert/strict"), digest=require("node:crypto").createHash("sha256");
(function(){
const S=1<<23, I=(l,r=l)=>[l,r], fn=a=>a/S, one=I(S), zero=I(0);
const safe=x=>{assert(Number.isSafeInteger(x));return x;};
function fd(a,b){safe(a);safe(b);assert(b>0);let q=Math.floor(a/b);while((q+1)*b<=a)q++;while(q*b>a)q--;return safe(q);}
const cd=(a,b)=>-fd(-a,b);
const add=(a,b)=>I(a[0]+b[0],a[1]+b[1]),sub=(a,b)=>I(a[0]-b[1],a[1]-b[0]);
const km=(k,a)=>k>=0?I(k*a[0],k*a[1]):I(k*a[1],k*a[0]),kd=(a,k)=>I(fd(a[0],k),cd(a[1],k));
const down=(a,b)=>{safe(a);safe(b);const z=a*b;if(Number.isSafeInteger(z))return Math.floor(z/S);return safe(Number((BigInt(a)*BigInt(b))>>23n));};
const up=(a,b)=>-down(-a,b);
function mul(a,b){
 const [l,r]=a,[p,q]=b;
 if(l>=0){
   if(p>=0)return I(down(l,p),up(r,q));
   if(q<=0)return I(down(r,p),up(l,q));
   return I(down(r,p),up(r,q));
 }
 if(r<=0){
   if(p>=0)return I(down(l,q),up(r,p));
   if(q<=0)return I(down(r,q),up(l,p));
   return I(down(l,q),up(l,p));
 }
 if(p>=0)return I(down(l,q),up(r,q));
 if(q<=0)return I(down(r,p),up(l,p));
 return I(Math.min(down(l,q),down(r,p)),Math.max(up(l,p),up(r,q)));
}
function sq(z){if(z[1]<=0)z=I(-z[1],-z[0]);if(z[0]<0)z=I(0,Math.max(z[1],-z[0]));return I(down(z[0],z[0]),up(z[1],z[1]));}
const bad=z=>z[0]>z[1],clip=(a,b)=>I(Math.max(a[0],b[0]),Math.min(a[1],b[1]));
function flrt(a){if(a<=0)return 0;const z=a*S;let t=Math.floor(Math.sqrt(z));if(Number.isSafeInteger(z)){while(t*t>z)t--;while((t+1)*(t+1)<=z)t++;}else{const zz=BigInt(a)*BigInt(S);while(BigInt(t)**2n>zz)t--;while(BigInt(t+1)**2n<=zz)t++;}return t;}
const rt=a=>a[1]<0?null:I(flrt(a[0]),flrt(a[1])+1);
function rat(a,b){if(b[0]<=0)throw "denominator";const inv=I(fd(S*S,b[1]),cd(S*S,b[0]));return mul(a,inv);}
function absv(a){return a[0]>=0?a:a[1]<=0?I(-a[1],-a[0]):I(0,Math.max(-a[0],a[1]));}
const vm=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))],va=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])],vs=(a,b)=>[sub(a[0],b[0]),sub(a[1],b[1])],vm0=(m,a)=>[mul(m,a[0]),mul(m,a[1])],vmk=(k,a)=>[km(k,a[0]),km(k,a[1])],vsq=(a)=>add(sq(a[0]),sq(a[1]));
const T=7,R0=9,cli=process.argv.slice(2).join(":");
const expected={"0:3":230,"0:4":61,"0:5":11,"1:3":363,"1:4":49,"2:3":155};
assert(process.argv.length===4&&Object.hasOwn(expected,cli));const [U,PIN]=cli.split(":").map(Number);
const limits={6:[1143,162,5],7:[1115,131,5],8:[1092,105,4]}[T];assert(limits);
const LO=fd(10673*S,10000),HI=cd(limits[0]*S,1000);
const SBIT=1<<T,MBIT=1<<(T-1),LM=3*MBIT;

const ASLO=fd(32*S,1000), AHI=cd(524*S,1000);
const QLO=fd(S,13),QHI=cd(limits[1]*S,1000);
const sum=ls=>ls.reduce(add,zero);
const sineCache=new Map(),asinCache=new Map(),phiCache=new Map();
function put(M,k,x){if(M.size>=160000)M.clear();M.set(k,x);return x;}
function sinAt(a){
 if(sineCache.has(a))return sineCache.get(a);
 const x=I(a), xx=sq(x);let y=x,t=x;
 for(let i=1;i<=5;i++){t=kd(mul(t,xx),(2*i)*(2*i+1));y=i%2?sub(y,t):add(y,t);}
 return put(sineCache,a,[y[0],y[1]+1]);
}
const si=z=>[sinAt(z[0])[0],sinAt(z[1])[1]];
function asinAt(a){
 if(asinCache.has(a))return asinCache.get(a);
 if(a<=0)return [0,0];
 if(a>=sinAt(AHI)[1])return [AHI,AHI];
 const c=Math.ceil(Math.asin(a/S)*S); // guess only; both endpoints verified below
 let l=Math.min(AHI,c-1),h=Math.min(AHI,c+1);
 while(l>0&&sinAt(l)[1]>a)l--;
 while(h<AHI&&sinAt(h)[0]<a)h++;
 return put(asinCache,a,[l,h]);
}
function asi(z){return [asinAt(z[0])[0],asinAt(z[1])[1]];}
function phiPoint(D,a){
 const key=D*16777216+a;if(phiCache.has(key))return phiCache.get(key);
 const s=si(I(a)),p=sub(one,rat(one,sq(I(D))));
 if(s[0]<=0)return null;
 const k=rat(p,km(8,s)), B=sub(sub(one,sq(s)),km(2,mul(k,s))), dis=rt(sub(sq(B),km(4,sq(k))));
 if(!dis)return null;
 const den=add(B,dis);if(den[0]<=0)return null;
 const b=rt(rat(km(2,sq(k)),den));
 if(!b)return null;
 return put(phiCache,key,asi(b));
}
function mend(D,a){
 const lo=phiPoint(D[0],a[1]), hi=phiPoint(D[1],a[0]);
 return [lo?lo[0]:ASLO,hi?hi[1]:AHI];
}
const cs=z=>rt(sub(one,sq(si(z))));
const rr=z=>{const w=si(z);return [sub(one,km(2,sq(w))),km(2,mul(w,cs(z)))];};
function getQ(D,t){
 const s=si(t),h=rt(sub(one,mul(sq(D),sq(s))));
 if(!h)return I(1,0);
 return clip(sub(mul(D,cs(t)),h),[QLO,QHI]);
}
function scale(D,T){
 const cg=rat(one,D);
 // T=sum half-turns <= pi/2-gamma; sin(T) <= cos(gamma).
 // A physical half-turn sum is less than pi/2 and sin is increasing there.
 if(T[0]>cd(1571*S,1000))return false;
 return sinAt(T[0])[0]<=cg[1];
}

function payBoundary(IV,roles,ac,r0,imax,u,mhi,D,small){
 // The measured ordinary and seam supports are consecutive original retained hull sides.
 const poly=Array.from({length:r0},(_,i)=>i).sort((a,b)=>(a%2)-(b%2)||a-b),where=Array(r0);
 for(let k=0;k<r0;k++)where[poly[k]]=k;
 const p=Array.from({length:roles.length},(_,j)=>{
   const [a,b]=roles[j].sup.map(k=>where[k]);assert.equal((a+1)%r0===b||(b+1)%r0===a,true);
   return [(a+1)%r0===b?a:b,IV[ac+j]];
 }).sort((a,b)=>a[0]-b[0]);
 assert(new Set(p.map(x=>x[0])).size===p.length);
 if(p.length<2)return true; // at most one named cyclic endpoint: leave the whole cycle broad
 const cost=p.map((x,i)=>Math.max(0,cd(flrt(vsq(vs(x[1],p[(i+1)%p.length][1]))[0]),mhi)-1)).sort((a,b)=>a-b);
 const normals=(D[1]+3*mhi)*1000<1732*S;
 for(let i=0;i<=imax;i++){
   const extra=22-ac-i-p.length;if(extra<0)continue;
   const G=normals?[0,3,6,10,15,19][i]:3*i+i*(i-1)/2;
   const badEdge=(small?0:ac)+u+G+(22-ac-i)-23;
   if(badEdge<0)continue;
   const need=Math.max(0,p.length-badEdge);
   if(cost.slice(0,need).reduce((a,b)=>a+b,0)<=extra)return true;
 }
 return false;
}

function solve(V,F){
 const {sel,marks,ordinary,group,imax,sibs}=F,Tidx=V.length-1;
 if(R0%2===0&&F.u===0&&marks===4*MBIT-1){
   // Both equal unit closing legs plus all actual switches force a regular (R0+1)-gon minus one site.
   const pi=I(fd(31415926*S,10000000),cd(31415927*S,10000000));
   const h=kd(pi,2*(R0+1)), c=sub(one,km(2,sq(si(h))));
   V[0]=clip(V[0],rat(one,sub(km(2,c),one)));if(bad(V[0]))return 1;
   for(let k=1;k<V.length;k++){V[k]=clip(V[k],h);if(bad(V[k]))return 1;}
 }
 const D=V[0];
 const D2=sq(D),p=sub(D2,one), cap=asi(rat(one,km(2,D)))[1];
 const pad=[ASLO,Math.min(cap,AHI)];
 let q,ret;
 const shrink=(k,w)=>{V[k]=clip(V[k],w);return !bad(V[k]);};
 if(!shrink(Tidx,pad))return 1;
 for(let k=1;k<Tidx;k++)if(!shrink(k,pad))return 1;
 for(let reps=0;reps<9;reps++){
   const widths0=V.reduce((p,z)=>p+z[1]-z[0],0);
   for(const comp of F.comps){
     if(comp.fixed){
       const T0=asi(rt(kd(sub(one,rat(one,D)),4)));
       for(const [k,e]of comp.pairs)if(!shrink(k,T0))return 1;
     }else{
       for(const [k,e]of comp.pairs)if(k!==comp.rep&&!shrink(comp.rep,e?mend(D,V[k]):V[k]))return 1;
       const root=V[comp.rep],flop=mend(D,root);
       for(const [k,e]of comp.pairs)if(!shrink(k,e?flop:root))return 1;
     }
   }
   for(const j of sel){
    const list=group[j];if(!shrink(Tidx,sum(list.map(k=>V[k]))))return 1;
    for(const k of list)if(!shrink(k,sub(V[Tidx],sum(list.filter(l=>l!==k).map(l=>V[l])))))return 1;
   }
   for(const list of group)for(const k of list)if(!shrink(k,I(ASLO,pad[1]-sum(list.filter(l=>l!==k).map(l=>V[l]))[0])))return 1;
   // Every original switch is a real subpath: even an unmarked one has H>=p.
   for(let j=0;j+1<group.length;j++){
     const a=group[j].at(-1),b=group[j+1][0];
     if(!shrink(a,I(mend(D,V[b])[0],pad[1]))||!shrink(b,I(mend(D,V[a])[0],pad[1])))return 1;
   }
   ret=group.map(l=>clip(sum(l.map(k=>V[k])),pad));
   if(ret.some(bad))return 1;
   const tau=asi(rt(kd(sub(one,rat(one,D)),4))),tau2=sq(tau);
   for(let j=0;j<ret.length;j++){
     let lo=ret[j][0];
     if(j)lo=Math.max(lo,rat(tau2,ret[j-1])[0]);
     if(j+1<ret.length)lo=Math.max(lo,rat(tau2,ret[j+1])[0]);
     const t=clip(ret[j],I(lo,pad[1]));if(bad(t))return 1;
     for(const k of group[j])if(!shrink(k,sub(t,sum(group[j].filter(l=>l!==k).map(l=>V[l])))))return 1;
   }
   if(ret.some(bad))return 1;
   if(!scale(D,sum(ret)))return 1;
   // Both original closing legs are actual unit: K is the dimensionless odd-row leg.
   if((marks&LM)===LM){
    let d4=[one,zero],K=[zero,zero];
    for(let k=0;k<ret.length-1;k++){d4=vm(d4,rr(ret[k]));K=va(K,vmk(k%2?1:-1,d4));}
    const X=R0%2?clip(add(one,K[0]),[sub(one,rat(one,D))[0],2*S]):clip(km(-1,K[0]),[0,S]);
    const Y=R0%2?clip(K[1],[0,S]):clip(km(-1,K[1]),[0,S]);
    if(bad(X)||bad(Y))return 1;
    const sumsq=add(sq(X),sq(Y));
    if(sumsq[0]>0){
      const W=[rat(sub(sq(X),sq(Y)),sumsq),rat(km(2,mul(X,Y)),sumsq)];
      const R=vm(W,[d4[0],km(-1,d4[1])]), Z=rt(kd(sub(one,R[0]),2));
      if(!Z)return 1;
      const G=group.at(-1), L=clip(ret.at(-1),asi(Z));
      if(bad(L))return 1;
      for(const k of G)if(!shrink(k,sub(L,sum(G.filter(j=>j!==k).map(j=>V[j])))))return 1;
    }
   }
   q=getQ(D,V[Tidx]);
   if(bad(q))return 1;
   // Count original mixed minima before reconstructing optional radial positions.
   // An unselected retained pivot with half-turn >= T cannot have such a contact.
   const u=V.length-R0,Ge=[0,3,6,10,15,19][imax],
         need=R0+1+imax-Ge-(2+u);
   const live=ret.map((a,k)=>sel.includes(k)||a[0]<V[Tidx][1]);
   if(need>live.filter(Boolean).length)return 1;
   if(need>0){
     const H=asi(rt(kd(sub(one,rat(one,D)),4)));
     if(V[Tidx][1]<H[0]){
       let off=0,on=-99;
       for(let j=0;j<ret.length;j++){
         let b=sel.includes(j)?-99:Math.max(off,on),c=live[j]?off+1:-99;
         off=b;on=c;
       }
       if(Math.max(off,on)<need)return 1;
     }
   }

   for(const j of sibs)if(!shrink(j,asi(rat(q,km(2,D)))))return 1;
   if(widths0===V.reduce((p,z)=>p+z[1]-z[0],0))break;
 }
 const q2=sq(q);

 let vec=[one,zero],P=[[zero,zero]],extra=[],dia=[-1],ordered=[],meta=Array.from({length:R0},(_,v)=>({a:v})),vAt=[];
 for(let i=0;i<T+1;i++){
   vAt.push(vec);
   P.push(va(P[i],vmk(i%2?-1:1,vm0(D,vec))));
   dia.push(i);ordered.push(i%2?[i+1,i]:[i,i+1]);
   if(i<T){
     let theta=zero;
     for(const k of group[i].slice(0,-1)){
       theta=add(theta,V[k]);
       const th=clip(theta,pad);if(bad(th))return 1;
       const ix=R0+extra.length;
       const norm=vmk(i%2?1:-1,vm0(D,rr(th)));
       extra.push([va(P[i+1],vm(vec,norm)),i+1,{a:i+1,k:i,norm}]);
       ordered.push(i%2?[i+1,ix]:[ix,i+1]);
     }
     vec=vm(vec,rr(ret[i]));
   }
 }
 const cg=rat(one,D), lim=sub(one,km(2,sq(cg)));
 if(vec[0][1]<lim[0]||vec[1][1]<0)return 1;
 for(const [X,j,info]of extra){P.push(X);dia.push(j);meta.push(info);}
 const active=P.length,h=mul(D,cs(V[Tidx])),roles=[];
 for(const s0 of sel){
   const s=s0+1,dir=vs(va(P[s-1],P[s+1]),vmk(2,P[s])),rate=rat(q,km(2,h));
   const broad=va(P[s],vm0(rate,dir));
   const norm=vmk(s0%2?1:-1,vm0(q,rr(kd(V[Tidx],2))));
   const tightY=va(P[s],vm(vAt[s0],norm));
   const y=[clip(broad[0],tightY[0]),clip(broad[1],tightY[1])];
   if(y.some(bad))return 2;
   P.push(y);dia.push(-1);meta.push({a:s,k:s0,norm});roles.push({X:y,sup:[s-1,s+1],pivot:s});
 }
 const bMin=ret.map((a,k)=>sel.includes(k)||a[0]>=V[Tidx][1]);
 const key=(i,j)=>Math.min(i,j)+":"+Math.max(i,j);
 const matrices=Array.from({length:T+1},()=>[]),distMemo=new Map();
 const rots=ret.map(rr);
 // Rotate the common initial diameter ray to angle zero, then add only the
 // displacements that remain in the difference. No subtraction of common prefix.
 for(let a=0;a<T+1;a++){
   matrices[a][a]=[one,zero];
   for(let b=a+1;b<T+1;b++)matrices[a][b]=vm(matrices[a][b-1],rots[b-1]);
 }
 function fastdist(i,j){
   const ky=key(i,j);if(distMemo.has(ky))return distMemo.get(ky);
   const A=meta[i],B=meta[j],c=Math.min(A.a,B.a,A.k??T+1,B.k??T+1);
   let dif=[zero,zero];
   for(let k=Math.min(A.a,B.a);k<Math.max(A.a,B.a);k++){
     const sgn=(A.a>B.a?1:-1)*(k%2?-1:1);
     dif=va(dif,vmk(sgn,vm0(D,matrices[c][k])));
   }
   if(A.norm)dif=va(dif,vm(matrices[c][A.k],A.norm));
   if(B.norm)dif=vs(dif,vm(matrices[c][B.k],B.norm));
   const got=clip(vsq(dif),vsq(vs(P[i],P[j])));
   distMemo.set(ky,got);return got;
 }
 const stars=[];
 for(let i=0;i+2<ordered.length;i++){
   const A=ordered[i],B=ordered[i+1],C=ordered[i+2];
   if(A[0]!==B[0]&&B[1]!==C[1])stars.push([A[0],C[1]]);
   if(A[1]!==B[1]&&B[0]!==C[0])stars.push([A[1],C[0]]);
 }
 assert.equal(stars.length,T-1);stars.push(R0%2?[0,R0-1]:[0,R0-2],R0%2?[1,R0-2]:[1,R0-1]);
 const known=new Set();
 for(let i=0;i<T+1;i++)if(marks&(1<<i)){
  const [a,b]=stars[i],S2=fastdist(a,b);
  if(bad(S2)||S2[0]>S||S2[1]<S)return 2;
  known.add(key(a,b));
 }
 assert.equal(known.size,stars.filter((_,i)=>marks&(1<<i)).length);
 const choices=[];
 for(const [i,j,b] of (R0%2?[[0,R0-2,1],[1,R0-1,2]]:[[0,R0-1,1],[1,R0-2,2]]))if(ordinary&b){
   const dir=vs(P[j],P[i]),sqz=clip(fastdist(i,j),[q2[0],S]);if(bad(sqz))return 2;
   const ny=rt(sub(rat(one,sqz),I(S/4)));if(!ny)return 2;
   const M=va(P[i],vm0(I(S/2),dir)),W=vm0(ny,[km(-1,dir[1]),dir[0]]);
   choices.push([{X:vs(M,W),sup:[i,j]}]);
 }
 const S0=choices[0]||[null],S1=choices[1]||[null];
 let why=2;
 for(const A of S0)for(const B of S1){
  const opt=[A,B].filter(Boolean),pts=P.concat(opt.map(a=>a.X)),rr=roles.concat(opt), lows=[q2];
  let good=payBoundary(pts,rr,active,R0,imax,F.u,q[1],D,false);
  for(let i=0;i<pts.length&&good;i++)for(let j=0;j<i;j++){
   if(i<active&&dia[i]===j)continue;
   if(i<active&&known.has(key(i,j)))continue;
   if(i>=active&&(rr[i-active].sup.includes(j)||rr[i-active].pivot===j))continue;
   const val=i<P.length?fastdist(i,j):vsq(vs(pts[i],pts[j]));
   if(bad(val)||val[0]>=S||val[1]<q2[0]){good=false;break;}
   lows.push(clip(val,[q2[0],S]));
  }
  if(!good)continue;
  lows.sort((a,b)=>a[1]-b[1]||b[0]-a[0]);let prev=-1;
  const chosen=[];for(const I of lows)if(I[0]>prev){chosen.push(I.slice());prev=I[1];}
  if(chosen.length>8){why=3;continue;}
  if(chosen.length===7){
   const gaps=[];
   for(let j=0;j<6;j++)if(chosen[j+1][0]>4*chosen[j][1])gaps.push(j);
   if(gaps.length>1){why=4;continue;}
   if(gaps.length===1){
     const j=gaps[0],cap=j===0?cd(37321*chosen[j][1],10000):4*chosen[j][1];
     const z=I(fd(chosen[j+1][0],4),Math.min(S,cap));if(bad(z)){why=4;continue;}
     chosen.splice(j+1,0,z);
   }
  }
  if(chosen.length===8&&!extension(chosen,lows,pts,sel.map(i=>i+1),q,q2,D,active,dia,imax,bMin)){why=4;continue;}
  // Seven disjoint observed lows leave one real low rank unlocated.
  // Its true insertion index in this ordered subset is one of the eight below.
  if(chosen.length===7&&chosen.reduce((s,z)=>s+z[1]-z[0],0)<q2[0]*3){
    let feasible=false;
    for(let i=0;i<8;i++){
      const a=i?chosen[i-1]:q2,b=i<7?chosen[i]:one;
      const base=I(Math.max(q2[0],a[0],fd(b[0],4)),Math.min(S,b[1],i?4*a[1]:q2[1]));
      if(bad(base))continue;
      const rank=chosen.map(x=>x.slice());rank.splice(i,0,base);
      if(extension(rank,lows,pts,sel.map(i=>i+1),q,q2,D,active,dia,imax,bMin)){feasible=true;break;}
    }
    if(!feasible){why=4;continue;}
  }
  return 0;
 }
 return why;
}
function extension(pal,lows,P,selected,q,q2,D,active,dia,imax,bMin,which=0){
 // Exactly eight distinct allow-list low positions, because chosen is disjoint.
 const maskHit=(x,L)=>x[1]>=L[0]&&L[1]>=x[0];
 for(let pass=0;pass<3;pass++)for(const x of lows){
  const id=[];for(let j=0;j<8;j++)if(maskHit(x,pal[j]))id.push(j);
  if(id.length===0)return false;if(id.length===1)pal[id[0]]=clip(pal[id[0]],x);
 }
 let m0=-1;for(let i=0;i<8;i++)if(maskHit(q2,pal[i])){if(m0!==-1){m0=-2;break;}m0=i;}
 if(m0===-1||m0>0)return false;
 pal[0]=clip(pal[0],q2);if(bad(pal[0]))return false;
 const rankSquared=pal.concat([one]), lens=rankSquared.map(rt);
 for(let i=1;i<9;i++){
  const a=rankSquared[i-1], b=rankSquared[i];
  const cap=Math.max(cd(37321*a[1],10000),4*a[1]-q2[0]);
  if(b[0]>cap)return false;
 }
 if(rankSquared[7][1]<=2*S-sq(D)[1])return false;
 if(lens[1][0]*1000>lens[0][1]*1932)return false;
 const idx=selected[which], U=P[idx],Y=P[active+which], dir=vs(Y,U),inv=rat(one,q),ex=vm0(inv,dir),ey=[km(-1,ex[1]),ex[0]];
 const N=22-P.length, optional=[];
 const maskOf=(I,cap=8)=>{let m=0;for(let t=0;t<=cap;t++)if(maskHit(I,rankSquared[t]))m|=1<<t;return m;};
 for(let i=1;i<9;i++)for(let j=0;j<i;j++){
   const R=lens[i],T=lens[j];
   if(R[0]-T[1]>q[1])continue;
   // In coordinates Y=0 and +e inward, the intersection of the two supporting
   // unit disks gives 2*h*W_e>=WY². Then WU²-WY²=q²+2*q*W_e.
   const H=rat(sub(sub(sq(D),one),q2),km(2,q));
   if(H[0]>0&&rankSquared[i][1]<add(q2,mul(add(one,rat(q,H)),rankSquared[j]))[0])continue;
   const a=rat(add(sub(rankSquared[i],rankSquared[j]),q2),km(2,q)), zz=sub(rankSquared[i],sq(a)), z=rt(zz);
   if(!z)continue;
   const base=va(U,vm0(a,ex)),offset=vm0(z,ey);
   for(const sig of [-1,1]){
    const W=va(base,vmk(sig,offset)), masks=[];let good=true;
    for(let k=0;k<P.length;k++){
     let mm;if(k===idx)mm=1<<i;else if(k===active+which)mm=1<<j;else mm=maskOf(vsq(vs(W,P[k])),k<R0?8:7);
     if(k>=1&&k<R0-1&&bMin[k-1])mm&=510;
     if(!mm){good=false;break;}masks.push(mm);
    }
    if(good){
      const forced=masks.slice(0,active).map((m,k)=>m===256?k:-1).filter(k=>k>=0);
      if(forced.length>1)continue;
      if(forced.length===1)for(let k=0;k<active;k++)if(k!==forced[0])masks[k]&=255;
      const forcedMin=masks.slice(0,active).map((m,k)=>m===1?k:-1).filter(k=>k>=0);
      if(active===R0&&forcedMin.length>1)continue;
      if(active===R0&&forcedMin.length===1)for(let k=0;k<active;k++)if(k!==forcedMin[0])masks[k]&=510;
      const support=masks.slice(0,active).some(m=>m&256);
      optional.push({i,j,sig,W,masks,support});
    }
   }
 }
 if(optional.length<N)return false;
 let E=Array.from({length:optional.length},()=>new Uint16Array(optional.length));
 for(let i=0;i<optional.length;i++)for(let j=0;j<i;j++)E[i][j]=E[j][i]=maskOf(vsq(vs(optional[i].W,optional[j].W)),7);
 let alive=optional.map((_,i)=>i);
 // Degree core of the compatible optional positions.
 for(;;){
   const nw=alive.filter(i=>alive.reduce((s,j)=>s+(E[i][j]!==0),0)>=N-1);
   if(nw.length<N)return false;
   if(nw.length===alive.length)break;
   alive=nw;
 }

 const u=active-R0, pg=[0,3,6,10,15,19][imax],
       allowMiss=Math.max(1,u-imax+pg-1);
 {
   let n=0;
   for(let k=0;k<active;k++)if(P.slice(active).some(Y=>maskHit(vsq(vs(Y,P[k])),q2))||alive.some(i=>(optional[i].masks[k]&1)!==0))n++;
   if(n<R0+1+imax-pg)return false;
 }
 const cc=[], d=i=>alive.reduce((s,j)=>s+(E[i][j]!==0),0);alive.sort((i,j)=>d(j)-d(i));
 for(const i of alive){let k=0;while(k<cc.length&&cc[k].some(j=>E[i][j]!==0))k++;if(k===cc.length)cc.push([]);cc[k].push(i);}
 if(cc.length<N)return false;
 if(active===R0){
   const known=Array.from({length:active},(_,k)=>P.slice(active).some(Y=>maskHit(vsq(vs(Y,P[k])),q2)));
   const pairs=cc.map(g=>known.map((q,k)=>!q&&g.some(i=>(optional[i].masks[k]&1)!==0)));
   const taken=Array(active).fill(-1);let size=0;
   for(let j=0;j<cc.length;j++){
     const seen=new Set();function aug(a){for(let k=0;k<active;k++)if(pairs[a][k]&&!seen.has(k)){
       seen.add(k);if(taken[k]<0||aug(taken[k])){taken[k]=a;return true;}
     }return false;}
     if(aug(j))size++;
   }
   if(known.filter(Boolean).length+Math.min(N,size)<R0+1+imax-pg)return false;
 }
 if(cc.filter(cl=>cl.some(i=>optional[i].support)).length<N-imax)return false;
 if(allowMiss<=3){
   const b=P.length-active,M=optional.length,G=Array.from({length:M+b},(_,i)=>i);
   function root(x){while(G[x]!==x)x=G[x];return x;}
   const arc=(i,j)=>{const a=root(i),b=root(j);if(a!==b)G[a]=b;};
   for(let i=0;i<b;i++)for(let j=0;j<i;j++)
    if(maskHit(vsq(vs(P[active+i],P[active+j])),q2))arc(M+i,M+j);
   for(const i of alive){
    for(const j of alive)if(j<i&&(E[i][j]&1))arc(i,j);
    for(let j=0;j<b;j++)if(optional[i].masks[active+j]&1)arc(i,M+j);
   }
   const required=new Set(Array.from({length:b},(_,j)=>root(M+j)));
   if(required.size>allowMiss)return false;
   const free=new Map();let capacity=0;
   for(const g of cc){
    const rs=new Set(g.map(root));
    if([...rs].some(r=>required.has(r))){capacity++;continue;}
    for(const r of rs)free.set(r,(free.get(r)||0)+1);
   }
   const cs=[...free.values()].sort((a,b)=>b-a);
   for(let j=0;j<allowMiss-required.size&&j<cs.length;j++)capacity+=cs[j];
   if(capacity<N-imax)return false;
 }
 if(N>=3){
   let fuel=220;
   function can(v,k){
     if(v.length<k)return false;
     if(k<=1||--fuel<0)return true;
     for(let j=0;j+k<=v.length;j++)if(can(v.slice(j+1).filter(w=>E[v[j]][w]),k-1))return true;
     return false;
   }
   if(!can(alive,N))return false;
 }
 {
  const fixed=Array(9).fill(0), grp=Array(optional.length), colorMask=Array(optional.length);
  for(let k=0;k<cc.length;k++)for(const i of cc[k])grp[i]=k;
  for(let i=0;i<P.length;i++)for(let j=0;j<i;j++){
   if(dia[i]===j)continue;
   const m=maskOf(vsq(vs(P[i],P[j])));
   for(let z=0;z<9;z++)if(m&(1<<z))fixed[z]++;
  }
  for(const i of alive){const row=new Uint16Array(cc.length);for(const j of alive)row[grp[j]]|=E[i][j];colorMask[i]=row;}
  for(let z=0;z<9;z++){
   const bit=1<<z,best=Array(cc.length).fill(0);
   for(const i of alive){
    const raw=optional[i].masks.filter(x=>(x&bit)!==0).length,a=z===8?Math.min(1,raw):raw;
    let b=0;for(let m of colorMask[i])if(m&bit)b++;
    best[grp[i]]=Math.max(best[grp[i]],2*a+Math.min(N-1,b));
   }
   best.sort((a,b)=>b-a);
   if(fixed[z]+fd(best.slice(0,N).reduce((a,b)=>a+b,0),2)<23)return false;
  }
 }
 return which+1>=Math.min(3,selected.length)||extension(pal,lows,P,selected,q,q2,D,active,dia,imax,bMin,which+1);
}


const cap=800000;
let rows=[];const pc=n=>{let k=0;for(;n;n&=n-1)k++;return k;};
const rL=m=>{let x=0;for(let i=0;i<T-1;i++)if(m&(1<<i))x|=1<<(T-2-i);return x;};
function tuples(n,k,p=[],cb){if(k===0){if(n===0)cb(p);return;}for(let a=1;a<=n-k+1;a++)tuples(n-a,k-1,p.concat(a),cb);}
for(let u=U;u===U;u++)tuples(T+u,T,[],sz=>{
 const group=[];let v=1;for(const m of sz)group.push(Array.from({length:m},()=>v++));
 for(let bitS=1;bitS<4*SBIT;bitS++){
   const J=pc(bitS);
   if(J<2+u||J>22-R0-u)continue;
   const sel=Array.from({length:T},(_,k)=>k).filter(k=>bitS&(1<<k)),ordinary=bitS>>T;
   if(sel.length===0)continue;
    if(sz[2]>1&&sel.filter(k=>k>=3).length>1||sz[4]>1&&sel.filter(k=>k<=3).length>1)continue;
   const streak=4;
   if(streak&&sel.some(k=>k+streak<=T&&Array.from({length:streak},(_,j)=>j+k).every(q=>sel.includes(q))))continue;
   for(let m=0;m<4*MBIT;m++){
    const permissible=Math.min(pc(bitS)+pc(m)-R0-1-u,22-R0-u-pc(bitS)); if(permissible<PIN)continue; const imax=PIN;
    if(imax<0||u===0&&imax===0)continue;
    const edges=[],eligible=[];
    for(let k=0;k<T-1;k++)if(m&(1<<k))edges.push([group[k].at(-1),group[k+1][0]]);
    if(imax===0)for(let k=0;k<T;k++)for(let l=0;l<sz[k];l++){
     if((k===0||l>0)&&(k===T-1||l+1<sz[k]))eligible.push(group[k][l]);
    }
    for(const sibs of imax>0?[[]]:eligible.map(k=>[k])){
     const name=sz.join("")+":"+sel.map(t=>t+1).join("")+":"+ordinary+":"+m+":"+sibs.join(",");
     const rs=sibs.map(k=>T+1+u-k),vsel=sel.slice().reverse().map(t=>T-t).join(""),
           ro=R0%2?(ordinary&1)*2+(ordinary>>1):ordinary,
           rm=rL(m&(MBIT-1))|(R0%2?m&LM:((m&MBIT)<<1)|((m&(2*MBIT))>>1));
     const rn=sz.slice().reverse().join("")+":"+vsel+":"+ro+":"+rm+":"+rs.join(",");
     if(name>rn)continue;
     rows.push({sz,sel,marks:m,sibs,edges,group,name,n:v+1,ordinary,imax,u});
    }
   }
 }
});
for(const row of rows){
 const n=row.n,last=n-1,G=Array.from({length:n},()=>[]),col=Array(n).fill(-1),code=Array(n).fill(-1),comps=[];
 function link(a,b,e){G[a].push([b,e]);G[b].push([a,e]);}
 for(const [a,b]of row.edges)link(a,b,1);
 for(const j of row.sel)if(row.group[j].length===1)link(row.group[j][0],last,0);
 for(let i=1;i<n;i++)if(col[i]<0){
  let p=0,fixed=false,Q=[i];col[i]=0;code[i]=i;
  while(p<Q.length){const a=Q[p++];for(const [b,e]of G[a]){
   const z=col[a]^e;
   if(col[b]<0){col[b]=z;code[b]=i;Q.push(b);}else if(z!==col[b])fixed=true;
  }}
  comps.push({rep:i,fixed,pairs:Q.map(k=>[k,col[k]])});
 }
 row.comps=comps;
 const fixed=new Set(comps.filter(z=>z.fixed).map(z=>z.rep));
 for(let j=0;j<T-1;j++)if(!(row.marks&(1<<j))){
  const a=row.group[j].at(-1),b=row.group[j+1][0];
  if(code[a]===code[b]&&col[a]!==col[b]||fixed.has(code[a])&&fixed.has(code[b]))row.impossible=true;
 }
 assert(row.sibs.every(q=>G[q].length===0&&code[q]!==code[last]));
 row.sibKey=[...new Set(row.sibs.map(q=>code[q]+":"+col[q]))].sort().join(",");
 const free=new Set(comps.filter(x=>!x.fixed).map(x=>x.rep));free.add(0);
 const remaining=row.sel.filter(j=>row.group[j].length>1);
 for(;;){
  let hit=false;
  for(const j of remaining){
   const c=row.group[j].map(k=>code[k]);
   for(const key of c)if(key!==code[last]&&free.has(key)&&c.filter(z=>z===key).length===1&&remaining.every(l=>l===j||!row.group[l].some(k=>code[k]===key))){
    free.delete(key);remaining.splice(remaining.indexOf(j),1);hit=true;break;
   }
   if(hit)break;
  }
  if(!hit)break;
 }
 for(const j of row.sibs)if(code[j]!==code[last])free.delete(code[j]);
 row.free=free;
}
const seen=new Set();rows=rows.filter(r=>{
 if(r.impossible)return false;const k=r.name.split(":").slice(0,4).join(":")+"|"+r.sibKey;
 if(seen.has(k))return false;seen.add(k);return true;
});
assert.equal(rows.length,expected[cli]);
console.log("ordered names SHA-256",require("node:crypto").createHash("sha256").update(rows.map(x=>x.name).join("\n")+"\n").digest("hex"));
console.log("rows",rows.length,rows.reduce((m,r)=>(m[r.u]=(m[r.u]||0)+1,m),{}),"degrees",rows.reduce((a,r)=>(a[r.free.size]=(a[r.free.size]||0)+1,a),{}));
let all=[0,0,0,0]; const digest=require("node:crypto").createHash("sha256");
for(const [i,row]of rows.entries()){
 let stats=[0,0,0,0,0],deep=0,blocked=0,examples=[],vis=0;
 function rec(V,dep){
  vis++;deep=Math.max(deep,dep);
  const r=solve(V,row);stats[r]++;
  if(r)return;
  const widths=V.map((a,i)=>!row.free.has(i)?0:(a[1]-a[0])*(i===0?2:1));
  const k=widths.indexOf(Math.max(...widths));
  if(dep>=94||vis>=cap||widths[k]<=1){if(examples.length<2)examples.push(V.map(x=>x.map(fn)));blocked++;return;}
  const [l,h]=V[k],m=fd(l+h,2),L=V.slice(),R=V.slice();L[k]=I(l,m);R[k]=I(m,h);rec(L,dep+1);rec(R,dep+1);
 }
 rec([I(LO,HI),...Array.from({length:row.n-1},()=>I(ASLO,AHI))],0);
 all[0]++;all[1]+=vis;all[2]=Math.max(all[2],deep);all[3]+=blocked;
 const recLine=JSON.stringify([i,row.name,vis,deep,blocked,stats]);digest.update(recLine+"\n");
 if(blocked)console.log(recLine);if(blocked)console.log(JSON.stringify(examples));
}
console.log('total rows, boxes, depth, blocked',all); if(all[3])process.exitCode=1;
console.log('ordered full-chart SHA-256',digest.digest('hex'));
})();

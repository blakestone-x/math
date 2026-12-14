// Author-stage remaining four-selector closing-leg motifs local rank census. No unmeasured sites.
"use strict"; const assert=require("node:assert/strict");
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
assert.equal(process.argv.length,2,"no checker arguments");
const T=6,R0=8,u=3,cap=800000,pinUpper=[0,3,6];
const LO=fd(10673*S,10000),HI=cd(1143*S,1000);
const SBIT=1<<T,MBIT=1<<(T-1),LM=3*MBIT;

const ASLO=fd(32*S,1000), AHI=cd(524*S,1000);
const QLO=fd(S,13),QHI=cd(162*S,1000);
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


const distClip=(v,q2)=>clip(v,[q2[0],S]);
const win=I(LO,HI),aSeed=I(ASLO,AHI);
const key=(a,b)=>Math.min(a,b)+":"+Math.max(a,b);
function rank(L){
 L.sort((a,b)=>a[1]-b[1]||b[0]-a[0]);let r=-1,n=0;
 for(const z of L)if(z[0]>r){r=z[1];n++}
 return n;
}


const C0=[one,zero], cj=([x,y])=>[x,km(-1,y)];
function angleBranches(D,a,b,pad,q,dj,ij){
 const raw=Array.from({length:6},(_,i)=>i===ij?b:i===dj?zero:a);
 let V=C0,K=[zero,zero],L=[zero,zero];
 for(let k=0;k<6;k++){
  if(k<dj+1)K=va(K,vmk(k%2?-1:1,V));else L=va(L,vmk(k%2?-1:1,V));
  V=vm(V,rr(raw[k]));
 }
 const low=sq(rat(q,D))[0],k2=clip(vsq(K),I(low,Number.MAX_SAFE_INTEGER)),l2=clip(vsq(L),I(low,Number.MAX_SAFE_INTEGER));
 if(bad(k2)||bad(l2))return [];
 const R=rt(mul(k2,l2));
 if(R[0]<=0)throw Error("original prefix and suffix chord positive");
 const W=vm0(rat(one,R),cj(vm(cj(K),L)));
 const t=clip(rat(sub(sub(rat(one,sq(D)),k2),l2),km(2,R)),[-S,S]);
 if(bad(t))return [];
 const s=rt(sub(one,sq(t))),ans=[];
 for(const sig of [1,-1]){
   const Z=vm(W,[t,km(sig,s)]);
   if(Z[1][1]<0)continue;
   const z=clip(kd(sub(one,Z[0]),2),[0,S]);if(bad(z))continue;
   const c=clip(asi(rt(z)),pad);if(!bad(c))ans.push(c);
 }
 return ans;
}
function rankCell(D,a,A,q,q2,chosen){
 const R=A.map(rr),angles=[[one,zero]],P=[[zero,zero]],meta=[];
 for(let j=0;j<8;j++)meta.push({a:j});
 for(let j=0;j<7;j++){
  P.push(va(P[j],vmk(j%2?-1:1,vm0(D,angles[j]))));
  if(j<6)angles.push(vm(angles[j],R[j]));
 }
 const d2=sq(D);
 const qinc=vm0(q,rr(kd(a,2)));
 for(const k of chosen){
  const norm=vmk(k%2?-1:1,qinc),tight=va(P[k],vm(angles[k-1],norm));
  const vec=vs(va(P[k-1],P[k+1]),vmk(2,P[k])),broad=va(P[k],vm0(rat(q,km(2,mul(D,cs(a)))),vec));
  const Y=[clip(tight[0],broad[0]),clip(tight[1],broad[1])];if(Y.some(bad))return 1;
  P.push(Y);meta.push({a:k,k:k-1,norm});
 }
 const frames=Array.from({length:7},(_,j)=>{const p=[];p[j]=[one,zero];for(let k=j+1;k<7;k++)p[k]=vm(p[k-1],R[k-1]);return p;});
 const known=new Set();
 for(let i=0;i<7;i++)known.add(key(i,i+1));
 for(const [j,k] of chosen.entries()){
  known.add(key(k-1,8+j));known.add(key(k+1,8+j));known.add(key(k,8+j));
 }
 const pool=[q2,one,d2];
 for(let i=0;i<P.length;i++)for(let j=0;j<i;j++){
  if(known.has(key(i,j)))continue;
  const A=meta[i],B=meta[j],c=Math.min(A.a,B.a,A.k??7,B.k??7);
  let dif=[zero,zero];
  for(let k=Math.min(A.a,B.a);k<Math.max(A.a,B.a);k++){
    const sgn=(A.a>B.a?1:-1)*(k%2?-1:1);
    dif=va(dif,vmk(sgn,vm0(D,frames[c][k])));
  }
  if(A.norm)dif=va(dif,vm(frames[c][A.k],A.norm));
  if(B.norm)dif=vs(dif,vm(frames[c][B.k],B.norm));
  let d=distClip(clip(vsq(dif),vsq(vs(P[i],P[j]))),q2);
  if(j===0&&i===6)d=clip(d,one);
  if(bad(d))return 1;
  pool.push(d);
 }
 if(rank(pool)>=11)return 2;
 return 0;
}

function scout(chosen){
 const jj=[0,1,2,3,4,5].filter(j=>!chosen.includes(j+1)),dj=jj[0],ij=jj[1];
 assert(dj>=0&&dj<5);
 function possible(B){
  const D=B[0],pad=I(ASLO,asi(rat(one,km(2,D)))[1]);
  let a=clip(B[1],pad),b=clip(B[2],pad);
  if(bad(a)||bad(b))return 1;
  const h=asi(rt(kd(sub(one,rat(one,D)),4)));
  a=clip(a,I(h[0],pad[1]));if(bad(a))return 1;
  if([ij-1,ij+1].some(j=>j>=0&&j<6&&chosen.includes(j+1))){
   b=clip(b,I(mend(D,a)[0],pad[1]));if(bad(b))return 1;
   a=clip(a,I(mend(D,b)[0],pad[1]));if(bad(a))return 1;
  }
  const q=getQ(D,a);if(bad(q))return 1;const q2=sq(q);
  let bads=1;
  for(let c of angleBranches(D,a,b,pad,q,dj,ij)){
   for(const j of [dj-1,dj+1])if(j>=0&&j<6){
    const near=j===ij?b:a;
    c=clip(c,I(mend(D,near)[0],pad[1]));
   }
   if(bad(c)||!scale(D,add(km(4,a),add(b,c))))continue;
   const A=Array.from({length:6},(_,i)=>i===dj?c:i===ij?b:a);
   const t=rankCell(D,a,A,q,q2,chosen);if(!t)return 0;bads=Math.max(bads,t);
  }
  return bads;
 }
 const start=[[LO,HI],aSeed,aSeed],stack=[[start,0]],stats=[0,0,0],open=[];
 let boxes=0,depth=0;
 while(stack.length){
  const [B,dep]=stack.pop();boxes++;depth=Math.max(depth,dep);
  if(boxes%20000===0)console.error("PROGRESS FOUR",chosen.join(""),boxes,depth,open.length,stack.length,stats);
  const tag=possible(B);stats[tag]++;if(tag)continue;
  const W=B.map((r,j)=>(r[1]-r[0])*(j===0?2:1)),j=W.indexOf(Math.max(...W));
  if(dep>=48||W[j]<=2){open.push({B,dep});if(open.length>=10)break;continue;}
  const [l,r]=B[j],mid=fd(l+r,2),L=B.slice(),R=B.slice();L[j]=[l,mid];R[j]=[mid,r];
  stack.push([R,dep+1],[L,dep+1]);
 }
 console.log(JSON.stringify({chosen,dj,ij,boxes,depth,stats,open:open.map(q=>({b:q.B.map(t=>t.map(fn)),dep:q.dep})),pending:stack.length}));
 if(open.length||stack.length)process.exitCode=1;
}
for(const S of [[1,2,4,6],[1,3,5,6],[1,3,4,6]])scout(S);

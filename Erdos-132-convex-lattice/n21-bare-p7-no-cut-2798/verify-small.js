// Bare retained P7 no-cut, small-minimum branch; exact nine chart slice.
// A nonzero open count is an unresolved chart, not an exclusion.
"use strict";
const assert = require("node:assert/strict");
(function(){
const S=1<<23, I=(l,r=l)=>[l,r], fn=a=>a/S, one=I(S), zero=I(0);
const safe=x=>{assert(Number.isSafeInteger(x));return x;};
function fd(a,b){safe(a);safe(b);assert(b>0);let q=Math.floor(a/b);while((q+1)*b<=a)q++;while(q*b>a)q--;return safe(q);}
const cd=(a,b)=>-fd(-a,b);
const add=(a,b)=>I(a[0]+b[0],a[1]+b[1]),sub=(a,b)=>I(a[0]-b[1],a[1]-b[0]);
const km=(k,a)=>k>=0?I(k*a[0],k*a[1]):I(k*a[1],k*a[0]),kd=(a,k)=>I(fd(a[0],k),cd(a[1],k));
const down=(a,b)=>{safe(a);safe(b);const z=a*b;if(Number.isSafeInteger(z))return Math.floor(z/S);return safe(Number((BigInt(a)*BigInt(b))>>23n));};
const up=(a,b)=>-down(-a,b);
function mul(a,b){const ls=[down(a[0],b[0]),down(a[0],b[1]),down(a[1],b[0]),down(a[1],b[1])];const us=[up(a[0],b[0]),up(a[0],b[1]),up(a[1],b[0]),up(a[1],b[1])];return I(Math.min(...ls),Math.max(...us));}
function sq(z){if(z[1]<=0)z=I(-z[1],-z[0]);if(z[0]<0)z=I(0,Math.max(z[1],-z[0]));return I(down(z[0],z[0]),up(z[1],z[1]));}
const bad=z=>z[0]>z[1],clip=(a,b)=>I(Math.max(a[0],b[0]),Math.min(a[1],b[1]));
function flrt(a){if(a<=0)return 0;const z=a*S;let t=Math.floor(Math.sqrt(z));if(Number.isSafeInteger(z)){while(t*t>z)t--;while((t+1)*(t+1)<=z)t++;}else{const zz=BigInt(a)*BigInt(S);while(BigInt(t)**2n>zz)t--;while(BigInt(t+1)**2n<=zz)t++;}return t;}
const rt=a=>a[1]<0?null:I(flrt(a[0]),flrt(a[1])+1);
function rat(a,b){if(b[0]<=0)throw "denominator";const inv=I(fd(S*S,b[1]),cd(S*S,b[0]));return mul(a,inv);}
function absv(a){return a[0]>=0?a:a[1]<=0?I(-a[1],-a[0]):I(0,Math.max(-a[0],a[1]));}
const vm=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))],va=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])],vs=(a,b)=>[sub(a[0],b[0]),sub(a[1],b[1])],vm0=(m,a)=>[mul(m,a[0]),mul(m,a[1])],vmk=(k,a)=>[km(k,a[0]),km(k,a[1])],vsq=(a)=>add(sq(a[0]),sq(a[1]));
const LO=fd(10673*S,10000),HI=cd(1194*S,1000);

const ASLO=fd(15*S,10000), AHI=cd(524*S,1000);
const QLO=fd(S,13),QHI=cd(219*S,1000);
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
const MIN=fd(S,256),MIN2=sq(I(MIN))[0],key=(i,j)=>Math.min(i,j)+":"+Math.max(i,j);
function solve(V,F){
 const {sel,marks,group,comps}=F,D=V[0],cap=asi(rat(one,km(2,D)))[1],pad=I(ASLO,cap),D2=sq(D),cg=rat(one,D);
 const shrink=(k,w)=>{V[k]=clip(V[k],w);return !bad(V[k]);};
 for(let k=1;k<V.length;k++)if(!shrink(k,pad))return 1;
 let ret=[];
 for(let reps=0;reps<7;reps++){
  let z0=V.reduce((a,x)=>a+x[1]-x[0],0);
  for(const C of comps){
    for(const [k,e] of C.P)if(k!==C.k&&!shrink(C.k,e?mend(D,V[k]):V[k]))return 1;
    let r=V[C.k],b=mend(D,r);
    for(const [k,e] of C.P)if(!shrink(k,e?b:r))return 1;
  }
  for(const G of group)for(const i of G)if(!shrink(i,I(ASLO,cap-sum(G.filter(j=>j!==i).map(j=>V[j]))[0])))return 1;
  ret=group.map(G=>clip(sum(G.map(k=>V[k])),pad));
  if(ret.some(bad)||!scale(D,sum(ret)))return 1;
  if(z0===V.reduce((a,x)=>a+x[1]-x[0],0))break;
 }
 let vec=[one,zero],P=[[zero,zero]],extras=[],cells=[],edges=[];
 for(let i=0;i<6;i++){
  P.push(va(P[i],vmk(i%2?-1:1,vm0(D,vec))));cells.push(i%2?[i+1,i]:[i,i+1]);
  if(i===5)break;
  let A=zero;
  for(const k of group[i].slice(0,-1)){
   A=add(A,V[k]);const h=clip(A,pad);if(bad(h))return 1;
   const v=7+extras.length;extras.push(va(P[i+1],vmk(i%2?1:-1,vm0(D,vm(vec,rr(h))))));cells.push(i%2?[i+1,v]:[v,i+1]);
  }
  vec=vm(vec,rr(ret[i]));
 }
 if(vec[0][1]<sub(one,km(2,sq(cg)))[0]||vec[1][1]<0)return 1;
 P=P.concat(extras);const W=P.length;
 const dia=new Set(cells.map(x=>key(...x))),units=new Set();
 for(let i=0;i<cells.length-2;i++){
  const [A,B,C]=cells.slice(i,i+3);
  if(A[0]!==B[0]&&B[1]!==C[1])edges.push([A[0],C[1]]);
  if(A[1]!==B[1]&&B[0]!==C[0])edges.push([A[1],C[0]]);
 }
 assert.equal(edges.length,4);edges.push([0,6],[1,5]);
 for(let i=0;i<6;i++)if(marks&(1<<i)){
  const [a,b]=edges[i],z=vsq(vs(P[a],P[b]));
  if(z[0]>S||z[1]<S)return 2;units.add(key(a,b));
 }
 const inside=[],choices=[];
 for(let i=0;i<5;i++)if(sel&(1<<i)){
  const q=getQ(D,ret[i]);if(bad(q))return 2;
  const p=i+1,V=vs(va(P[p-1],P[p+1]),vmk(2,P[p])),h=mul(D,cs(ret[i])),y=va(P[p],vm0(rat(q,km(2,h)),V));
  inside.push({y,sup:[p-1,p+1],pivot:p,q});
 }
 for(const [i,j,b] of [[0,5,32],[1,6,64]])if(sel&b){
  const V=vs(P[j],P[i]),z=clip(vsq(V),[MIN2,S]);if(bad(z))return 2;
  const ny=rt(sub(rat(one,z),I(S/4)));if(!ny)return 2;
  const M=va(P[i],vm0(I(S/2),V)),A=vm0(ny,[km(-1,V[1]),V[0]]);
  choices.push([{y:va(M,A),sup:[i,j]},{y:vs(M,A),sup:[i,j]}]);
 }
 const c0=choices[0]||[null],c1=choices[1]||[null];
 for(const a of c0)for(const b of c1){
  const R=inside.concat([a,b].filter(Boolean)),Q=P.concat(R.map(x=>x.y)),lows=inside.map(x=>sq(x.q));
  let good=true;
  for(let i=0;i<Q.length&&good;i++)for(let j=0;j<i;j++){
   if(i<W&&(dia.has(key(i,j))||units.has(key(i,j))))continue;
   if(i>=W&&(R[i-W].sup.includes(j)||R[i-W].pivot===j))continue;
   const z=vsq(vs(Q[i],Q[j]));if(z[0]>=S||z[1]<MIN2){good=false;break;}lows.push(clip(z,[MIN2,S]));
  }
  if(!good)continue;
  lows.sort((a,b)=>a[1]-b[1]||b[0]-a[0]);let p=-1,n=0;
  for(const z of lows)if(z[0]>p){n++;p=z[1];}
  if(n<=8)return 0;
 }
 return 3;
}
const pop=x=>{let p=0;for(;x;x&=x-1)p++;return p;},r4=m=>((m&1)<<3)|((m&2)<<1)|((m&4)>>1)|((m&8)>>3),r5=m=>((m&1)<<4)|((m&2)<<2)|(m&4)|((m&8)>>2)|((m&16)>>4);
const ACT=[];
for(const u of [0])for(let o=0;o<(u?5:1);o++){
 const lens=Array(5).fill(1);if(u)lens[o]++;
 let v=1;const group=lens.map(n=>Array.from({length:n},()=>v++));
 for(let sel=0;sel<128;sel++)for(let marks=0;marks<64;marks++)if(pop(sel)+pop(marks)>=12+u){
  const ns=r5(sel&31)|((sel&32)<<1)|((sel&64)>>1),nm=r4(marks&15)|(marks&48),name=[u,o,sel,marks].join(':'),rev=[u,u?4-o:0,ns,nm].join(':');if(name>rev)continue;
  const E=Array.from({length:v},()=>[]);for(let i=0;i<4;i++)if(marks&(1<<i)){
   let a=group[i].at(-1),b=group[i+1][0];E[a].push(b);E[b].push(a);
  }
  const seen=new Set(),comps=[];
  for(let k=1;k<v;k++)if(!seen.has(k)){
   const P=[[k,0]];seen.add(k);for(let p=0;p<P.length;p++)for(const y of E[P[p][0]])if(!seen.has(y)){seen.add(y);P.push([y,1-P[p][1]]);}
   comps.push({k,P});
  }
  ACT.push({group,sel,marks,comps,v,name});
 }
}
for(const [i,F] of ACT.entries()){
 let open=0,vis=0,depth=0,sta=[0,0,0,0],sample;
 function f(V,d){
  depth=Math.max(d,depth);vis++;const r=solve(V,F);sta[r]++;if(r)return;
  const w=V.map((a,k)=>(k===0?2:F.comps.some(z=>z.k===k)?1:0)*(a[1]-a[0])),k=w.indexOf(Math.max(...w));
  if(vis>=1500000||d>=90||w[k]<2){open++;sample=V.map(t=>t.map(fn));return;}
  const [a,b]=V[k],m=fd(a+b,2),U=V.slice(),W=V.slice();U[k]=I(a,m);W[k]=I(m,b);f(U,d+1);f(W,d+1);
 }
 f([I(LO,HI),...Array.from({length:F.v-1},()=>I(ASLO,AHI))],0);console.log({i,name:F.name,dims:F.comps.length+1,open,vis,depth,sta,sample});
}
})();

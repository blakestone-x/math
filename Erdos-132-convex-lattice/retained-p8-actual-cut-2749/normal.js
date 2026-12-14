// Exact ten-distance charts for original retained P8, actual cut, n=21.
// Full original-role normal replay, separate unequal-shift corner in small.js.
"use strict";
const assert = require("node:assert/strict");
const {createHash}=require("node:crypto");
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
const LO=fd(10673*S,10000),HI=cd(111*S,100),UP=S/2;

const ASLO=fd(32*S,1000), AHI=cd(524*S,1000);
const QLO=fd(S,13),QHI=cd(125*S,1000);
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
 const cg=rat(sub(I(3*S),sq(D)),km(2,D));
 // T=sum half-turns <= pi/2-gamma; sin(T) <= cos(gamma).
 // A physical half-turn sum is less than pi/2 and sin is increasing there.
 if(T[0]>cd(1571*S,1000))return false;
 return sinAt(T[0])[0]<=cg[1];
}
function solve(V,F){
 const {sz,sel,marks,sib,edges,group,ordinary,fullMin,imax,sibs}=F, D=V[0],Tidx=V.length-1;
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
   ret=group.map(l=>clip(sum(l.map(k=>V[k])),pad));
   if(ret.some(bad))return 1;
   if(!scale(D,sum(ret)))return 1;
   q=getQ(D,V[Tidx]);if(bad(q))return 1;
   for(const j of sibs)if(!shrink(j,asi(rat(q,km(2,D)))))return 1;
   if(widths0===V.reduce((p,z)=>p+z[1]-z[0],0))break;
 }
 const q2=sq(q);

 let vec=[one,zero],P=[[zero,zero]],extra=[],dia=[-1],ordered=[];
 for(let i=0;i<7;i++){
   P.push(va(P[i],vmk(i%2?-1:1,vm0(D,vec))));
   dia.push(i);ordered.push(i%2?[i+1,i]:[i,i+1]);
   if(i<6){
     let theta=zero;
     for(const k of group[i].slice(0,-1)){
       theta=add(theta,V[k]);
       const th=clip(theta,pad);if(bad(th))return 1;
       const ix=8+extra.length;
       extra.push([va(P[i+1],vmk(i%2?1:-1,vm0(D,vm(vec,rr(th))))),i+1]);
       ordered.push(i%2?[i+1,ix]:[ix,i+1]);
     }
     vec=vm(vec,rr(ret[i]));
   }
 }
 const cg=rat(sub(I(3*S),D2),km(2,D)), lim=sub(one,km(2,sq(cg)));
 if(vec[0][1]<lim[0]||vec[1][1]<0)return 1;
 for(const [X,j]of extra){P.push(X);dia.push(j);}
 const active=P.length,h=mul(D,cs(V[Tidx])),roles=[];
 for(const s0 of sel){
   const s=s0+1,dir=vs(va(P[s-1],P[s+1]),vmk(2,P[s])),rate=rat(q,km(2,h));
   const y=va(P[s],vm0(rate,dir));P.push(y);dia.push(-1);roles.push({X:y,sup:[s-1,s+1],pivot:s});
 }
 const key=(i,j)=>Math.min(i,j)+":"+Math.max(i,j);
 const stars=[];
 for(let i=0;i+2<ordered.length;i++){
   const A=ordered[i],B=ordered[i+1],C=ordered[i+2];
   if(A[0]!==B[0]&&B[1]!==C[1])stars.push([A[0],C[1]]);
   if(A[1]!==B[1]&&B[0]!==C[0])stars.push([A[1],C[0]]);
 }
 assert.equal(stars.length,5);
 const known=new Set();
 for(let i=0;i<5;i++)if(marks&(1<<i)){
  const [a,b]=stars[i],S2=vsq(vs(P[a],P[b]));
  if(S2[0]>S||S2[1]<S)return 2;
  known.add(key(a,b));
 }
 assert.equal(known.size,stars.filter((_,i)=>marks&(1<<i)).length);
 const choices=[];
 for(const [i,j,b] of [[0,5,1],[1,4,2]])if(ordinary&b){
   const dir=vs(P[j],P[i]),sqz=clip(vsq(dir),[q2[0],S]);if(bad(sqz))return 2;
   const ny=rt(sub(rat(one,sqz),I(S/4)));if(!ny)return 2;
   const M=va(P[i],vm0(I(S/2),dir)),W=vm0(ny,[km(-1,dir[1]),dir[0]]);
   choices.push([{X:va(M,W),sup:[i,j]},{X:vs(M,W),sup:[i,j]}]);
 }
 const S0=choices.length>0?choices[0]:[null],S1=choices.length>1?choices[1]:[null];
 let why=2;
 for(const A of S0)for(const B of S1){
  const opt=[A,B].filter(Boolean),pts=P.concat(opt.map(a=>a.X)),rr=roles.concat(opt), lows=[q2];
  let good=true;
  for(let i=0;i<pts.length&&good;i++)for(let j=0;j<i;j++){
   if(i<active&&dia[i]===j)continue;
   if(i<active&&known.has(key(i,j)))continue;
   if(i>=active&&(rr[i-active].sup.includes(j)||rr[i-active].pivot===j))continue;
   const val=vsq(vs(pts[i],pts[j]));
   if(val[0]>=S||val[1]<q2[0]){good=false;break;}
   lows.push(clip(val,[q2[0],S]));
  }
  if(!good)continue;
  lows.sort((a,b)=>a[1]-b[1]||b[0]-a[0]);let prev=-1;
  const chosen=[];for(const I of lows)if(I[0]>prev){chosen.push(I.slice());prev=I[1];}
  if(chosen.length>8){why=3;continue;}
  if(chosen.length===8&&!extension(chosen,lows,pts,sel.map(i=>i+1),q,q2,D,active,dia,fullMin,imax)){why=4;continue;}
  return 0;
 }
 return why;
}
function extension(pal,lows,P,selected,q,q2,D,active,dia,fullMin,imax){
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
 let v;
 for(let i=1;i<9;i++){
  const a=rankSquared[i-1], b=rankSquared[i];
  const cap=Math.max(cd(37321*a[1],10000),4*a[1]-q2[0]);
  if(b[0]>cap)return false;
 }
 if(rankSquared[7][1]<=2*S-sq(D)[1])return false;
 if(lens[1][0]*1000>lens[0][1]*1932)return false;
 const idx=selected[0], U=P[idx],Y=P[active], dir=vs(Y,U),inv=rat(one,q),ex=vm0(inv,dir),ey=[km(-1,ex[1]),ex[0]];
 const N=21-P.length, optional=[], unitBit=1<<8;
 const maskOf=(I,cap=8)=>{let m=0;for(let t=0;t<=cap;t++)if(maskHit(I,rankSquared[t]))m|=1<<t;return m;};
 for(let i=1;i<9;i++)for(let j=0;j<i;j++){
   const R=lens[i],T=lens[j];
   if(R[0]-T[1]>q[1])continue;
   const a=rat(add(sub(rankSquared[i],rankSquared[j]),q2),km(2,q)), zz=sub(rankSquared[i],sq(a)), z=rt(zz);
   if(!z)continue;
   const base=va(U,vm0(a,ex)),offset=vm0(z,ey);
   for(const sig of [-1,1]){
    const W=va(base,vmk(sig,offset)), masks=[];let good=true;
    for(let k=0;k<P.length;k++){
     let mm;if(k===idx)mm=1<<i;else if(k===active)mm=1<<j;else mm=maskOf(vsq(vs(W,P[k])),k<active?8:7);
     if(!mm){good=false;break;}masks.push(mm);
    }
    if(good)optional.push({i,j,sig,W,masks});
   }
 }
 if(optional.length<N)return false;
 let E=Array.from({length:optional.length},()=>new Uint16Array(optional.length));
 for(let i=0;i<optional.length;i++)for(let j=0;j<i;j++)E[i][j]=E[j][i]=maskOf(vsq(vs(optional[i].W,optional[j].W)),8);
 let alive=optional.map((_,i)=>i);
 // Degree core of the compatible optional positions.
 for(;;){
   const nw=alive.filter(i=>alive.reduce((s,j)=>s+(E[i][j]!==0),0)>=N-1);
   if(nw.length<N)return false;
   if(nw.length===alive.length)break;
   alive=nw;
 }
 if(!alive.some(i=>alive.some(j=>(E[i][j]&unitBit)!==0)))return false;
 {
  let n=0;
  for(let k=0;k<active;k++)if(P.slice(active).some(Y=>maskHit(vsq(vs(Y,P[k])),q2))||alive.some(i=>(optional[i].masks[k]&1)!==0))n++;
  if(fullMin&&n<active)return false;
  if(imax<=2&&n<active+2-(active-8)-2*imax)return false;
 }
 const cc=[], d=i=>alive.reduce((s,j)=>s+(E[i][j]!==0),0);alive.sort((i,j)=>d(j)-d(i));
 for(const i of alive){let k=0;while(k<cc.length&&cc[k].some(j=>E[i][j]!==0))k++;if(k===cc.length)cc.push([]);cc[k].push(i);}
 if(cc.length<N)return false;
 if(fullMin){
   const b=P.length-active,M=optional.length,G=Array.from({length:M+b},(_,i)=>i);
   function root(x){while(G[x]!==x)x=G[x];return x;}
   const arc=(i,j)=>{const a=root(i),b=root(j);if(a!==b)G[a]=b;};
   for(let i=0;i<b;i++)for(let j=0;j<i;j++){
    if(maskHit(vsq(vs(P[active+i],P[active+j])),q2))arc(M+i,M+j);
   }
   for(const i of alive){
    for(const j of alive)if(j<i&&(E[i][j]&1))arc(i,j);
    for(let j=0;j<b;j++)if(optional[i].masks[active+j]&1)arc(i,M+j);
   }
   const r=root(M);
   for(let j=1;j<b;j++)if(root(M+j)!==r)return false;
   const permitted=cc.filter(g=>g.some(i=>root(i)===r)).length;
   if(permitted<N-(active===8?1:0))return false;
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
    const a=optional[i].masks.filter(x=>(x&bit)!==0).length;
    let b=0;for(let m of colorMask[i])if(m&bit)b++;
    best[grp[i]]=Math.max(best[grp[i]],2*a+Math.min(N-1,b));
   }
   best.sort((a,b)=>b-a);
   if(fixed[z]+fd(best.slice(0,N).reduce((a,b)=>a+b,0),2)<22)return false;
  }
 }
 return true;
}


const cap=1000000;
assert(1572n**13n*BigInt(S)<1000n**13n*6227020800n);
const A0=asi(rat(one,I(6*S)));
assert(!bad(clip(A0,mend(I(9*S/8),A0))));
console.log("directed sine and marked involution controls pass");


let rows=[];const pc=n=>{let k=0;for(;n;n&=n-1)k++;return k;};
const remap=m=>((m&1)<<4)|((m&2)<<2)|(m&4)|((m&8)>>2)|((m&16)>>4);
function tuples(n,k,p=[],cb){
 if(k===0){if(n===0)cb(p);return;}
 for(let a=1;a<=n-k+1;a++)tuples(n-a,k-1,p.concat(a),cb);
}
function combos(R,k,start=0,p=[]){
 let A=[];if(!k)return [p];
 for(let i=start;i<=R.length-k;i++)A=A.concat(combos(R,k-1,i+1,p.concat(R[i])));return A;
}
for(let u=0;u<=5;u++)tuples(6+u,6,[],sz=>{
 const group=[];let v=1;for(const m of sz)group.push(Array.from({length:m},()=>v++));
 for(let bitS=1;bitS<64;bitS++){
   const sel=[0,1,2,3,4,5].filter(k=>bitS&(1<<k));
   for(let m=0;m<32;m++){
    const imax=pc(bitS)+pc(m)-6-u;
    if(imax<0||u<=1&&imax===0)continue;
    if(u===0&&bitS===63&&m===31)continue; // independently checked without q equality
    const edges=[],eligible=[];
    for(let k=0;k<5;k++)if(m&(1<<k))edges.push([group[k].at(-1),group[k+1][0]]);
    if(imax===0)for(let k=0;k<6;k++)for(let l=0;l<sz[k];l++){
     if((k===0||l>0)&&(k===5||l+1<sz[k]))eligible.push(group[k][l]);
    }
    for(const sibs of imax>0?[[]]:combos(eligible,u>=4?3:2)){
     const name=sz.join("")+":"+sel.map(t=>t+1).join("")+":"+m+":"+sibs.join(",");
     const rs=sibs.slice().reverse().map(k=>7+u-k),vsel=sel.slice().reverse().map(t=>6-t).join("");
     const rn=sz.slice().reverse().join("")+":"+vsel+":"+remap(m)+":"+rs.join(",");
     if(name>rn)continue;
     rows.push({sz,sel,marks:m,sib:-1,sibs,edges,group,name,n:v+1,ordinary:0,imax,fullMin:u===2&&imax===0||u===0&&imax===1});
    }
   }
 }
});
const cc=rows.reduce((m,a)=>(m[a.sz.reduce((p,q)=>p+q,0)-6]=(m[a.sz.reduce((p,q)=>p+q,0)-6]||0)+1,m),{});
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
 for(let j=0;j<5;j++)if(!(row.marks&(1<<j))){
  const a=row.group[j].at(-1),b=row.group[j+1][0];
  if(code[a]===code[b]&&col[a]!==col[b]||fixed.has(code[a])&&fixed.has(code[b]))row.impossible=true;
 }
 if(row.sibs.some(q=>code[q]===code[last]))row.impossible=true;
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
const seen=new Set();
rows=rows.filter(r=>{
 if(r.impossible)return false;
 const k=r.name.split(":").slice(0,3).join(":")+"|"+r.sibKey;
 if(seen.has(k))return false;seen.add(k);return true;
});
assert.equal(rows.length,2546);
assert.equal(new Set(rows.map(r=>r.name)).size,2546);
console.log("rows",rows.length,rows.reduce((m,a)=>(m[a.sz.reduce((p,q)=>p+q,0)-6]=(m[a.sz.reduce((p,q)=>p+q,0)-6]||0)+1,m),{}),"degrees",rows.reduce((a,r)=>(a[r.free.size]=(a[r.free.size]||0)+1,a),{}));
const all=[0,0,0,0,0],tab=Array.from({length:6},()=>[0,0,0,0]),hash=createHash("sha256");
let total=0,largest=0,lDepth=0;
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
 const line=JSON.stringify([i,row.name,vis,deep,blocked,stats]);
 if(process.env.ROW_DETAIL==="1"||blocked)console.log(line);
 if(blocked)console.log(JSON.stringify(examples));
 assert.equal(vis,stats.reduce((a,b)=>a+b,0));
 assert.equal(vis,2*(stats[0]-blocked)+1);
 assert.equal(blocked,0);
 for(let k=0;k<5;k++)all[k]+=stats[k];
 total+=vis;largest=Math.max(largest,vis);lDepth=Math.max(lDepth,deep);
 const u=row.n-8;
 tab[u][0]++;tab[u][1]+=vis;tab[u][2]=Math.max(tab[u][2],vis);tab[u][3]=Math.max(tab[u][3],deep);
 hash.update(line+"\n");
}
console.log("omissions: [rows, boxes, largest row, max depth]",JSON.stringify(tab));
console.log("total",total,"largest",largest,"depth",lDepth,"counts",all);
console.log("ordered full-chart SHA-256",hash.digest("hex"));
console.log("all retained P8 cut normal charts closed");
{
}
})();

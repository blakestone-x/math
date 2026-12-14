// One actual selected pivot in an induced P9, 23 or more sites.
// Seven-turn budget, predicted chords, support-pair contraction and center test.
// Node 20+; 2^-16 outward boxes. No packages.
const assert = require("node:assert/strict");
(function(){
const S=65536,N=11,unit=[S,S];
const mul0=(a,b)=>{safe(a);safe(b);const n=a*b;if(Number.isSafeInteger(n))return Math.floor(n/S);return safe(Number((BigInt(a)*BigInt(b))/65536n));};
const mul1=(a,b)=>{safe(a);safe(b);const n=a*b;if(Number.isSafeInteger(n))return Math.ceil(n/S);return safe(Number((BigInt(a)*BigInt(b)+65535n)/65536n));};
const safe=(x)=>{assert(Number.isSafeInteger(x));return x;};
const down=(a,b)=>{
 safe(a);safe(b);assert(b>0);
 let q=Math.floor(a/b);
 while((q+1)*b<=a)q++;
 while(q*b>a)q--;
 return safe(q);
};
const up=(a,b)=>-down(-a,b);
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]], sub=(a,b)=>[a[0]-b[1],a[1]-b[0]];
const mult=(a,b)=>{if(a[0]<0||b[0]<0)throw "negative product "+JSON.stringify([a,b]);return [mul0(a[0],b[0]),mul1(a[1],b[1])];};
const kMul=(k,a)=>[safe(k*a[0]),safe(k*a[1])], kDiv=(a,k)=>[down(a[0],k),up(a[1],k)];
const sq=(a)=>a[1]<=0?mult([-a[1],-a[0]],[-a[1],-a[0]]):a[0]>=0?mult(a,a):[0,mul1(Math.max(a[1],-a[0]),Math.max(a[1],-a[0]))];
const sqrtDown=(a)=>{if(a<=0)return 0;let z=a*S; if(!Number.isSafeInteger(z)) throw "sqrt arithmetic guard";let x=Math.floor(Math.sqrt(z));while(x*x>z)x--;while((x+1)*(x+1)<=z)x++;return x;};
const rt=(a)=>{if(a[1]<0)throw "bad root "+JSON.stringify(a);return [sqrtDown(a[0]),sqrtDown(a[1])+1];};
const clip=(a,b)=>[Math.max(a[0],b[0]),Math.min(a[1],b[1])];
const hit=(a,b)=>a[1]>=b[0]&&b[1]>=a[0], bad=(a)=>a[0]>a[1];
const e=Array(N).fill(0),stat=Array(5).fill(0),sur=[];let qi,xi,md=0,vis=0,ret=0,roots=0;
const rn=8.5, UN=26, nneed=21;
const floor86=Math.floor(86*S/100);
const avail=(b,y,k=N-1)=>{for(let i=k;i>=0;i--){if(hit(b[i],y))return true;}return false;};
function check(b){
 if(xi<=qi||xi>7)return 3;
 let M,D,H,f,X,p,DS;
 for(let pass=0;pass<4;pass++){
  for(let i=1;i<N;i++){
   b[i][0]=Math.max(b[i][0],b[i-1][0]);b[i][1]=Math.min(b[i][1],i===1?up(1932*b[i-1][1],1000):2*b[i-1][1]);
   if(e[i]<i)b[i][1]=Math.min(b[i][1],b[e[i]][1]+S);
   if(e[i]>0)b[i][0]=Math.max(b[i][0],b[e[i]-1][0]+S);
  }
  for(let i=N-1;i>0;i--){
   if(bad(b[i]))return 1;
   b[i-1][0]=Math.max(b[i-1][0],down(b[i][0],2));b[i-1][1]=Math.min(b[i-1][1],b[i][1]);
   if(e[i]<i)b[e[i]][0]=Math.max(b[e[i]][0],b[i][0]-S);
   if(e[i]>0)b[e[i]-1][1]=Math.min(b[e[i]-1][1],b[i][1]-S);
  }
  if(bad(b[0]))return 1;
  M=b[N-2].slice();X=b[xi].slice();X[1]=Math.min(M[1],X[1]);
  if(bad(X))return 1;
  f=rt(sub(sq(M),kDiv(sq(X),4)));H=add(f,unit);p=add(kMul(2,f),unit);DS=add(sq(M),p);D=rt(DS);
  b[N-1]=clip(b[N-1],D);b[N-3][0]=Math.max(b[N-3][0],sqrtDown(sq(M)[0]-p[1]));
  b[N-2]=clip(M,[b[N-1][0]-S,b[N-1][1]-floor86]);
  for(const t of b)if(bad(t))return 1;
  for(let i=1;i<N;i++){
    const v=sq(b[i-1]),m=sq(b[0]),g=sq(b[i]);
    const u=Math.max(up(37321*v[1],10000),4*v[1]-m[0]);
    b[i][1]=Math.min(b[i][1],1+sqrtDown(u));
    const l=Math.min(down(10000*g[0],37321),down(g[0]+m[0],4));
    b[i-1][0]=Math.max(b[i-1][0],sqrtDown(l));
    if(bad(b[i])||bad(b[i-1]))return 1;
  }
 }
 for(let i=1;i<N;i++)b[i][0]=Math.max(b[i][0],b[i-1][0]);
 for(let i=N-2;i>=0;i--)b[i][1]=Math.min(b[i][1],b[i+1][1]);
 if(b.some(bad))return 1;
 for(let i=1;i<N;i++)if(b[i-1][0]>=b[i][1])return 1;
 const bSq=b.map(sq),M2=sq(M);
 const shift=down(86*S,100), rho2=Math.max(down(shift*S,M[1]+shift),down(safe(p[0]*S),mul1(D[1],D[1]+M[1]))),sz=sqrtDown(rho2), tau=sz+down(mul0(sz,rho2),24),tau2=mul0(tau,tau),psi2=down(2828*(sz+down(mul0(sz,rho2),12)),1000), th=up(22*S,7)-psi2-down(4898*tau,1000);
 if(th<2*tau)return 3;
 const capTheta=Math.max(up(22*S,7)-psi2-down(5656*tau,1000),up(th+sqrtDown(mul1(th,th)-4*tau2)+1,2));
 const theta0=Math.min(capTheta,up(22*S,21));
 if(theta0<=0)return 3;
 const cubelo=t=>mul0(t,mul0(t,t)),cubehi=t=>mul1(t,mul1(t,t));
 const chordHi=t=>t-down(cubelo(t),24)+up(mul1(mul1(t,t),cubehi(t)),1920);
 const chordLo=t=>t-up(cubehi(t),24);
 const thetaMin=down(tau2*S,theta0),spanMax=mul1(chordHi(theta0),D[1]),spanMin=mul0(chordLo(thetaMin),D[0]);
 if(X[0]>=spanMax||X[1]<spanMin)return 3;
 const DM=1<<(N-1), NT=DM-1, LOW=DM/2-1, TOP=NT ^ ((1<<(xi+1))-1);
 const mates=Math.min(2*(N-1-e[N-1]),xi+2);
 let cap=mates,t=[],site=[];
 for(let i=1;i<=N-2;i++)for(let j=e[i];j<i;j++){
  const r=b[i],s=b[j],x=clip(sub(r,s),[0,S]),y=add(r,s);
  if(bad(x)||y[1]<S)continue;
  y[0]=Math.max(y[0],S);
  const a=clip(kDiv(add(mult(x,y),unit),2),[0,r[1]]);if(bad(a)) continue;
  const z=clip(rt(kDiv(mult(sub(sq(y),unit),sub(unit,sq(x))),4)),[0,s[1]]);if(bad(z))continue;
  const v=sub(add(DS,sq(r)),kMul(2,mult(H,a))),l=sub(v,mult(X,z)),g=add(v,mult(X,z)); 
  if(l[1]<=0||g[0]>DS[1])continue;
  const l0raw=rt(l),g1raw=rt(g);
  if(!avail(b,l0raw,N-2)||!avail(b,g1raw,N-1))continue;
  const outer=(i>=qi&&a[1]>=S&&g[0]<=M2[1]), explicit=hit(g,DS);
  if(!outer&&!explicit)continue;
  const dbl=avail(b,kMul(2,z));cap+=1+(+dbl);
  const key=i*N+j;
  const maskOf=(v,last=N-1)=>{let m=0;for(let k=0;k<=last;k++)if(hit(v,bSq[k]))m|=1<<k;return m;};
  const lm=maskOf(l,N-2), gm=maskOf(g,N-1);
  if(lm&&gm){
   for(const sgn of [-1,1])site.push({key,i,j,a,z,sgn,dbl,LM:sgn===1?lm:gm,RM:sgn===1?gm:lm});
  }
  t.push({i,j,dbl});
 }
 if(cap<nneed)return 2;
 // Signed nonmates above occur in negative/positive candidate pairs.
 // Each side has exactly three distinct optional U-ranks.
 let near=0,plain=0,far=0;

 let spanTop=0;
 for(let k=0;k<N-2;k++)if(b[k][0]<spanMax)spanTop=Math.max(spanTop,Math.min(spanMax,b[k][1]));
 if(spanTop<=0)return 3;
 const cosBound=Math.max(S/2,S-up(mul1(capTheta,capTheta),2));
 const prodBound=down(safe(D[0]*p[0]),D[1]+M[1]);
 const fourLo=down(safe(2*prodBound*cosBound),spanTop);
 const twoLo=Math.max(spanMin,down(safe(prodBound*S),X[1]));
 if(twoLo>=spanMax)return 3;
 // Branch-start radius independently predicts its support and Y contacts.
 const cHalf=Math.max(0,S-up(mul1(theta0,theta0),8));
 const nearKeys=new Set();
 function starts(P){
   const r0=Math.max(b[P.i][0],twoLo,down(86*S,100)),r1=Math.min(b[P.i][1],spanMax);
   if(r0>r1)return false;
   const xl=X[0],xh=Math.min(X[1],D[0]);
   const s0=mul0(r0,r0)+S-up(safe(r0*(r0+xh)),D[0]);
   const s1=mul1(r1,r1)+S-mul0(cHalf,down(safe(r1*(r1+xl)),D[1]));
   if(!hit([s0,s1],bSq[P.j]))return false;
   const l0=DS[0]-2*mul1(X[1],r1),l1=DS[1]-2*mul0(xl,mul0(cosBound,r0));
   for(let k=0;k<=9;k++)if((P.LM>>k&1)&&hit([l0,l1],bSq[k]))return true;
   return false;
 }
 for(const P of site){
   if(P.sgn!==1)continue;
   const bit=1<<P.i;
   if(b[P.i][1]>=twoLo && P.i<N-2 && P.i<=7 && b[P.i][0]<spanMax && (P.RM&DM)&&P.LM&&starts(P)){near|=bit;nearKeys.add(P.key);}
   if(P.i>qi && (P.RM&NT) && (P.LM&NT)){
     plain|=bit;
     if(P.RM&TOP)far|=bit;
   }
 }
 // Candidate span ranks predict both three-edge and four-edge chords.
 const turns=Array(N).fill(0),sl=Array(N).fill(0),sh=Array(N).fill(0),tri=Array.from({length:N},()=>Array(N).fill(0)),quad=Array.from({length:N},()=>Array.from({length:N},()=>Array(N).fill(0)));
 const good=[];
 for(let k=0;k<=7;k++){
   const l=sl[k]=Math.max(b[k][0],spanMin), h=sh[k]=Math.min(b[k][1],spanMax);
   if(l>h || l>=spanMax)continue;
   turns[k]=Math.min(theta0,up(safe(22*S*h),21*D[0]));
   good.push(k);
 }
 const max3=up(22*S,7)-psi2-down(2828*tau,1000)-thetaMin;
 if(max3<=0)return 3;
 const cosLo=t=>S-up(mul1(t,t),2);
 const mask=(a,z)=>{let u=0;for(let k=0;k<=9;k++)if(a<=bSq[k][1]&&bSq[k][0]<=z)u|=1<<k;return u;};
 for(const i of good)for(const j of good){
    const cross=mul1(sh[i],sh[j]);if(cross<prodBound)continue;
    const small=Math.max(prodBound,mul0(sl[i],sl[j]));
    const c=Math.max(S/2,cosLo(up(turns[i]+turns[j],2)));
    tri[i][j]=mask(DS[0]-2*cross,DS[1]-2*mul0(small,c))&-4;
 }
 for(const i of good)for(const j of good)if(tri[i][j])for(const k of good)if(tri[j][k]){
    const m=up(Math.min(turns[i]+turns[j]+turns[k],max3)+turns[j],2);
    const c=Math.max(-S/2,cosLo(m));
    const lo=mul0(sl[i],sl[i])+mul0(sl[k],sl[k])+(c>=0?2*mul0(c,mul0(sl[i],sl[k])):-2*mul1(-c,mul1(sh[i],sh[k])));
    const hi=mul1(sh[i]+sh[k],sh[i]+sh[k]);
    quad[i][j][k]=mask(lo,hi)&510;
 }
 const rawNear=near;
 const startTable=Array(N).fill(0);
 for(const i of good)if((near>>i&1)&&tri[xi][i])for(const j of good)if(tri[i][j]&&quad[xi][i][j])startTable[i]|=1<<j;
 for(let i=0;i<N;i++)if(!startTable[i])near&=~(1<<i);
 if(!near||!far)return 3;
 let high=0;
 for(let k=1;k<=N-2;k++)if(b[k][1]>=fourLo)high|=1<<k;
 const ct=n=>{let c=0;while(n){n&=n-1;c++;}return c;};
 const big=(mask,i)=>mask>>(i+1);
 const small=(mask,i)=>mask&((1<<i)-1);
 const nbit=near&-near;
 if(ct(plain&high&- (2*nbit))<2 || ct(far)<1 || ct(rawNear|plain)<3)return 3;
 const pool=rawNear|plain;
 let second=high&plain&-(2*nbit);
 second &= (1<<9)-1;
 const caps=Array(N+1).fill(0),weight=Array.from({length:N},()=>Array(N).fill(0));
 for(const g of t)weight[g.i][g.j]=1+(+g.dbl);
 for(let i=0;i<N;i++){
  let w=0;for(let j=e[i];j<i;j++)w+=weight[i][j];
  let v=caps[i]+(i===N-1?mates:w);
  if(i<N-1&&b[i][1]<H[0]){
    let k=b.filter(u=>u[1]+b[i][1]>=D[0]).length;
    if(2*X[1]*b[i][1]<p[0]*S){k--;v=Math.min(v,k*k-(b[i][1]>=S));}
    else v=Math.min(v,k*k-1-(b[i][1]>=S));
  }
  for(let j=i-1;j>=0&&5*b[j][0]>=4*D[1];j--){
    let z=0;for(let k=j;k<=i;k++)for(let r=e[k];r<j;r++)z+=(k===N-1?2:weight[k][r]);
    v=Math.min(v,caps[j]+z+Math.floor((i+1-j)**2/2));
  }
  caps[i+1]=v;
 }
 if(caps[N]<nneed)return 4;
 {
  function maskOf(v,last=N-1){
    let m=0;for(let k=0;k<=last;k++)if(hit(v,bSq[k]))m|=1<<k;
    return m;
  }
  const xs=kDiv(X,2);
  // All U-mates other than L,R lie strictly inside the same circle arc.
  for(let j=e[N-1];j<N-2;j++){
    const r=b[N-1],s=b[j],xd=clip(sub(r,s),[0,S]),y=add(r,s);
    if(bad(xd)||y[1]<S)continue;
    y[0]=Math.max(y[0],S);
    const a=kDiv(add(mult(xd,y),unit),2),z=clip(rt(kDiv(mult(sub(sq(y),unit),sub(unit,sq(xd))),4)),[0,xs[1]]);
    if(bad(z))continue;
    const v=sub(add(DS,sq(r)),kMul(2,mult(H,a))),l=sub(v,mult(X,z)),g=add(v,mult(X,z));
    const lm=maskOf(l,xi),gm=maskOf(g,xi);
    if(lm&&gm){
      const key=(N-1)*N+j,dbl=maskOf(sq(kMul(2,z)),xi)>0;
      for(const sgn of [-1,1])site.push({key,i:N-1,j,a,z,sgn,dbl,LM:sgn===1?lm:gm,RM:sgn===1?gm:lm});
    }
  }
  if(site.length<19)return 2;
  // Invert each candidate pair of support labels, then hull the surviving boxes.
  function lower(a,b){return down(safe(a*S),b);}
  function upper(a,b){return up(safe(a*S),b);}
  function tighten(T){
    const w=add(bSq[T.i],DS);
    let A=T.a,Z=T.z,LM=T.LM,GM=T.RM;
    for(let iter=0;iter<2;iter++){
      let l=0,g=0,al=Infinity,ah=-Infinity,zl=Infinity,zh=-Infinity;
      for(let x=LM;x;x&=x-1){
        let k=31-Math.clz32(x&-x);
        for(let y=GM&-(1<<k);y;y&=y-1){
          let j=31-Math.clz32(y&-y);
          const d=k===j?[0,0]:sub(bSq[j],bSq[k]),v=sub(w,kDiv(add(bSq[k],bSq[j]),2));
          let a0=Math.max(A[0],lower(v[0],2*H[1])),a1=Math.min(A[1],upper(v[1],2*H[0]));
          if(a0>a1)continue;
          let z0=Math.max(Z[0],lower(d[0],2*X[1])),z1=Math.min(Z[1],upper(d[1],2*X[0]));
          if(z0>z1)continue;
          let z2=[mul0(z0,z0),mul1(z1,z1)],a2=[mul0(a0,a0),mul1(a1,a1)];
          if(!hit(add(z2,a2),bSq[T.i])||!hit(add(z2,sq([a0-S,a1-S])),bSq[T.j]))continue;
          let w0=sub(bSq[T.i],z2);a0=Math.max(a0,sqrtDown(w0[0]));a1=Math.min(a1,1+sqrtDown(w0[1]));
          let w1=sub(bSq[T.i],a2);z0=Math.max(z0,sqrtDown(w1[0]));z1=Math.min(z1,1+sqrtDown(w1[1]));
          if(a0>a1||z0>z1)continue;
          l|=1<<k;g|=1<<j;al=Math.min(al,a0);ah=Math.max(ah,a1);zl=Math.min(zl,z0);zh=Math.max(zh,z1);
        }
      }
      if(!l||!g)return null;
      LM=l;GM=g;A=[al,ah];Z=[zl,zh];
    }
    const dbl=T.dbl&&avail(b,kMul(2,Z));
    return {...T,a:A,z:Z,LM,RM:GM,dbl};
  }
  let contracted=[],ava=0;
  for(const T of site)if(T.sgn===1){
    const P=tighten(T);
    if(P){contracted.push({...P,sgn:-1,LM:P.RM,RM:P.LM},P);ava+=1+(+P.dbl);}
  }
  site=contracted;
  if(ava<19)return 2;
  const Dmask=1<<(N-1);
  const active=(P)=>P.i===N-1||P.LM===Dmask||P.RM===Dmask;
  const A=Array.from({length:site.length},()=>new Uint16Array(site.length));
  for(let i=0;i<site.length;i++)for(let j=0;j<i;j++){
    const P=site[i],Q=site[j];
    if(P.key===Q.key&&(P.sgn===Q.sgn||!P.dbl||!Q.dbl))continue;
    const dd=add(sq(sub(P.a,Q.a)),sq(P.sgn===Q.sgn?sub(P.z,Q.z):add(P.z,Q.z)));
    A[i][j]=A[j][i]=maskOf(dd,(P.i===N-1&&Q.i===N-1)?xi:active(P)&&active(Q)?N-2:N-1);
  }
  let alive=site.map((_,i)=>i);
  for(;;){
    const next=alive.filter(i=>alive.reduce((s,j)=>s+(A[i][j]!==0),0)>=18);
    if(next.length<19)return 2;
    if(next.length===alive.length)break;
    alive=next;
  }
  // Orient the longer branch to the right; T2,T3,T4,T5 are P,Q,R,Z below.
  const lo=m=>m&-m, gt=(m,l)=>m&&l&&m>=2*lo(l);
  let start=false;
  const triples=[];
  test:for(const i of alive){
   const P=site[i];
   if(!(near>>P.i&1)||!(P.LM&tri[xi][P.i])||!nearKeys.has(P.key)||b[P.i][1]<twoLo || ct(big(plain&high,P.i))<2 || b[P.i][0]>=spanMax || P.sgn!==1||P.i>=N-2||!(P.RM&DM)||!P.LM||P.LM===1)continue;
   for(const j of alive){
    const Q=site[j];
    if(ct(small(pool,Q.i))<2|| Q.sgn!==-1||Q.i>=N-1||!(Q.LM&TOP)||!(Q.RM&LOW)||!(A[i][j]&DM))continue;
    const hops=[];
    for(const h of good)if((startTable[P.i]>>h&1)&&(Q.RM>>h&1)&&(tri[P.i][h]>>Q.i&1)&&(quad[xi][P.i][h]&Q.LM&TOP))hops.push(h);
    if(!hops.length)continue;
    for(const k of alive){
     const R=site[k];
     if(!(second>>R.i&1) ||  ct(big(plain,R.i))<1 || R.sgn!==1||R.i>=N-1||R.i<=P.i||!(A[j][k]&DM)||!(A[i][k]&LOW)||!gt(P.LM,R.LM)||!(R.RM&NT))continue;
     if(!hops.some(h=>good.some(t=>(A[i][k]>>t&1)&&(tri[h][t]&R.RM)&&(quad[P.i][h][t]>>R.i&1))))continue;
     if(P.i<=6 && R.i<=7)triples.push([i,j,k]);
     if(ct(far)<2 || (xi===7&&(P.i>6||R.i>7)))continue;
     for(const l of alive){
      const Z=site[l];
      if(ct(small(pool,Z.i))<1 || Z.sgn!==-1||Z.i>=Q.i||!(A[k][l]&DM)||!(A[j][l]&LOW)||!(A[i][l]&NT)||!gt(Z.LM&NT,Q.LM&TOP)||!gt(Z.RM&NT,Q.RM&LOW))continue;
      start=true;break test;
     }
    }
   }
  }
  // Center j=4: mirror the left triple and test the two together.
  if(!start){
   pair:for(const a of triples)for(const b of triples){
     if(site[a[1]].i<=site[b[2]].i||site[b[1]].i<=site[a[2]].i)continue;
     let ok=true;
     for(let u=0;u<3;u++)for(let v=0;v<3;v++){
       const d=u+v+4;
       const top=d===4?7:d===5?8:d===7?7:9;
       if(!(A[a[u]][b[v]^1]&((1<<(top+1))-1)))ok=false;
     }
     if(ok){start=true;break pair;}
   }
  }
  if(!start)return 3;
  // Greedy coloring of the permitted-distance graph upper-bounds clique size.
  const cc=[];
  const zdeg=i=>alive.reduce((s,j)=>s+(A[i][j]!==0),0);
  alive.sort((i,j)=>zdeg(j)-zdeg(i));
  for(const i of alive){
    let k=0;while(k<cc.length&&cc[k].some(j=>A[i][j]!==0))k++;
    if(k===cc.length)cc.push([]);cc[k].push(i);
  }
  if(cc.length<19)return 2;

 }
 return 0;
}
function search(b,dep){
 md=Math.max(md,dep);const res=check(b);stat[res]++;
 if(res)return;
 let d=0,j=-1;
 for(let i=0;i<N-1;i++){const width=b[i][1]-b[i][0]; const w=width*(i===N-2?3:i===xi?2:1);if(width>1&&w>d){d=w;j=i;}}
 if(d<=1||dep>=100){sur.push({word:e.join(""),qi,xi,b,dep});return;}
 const m=Math.floor((b[j][1]+b[j][0])/2), a=b.map(v=>v.slice());
 a[j][1]=m;b[j][0]=m;search(a,dep+1);search(b,dep+1);
}
function precheck(rn){
  const K=1024000,A=[K],RK=rn*K,C=Array(N-3).fill(0).concat([RK-114*(K/100),RK,RK+86*(K/100)]);
  for(let i=1;i<N;i++){A[i]=(i===1?Math.floor(A[i-1]*1932/1000):2*A[i-1]);if(e[i]<i)A[i]=Math.min(A[i],A[e[i]]+K);}
  for(let i=N-1;i>0;i--){C[i-1]=Math.max(C[i-1],Math.floor(C[i]/2));if(e[i]<i)C[e[i]]=Math.max(C[e[i]],C[i]-K);}
  for(let i=1;i<N;i++)C[i]=Math.max(C[i],C[i-1]);
  if(C.some((v,i)=>v>A[i]))return null;
  const caps=[0];
  for(let i=0;i<N;i++){
    let v=caps[i]+2*(i-e[i]), t=e[N-1];
    if(t<=i&&i<N-1)v=caps[i]+2*Math.max(0,t-e[i]);
    for(let j=0;j<i;j++)if(5*C[j]>=4*(RK+K)){
      let crossing=0;
      for(let z=j;z<=i;z++)crossing+=Math.max(0,(t<=z&&z<N-1?Math.min(t,j):j)-e[z]);
      v=Math.min(v,caps[j]+2*crossing+Math.floor((i+1-j)**2/2));
    }
    if(20*A[i]<17*RK){const k=A.filter(v=>v+A[i]>=RK+86*(K/100)).length;v=Math.min(v,k*k-2);}
    caps.push(v);
  }
  if(caps[N]<nneed)return null;
  return {C,A,K};
}
function words(i,tot=0){
 if(i<N){for(let j=e[i-1];j<=Math.min(i,N-2);j++){e[i]=j;words(i+1,tot+i-j);}return;}
 vis++;if(tot<11)return;
 assert.equal(precheck(26),null);
 const pre=precheck(rn);if(!pre)return;
 ret++;
 const {C,A,K}=pre; 
 const b=A.map((a,i)=>[down(S*C[i],K),up(S*a,K)]);
 b[0][1]=Math.min(S,b[0][1]);b[N-2]=clip(b[N-2],[rn*S,UN*S]);b[N-1]=clip(b[N-1],[rn*S,(UN+1)*S]);
 for(qi=0;qi<N-2;qi++)for(xi=0;xi<N-1;xi++){
   if(b[qi][0]>S||b[qi][1]<S)continue;
   const v=b.map(x=>x.slice());v[qi]=unit.slice();
   roots++;search(v,0);
   if(roots%10000===0)console.log("root",roots,"splits",stat[0]-sur.length,"depth",md,"open",sur.length);
 }
}
words(1);
if(sur.length) console.log(JSON.stringify(sur.slice(0,10)));
assert.equal(vis,41990);
assert.equal(roots+stat[0],stat.slice(1).reduce((a,b)=>a+b,0)+2*sur.length);
console.log("retained at 26",0);
console.log("words",vis,"retained",ret,"roots",roots,"depth",md,"open",sur.length);
console.log("path",stat[3]);console.log("splits",stat[0]-sur.length,"bound",stat[1],"population",stat[2],"prefixes",stat[4]);
assert.equal(sur.length,0);
})();

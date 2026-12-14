// EXPERIMENTAL h=2 selected-seam contractor; public 2715 base and 2795 short band.
// Node 20+; 2^-16 outward boxes. No packages.
const assert = require("node:assert/strict");
(function(){
const S=65536,N=10,unit=[S,S];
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
const neg=a=>[-a[1],-a[0]];
const mulSigned=(a,b)=>{const xs=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]].map(safe);return [down(Math.min(...xs),S),up(Math.max(...xs),S)];};
const sq=(a)=>a[1]<=0?mult([-a[1],-a[0]],[-a[1],-a[0]]):a[0]>=0?mult(a,a):[0,mul1(Math.max(a[1],-a[0]),Math.max(a[1],-a[0]))];
const sqrtDown=(a)=>{if(a<=0)return 0;let z=a*S; if(!Number.isSafeInteger(z)) throw "sqrt arithmetic guard";let x=Math.floor(Math.sqrt(z));while(x*x>z)x--;while((x+1)*(x+1)<=z)x++;return x;};
const rt=(a)=>{if(a[1]<0)throw "bad root "+JSON.stringify(a);return [sqrtDown(a[0]),sqrtDown(a[1])+1];};
const clip=(a,b)=>[Math.max(a[0],b[0]),Math.min(a[1],b[1])];
const hit=(a,b)=>a[1]>=b[0]&&b[1]>=a[0], bad=(a)=>a[0]>a[1];
const e=Array(N).fill(0),stat=Array(5).fill(0),sur=[];let qi,xi,md=0,vis=0,ret=0,roots=0;
const [rn,UN,occupied,hereNS,otherNS,shard=0,nshards=1,bandLow=rn]=process.argv.slice(2).map(Number), nneed=19;
assert([0,1,2].includes(occupied)&&rn>=4&&UN<=13&&(hereNS||otherNS));
const both=!!(hereNS&&otherNS), use2797=process.env.MATCH2797==="1";
const chosenBand=(!occupied ? (both ? 33/4 : hereNS ? 6 : 7) :
                  occupied===1 ? (both ? 87/8 : hereNS ? 33/4 : 73/8) :
                  hereNS ? 11 : 47/4);
assert(rn===chosenBand&&bandLow>=rn&&bandLow<=UN);
const c7=rn>=11?111:rn>=10?112:rn>=8?115:121;
let progress=0;let gs={angle:0,path:0,ext:0,cut:0,quota:0,clique:0},localWords=0; const MAXVIS=+(process.env.MAXVIS||0);
const div=(a,b)=>{assert(a[0]>=0&&b[0]>0);return [down(a[0]*S,b[1]),up(a[1]*S,b[0])]};
const point=a=>[a,a];
const radLo=(v,n,d)=>down(v*n,d);
const radHi=(v,n,d)=>up(v*n,d);
function jumpBound(M,D,P){
 const sig=div(P,add(D,M)),dM=mult(D,M), I=point;
 const t=div(rt(P),M)[0], t2=sq(I(t)), t3=mult(t2,I(t)), t5=mult(t3,t2),t7=mult(t5,t2);
 const t9=mult(t7,t2),t11=mult(t9,t2);
 const psi=t-radHi(t3[1],1,3)+radLo(t5[0],1,5)-radHi(t7[1],1,7)+radLo(t9[0],1,9)-radHi(t11[1],1,11);
 const z=rt(div(mult(sig,add(D,kMul(3,M))),kMul(4,dM)))[0];
 const z2=sq(I(z)),z3=mult(z2,I(z)),z5=mult(z3,z2);
 const z7=mult(z5,z2),z9=mult(z7,z2);
 const gam=2*(z+radLo(z3[0],1,6)+radLo(z5[0],3,40)+radLo(z7[0],5,112)+radLo(z9[0],35,1152));
 return 2*((2-occupied)*psi+occupied*gam);
}
function angular(M,D,X,P,roles=3){
 const sig=div(P,add(D,M)),y=div(X,D),s2=div(sig,D),sr=rt(s2),atX=X[1]>0?down(sig[0]*S,X[1]):0;
 let cost=jumpBound(M,D,P);
 if(both)cost+=y[0]+atX+2*sr[0];
 else{
   const c3=2*rt(kMul(2,s2))[0];
   if(hereNS){
    const middle=y[0]+2*atX;
    const endA=y[0]+2*sr[0],endB=2*y[0]+atX;
    const end=y[0]>=sr[1]?endA:y[1]<=sr[0]?endB:Math.min(endA,endB);
    cost+=Math.max(c3,roles===1?middle:roles===2?end:Math.min(middle,end));
   }else cost+=y[0]+c3;
 }
 return 7*cost>22*S;
}
const floor86=Math.floor(86*S/100);
const avail=(b,y,k=N-1)=>{for(let i=k;i>=0;i--){if(hit(b[i],y))return true;}return false;};
function bandCheck(){
 const q=[down(S*8,rn*8),up(S*8,rn*8)],d=8192;
 for(let j=0;j<d;j++){
  const x=[Math.max(j*S/d,q[0]),Math.min((j+1)*S/d,up(14*S,15))];
  if(bad(x))continue;
  const f=rt(sub(unit,kDiv(sq(x),4))),P=add(kMul(2,mult(f,q)),sq(q)),D=rt(add(unit,P));
  if(x[0]+D[0]>=2*S)continue;
  assert(angular(unit,D,x,P),"band "+JSON.stringify({rn,occupied,hereNS,otherNS,j}));
 }
}
bandCheck();
function check(b){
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
  const xhi=Math.min(up(14*M[1],15),2*M[1]-D[0]);
  if(X[0]>=2*M[1]-D[0])return 1;
  b[xi][1]=Math.min(b[xi][1],xhi);
  if(bad(b[xi]))return 1;
  b[N-1]=clip(b[N-1],D);b[N-3][0]=Math.max(b[N-3][0],sqrtDown(sq(M)[0]-p[1]));
  b[N-2]=clip(M,[b[N-1][0]-S,b[N-1][1]-floor86]);
  const sl=div(p,add(D,M))[0];
  b[0][0]=Math.max(b[0][0],sl);
  const wb=div(p,add(rt(sub(DS,kDiv(sq(M),4))),kDiv(mult(rt(kMul(3,unit)),M),2)))[0];
  if(b[1][1]<=wb)return 1; // conditional scope: q is min and the only actual rank <= w
  b[1][0]=Math.max(b[1][0],wb);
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
 if(angular(M,D,X,p)){gs.angle++;return 1;}
 const bSq=b.map(sq),M2=sq(M),sigmaLo=div(p,add(D,M))[0];
 const wLo=Math.max(S,div(p,add(rt(sub(DS,kDiv(M2,4))),kDiv(mult(rt(kMul(3,unit)),M),2)))[0]);
 let short=0,wshort=0;for(let i=0;i<9;i++){if(b[i][1]<sigmaLo)short|=1<<i;if(b[i][1]<=wLo)wshort|=1<<i;}
 // Discrete actual P4/P5 turn words, before all signed-site graph work.
 {
  const U=9, a=[], sin=[], cos=[], phi=[];
  for(let i=1;i<8;i++){
   const u=clip(b[i],[wLo,2*M[1]-D[0]]);
   if(bad(u))continue;
   const t=clip(div(u,kMul(2,D)),[0,S]);
   if(bad(t))continue;
   a[i]=u;sin[i]=t;cos[i]=rt(sub(unit,sq(t)));
   const t2=sq(t),t3=mult(t2,t),t5=mult(t3,t2);
   phi[i]=2*(t[0]+down(t3[0],6)+down(3*t5[0],40));
  }
  const allowed=(x,k)=>{for(let i=1;i<=k;i++)if(hit(bSq[i],x))return true;return false;};
  const cc=(i,j)=>sub(mult(cos[i],cos[j]),mult(sin[i],sin[j]));
  const ss=(i,j)=>add(mult(sin[i],cos[j]),mult(cos[i],sin[j]));
  const pairs=Array.from({length:8},()=>new Uint8Array(8));
  let p4=Infinity,p4X=Infinity,p5=Infinity,p5X=Infinity;
  const minBelt=mult(D,div(p,add(D,M)))[0];
  for(let i=1;i<8;i++)if(a[i])for(let j=i;j<8;j++)if(a[j]){
   const uv=mult(a[i],a[j]);if(uv[1]<minBelt)continue;
   const A=sub(DS,kMul(2,mulSigned(uv,cc(i,j))));
   if(!allowed(A,8))continue;
   pairs[i][j]=pairs[j][i]=1;
   p4=Math.min(p4,phi[i]+phi[j]);
   if(i===xi||j===xi)p4X=Math.min(p4X,phi[i]+phi[j]);
  }
  if(!both){
    for(let j=1;j<8;j++)if(a[j])for(let i=1;i<8;i++)if(pairs[i][j])for(let k=i;k<8;k++)if(pairs[j][k]){
      const cos2=sub(unit,kMul(2,sq(sin[j]))),sin2=kMul(2,mult(sin[j],cos[j]));
      const cosTot=sub(mulSigned(cc(i,k),cos2),mulSigned(ss(i,k),sin2));
      const E=add(add(sq(a[i]),sq(a[k])),kMul(2,mulSigned(mult(a[i],a[k]),cosTot)));
      if(!allowed(E,7))continue;
      const phiTot=phi[i]+phi[j]+phi[k];p5=Math.min(p5,phiTot);
      if(i===xi||j===xi||k===xi)p5X=Math.min(p5X,phiTot);
    }
  }
  const cost=jumpBound(M,D,p)+(both?p4+p4X:hereNS?p5X:p5+div(X,D)[0]);
  if(7*cost>22*S){gs.path++;return 2;}
 }
 const mates=Math.min(2*(N-1-Math.max(e[N-1],use2797?1:0)),xi+2); // 2797: Y already matched to U
 let cap=mates,t=[],site=[];
 for(let i=1;i<=N-2;i++)for(let j=e[i];j<i;j++){
  if(short&(1<<i)||(!hereNS&&b[i][1]-b[j][0]<S/4))continue;
  const r=b[i],s=b[j],x=clip(sub(r,s),[0,S]),y=add(r,s);
  if(bad(x)||y[1]<S)continue;
  y[0]=Math.max(y[0],S);
  let a=kDiv(add(mult(x,y),unit),2),z=rt(kDiv(mult(sub(sq(y),unit),sub(unit,sq(x))),4));
  if(!hereNS){
    const nlo=Math.max(0,sq(r)[0]-S+mult(X,z)[0]);
    a[0]=Math.max(a[0],S+down(nlo*S,2*H[1]));if(bad(a))continue;
    const z2=sub(sq(r),sq(a));if(z2[1]<0)continue;
    z=clip(z,rt(z2));if(bad(z))continue;
  }
  const v=sub(add(DS,sq(r)),kMul(2,mult(H,a))),l=sub(v,mult(X,z)),g=add(v,mult(X,z)); 
  if(l[1]<=0||g[0]>DS[1])continue;
  const l0raw=rt(l),g1raw=rt(g);
  if(!avail(b,l0raw,N-2)||!avail(b,g1raw,N-1))continue;
  const outer=(i>=qi&&a[1]>=S&&g[0]<=M2[1]), explicit=hit(g,DS);
  if(!outer&&!explicit)continue;
  const dbl=avail(b,kMul(2,z));cap+=1+(+dbl);
  const key=i*N+j;
  const maskOf=(v,last=N-1)=>{let m=0;for(let k=0;k<=last;k++)if(hit(v,bSq[k]))m|=1<<k;return m;};
  const lm=maskOf(l,N-2)&~short;let gm=maskOf(g,hereNS&&(!use2797||j>0)&&i<N-2&&!(wshort&(1<<i))&&(lm&~wshort)&&mult(X,r)[1]>=mult(D,div(p,add(D,M)))[0]?N-1:N-2)&~short;
  if(gm&512){
    const zr=clip(div(r,D),[0,S]);
    if(bad(zr))gm&=511;
    else{
    const e=kDiv(sq(zr),2),k=mult(zr,rt(sub(unit,kDiv(sq(zr),4))));
    const A=add(mult(e,H),mult(k,kDiv(X,2))),B=sub(mult(k,H),mult(e,kDiv(X,2)));
    const bp=clip(B,[0,D[1]]),short=bad(bp)?[1,0]:sub(DS,kMul(2,mult(X,bp)));
    if(bad(bp)||!hit(a,A)||!hit(z,B)||!hit(sq(s),sub(add(sq(r),unit),kMul(2,A)))||!(maskOf(short,N-2)&lm))gm&=511;
    }
  }
  if(lm&&gm){
   let lmask=lm,gmask=gm;
   if(hereNS&&!(gm&512)){
     const t=div(unit,rt(H))[0];
     if(x[1]<t)lmask=0;
     const nlo=Math.max(0,sq(r)[0]-S+mult(X,z)[0]);
     a[0]=Math.max(a[0],S+down(nlo*S,2*H[1]));
     if(bad(a))lmask=0;
     else if(lmask){
       const z2=sub(sq(r),sq(a));
       if(z2[1]<0)lmask=0;
       else{
         z=clip(z,rt(z2));
         if(bad(z))lmask=0;
         else{
           const v=sub(add(DS,sq(r)),kMul(2,mult(H,a)));
           lmask&=maskOf(sub(v,mult(X,z)),N-2);
           gmask&=maskOf(add(v,mult(X,z)),N-2);
         }
       }
     }
   }
   if(lmask&&gmask)for(const sgn of [-1,1])site.push({key,i,j,a,z,sgn,dbl,LM:sgn===1?lmask:gmask,RM:sgn===1?gmask:lmask});
  }
  t.push({i,j,dbl});
 }
 if(cap<nneed)return 2;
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
  for(let j=Math.max(e[N-1],use2797?1:0);j<N-2;j++){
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
  if(site.length<17)return 2;
  const Dmask=1<<(N-1), lowmask=Dmask-1;
  const active=(P)=>P.i===N-1||P.LM===Dmask||P.RM===Dmask;
  const isInterior=(T)=>T.a[0]>0&&T.a[1]<H[0]&&2*H[1]*T.z[1]<X[0]*T.a[0];
  for(const T of site)if(isInterior(T)){T.LM&=lowmask;T.RM&=lowmask;}
  site=site.filter(T=>T.LM&&T.RM&&(!isInterior(T)||T.i<9));
  if(hereNS&&!site.some(T=>(T.LM|T.RM)&Dmask)){gs.ext++;return 2;}
  const vxy=site.map(T=>[T.a,T.sgn===1?T.z:neg(T.z)]);
  const Ank=[[point(0),point(0)],[unit,point(0)],[H,kDiv(X,2)],[H,neg(kDiv(X,2))]];
  const orient=(P,Q,R)=>sub(mulSigned(sub(Q[0],P[0]),sub(R[1],P[1])),mulSigned(sub(Q[1],P[1]),sub(R[0],P[0])));
  const opp=(A,B)=>A[0]<0&&B[1]>0||A[1]>0&&B[0]<0;
  const cr=(P,Q,R,T)=>opp(orient(P,Q,R),orient(P,Q,T))&&opp(orient(R,T,P),orient(R,T,Q));
  const spoke=(i,j)=>site[i].sgn!==site[j].sgn&&cr(vxy[i],vxy[j],Ank[0],Ank[2])&&cr(vxy[i],vxy[j],Ank[0],Ank[3]);
  const crossY=(i,j)=>cr(vxy[i],vxy[j],Ank[1],Ank[2])&&cr(vxy[i],vxy[j],Ank[1],Ank[3]);
  const A=Array.from({length:site.length},()=>new Uint16Array(site.length));
  for(let i=0;i<site.length;i++)for(let j=0;j<i;j++){
    const P=site[i],Q=site[j];
    if(P.key===Q.key&&(P.sgn===Q.sgn||!P.dbl||!Q.dbl))continue;
    const dd=add(sq(sub(P.a,Q.a)),sq(P.sgn===Q.sgn?sub(P.z,Q.z):add(P.z,Q.z)));
    let k=maskOf(dd,(P.i===N-1&&Q.i===N-1)?xi:(active(P)&&active(Q))||(!hereNS&&(P.i===9||Q.i===9))||use2797&&(P.j===0||Q.j===0)||isInterior(P)||isInterior(Q)?N-2:N-1);
    if((P.i===9)!==(Q.i===9)||P.LM===Dmask&&!(Q.LM&Dmask)||Q.LM===Dmask&&!(P.LM&Dmask)||P.RM===Dmask&&!(Q.RM&Dmask)||Q.RM===Dmask&&!(P.RM&Dmask))k&=~short;
    if((k&Dmask)&&!spoke(i,j))k&=lowmask;
   A[i][j]=A[j][i]=k;
  }
  let alive=site.map((_,i)=>i);
  const possibleActive=alive.map(i=>site[i].i===9||((site[i].LM|site[i].RM)&Dmask)!==0||A[i].some(m=>m&Dmask));
  for(let i=1;i<site.length;i++)for(let j=0;j<i;j++)if((A[i][j]&(1<<8))&&!possibleActive[i]&&!possibleActive[j]&&
       (!occupied||!spoke(i,j)||!crossY(i,j)))A[i][j]=A[j][i]=A[i][j]&~(1<<8);
  for(;;){
    const next=alive.filter(i=>alive.reduce((s,j)=>s+(A[i][j]!==0),0)>=16);
    if(next.length<17)return 2;
    if(next.length===alive.length)break;
    alive=next;
  }
  const U=1<<8;
  // Whenever geometry certifies the optional site is an isolate, all
  // forced unit partners are mandatory mates of each actual active
  // shortest neighbor. Candidate predicates were formed before changes.
  const iso=site.map((T,i)=>T.j===0||!possibleActive[i]);
  const known=(T)=>(T.i===8?1:0)|(T.LM===U?2:0)|(T.RM===U?4:0);
  const diamTo=(T)=>(T.i===9?1:0)|(T.LM&Dmask?2:0)|(T.RM&Dmask?4:0);
  const forcedActive=site.map(active);
  for(let i=0;i<site.length;i++)if(iso[i]){
    const V=site[i],v=known(V);
    if(!use2797)break;
    if(v&4)V.LM&=~1;if(v&2)V.RM&=~1;
    for(let j=0;j<site.length;j++)if(forcedActive[j]&&(v&~diamTo(site[j])))A[i][j]=A[j][i]=A[i][j]&~1;
  }
  alive=alive.filter(i=>site[i].LM&&site[i].RM);if(alive.length<17)return 2;
  const exterior=i=>{const T=site[i];return T.i<9&&(T.LM&lowmask)!==0&&(T.RM&lowmask)!==0&&2*H[1]*T.z[1]>X[0]*T.a[0];};
  const side=(i,j)=>site[i].sgn!==site[j].sgn;
  const outside=alive.filter(exterior);
  const extAct=i=>{const T=site[i];return !(wshort&(1<<T.i))&&(T.LM&lowmask&~wshort)!==0&&(T.RM&lowmask&~wshort)!==0;};
  const tt=Array.from({length:site.length},()=>new Uint8Array(site.length));
  const zz=Array.from({length:site.length},()=>new Uint8Array(site.length));
  for(const i of outside)for(const j of outside)if(j<i&&side(i,j)&&(A[i][j]&(Dmask|U))){
    const a=vxy[i],b=vxy[j];
    if(!spoke(i,j))continue;
    if((A[i][j]&Dmask)&&extAct(i)&&extAct(j))tt[i][j]=tt[j][i]=1;
    if(occupied&&(A[i][j]&U)&&crossY(i,j))zz[i][j]=zz[j][i]=1;
  }
  const ed=(i,j)=>tt[i][j];
  const ce=(i,j)=>zz[i][j];
  const ep=[];
  for(const i of outside)for(const j of outside)if(j<i&&ed(i,j))ep.push([i,j]);
  if(!ep.length||(hereNS&&!alive.some(i=>(site[i].LM|site[i].RM)&Dmask))){gs.ext++;return 2;}
  function seamRoles(V){
    let roles=0;
    const Ls=V.filter(i=>site[i].LM&Dmask),Rs=V.filter(i=>site[i].RM&Dmask);
    if(Ls.some(i=>Rs.some(j=>i!==j&&A[i][j]!==0)))roles|=1;
    if(Ls.concat(Rs).some(i=>V.some(j=>i!==j&&site[j].i<9&&(A[i][j]&Dmask))))roles|=2;
    return roles;
  }
  if(hereNS&&!otherNS){const z=seamRoles(alive);if(!z||angular(M,D,X,p,z)){gs.ext++;return 2;}}
  const sigLo=div(p,add(D,M))[0];
  const supportsStep=(m,n,strong)=>{
    m&=~wshort;n&=~wshort;
    for(let x=1;x<9;x++)if(m&(1<<x))for(let y=0;y<x;y++)if((n&(1<<y))&&(!strong||b[x][1]-b[y][0]>sigLo))return true;
    return false;
  };
  const flankStep=(i,j,rs,ds)=>{
    const V=site[i],W=site[j];
    if(V.i>=W.i||rs&&(b[W.i][1]-b[V.i][0]<=sigLo||V.j>=W.j))return false;
    return (A[i][j]&lowmask)!==0&&supportsStep(V.LM,W.LM,ds)&&supportsStep(V.RM,W.RM,ds);
  };
  function hasPath(V,L){
    let trials=0;
    function strong(seq,a,b){
       let opt0=[a-1,a+1].filter(j=>j>=0&&j<L),opt1=[b-1,b+1].filter(j=>j>=0&&j<L),rs=false,ds=false;
       for(const j of opt0)for(const k of opt1)if(j!==k){if(Math.abs(a-k)!==1)rs=true;if(Math.abs(b-j)!==1)ds=true;}
       return flankStep(seq[a],seq[b],rs,ds);
    }
    function ordered(seq){
      const asc=site[seq[0]].i<site[seq[2]].i;
      if(!strong(seq,asc?0:2,asc?2:0)||!strong(seq,asc?3:1,asc?1:3))return false;
      if(L===5&&(!strong(seq,asc?2:4,asc?4:2)||!strong(seq,asc?0:4,asc?4:0)))return false;
      return true;
    }
    function extend(seq){
      if(++trials>2500)return true; // inconclusive; membership has not been ruled out
      if(seq.length===L)return ordered(seq);
      if(seq.length===3){
        const a=seq[0],b=seq[2],inc=site[a].i<site[b].i;
        if(!flankStep(inc?a:b,inc?b:a,false,false))return false;
      }
      if(seq.length===4&&L===5){
        const inc=site[seq[0]].i<site[seq[2]].i;
        if(!flankStep(seq[inc?3:1],seq[inc?1:3],false,false))return false;
      }
      const v=seq.at(-1);
      return V.some(j=>!seq.includes(j)&&ed(v,j)&&seq.slice(0,-1).every(k=>(A[k][j]&lowmask&~wshort)!==0)&&
        seq.slice(1,-1).every((k,z)=>cr(vxy[v],vxy[j],vxy[seq[z]],vxy[k]))&&extend(seq.concat(j)));
    }
    return V.some(i=>extend([i]));
  }
  if(otherNS&&!hasPath(outside,both?4:5)){gs.ext++;return 2;}
  function possibleCuts(V){
    if(!occupied)return true;
    const C=[],D=[];
    for(const i of V)for(const j of V)if(i<j&&side(i,j)){
      const a=site[i].sgn>0?i:j,b=a===i?j:i;
      if(ce(i,j))C.push([a,b]);
      if(ed(i,j))D.push([a,b]);
    }
    if(!C.length||!D.length)return false;
    if(C.length*D.length>2500)return true;
    const disj=(a,b)=>a[0]!==b[0]&&a[1]!==b[1];
    const cross=(a,b)=>cr(vxy[a[0]],vxy[a[1]],vxy[b[0]],vxy[b[1]]);
    const dow=a=>[sub(vxy[a[1]][0],vxy[a[0]][0]),sub(vxy[a[1]][1],vxy[a[0]][1])];
    const det=(a,b)=>sub(mulSigned(a[0],b[1]),mulSigned(a[1],b[0]));
    for(const E of D){
      const cut=C.filter(A=>disj(A,E)&&cross(A,E));
      if(occupied===1&&cut.length)return true;
      if(occupied===2&&cut.length>=2){
        if(cut.length>50)return true;
        const ex=dow(E),u=cut.map(dow);
        for(let i=0;i<cut.length;i++)for(let j=0;j<i;j++){
          if(!disj(cut[i],cut[j])||!cross(cut[i],cut[j]))continue;
          const a=det(u[i],ex),b=det(ex,u[j]);
          if(a[0]<0&&b[0]<0||a[1]>0&&b[1]>0)return true;
        }
      }
    }
    return false;
  }
  if(!possibleCuts(outside)){gs.cut++;return 2;}
  // Original-site rank upper quota; allows all slots in this coarse phase.
  function quota(V){
   const cap=new Int16Array(9);
   cap[qi]++;cap[xi]++;cap[8]+=2;
   for(const i of V){
    const T=site[i];
    if(T.i<9)cap[T.i]++;
    cap[T.j]++;
    for(let m=T.LM&511;m;m&=m-1)cap[31-Math.clz32(m&-m)]++;
    for(let m=T.RM&511;m;m&=m-1)cap[31-Math.clz32(m&-m)]++;
   }
   for(let x=0;x<V.length;x++)for(let y=0;y<x;y++){
    for(let m=A[V[x]][V[y]]&511;m;m&=m-1)cap[31-Math.clz32(m&-m)]++;
   }
   return cap.every(x=>x>=22);
  }
  if(!quota(alive)){gs.quota++;return 2;}
  const needD=(hereNS?(both?3:4):2)+(otherNS?(both?3:4):1)+(!occupied||(both&&occupied===1)?1:0);
  const spanThreshold=sub(f,kDiv(mult(rt(kMul(3,unit)),X),2))[1];
  function hall(C){
   const f=new Int16Array(1024);
   const F=Array.from({length:21},()=>new Int16Array(9)), M=Array.from({length:21},()=>new Int16Array(9));
   const pairs=Array.from({length:21},()=>new Uint16Array(21));
   const fat=Array(9).fill(0);
   function edge(i,j,c){
    f[c]++;pairs[i][j]=pairs[j][i]=c;
    for(let k=0;k<9;k++)if(c&(1<<k)){M[i][k]++;M[j][k]++;}
    if(c!==0&&(c&(c-1))===0&&c<512){const k=31-Math.clz32(c);fat[k]++;F[i][k]++;F[j][k]++;}
   }
   for(let i=0;i<4;i++)for(let j=i+1;j<4;j++){
    const c=i===0?(j===1?1<<qi:Dmask):i===1?U:1<<xi;
    edge(i,j,c);
   }
   for(let x=0;x<C.length;x++){
    const P=site[C[x]], i=x+4;
    edge(0,i,1<<P.i);edge(1,i,1<<P.j);edge(2,i,P.LM);edge(3,i,P.RM);
    for(let j=0;j<x;j++)edge(i,j+4,A[C[x]][C[j]]);
   }
   // Supported isolate geometry and actual minimum contact degree budgets.
   const forcedD=pairs.map(row=>row.reduce((z,m)=>z+(m===512),0));
   const role=pairs.map((row,i)=>{
     if(i===0||i===2||i===3||forcedD[i]>0)return 1;
     if(i===1||(use2797&&i>=4&&site[C[i-4]].j===0)||row.every(m=>!(m&512)))return -1;
     return 0;
   });
   const yRadial=C.reduce((z,i)=>z+(site[i].j===0),0);
   if(use2797&&yRadial>(spanThreshold<S?2:3))return false;
   let tMin=0;
   for(let i=0;i<21;i++){
     const row=pairs[i];let deg=6;
     if(role[i]===1)deg=forcedD[i]>=2?1:3;
     else if(use2797&&role[i]===-1&&row.some(m=>m===U))
       deg=row.some((m,j)=>m===U&&role[j]===-1)?3:4;
     if(F[i][0]>deg)return false;
     tMin+=Math.min(deg,M[i][0]);
   }
   if(tMin<44)return false;
   const vertexFeasible=i=>M[i].some((u,k)=>u>=2&&fat[k]-F[i][k]<=20);
   for(let i=0;i<21;i++)if(!vertexFeasible(i))return false;
   function pairFeasible(i,j){
    const mask=pairs[i][j], forced=(mask&(mask-1))===0?mask:0;
    for(let k=0;k<9;k++){
      const b=1<<k;
      if(M[i][k]+M[j][k]-((mask&b)!==0)>=3&&fat[k]-F[i][k]-F[j][k]+(forced===b)<=19)return true;
    }
    return false;
   }
   for(let i=0;i<21;i++)for(let j=0;j<i;j++)if(!pairFeasible(i,j))return false;
   for(let b=1;b<1024;b*=2)for(let m=0;m<1024;m++)if(m&b)f[m]+=f[m^b];
   const count=(v)=>{let n=0;while(v){n++;v&=v-1;}return n;};
   for(let m=1;m<1024;m++){const d=22*count(m&511)+((m&512)?needD:0);if(210-f[1023^m]<d)return false;}
   return true;
  }
  // Greedy coloring of the permitted-distance graph upper-bounds clique size.
  const cc=[];
  const zdeg=site.map((_,i)=>alive.reduce((s,j)=>s+(A[i][j]!==0),0));
  alive.sort((i,j)=>zdeg[j]-zdeg[i]);
  for(const i of alive){
    let k=0;while(k<cc.length&&cc[k].some(j=>A[i][j]!==0))k++;
    if(k===cc.length)cc.push([]);cc[k].push(i);
  }
  if(cc.length<17)return 2;
  if(alive.length<=26){
    let draws=0;
    function feasible(C,F){
      if(++draws>1100)return true; // inconclusive retains box
      if(C.length+F.length<17||!quota(C.concat(F)))return false;
      if(C.length===17){
        const ex=C.filter(exterior);
        const exE=[];
        for(const i of ex)for(const j of ex)if(i<j&&ed(i,j))exE.push([i,j]);
        if(!exE.length||(hereNS&&!C.some(i=>(site[i].LM|site[i].RM)&Dmask)))return false;
        if(otherNS&&!hasPath(ex,both?4:5))return false;
        if(hereNS&&!otherNS){const z=seamRoles(C);if(!z||angular(M,D,X,p,z))return false;}
        if(!possibleCuts(ex))return false;
        return hall(C);
      }
      const rem=F.slice();
      while(C.length+rem.length>=17){
        const i=rem.pop();
        if(feasible(C.concat([i]),rem.filter(j=>A[i][j])))return true;
      }
      return false;
    }
    if(!feasible([],alive)){gs.clique++;return 2;}
  }

 }
 return 0;
}
function search(b,dep){
 md=Math.max(md,dep);if((++progress&4095)===0)console.error(JSON.stringify({progress,rn,occupied,hereNS,otherNS,shard,ret,roots,depth:md}));if(MAXVIS&&stat[0]+stat[1]+stat[2]+stat[4]>=MAXVIS){sur.push({word:e.join(""),qi,xi,b,dep,limit:true});return;} const res=check(b);stat[res]++;
 if(res)return;
 let d=0,j=-1;
 for(let i=0;i<N-1;i++){const width=b[i][1]-b[i][0]; const w=width*(i===N-2?3:i===xi?2:1);if(width>1&&w>d){d=w;j=i;}}
 if(d<=1||dep>=100){sur.push({word:e.join(""),qi,xi,b,dep});return;}
 const m=Math.floor((b[j][1]+b[j][0])/2), a=b.map(v=>v.slice());
 a[j][1]=m;b[j][0]=m;search(a,dep+1);search(b,dep+1);
}
function precheck(){
  const K=1024000,A=[K],RK=rn*K,C=Array(N-3).fill(0).concat([RK-c7*(K/100),RK,RK+86*(K/100)]);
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
    if(20*A[i]<17*RK){const k=A.filter(v=>v+A[i]>=RK+86*(K/100)).length;v=Math.min(v,k*k-1-(A[i]>=K));}
    caps.push(v);
  }
  if(caps[N]<nneed)return null;
  return {C,A,K};
}
function words(i,tot=0){
 if(i<N){for(let j=e[i-1];j<=Math.min(i,N-2);j++){e[i]=j;words(i+1,tot+i-j);}return;}
 vis++;if(tot<10)return;
 const pre=precheck();if(!pre)return;
 ret++; if((ret-1)%nshards!==shard)return; localWords++;
 const {C,A,K}=pre; 
 const b=A.map((a,i)=>[down(S*C[i],K),up(S*a,K)]);
 b[0]=clip(b[0],unit);b[N-2]=clip(b[N-2],[bandLow*S,UN*S]);b[N-1]=clip(b[N-1],[rn*S,(UN+1)*S]);
 for(qi=0;qi===0;qi++)for(xi=hereNS?1:0;xi<N-2;xi++){
   if(b[qi][0]>S||b[qi][1]<S)continue;
   const v=b.map(x=>x.slice());v[qi]=unit.slice();
   roots++;search(v,0);
 }
}
words(1);
if(sur.length) console.log(JSON.stringify(sur.slice(0,5)));
assert.equal(vis,11934);
if(!MAXVIS)assert.equal(roots+stat[0],stat.slice(1).reduce((a,b)=>a+b,0)+2*sur.length);
console.log(JSON.stringify({rn,UN,occupied,hereNS,otherNS,shard,nshards,vis,ret,localWords,roots,md,open:sur.length,use2797,gs}));
console.log("splits",stat[0]-sur.length,"bound",stat[1],"population",stat[2],"prefixes",stat[4]);
if(!MAXVIS)assert.equal(sur.length,0);
})();

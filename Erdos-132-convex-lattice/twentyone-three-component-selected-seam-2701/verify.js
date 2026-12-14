// Ten actual ranks, three diameter components; exact dyadic enclosures in units of the seam q.
// Node 20+; split 25 parts of successive coarse words; no packages required.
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
const rat=(a,b)=>{if(a[0]<0||b[0]<=0)throw "bad rat "+JSON.stringify([a,b]);return [down(safe(a[0]*S),b[1]),up(safe(a[1]*S),b[0])];};
const sq=(a)=>a[1]<=0?mult([-a[1],-a[0]],[-a[1],-a[0]]):a[0]>=0?mult(a,a):[0,mul1(Math.max(a[1],-a[0]),Math.max(a[1],-a[0]))];
const sqrtDown=(a)=>{if(a<=0)return 0;let z=a*S; if(!Number.isSafeInteger(z)) throw "sqrt arithmetic guard";let x=Math.floor(Math.sqrt(z));while(x*x>z)x--;while((x+1)*(x+1)<=z)x++;return x;};
const rt=(a)=>{if(a[1]<0)throw "bad root "+JSON.stringify(a);return [sqrtDown(a[0]),sqrtDown(a[1])+1];};
const clip=(a,b)=>[Math.max(a[0],b[0]),Math.min(a[1],b[1])];
const hit=(a,b)=>a[1]>=b[0]&&b[1]>=a[0], bad=(a)=>a[0]>a[1];
const e=Array(N).fill(0),stat=Array(5).fill(0),sur=[];let qi,xi,md=0,vis=0,ret=0,roots=0,surCount=0,window;
const rn=9, UN=18, h=3, nneed=19;
const floor86=Math.floor(86*S/100);
const avail=(b,y,k=N-1)=>{for(let i=k;i>=0;i--){if(hit(b[i],y))return true;}return false;};
function check(b){
 let M,D,H,f,X,p,DS,theta;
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
  const u=rat(rt(p),M);
  if(h===3){if(1000*u[0]>453*S)return 1;u[1]=Math.min(u[1],Math.floor(453*S/1000)+1);}
  const u2=sq(u);
  const pol=sub(add(sub(unit,kDiv(u2,3)),kDiv(sq(u2),5)),kDiv(mult(u2,sq(u2)),7));
  theta=kMul(2*h,mult(u,pol));
  const turn=add(theta,rat(X,D));
  if(turn[0]*7>22*S)return 1;
 }
 for(let i=1;i<N;i++)b[i][0]=Math.max(b[i][0],b[i-1][0]);
 for(let i=N-2;i>=0;i--)b[i][1]=Math.min(b[i][1],b[i+1][1]);
 if(b.some(bad))return 1;
 let shoulder=h===4,costOK=null;
 if(h===3){
  const arc=z=>z+kDiv(mult([z,z],sq(rat([z,z],D))),24)[0];
  const budget=Math.floor(22*D[1]/7);
  const dD=mult(p,rat(D,add(D,M))),loss=sub(M,b[N-3]);loss[0]=Math.max(0,loss[0]);
  if(bad(loss))return 1;
  const jch=add(kMul(4,p),mult(loss,add(kMul(3,M),b[N-3])));
  let floorJ=Math.min(arc(sqrtDown(jch[0])),budget);
  for(let i=0;i<N-2;i++)for(let j=i;j<N-2;j++)if(hit(mult(b[i],b[j]),p))floorJ=Math.min(floorJ,arc(b[i][0]+b[j][0]));
  floorJ=Math.max(floorJ,arc(2*sqrtDown(p[0])));
  const B=Math.min(Math.floor((22*D[1]-7*mult(D,theta)[0])/7),budget-3*floorJ);
  if(B<Math.max(arc(X[0]),2*sqrtDown(dD[0])))return 1;
  let splitTable=null;
  function canSplit(k){
   if(!k)return false;
   if(!splitTable){
     splitTable=Array(N-2).fill(false);
     for(let i=0;i<N-2;i++)for(let j=i;j<N-2;j++){
       const ang=v=>rt(sub(unit,kDiv(sq(rat(v,D)),4)));
       const t=add(mult(ang(b[i]),b[j]),mult(ang(b[j]),b[i]));
       for(let z=j+1;z<N-2;z++)if(hit(t,b[z]))splitTable[z]=true;
     }
   }
   return splitTable[k];
  }
  costOK=(i,j,extra)=>{
   const v=mult(b[i],b[j]);if(v[1]<dD[0])return false;
   const z=arc(b[i][0])+arc(b[j][0])+extra;if(z>B)return false;
   if(z+arc(b[0][0])>B&&!canSplit(i)&&!canSplit(j))return false;
   const ang=v=>rt(sub(unit,kDiv(sq(rat(v,D)),4)));
   const co=sub(mult(ang(b[i]),ang(b[j])),kDiv(rat(v,DS),4));co[0]=Math.max(0,co[0]);
   if(bad(co))return false;
   const AE=sub(DS,kMul(2,mult(v,co)));
   return AE[1]>=0&&avail(b,rt(AE),N-2);
  };
  for(let i=0;i<N-2&&!shoulder;i++)for(let j=i;j<N-2;j++)if(costOK(i,j,arc(X[0]))){shoulder=true;break;}
 }
 const mates=Math.min(2*(N-1-e[N-1]),xi+2);
 let cap=mates,ext=0,t=[];
 for(let i=1;i<=N-2;i++)for(let j=e[i];j<i;j++){
  const r=b[i],s=b[j],x=clip(sub(r,s),[0,S]),y=add(r,s);
  if(bad(x)||y[1]<S)continue;
  y[0]=Math.max(y[0],S);
  const a=kDiv(add(mult(x,y),unit),2),z=rt(kDiv(mult(sub(sq(y),unit),sub(unit,sq(x))),4));
  const v=sub(add(DS,sq(r)),kMul(2,mult(H,a))),l=sub(v,mult(X,z)),g=add(v,mult(X,z)); 
  if(l[1]<=0||g[0]>DS[1])continue;
  const l0raw=rt(l),g1raw=rt(g);
  if(!avail(b,l0raw,N-2)||!avail(b,g1raw,i===N-2?N-2:N-1))continue;
  let outer=(i>=qi&&a[1]>=S&&g[0]<=sq(M)[1]);
  if(!outer&&!hit(g,DS))continue;
  if(!shoulder&&i<N-2&&hit(g,DS)&&costOK(xi,i,0)){
   const aU=rat(r,D),nu=kDiv(sq(aU),2),eta=mult(aU,rt(sub(unit,kDiv(sq(aU),4))));
   const aa=add(mult(nu,H),kDiv(mult(X,eta),2)),zz=sub(mult(eta,H),kDiv(mult(X,nu),2));
   if(zz[1]>=0&&hit(aa,a)&&hit(zz,z)&&hit(sub(add(sq(r),unit),kMul(2,aa)),sq(s))){
     zz[0]=Math.max(zz[0],0);const ell=sub(DS,kMul(2,mult(X,zz)));
     if(ell[1]>=0&&avail(b,rt(ell),N-2))shoulder=true;
   }
  }
  let l0=l0raw,g1=g1raw;
  const dbl=avail(b,kMul(2,z));
  cap+=1+(+dbl);ext+=outer*(1+(+dbl));
  if(outer){
    let lm=0,gm=N-2;
    while(lm<N-2&&!hit(l0,b[lm]))lm++;
    while(gm>=0&&!hit(g1,b[gm]))gm--;
    if(lm>=gm)outer=false;else{
      l0=clip(l0,[b[lm][0],b[gm-1][1]]);g1=clip(g1,[b[lm+1][0],b[gm][1]]);
      if(r[0]<S)throw "radial monotonicity";
      a[0]=Math.max(a[0],S+rat(add(sub(sq(r),unit),mult(X,z)),kMul(2,H))[0]);
      if(a[0]>Math.min(a[1],r[1]))outer=false;
      else{
       z[1]=Math.min(z[1],1+sqrtDown(sq(r)[1]-sq(a)[0]));
       if(bad(z)||bad(l0)||bad(g1))outer=false;
      }
    }
  }
  t.push({i,j,a,z,dbl,outer,l0,g1});
 }
 if(!shoulder)return 1;
 if(cap<nneed||ext<2*(h-1))return 2;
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
 const lo=Array(t.length).fill(0),hi=Array(t.length).fill(0);
 function next(g,f){
  if(!(g.outer&&f.outer&&g.i>f.i&&g.j>f.j&&b[g.i][1]>b[f.i][0]+floor86))return false;
  if(g.a[1]<=f.a[0]+floor86)return false;
  if(g.l0[0]>=f.l0[1]-floor86||g.g1[0]>=f.g1[1]-floor86)return false;
  return avail(b,rt(add(sq(sub(g.a,f.a)),sq(sub(g.z,f.z)))),N-2);
 }
 for(let r=0;r<t.length;r++)for(let u=0;u<r;u++)if(next(t[r],t[u]))lo[r]=Math.max(lo[r],lo[u]+1);
 for(let r=t.length-1;r>=0;r--)for(let u=r+1;u<t.length;u++)if(next(t[u],t[r]))hi[r]=Math.max(hi[r],hi[u]+1);
 let can0=false;
 for(let l=0;l<t.length;l++)if(t[l].outer)for(let k=0;k<=l;k++)if(t[k].outer&&(l!==k||t[l].dbl)){
  if(!hit(add(sq(sub(t[l].a,t[k].a)),sq(add(t[l].z,t[k].z))),DS))continue;
  if((lo[l]>=h-2&&hi[k]>=h-2)||(hi[l]>=h-2&&lo[k]>=h-2))can0=true;
 }
 if(!can0)return 3;
 return 0;
}
function search(b,dep){
 md=Math.max(md,dep);const res=check(b);stat[res]++;
 if(res)return;
 let d=0,j=-1;
 for(let i=0;i<N-1;i++)if(b[i][1]-b[i][0]>d){d=b[i][1]-b[i][0];j=i;}
 if(d<=1||dep>=100){surCount++; if(sur.length<20)sur.push({word:e.join(""),qi,xi,b,dep});return;}
 const m=Math.floor((b[j][1]+b[j][0])/2), a=b.map(v=>v.slice());
 a[j][1]=m;b[j][0]=m;search(a,dep+1);search(b,dep+1);
}
function precheck(){
  const K=1024000, A=[K], C=Array(N-3).fill(0).concat([Math.floor((rn-1.11)*K),rn*K,Math.floor((rn+0.86)*K)]);
  for(let i=1;i<N;i++){A[i]=(i===1?Math.floor(A[i-1]*1932/1000):2*A[i-1]);if(e[i]<i)A[i]=Math.min(A[i],A[e[i]]+K);}
  for(let i=N-1;i>0;i--){C[i-1]=Math.max(C[i-1],Math.floor(C[i]/2));if(e[i]<i)C[e[i]]=Math.max(C[e[i]],C[i]-K);}
  for(let i=1;i<N;i++)C[i]=Math.max(C[i],C[i-1]);
  if(C.some((v,i)=>v>A[i]))return null;
  const caps=[0];
  for(let i=0;i<N;i++){
    let v=caps[i]+2*(i-e[i]), t=e[N-1];
    if(t<=i&&i<N-1)v=caps[i]+2*Math.max(0,t-e[i]);
    for(let j=0;j<i;j++)if(5*C[j]>=4*(rn+1)*K){
      let crossing=0;
      for(let z=j;z<=i;z++)crossing+=Math.max(0,(t<=z&&z<N-1?Math.min(t,j):j)-e[z]);
      v=Math.min(v,caps[j]+2*crossing+Math.floor((i+1-j)**2/2));
    }
    if(20*A[i]<17*rn*K){const k=A.filter(v=>v+A[i]>=(100*rn+86)*(K/100)).length;v=Math.min(v,k*k-2);}
    caps.push(v);
  }
  if(caps[N]<nneed)return null;
  return {C,A,K};
}
function words(i,tot=0){
 if(i<N){for(let j=e[i-1];j<=Math.min(i,N-2);j++){e[i]=j;words(i+1,tot+i-j);}return;}
 vis++;if(tot<10)return;
 const pre=precheck();if(!pre)return;
 const idx=ret++;if(idx<window[0]||idx>=window[1])return;
 const {C,A,K}=pre; 
 const b=A.map((a,i)=>[down(S*C[i],K),up(S*a,K)]);
 b[0][1]=Math.min(S,b[0][1]);b[N-2]=clip(b[N-2],[rn*S,UN*S]);b[N-1]=clip(b[N-1],[rn*S,(UN+1)*S]);
 for(qi=0;qi<N-2;qi++)for(xi=0;xi<N-2;xi++){
   if(b[qi][0]>S||b[qi][1]<S)continue;
   const v=b.map(x=>x.slice());v[qi]=unit.slice();
   roots++;search(v,0);
 }
}
let parts=Array.from({length:25},(_,i)=>i);
if(process.argv.length===3){
 const id=Number(process.argv[2]);
 assert(Number.isInteger(id)&&id>=0&&id<25);parts=[id];
}else assert.equal(process.argv.length,2);
for(const id of parts){
 window=[20*id,20*(id+1)];vis=ret=md=roots=surCount=0;stat.fill(0);sur.length=0;
 words(1);
 assert.equal(vis,11934);assert.equal(ret,492);
 assert.equal(roots+stat[0],stat.slice(1).reduce((a,b)=>a+b,0)+2*surCount);
 console.log("part",id,"words",vis,"retained",ret,"roots",roots,"max depth",md,"open",surCount,
             "splits",stat[0]-surCount,"bound",stat[1],"population",stat[2],"flanks",stat[3],"prefixes",stat[4]);
 if(sur.length)console.log(JSON.stringify(sur));
 assert.equal(surCount,0);
}
})();

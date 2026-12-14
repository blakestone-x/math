// Batch 2720: two-dimensional (or one-dimensional) dyadic chart for a bare P6 and at least three selected seams. Exact order 22: original population and rich-rank floor are fixed.
// Run node verify.js. Every unresolved box is reported open.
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
const LO=fd(10673*S,10000),HI=cd(1172*S,1000),UP=S/2,LEFT=fd(25*S,1000);
const pool=[];
let vt=0,md=0,open=[],os=0;
function solve(D,w,mode,selected){
 const D2=sq(D),p=sub(D2,one);
 let sx,sy;
 if(mode==="xxxy"||mode==="xxxx"){
   sx=rt(kd(sub(one,rat(one,D)),4));if(!sx) return 1;
   sy=mode==="xxxx"?sx:w;
   if(mode==="xxxy"){sy=clip(sy,I(sx[0],UP));if(bad(sy))return 1;}
 }else{
   sx=w;if(sx[0]<=0)return 0;
   const kk=rat(p,km(8,mul(D2,sx))),BB=sub(sub(one,sq(sx)),km(2,mul(kk,sx))),disc=sub(sq(BB),km(4,sq(kk)));
   const dlt=rt(disc);if(!dlt)return 1;
   const den=add(BB,dlt);
   if(den[1]<=0)return 1;
   if(den[0]<=0)return 0;
   sy=rt(rat(km(2,sq(kk)),den));if(!sy)return 1;
   sy=clip(sy,I(0,mode==="xyxx"?Math.min(UP,sx[1]):UP));
   if(bad(sy))return 1;
 }
 const angleCap=rat(one,km(2,D))[1];
 sx=clip(sx,[LEFT,angleCap]);sy=clip(sy,[Math.floor(.025*S),angleCap]);if(bad(sx)||bad(sy))return 1;
 const cx=rt(sub(one,sq(sx))),cy=rt(sub(one,sq(sy)));if(!cx||!cy)return 1;
 const h=mul(D,cx),r=rt(sub(one,mul(D2,sq(sx))));if(!r)return 1;
 const q=clip(sub(h,r),I(fd(S,13),cd(195*S,1000)));if(bad(q))return 1;
 const q2=sq(q), rotations=Array.from(mode,u=>u==="x"?[sub(one,km(2,sq(sx))),km(2,mul(sx,cx))]:[sub(one,km(2,sq(sy))),km(2,mul(sy,cy))]);
 let vec=[one,zero],P=[[zero,zero]];
 for(let i=0;i<5;i++){
   P.push(va(P[i],vmk(i%2?-1:1,vm0(D,vec))));
   if(i<4)vec=vm(vec,rotations[i]);
 }
 // The two cut-adjacent turns each exceed gamma. Total active turn <= pi-2gamma.
 const cg=rat(sub(I(3*S),D2),km(2,D));
 const cosLimit=sub(one,km(2,sq(cg)));
 if(vec[0][1]<cosLimit[0]||vec[1][1]<0)return 1;
 const centers=P.slice();
 for(const s of selected){
   const dir=vs(va(P[s-1],P[s+1]),vmk(2,P[s])),rate=rat(q,km(2,h));
   P.push(va(P[s],vm0(rate,dir)));
 }
 const lows=[q2];
 for(let i=0;i<P.length;i++)for(let j=0;j<i;j++){
  if(i<6&&i-j===1)continue;
  let alwaysLow=false;
  if(i>=6){const pivot=selected[i-6];if(j===pivot-1||j===pivot+1||j===pivot)continue;alwaysLow=true;}
  else if(i-j!==3)alwaysLow=true;
  const dd=vsq(vs(P[i],P[j]));
  if(dd[0]>S||dd[1]<q2[0])return 2;
  if(alwaysLow||dd[1]<S)lows.push([Math.max(dd[0],q2[0]),Math.min(S,dd[1])]);
 }
 lows.sort((a,b)=>a[1]-b[1]||b[0]-a[0]);
 let curr=-1,count=0;const chosen=[];
 for(const a of lows)if(a[0]>curr){count++;curr=a[1];chosen.push(a.slice());}
 if(count>8)return 3;
 if(count===8&&!extension(chosen,lows,P,selected,q,q2))return 4;
 return 0;
}
function extension(pal,lows,P,selected,q,q2){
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
 if(lens[1][0]*1000>lens[0][1]*1932)return false;
 const idx=selected[0], U=P[idx],Y=P[6], dir=vs(Y,U),inv=rat(one,q),ex=vm0(inv,dir),ey=[km(-1,ex[1]),ex[0]];
 const N=22-P.length, optional=[], unitBit=1<<8;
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
     let mm;if(k===idx)mm=1<<i;else if(k===6)mm=1<<j;else mm=maskOf(vsq(vs(W,P[k])),k<6?8:7);
     if(!mm){good=false;break;}masks.push(mm);
    }
    if(good)optional.push({i,j,sig,W,masks});
   }
 }
 if(optional.length<N)return false;
 let E=Array.from({length:optional.length},()=>new Uint16Array(optional.length));
 for(let i=0;i<optional.length;i++)for(let j=0;j<i;j++)E[i][j]=E[j][i]=maskOf(vsq(vs(optional[i].W,optional[j].W)));
 let alive=optional.map((_,i)=>i);
 // Degree core of the compatible optional positions.
 for(;;){
   const nw=alive.filter(i=>alive.reduce((s,j)=>s+(E[i][j]!==0),0)>=N-1);
   if(nw.length<N)return false;
   if(nw.length===alive.length)break;
   alive=nw;
 }
 if(!alive.some(i=>alive.some(j=>(E[i][j]&unitBit)!==0)))return false;
 const cc=[], d=i=>alive.reduce((s,j)=>s+(E[i][j]!==0),0);alive.sort((i,j)=>d(j)-d(i));
 for(const i of alive){let k=0;while(k<cc.length&&cc[k].some(j=>E[i][j]!==0))k++;if(k===cc.length)cc.push([]);cc[k].push(i);}
 if(cc.length<N)return false;
 {
  const fixed=Array(9).fill(0), grp=Array(optional.length), colorMask=Array(optional.length);
  for(let k=0;k<cc.length;k++)for(const i of cc[k])grp[i]=k;
  for(let i=0;i<P.length;i++)for(let j=0;j<i;j++){
   if(i<6&&i-j===1)continue;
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
   if(fixed[z]+fd(best.slice(0,N).reduce((a,b)=>a+b,0),2)<23)return false;
  }
 }
 return true;
}
for(const [branch,selected] of [["xyxx",[1,3,4]],["xxxy",[1,2,3]],["xxxx",[1,2,3,4]]]){
 const stat=[0,0,0,0,0];vt=md=os=0;open=[];
 function rec(D,w,dep){
  vt++;md=Math.max(md,dep);
  const r=solve(D,w,branch,selected);stat[r]++;
  if(r!==0)return;
  const d=D[1]-D[0],a0=branch==="xxxx"?0:w[1]-w[0];
  if(dep>=100||(d<=1&&a0<=1)){os++;if(open.length<8)open.push({D:D.map(fn),w:w.map(fn),dep});return;}
  const b=a0>1&&(d<=1||a0>2*d),a=b?w:D,m=fd(a[0]+a[1],2);
  if(b){rec(D,I(a[0],m),dep+1);rec(D,I(m,a[1]),dep+1);}
  else{rec(I(D[0],m),w,dep+1);rec(I(m,D[1]),w,dep+1);}
 }
 rec(I(LO,HI),I(LEFT,UP),0);
 console.log(branch,"nodes",vt,"max depth",md,"open",os,
             "splits",stat[0]-os,"angle",stat[1],"metric",stat[2],"palette",stat[3],"extensions",stat[4]);
 assert.equal(vt,stat.reduce((a,b)=>a+b,0));assert.equal(vt,2*(stat[0]-os)+1);
 if(os)console.log(JSON.stringify(open));
 assert.equal(os,0);
}
})();

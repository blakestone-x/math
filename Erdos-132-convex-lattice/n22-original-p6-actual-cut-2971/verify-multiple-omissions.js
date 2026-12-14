// Exact remaining decorated P6/cut charts with two or three omitted fan leaves. Exact order 22: original population and rich-rank floor are fixed.
// Standard Node; each unresolved terminal raises after reporting it.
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
const LO=fd(10673*S,10000),HI=cd(1172*S,1000),UP=S/2;

const ASLO=fd(32*S,1000), AHI=cd(524*S,1000);
const QLO=fd(S,13),QHI=cd(195*S,1000);
const sum=ls=>ls.reduce(add,zero);
function sinAt(a){
 const x=I(a), xx=sq(x);let y=x,t=x;
 for(let i=1;i<=5;i++){t=kd(mul(t,xx),(2*i)*(2*i+1));y=i%2?sub(y,t):add(y,t);}
 return [y[0],y[1]+1];
}
const si=z=>[sinAt(z[0])[0],sinAt(z[1])[1]];
function asinAt(a){
 if(a<=0)return [0,0];
 if(a>=sinAt(AHI)[1])return [AHI,AHI];
 const c=Math.ceil(Math.asin(a/S)*S); // guess only; both endpoints verified below
 let l=Math.min(AHI,c-1),h=Math.min(AHI,c+1);
 while(l>0&&sinAt(l)[1]>a)l--;
 while(h<AHI&&sinAt(h)[0]<a)h++;
 return [l,h];
}
function asi(z){return [asinAt(z[0])[0],asinAt(z[1])[1]];}
function phiPoint(D,a){
 const s=si(I(a)),p=sub(one,rat(one,sq(I(D))));
 if(s[0]<=0)return null;
 const k=rat(p,km(8,s)), B=sub(sub(one,sq(s)),km(2,mul(k,s))), dis=rt(sub(sq(B),km(4,sq(k))));
 if(!dis)return null;
 const den=add(B,dis);if(den[0]<=0)return null;
 const b=rt(rat(km(2,sq(k)),den));
 if(!b)return null;
 return asi(b);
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
 const {sz,sel,marks,sib,edges,group}=F, D=V[0],Tidx=V.length-1;
 const D2=sq(D),p=sub(D2,one), cap=asi(rat(one,km(2,D)))[1];
 const pad=[ASLO,Math.min(cap,AHI)];
 let q,ret;
 const shrink=(k,w)=>{V[k]=clip(V[k],w);return !bad(V[k]);};
 if(!shrink(Tidx,pad))return 1;
 for(let k=1;k<Tidx;k++)if(!shrink(k,pad))return 1;
 for(let reps=0;reps<5;reps++){
   for(const [a,b] of edges){if(!shrink(a,mend(D,V[b]))||!shrink(b,mend(D,V[a])))return 1;}
   for(const j of sel){
    const list=group[j];if(!shrink(Tidx,sum(list.map(k=>V[k]))))return 1;
    for(const k of list)if(!shrink(k,sub(V[Tidx],sum(list.filter(l=>l!==k).map(l=>V[l])))))return 1;
   }
   for(const list of group)for(const k of list)if(!shrink(k,I(ASLO,pad[1]-sum(list.filter(l=>l!==k).map(l=>V[l]))[0])))return 1;
   ret=group.map(l=>clip(sum(l.map(k=>V[k])),pad));
   if(ret.some(bad))return 1;
   if(!scale(D,sum(ret)))return 1;
   q=getQ(D,V[Tidx]);if(bad(q))return 1;
   if(sib>=0&&!shrink(sib,asi(rat(q,km(2,D)))))return 1;
 }
 const q2=sq(q);
 let vec=[one,zero],P=[[zero,zero]],extra=[],parity=[0],dia=[-1];
 for(let i=0;i<5;i++){
   P.push(va(P[i],vmk(i%2?-1:1,vm0(D,vec))));
   parity.push((i+1)%2);
   dia.push(i);
   if(i<4){
     let theta=zero;
     for(const k of group[i].slice(0,-1)){
       theta=add(theta,V[k]);
       const th=clip(theta,pad);if(bad(th))return 1;
       extra.push([va(P[i+1],vmk(i%2?1:-1,vm0(D,vm(vec,rr(th))))),i+1,i%2]);
     }
     const v=ret[i];vec=vm(vec,rr(v));
   }
 }
 const cg=rat(sub(I(3*S),D2),km(2,D)), lim=sub(one,km(2,sq(cg)));
 if(vec[0][1]<lim[0]||vec[1][1]<0)return 1;
 for(const [X,j,z]of extra){P.push(X);dia.push(j);parity.push(z);}
 const active=P.length,h=mul(D,cs(V[Tidx]));
 for(const s0 of sel){
   const s=s0+1,dir=vs(va(P[s-1],P[s+1]),vmk(2,P[s])),rate=rat(q,km(2,h));
   P.push(va(P[s],vm0(rate,dir)));dia.push(-1);
 }
 const lows=[q2];
 for(let i=0;i<P.length;i++)for(let j=0;j<i;j++){
  if(dia[i]===j)continue;
  let alwaysLow=false;
  if(i>=active){const v=sel[i-active]+1;if(j===v-1||j===v+1||j===v)continue;alwaysLow=true;}
  else if(parity[i]===parity[j]||(i===5&&j===0))alwaysLow=true;
  const val=vsq(vs(P[i],P[j]));
  if(val[0]>S||val[1]<q2[0]||(alwaysLow&&val[0]>=S))return 2;
  if(alwaysLow||val[1]<S)lows.push([Math.max(val[0],q2[0]),Math.min(S,val[1])]);
 }
 lows.sort((a,b)=>a[1]-b[1]||b[0]-a[0]);
 let prev=-1;const chosen=[];
 for(const curr of lows)if(curr[0]>prev){chosen.push(curr.slice());prev=curr[1];}
 if(chosen.length>8)return 3;
 if(chosen.length===8&&!extension(chosen,lows,P,sel.map(t=>t+1),q,q2,D,active,dia))return 4;
 return 0;
}
function extension(pal,lows,P,selected,q,q2,D,active,dia){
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
     let mm;if(k===idx)mm=1<<i;else if(k===active)mm=1<<j;else mm=maskOf(vsq(vs(W,P[k])),k<active?8:7);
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
   if(fixed[z]+fd(best.slice(0,N).reduce((a,b)=>a+b,0),2)<23)return false;
  }
 }
 return true;
}

const max=90000;
const fact13=6227020800n;
assert(1572n**13n*BigInt(S)<1000n**13n*fact13);
const sa=asi(I(S/2));
assert(sa[0]>fd(52359*S,100000)&&sa[1]<cd(52361*S,100000));
const eqA=asi(rat(one,I(6*S))),eqB=mend(I(9*S/8),eqA);
assert(!bad(clip(eqA,eqB)));
console.log("sine remainder and exact complementary-turn control pass");
const rows=[];
function configs(u,j){
 const marks=j===3||u===3?[7]:[7,3,5,6];
 for(let a=1;a<=u+1;a++)for(let b=1;b<=u+1;b++)for(let c=1;c<=u+1;c++){
  const d=4+u-a-b-c;if(d<=0)continue;
  const sz=[a,b,c,d],group=[];let v=1;
  for(const m of sz){group.push(Array.from({length:m},()=>v++));}
  for(let un=0;un<(j===4?1:4);un++){
   const sel=j===4?[0,1,2,3]:[0,1,2,3].filter(l=>l!==un);
   for(const m of marks){
    const need=u===3||j===3||m!==7, edges=[], sibs=[];
    for(let k=0;k<3;k++)if(m&(1<<k))edges.push([group[k].at(-1),group[k+1][0]]);
    if(need){
      for(let k=0;k<4;k++)for(let l=0;l<sz[k];l++)
       if((k===0||l>0)&&(k===3||l+1<sz[k]))sibs.push(group[k][l]);
    }else sibs.push(-1);
    for(const sib of sibs){
     const name=sz.join("")+":"+sel.map(t=>t+1).join("")+":"+m+":"+sib;
     const reversedM=((m&1)<<2)|(m&2)|((m&4)>>2), reversedS=sib<0?-1:5+u-sib;
     const rn=sz.slice().reverse().join("")+":"+sel.slice().reverse().map(t=>4-t).join("")+":"+reversedM+":"+reversedS;
     if(name>rn)continue;
     rows.push({sz,sel,marks:m,sib,edges,group,name,n:v+1});
    }
   }
  }
 }
}
configs(2,4);configs(3,4);configs(2,3);
assert.equal(rows.length,68);
assert.equal(new Set(rows.map(x=>x.name)).size,68);
console.log("charts",rows.length,"mode-count",rows.reduce((a,x)=>(a[x.name.split(":")[1]]=(a[x.name.split(":")[1]]||0)+1,a),{}));
for(const [i,row] of rows.entries()){
 let stats=[0,0,0,0,0],deep=0,blocked=0,examples=[],vis=0;
 function rec(V,dep){
  vis++;deep=Math.max(deep,dep);
  const r=solve(V,row);stats[r]++;
  if(r)return;
  const widths=V.map((a,i)=>(a[1]-a[0])*(i===0?2:1));
  const k=widths.indexOf(Math.max(...widths));
  if(dep>=94||vis>=max||widths[k]<=1){if(examples.length<2)examples.push(V.map(x=>x.map(fn)));blocked++;return;}
  const [l,h]=V[k],m=fd(l+h,2),L=V.slice(),R=V.slice();L[k]=I(l,m);R[k]=I(m,h);rec(L,dep+1);rec(R,dep+1);
 }
 const V=[I(LO,HI),...Array.from({length:row.n-1},()=>I(ASLO,AHI))];
 rec(V,0);
 console.log(i,row.name,"vis",vis,"deep",deep,"blocked",blocked,"counts",stats);if(blocked)console.log(JSON.stringify(examples));
 assert.equal(vis,stats.reduce((a,b)=>a+b,0));
 assert.equal(vis,2*(stats[0]-blocked)+1);
 assert.equal(blocked,0);
}
})();

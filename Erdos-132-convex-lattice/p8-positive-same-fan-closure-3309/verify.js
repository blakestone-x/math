"use strict";
function rosters(){
 const ar=k=>Array.from({length:k},(_,i)=>i), choose=(A,k)=>k===0?[[]]:A.flatMap((v,i)=>choose(A.slice(i+1),k-1).map(T=>[v,...T]));
 const N=ar(6), got=[];
 for(const affected of [...N.map(x=>[x,x]),...choose(N,2)]){
  const runs=N.map(i=>1+affected.filter(x=>x===i).length), begins=[],atoms=[];let index=0;
  for(const r of runs){begins.push(index);atoms.push(ar(r).map(_=>index++));}
  if(index!==8)throw Error("count");
  const starts=atoms.flatMap(A=>A.slice(1));
  const assignments=[];
  for(const g of ar(343)){
   const seed=[g%7,Math.floor(g/7)%7,Math.floor(g/49)],cats=[];let n=0;
   for(let i=0;i<8;i++)cats.push(i===0||starts.includes(i)?seed[n++]:(6-cats[i-1]));
   assignments.push(cats);
  }
  for(const sel of choose(N,3)){
   let ok=false;
   for(const cats of assignments){
    if(sel.some(i=>runs[i]===1?cats[atoms[i][0]]!==5:atoms[i].some(j=>cats[j]>=5)))continue;
    const ss=N.map(i=>sel.includes(i)?[1]:runs[i]===1?[Math.sign(cats[atoms[i][0]]-3)]:atoms[i].some(j=>cats[j]>=3)?[1]:[-1,0,1]);
    for(const a of ss[0])for(const b of ss[1])for(const c of ss[2])for(const d of ss[3])for(const e of ss[4])for(const f of ss[5]){
     const s=[a,b,c,d,e,f];
     if(s.slice(0,5).some((x,i)=>(x<0&&s[i+1]<=0)||(x<=0&&s[i+1]<0)))continue;
     if([0,1].some(k=>[0,2,4].every(j=>s[j+k]<=0)&&[1,3].every(j=>s[j+k]>=0)))continue;
     ok=true;
    }
   }
   if(ok)got.push([affected.map(x=>x+1),sel.map(x=>x+1)]);
  }
 }
 return got;
}
function certify() {
 const Q=1n<<44n;
 const loDiv=(a,b)=>{if(b<=0n)throw Error("bad divisor");return a>=0n?a/b:-((-a+b-1n)/b);};
 const hiDiv=(a,b)=>-loDiv(-a,b);
 const min=A=>A.reduce((a,b)=>a<b?a:b),max=A=>A.reduce((a,b)=>a>b?a:b);
 const J=(n,d=1)=>[loDiv(BigInt(n)*Q,BigInt(d)),hiDiv(BigInt(n)*Q,BigInt(d))];
 const one=J(1),zero=J(0);
 const add=(a,b)=>[a[0]+b[0],a[1]+b[1]],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
 const mul=(a,b)=>{const v=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return [loDiv(min(v),Q),hiDiv(max(v),Q)];};
 const square=a=>{const U=max([a[0]*a[0],a[1]*a[1]]),L=a[0]<=0n&&a[1]>=0n?0n:min([a[0]*a[0],a[1]*a[1]]);return[loDiv(L,Q),hiDiv(U,Q)];};
 const div=(a,b)=>{if(b[0]<=0n)return null;let terms=[];for(const A of a)for(const B of b)terms.push([loDiv(A*Q,B),hiDiv(A*Q,B)]);return [min(terms.map(x=>x[0])),max(terms.map(x=>x[1]))];};
 const isqrt=x=>{if(x<0n)throw Error("negative sqrt");if(x<2n)return x;let a=1n<<BigInt(Math.ceil(x.toString(2).length/2));while(true){const b=(a+x/a)>>1n;if(b>=a)return a;a=b;}};
 const root=a=>{if(a[1]<0n)return null;const low=max([a[0],0n]),l=isqrt(low*Q),h=isqrt(a[1]*Q);return [l,h*h===a[1]*Q?h:h+1n];};
 const complex=(re,im)=>[re,im], cv=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])],cvsub=(a,b)=>[sub(a[0],b[0]),sub(a[1],b[1])],
 cm=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))], scale=(a,b)=>[mul(a[0],b),mul(a[1],b)];
 const greatest=(x,y)=>x[0]>y[1], lesser=(x,y)=>x[1]<y[0];
 const clip=(a,b)=>{const L=max([a[0],b[0]]),H=min([a[1],b[1]]);return L>H?null:[L,H];};
 const tw=J(2),four=J(4),mmin=J(1,9);
 const counters={impossible:0,rank:0,split:0,maxDepth:0,maxRank:0};
 const initK=[J(8,9)[0],J(100,109)[1]], initS=[J(7,50)[0],J(2,5)[1]], WK=initK[1]-initK[0],WS=initS[1]-initS[0];
 function status(k,s){
  const D=div(one,k),s2=square(s),C=root(sub(one,s2));if(!C)return "impossible";
  const t2=complex(C,s),et=cm(t2,t2);
  if(greatest(et[0],mul(add(one,k),J(1,2))))return "impossible";
  let U=add(s,div(sub(one,square(k)),mul(four,s))); // sin(u+t/2) = s + (1-k^2)/(4s)
  U=clip(U,[0n,Q]);if(!U)return "impossible";
  const V=root(sub(one,square(U)));if(!V)return "impossible";
  const R=complex(V,U),eu=cm(R,complex(C,neg(s)));
  if(lesser(eu[1],zero)||lesser(eu[0],mul(add(one,k),J(1,2))))return "impossible";
  const hex=cm(t2,R); // t+u
  const W=sub(mul(mul(tw,s),add(one,mul(tw,hex[0]))),k);
  if(W[0]>0n||W[1]<0n)return "impossible";
  const T=cm(et,R), XC=T[0],XS=sub(k,T[1]);
  if(lesser(XC,zero)||lesser(XS,zero))return "impossible";
  const XN=root(add(square(XC),square(XS)));
  if(!XN||XN[0]<=0n)return "split";
  const xh=complex(div(XC,XN),div(XS,XN)),ex=cm(xh,xh);
  if(lesser(ex[0],J(1,2)))return "impossible";
  const K0=root(sub(one,square(mul(D,s))));
  if(!K0)return "impossible";
  const m=sub(mul(D,C),K0);
  if(lesser(m,mmin))return "impossible";
  const mu=mul(m,k), uh=root(mul(add(one,eu[0]),J(1,2)));
  if(!uh||uh[0]<=0n)return "split";
  const ui=div(eu[1],mul(tw,uh));
  const fan=cm(xh,complex(uh,neg(ui)))[1];
  const reqRoot=root(sub(one,square(mul(mu,J(1,2)))));
  if(!reqRoot)return "impossible";
  if(lesser(fan,mul(mu,reqRoot)))return "impossible";
  const turns=[ex,et,eu,et,eu,et],P=[complex(zero,zero)];let v=complex(one,zero);
  for(let j=0;j<7;j++){if(j)v=cm(v,turns[j-1]);P.push(cv(P.at(-1),scale(v,j%2?neg(D):D)));}
  const q=div(mu,C);if(!q)return "split";
  for(const j of [2,4,6]){const midpoint=scale(cv(P[j-1],P[j+1]),J(1,2));P.push(cv(P[j],scale(cvsub(midpoint,P[j]),q)));}
  const intervals=[];
  for(let i=0;i<P.length;i++)for(let j=i+1;j<P.length;j++){const h=cvsub(P[i],P[j]);intervals.push(add(square(h[0]),square(h[1])));}
  intervals.sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0);
  let count=0,last=-1n;
  for(const a of intervals)if(a[0]>last){last=a[1];count++;}
  counters.maxRank=Math.max(counters.maxRank,count);
  return count>=13?"rank":"split";
 }
 const work=[[initK,initS,0]],open=[];
 while(work.length){
  const [k,s,d]=work.pop();counters.maxDepth=Math.max(counters.maxDepth,d);
  const z=status(k,s);
  if(z!=="split"){counters[z]++;continue;}
  if(d>=29){open.push([k.map(String),s.map(String),d]);if(open.length>=25)break;continue;}
  counters.split++;
  if((k[1]-k[0])*WS>=(s[1]-s[0])*WK){const v=(k[0]+k[1])>>1n;work.push([[k[0],v],s,d+1],[[v,k[1]],s,d+1]);}
  else{const v=(s[0]+s[1])>>1n;work.push([k,[s[0],v],d+1],[k,[v,s[1]],d+1]);}
 }
 return {counters,open,left:work.length};
}
const Q=(n,d=1)=>[BigInt(n),BigInt(d)], add=([a,b],[c,d])=>[a*d+b*c,b*d],
 sub=([a,b],[c,d])=>[a*d-b*c,b*d], mul=([a,b],[c,d])=>[a*c,b*d],
 div=([a,b],[c,d])=>[a*d,b*c], gt=([a,b],[c,d])=>a*d>b*c;
const p=(a,n)=>n===0?Q(1):mul(a,p(a,n-1)), sq=a=>p(a,2);
const ck=(v,s)=>{if(!v)throw Error(s);};
const cosK=x=>sub(add(sub(Q(1),sq(x)),div(p(x,4),Q(12))),div(p(x,6),Q(360)));
const sinHi=x=>add(sub(x,div(p(x,3),Q(6))),div(p(x,5),Q(120)));
function smallC(c,D0,th,r){
 ck(gt(cosK(c),div(Q(1),D0)),"D cap");
 ck(gt(sub(Q(1),sq(mul(D0,sinHi(div(th,Q(2)))))),sq(r)),"near selector root");
 ck(gt(add(add(Q(1),Q(1,81)),mul(Q(2,9),r)),sq(D0)),"near selector contradiction");
}
function verify(){
 ck(gt(add(add(Q(1),Q(1,81)),Q(8,45)),sq(Q(109,100))),"D>109/100");
 ck(gt(Q(18,109),sq(Q(17,42))),"global full angle before c floor");
 ck(gt(Q(91,100),Q(1000,1099))&&gt(sub(Q(1),sq(mul(Q(1099,1000),Q(7,18)))),sq(Q(9,10))),"c floor geometry");
 ck(gt(add(add(Q(1),Q(1,81)),Q(1,5)),sq(Q(1099,1000))),"c floor contradiction");
 const K0=Q(893,10000),e0=Q(8,81),V=Q(231,100);
 ck(gt(sub(Q(9,100),div(p(Q(3,10),4),Q(12))),K0)&&gt(K0,sq(Q(149,500))),"K floor");
 ck(gt(V,sub(Q(22,7),mul(Q(14,5),Q(149,500)))),"global angular cap");
 smallC(Q(5,16),Q(55363,50000),Q(1,2),Q(9617,10000));
 smallC(Q(31,100),Q(5527,5000),Q(3,5),Q(189,200));
 ck(gt(add(add(Q(3,2),mul(Q(8),K0)),e0),V),"B,D low c");
 const Kb=Q(4843,50000),q=Q(11003,50000);
 ck(gt(sub(sq(Q(5,16)),div(p(Q(5,16),4),Q(12))),Kb)&&gt(div(Kb,Q(2)),sq(q)),"B,D high K");
 ck(gt(mul(Q(12),Kb),sq(Q(539,500))),"B,D radical");
 const high=sub(Q(355,113),mul(Q(4),add(add(q,div(p(q,3),Q(6))),mul(Q(3,40),p(q,5)))));
 ck(gt(add(Q(539,250),div(sub(Q(1),Kb),Q(9))),high),"B,D high c");
 ck(gt(sub(sq(Q(31,100)),div(p(Q(31,100),4),Q(12))),Q(19,200)),"C,E high K");
 for(const [a,b,x,y] of [[Q(21,4),Q(3,2),Q(706,1000),Q(377,1000)],[Q(15,4),Q(5,2),Q(596,1000),Q(487,1000)]]){
   ck(gt(mul(a,Q(19,200)),sq(x))&&gt(mul(b,Q(19,200)),sq(y)),"C,E radicals");
   ck(gt(add(mul(Q(2),add(x,y)),mul(Q(3,2),e0)),V),"C,E high c");
 }
 const t0=Q(3,5),v=sub(sub(t0,e0),div(K0,t0));
 ck(gt(v,Q(7,20))&&gt(Q(1,4),div(K0,sq(t0)))&&gt(sq(Q(7,20)),mul(Q(9,100),Q(5,4))),"C monotone");
 ck(gt(add(add(mul(Q(3),t0),div(mul(Q(2),K0),t0)),div(K0,v)),V),"C low c");
 ck(gt(K0,sq(Q(29,100)))&&gt(add(add(mul(Q(3),t0),div(K0,t0)),Q(58,100)),V),"E low c");
 const all=rosters(),same=all.filter(A=>A[0][0]===A[0][1]);
 const keys=same.filter(A=>A[0][0]<=3).map(A=>A[0].join("")+"/"+A[1].join("")).sort().join(",");
 ck(all.length===154&&same.length===28&&keys==="11/124,11/126,11/146,11/246,22/123,22/125,22/135,22/146,22/235,33/146,33/234,33/236,33/246,33/346","positive roster completeness");
 const z=certify(),d=z.counters;
 ck(z.open.length===0&&z.left===0&&d.impossible===611&&d.rank===209&&d.split===819&&d.maxDepth===23,"visible interval certificate");
 return "Exact angle budget checks: pass.\nPositive same-fan rosters: 28 labeled, 14 reflected.\nLast end-fan chart: 611 impossible by original constraints, 209 with at least 13 separate lengths, 819 splits, max depth 23, zero live.\n";
}
if(typeof console!=="undefined")console.log(verify().trimEnd());

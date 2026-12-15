"use strict";
function expect(q, why) { if (!q) throw new Error(why); }
// Number arithmetic is integer here; in these invocations all values are <2^53.
function radial(N, pop, Rs) {
  const K=1024000, top=N-1, unit=N-2;
  const e=Array(N).fill(0), a=Array(N).fill(0), c=Array(N).fill(0), caps=Array(N+1).fill(0);
  let words=0, qualified=0;
  const rs=Rs.map(x=>x*K), out=Rs.map(()=>0);
  for (const R of rs) expect(Number.isSafeInteger(R), "grid");
  function pre(R) {
    a[0]=K; c.fill(0);
    c[N-3]=R-119*(K/100); c[unit]=R; c[top]=R+86*(K/100);
    for (let i=1;i<=top;i++) {
      a[i]=i===1?1932*a[0]/1000:2*a[i-1];
      if(e[i]<i) a[i]=Math.min(a[i],a[e[i]]+K);
    }
    for (let i=top;i>0;i--) {
      c[i-1]=Math.max(c[i-1],Math.floor(c[i]/2));
      if(e[i]<i)c[e[i]]=Math.max(c[e[i]],c[i]-K);
    }
    for(let i=1;i<=top;i++)c[i]=Math.max(c[i],c[i-1]);
    const t=e[top];
    for(let i=0;i<=top;i++){
      if(c[i]>a[i])return false;
      let v=caps[i]+2*((t<=i&&i<top?t:i)-e[i]);
      for(let j=0;j<i;j++)if(5*c[j]>=4*(R+K)){
        let cr=0;
        for(let k=j;k<=i;k++)cr+=Math.max(0,(t<=k&&k<top?Math.min(t,j):j)-e[k]);
        v=Math.min(v,caps[j]+2*cr+Math.floor((i+1-j)**2/2));
      }
      if(20*a[i]<17*R){
        let h=0;
        for(let k=0;k<N;k++)if(a[k]+a[i]>=R+86*(K/100))h++;
        v=Math.min(v,h*h-2);
      }
      caps[i+1]=v;
    }
    return caps[N]>=pop;
  }
  function visit(i,sum){
    if(i<=top){
      for(let v=e[i-1];v<=Math.min(i,unit);v++){e[i]=v;visit(i+1,sum+i-v);}
      return;
    }
    words++;
    if(2*sum<pop)return;
    qualified++;
    for(let j=0;j<rs.length;j++)if(pre(rs[j]))out[j]++;
  }
  visit(1,0);
  return {N,pop,words,qualified,counts:out.map((n,j)=>[Rs[j],n])};
}
function hall(masks,ranks,quota) {
  const n=1<<ranks, full=n-1, nonD=(1<<(ranks-1))-1;
  const sums=Array(n).fill(0);
  for(const m of masks) {expect(Number.isInteger(m)&&m>=0&&m<n,"mask");sums[m]++;}
  for(let bit=1;bit<n;bit*=2)
    for(let x=0;x<n;x++)if(x&bit)sums[x]+=sums[x^bit];
  let singletons=true, first=null;
  for(let w=1;w<=nonD;w++){
    let k=0;for(let x=w;x;x&=x-1)k++;
    const count=masks.length-sums[full^w];
    if(count<quota*k){
      if(k===1)singletons=false;
      if(first===null)first={mask:w,count,need:quota*k};
    }
  }
  return {singletons,first};
}
// Inputs are a symmetric array of pair masks between color classes,
// and for each class an array of masks to individual fixed sites.
function selectedClassUpper(fixedMasks,anchorMasks,edges,k,W) {
  expect(k<=anchorMasks.length,"insufficient classes");
  const fixed=fixedMasks.reduce((s,m)=>s+!!(m&W),0);
  const u=edges.map((row,i)=>{
    const a=anchorMasks[i].reduce((s,m)=>s+!!(m&W),0);
    const e=row.reduce((s,m,j)=>s+(i!==j&&!!(m&W)),0);
    return 2*a+Math.min(k-1,e);
  }).sort((a,b)=>b-a);
  return fixed+Math.floor(u.slice(0,k).reduce((a,b)=>a+b,0)/2);
}
function run3183() {
  const old=radial(11,21,[6.5,26]);
  const scale=radial(12,23,[6.5,26,30,32,33,33.5]);
  expect(JSON.stringify(old)==='{"N":11,"pop":21,"words":41990,"qualified":37514,"counts":[[6.5,11873],[26,0]]}',"3103 regression");
  expect(JSON.stringify(scale)==='{"N":12,"pop":23,"words":149226,"qualified":137034,"counts":[[6.5,54125],[26,44],[30,26],[32,21],[33,5],[33.5,0]]}',"12-rank scale");
  const D=1<<11, bad=[], good=[];
  function put(ar,m,k){for(let i=0;i<k;i++)ar.push(m);}
  for(let r=2;r<=10;r++){put(bad,1<<r,26);put(good,1<<r,26);}
  put(bad,3,51);put(good,3,52);
  put(bad,D,7);put(good,D,7);
  put(bad,(1<<2)|D,8);put(good,(1<<2)|D,7);
  expect(bad.length===300&&good.length===300,"300 bins");
  const neg=hall(bad,12,26), pos=hall(good,12,26);
  expect(neg.singletons&&neg.first.mask===3&&neg.first.count===51&&neg.first.need===52&&pos.first===null,"two-rank quota");
  const N=41, K=16, maskOther=((1<<12)-1)^1;
  const ec=Array.from({length:N},(_,i)=>Array.from({length:N},(_,j)=>i===j?0:(i===0||j===0)?maskOther|1:maskOther));
  const fc=Array(36).fill(maskOther), ac=Array.from({length:N},()=>Array(9).fill(maskOther));
  const all=fc.concat(ac.flat(),ec.flatMap((row,i)=>row.slice(i+1)));
  expect(hall(all,12,26).first===null,"plain Hall star");
  const star=selectedClassUpper(fc,ac,ec,K,1);
  expect(star===15,"optional-class cap");
  return {old,scale,synthetic:{neg,pos,star}};
}
const report3183=run3183();
if(typeof console!=="undefined"&&typeof process!=="undefined") console.log(JSON.stringify(report3183));

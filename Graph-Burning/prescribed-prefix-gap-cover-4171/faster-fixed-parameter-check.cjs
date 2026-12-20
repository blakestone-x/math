"use strict";
const assert=require("node:assert/strict");

function classify(m,gs,ks) {
  m=BigInt(m); gs=gs.map(BigInt); ks=ks.map(BigInt);
  const deleted=new Set(ks), P=BigInt(gs.length+ks.length);
  if(m<0n||gs.some(g=>g<=0n)||ks.some(k=>k<1n||k>m)||deleted.size!==ks.length)throw Error("bad input");
  const W=m*m-ks.reduce((s,k)=>s+2n*k-1n,0n)-gs.reduce((s,g)=>s+g,0n);
  const H=4096n*P,L=67108864n*P*P;
  const tiny=gs.filter(g=>g<H);
  const D=tiny.reduce((s,g)=>s+g,0n), M=tiny.reduce((x,y)=>x>y?x:y,0n);
  return {m,gs,ks,deleted,P,W,L,tiny,D,M};
}
function covers(m,gs,ks) {
  const z=classify(m,gs,ks);
  if(!z.gs.length)return true;
  if(z.W<0n)return false;
  if(z.m>=z.L&&z.W>=z.P*z.P)return true;
  const full=z.m<z.L, target=full?z.gs:z.tiny;
  if(!target.length)return true;
  const cut=full?2n*z.m-1n:z.M+z.W;
  const zero=target.map(()=>0n);
  let states=new Map([[zero.join(","),zero]]);
  for(let t=1n;t<=cut;t+=2n) if(!z.deleted.has((t+1n)/2n)){
    const next=new Map(states);
    for(const v of states.values()) for(let i=0;i<v.length;i++){
      let sum=v[i]+t;
      if(full&&sum>target[i])sum=target[i];
      if(!full&&sum>target[i]+z.W)continue;
      if(sum===v[i])continue;
      const u=[...v];u[i]=sum;next.set(u.join(","),u);
    }
    states=next;
  }
  return [...states.values()].some(v=>v.every((s,i)=>s>=target[i])&&
    (full||v.reduce((x,s,i)=>x+s-target[i],0n)<=z.W));
}
function compress(m,gs,ks){
  const z=classify(m,gs,ks);
  if(!z.gs.length)return [0n,[],[]];
  if(z.W<0n)return [0n,[1n],[]];
  if(z.m<z.L)return [z.m,z.gs,z.ks];
  if(z.W>=z.P*z.P)return [0n,[],[]];
  const k=z.ks.filter(i=>2n*i-1n<=z.M+z.W);
  const E=k.reduce((s,i)=>s+2n*i-1n,0n);
  const big=z.L*z.L-E-z.D-z.W;
  assert(big>=z.L);
  assert(z.tiny.length+1<=gs.length);
  return [z.L,[...z.tiny,big],k];
}
function brute(m,g,k) {
  const odds=Array.from({length:m},(_,j)=>j+1).filter(j=>!k.includes(j)).map(j=>2*j-1);
  function f(i,r) {
    r=r.filter(Boolean);
    if(!r.length)return true;
    if(i<0||r.reduce((x,y)=>x+y,0)>odds.slice(0,i+1).reduce((x,y)=>x+y,0))return false;
    for(let v=0;v<r.length;v++){
      const t=[...r];t[v]=Math.max(0,t[v]-odds[i]);
      if(f(i-1,t))return true;
    }
    return f(i-1,r);
  }
  return f(odds.length-1,g);
}
let exact=0;
for(let m=0;m<=5;m++)for(let mask=0;mask<(1<<m);mask++){
  const holes=Array.from({length:m},(_,i)=>i+1).filter(i=>mask&(1<<(i-1)));
  function rec(g,lo,left){
    const b=brute(m,g,holes);
    assert.equal(covers(m,g,holes),b);
    assert.equal(covers(...compress(m,g,holes)),b);exact++;
    if(g.length<3)for(let x=lo;x<=left;x++)rec([...g,x],x,left-x);
  }
  rec([],1,m*m+1);
}
let huge=0,medium=0;
const m=10n**40n;
for(const h of [[],[1n],[2n,m-5n],[1n,2n,m],[2n,3n,m]]){
  const E=h.reduce((s,i)=>s+2n*i-1n,0n);
  for(let w=0n;w<=8n;w++){
    for(const tiny of [[1,1],[2],[4],[1,3,5]]){
      const D=tiny.reduce((s,g)=>s+g,0);
      const expected=brute(D+Number(w)+1,tiny,h.filter(i=>i<=BigInt(D)+w+1n).map(Number))&&
        (()=>{ const used=h.filter(i=>2n*i-1n<=BigInt(D)+w);
          function f(j,v){
            if(j>BigInt(D)+w)return v.every((s,i)=>s>=tiny[i])&&
              v.reduce((s,x,i)=>s+x-tiny[i],0)<=Number(w);
            if(f(j+2n,v)) return true;
            if(used.includes((j+1n)/2n))return false;
            return v.some((_,i)=>{const x=[...v];x[i]+=Number(j);
              return x[i]<=tiny[i]+Number(w)&&f(j+2n,x);});
          }
          return f(1n,tiny.map(()=>0));
        })();
      const g=[...tiny,100001,m*m-E-BigInt(D+100001)-w];
      assert.equal(covers(m,g,h),expected);
      assert.equal(covers(...compress(m,g,h)),expected);huge++;
    }
  }
}
for(let h=0;h<=12;h++)for(let x=4096*(h+2);x<4096*(h+2)+45;x++){
  const used=new Set(Array.from({length:h},(_,j)=>2*j+1));
  let R=x;
  if(x%2){
    let t=Math.ceil(x/8); if(!(t%2))t++;
    while(used.has(t))t+=2;
    assert(t<=x/4);used.add(t);R-=t;
  }
  let a=1;
  while(a<R-a&&(used.has(a)||used.has(R-a)))a+=2;
  assert(a<R-a);medium++;
}
console.log({exact,huge,medium});

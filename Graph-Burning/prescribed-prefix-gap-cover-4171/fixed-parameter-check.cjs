"use strict";
const assert=require("node:assert/strict");

function decide(m, g) {
  g=g.map(BigInt).sort((x,y)=>x<y?-1:x>y?1:0); m=BigInt(m);
  if(m<0n||g.some(x=>x<=0n)) throw Error("invalid instance");
  if(!g.length) return true;
  const b=BigInt(g.length), B=b*b, W=m*m-g.reduce((x,y)=>x+y,0n);
  if(W<0n) return false;
  let s=0,D=0n;
  while(s<g.length&&g[s]<10000n*(D+10n*B+1n)) D+=g[s++];
  const small=g.slice(0,s), cap=2n*m-1n;

  function dp(goals,limit,slack) {
    if(!goals.length) return true;
    const z=goals.map(()=>0n);
    let map=new Map([[z.join(","),z]]);
    for(let t=1n;t<=limit;t+=2n){
      const next=new Map(map);
      for(const v of map.values()) for(let i=0;i<v.length;i++){
        let u=v[i]+t;
        if(slack===null&&u>goals[i])u=goals[i];
        if(slack!==null&&u>goals[i]+slack)continue;
        if(u===v[i])continue;
        const w=v.slice();w[i]=u;next.set(w.join(","),w);
      }
      map=next;
    }
    return [...map.values()].some(v=>v.every((x,i)=>x>=goals[i])&&
      (slack===null||v.reduce((x,y,i)=>x+y-goals[i],0n)<=slack));
  }
  if(W>=B){
    const used=new Set();
    for(const size of small){
      let t=(size%2n)?size:size+1n;
      while(used.has(t))t+=2n;
      if(t>cap)return dp(g,cap,null);
      used.add(t);
    }
    return true;
  }
  const u=(small.at(-1)??0n)+W;
  return dp(small,cap<u?cap:u,W);
}

function brute(m,g){
  const seen=new Set();
  function visit(i,r){
    r=[...r].filter(Boolean).sort((a,b)=>a-b);
    if(!r.length)return true;
    if(!i||r.reduce((x,y)=>x+y,0)>i*i)return false;
    const key=i+"|"+r;
    if(seen.has(key))return false;
    seen.add(key);
    for(let a=0;a<r.length;a++)if(!a||r[a]!==r[a-1]){
      const v=[...r];v[a]=Math.max(0,v[a]-2*i+1);
      if(visit(i-1,v))return true;
    }
    return visit(i-1,r);
  }
  return visit(m,g);
}

function checkPacking(m,removed,bins){
  let j=m;
  const E=removed.reduce((x,y)=>x+2*y-1,0), b=bins.length;
  const L=10000*(E+9*b*b+1);
  const used=Uint8Array.from({length:m+1},()=>0);
  const r=[...bins], out=bins.map(()=>[]);
  for(const k of removed) used[k]=1;
  const fix=()=>{while(j&&used[j])j--;};
  const take=(i,k)=>{assert(k>=1&&k<=m&&!used[k]);used[k]=1;out[i].push(k);r[i]-=2*k-1;fix();};
  fix();
  let peeled=0;
  while(j>L){
    const i=r.indexOf(Math.max(...r));take(i,j);assert(r[i]>=L);peeled++;
  }
  for(let i=0;i+1<b;i++){
    while(r[i]>3*j)take(i,j);
    assert(r[i]>=j&&r[i]<=3*j);
    if(r[i]%2){
      let p=Math.ceil((j/8+1)/2);
      while(used[p])p++;
      assert(2*p-1<=j/4);take(i,p);
    }
    const s=r[i]/2+1;
    let p=Math.ceil(j/16);
    while(p<s-p&&(s-p>j||used[p]||used[s-p]))p++;
    assert(p<s-p);
    take(i,p);take(i,s-p);
  }
  for(let k=1;k<=m;k++)if(!used[k])take(b-1,k);
  assert.equal(new Set([...removed,...out.flat()]).size,m);
  out.forEach((a,i)=>assert.equal(a.reduce((x,k)=>x+2*k-1,0),bins[i]));
  return peeled;
}

let exhaustive=0, packed=0;
for(let m=0;m<=5;m++){
  function rec(g,min,left){
    assert.equal(decide(m,g),brute(m,g),JSON.stringify([m,g]));exhaustive++;
    if(g.length<4)for(let n=min;n<=left;n++)rec([...g,n],n,left-n);
  }
  rec([],1,m*m+1);
}
for(let b=2;b<=5;b++)for(const deleted of [[],[1],[2,3],[4,6,10]]){
  const E=deleted.reduce((a,j)=>a+2*j-1,0), L=10000*(E+9*b*b+1);
  const m=Math.ceil(Math.sqrt((b+2)*L+E));
  const bins=Array.from({length:b},(_,i)=>L+i*117);
  bins[b-1]+=m*m-E-bins.reduce((a,c)=>a+c,0);
  checkPacking(m,deleted,bins);packed++;
}
assert(checkPacking(400001,[1],[380001,400001**2-1-380001])>0);packed++;
const M=10n**40n;
for(const w of [0n,1n,3n,9n,10n**20n]){
  assert.equal(decide(M,[2n,M*M-2n-w]),w>=1n);
  assert.equal(decide(M,[1n,1n,M*M-2n-w]),w>=2n);
}
console.log({exhaustive,packed,huge:10});

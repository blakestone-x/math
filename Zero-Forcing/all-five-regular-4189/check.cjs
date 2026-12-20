'use strict';
const assert = require('node:assert/strict');
const qn=234n, qd=125n, M=769n;
const dn=qn*(43n*M+12000n), dd=qd*10n*M;
assert.equal(dn,10545678n); assert.equal(dd,961250n);
assert(dn*100n>1097n*dd);
assert((dn+2n*dd)*100n>1297n*dd);
assert(117n*M*dd*20000n>601n*250000n*(dn+dd));
assert(4n*(dn+dd)*qd > dd*qn*24n);
assert(27506n*1000n>769n*35750n && 233n*5n>4n*286n);
assert(1297n**601n*25n**20000n>100n**601n*27n**20000n);
assert(266n**266n*16n**16n*25n**500n<32n**32n*250n**250n*27n**500n);
for(let t=0;t<=5;t++) {
  const a=Math.max(3-t,0);
  assert(5*(3-a*(a-1)/2)>=3*t);
}
function pc(x){let a=0;while(x){x&=x-1;++a;}return a;}
function bin(n,k){if(k<0||k>n)return 0;let b=1;for(let j=1;j<=k;j++)b=b*(n-j+1)/j;return b;}
function bits(x){const l=[];for(let i=0;x;i++,x>>>=1)if(x&1)l.push(i);return l;}
function graph(n,seed) {
  const G=Array(n).fill(0);
  function add(u,v){G[u]|=1<<v;G[v]|=1<<u;}
  if(n===6){for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)add(u,v);return G;}
  for(let u=0;u<n;u++){add(u,(u+1)%n);add(u,(u+2)%n);add(u,(u+n/2)%n);}
  let x=seed;
  function gen(){x^=x<<13;x^=x>>>17;x^=x<<5;return(x>>>0)%n;}
  for(let k=0;k<140;k++){
    const a=gen(), b=gen(), c=gen(), d=gen();
    if(new Set([a,b,c,d]).size<4 || !(G[a]>>b&1) || !(G[c]>>d&1) || G[a]>>c&1 || G[b]>>d&1)continue;
    G[a]^=1<<b;G[b]^=1<<a;G[c]^=1<<d;G[d]^=1<<c;
    add(a,c);add(b,d);
  }
  return G;
}
function match(G,A,B){
  const mate=Array(G.length).fill(-1);
  function augment(b,seen){
    for(const a of bits(G[b]&A)){
      if(seen.has(a))continue;
      seen.add(a);
      if(mate[a]<0 || augment(mate[a],seen)){mate[a]=b;return true;}
    }
    return false;
  }
  for(const b of bits(B))augment(b,new Set());
  return mate.flatMap((b,a)=>b<0?[]:[[a,b]]);
}
let replays=0, cuts=0, patterns=0, shadowSeeds=0, isoCuts=0, isoPatterns=0, mixedRestores=0;
for(const n of [6,8,10,12,14]) for(let seed=1;seed<=(n===6?1:12);seed++){
  const G=graph(n,1029*seed+73), all=(1<<n)-1, N=n/2;
  assert(G.every(x=>pc(x)===5));
  let best=-1, masks=[];
  for(let B=1;B<=all;B++){
    if(pc(B)>N)continue;
    const A=all^B, e=bits(B).reduce((s,v)=>s+pc(G[v]&A),0);
    if(e>best){best=e;masks=[];}
    if(e===best)masks.push(B);
  }
  const failedByK=Array(N+1).fill(0);
  function stalled(x){
    if(x===all)return false;
    return bits(x).every(u=>pc(G[u]&(all^x))!==1);
  }
  function fails(x) {
    while(x!==all) {
      let y=x;
      for(const u of bits(x)){
        const z=G[u]&(all^x);
        if(z && !(z&(z-1)))y|=z;
      }
      if(y===x)return true;
      x=y;
    }
    return false;
  }
  for(let x=0;x<=all;x++)if(pc(x)<=N && fails(x))failedByK[pc(x)]++;
  for(let k=0;k<=N;k++)assert(failedByK[k]>=bin(n-k,k));
  replays++;
  for(const B of masks){
    const A=all^B, bp=pc(B), ap=pc(A), prs=match(G,A,B), m=prs.length;
    const y=bits(B).filter(v=>pc(G[v]&B)===2).length;
    assert(13*m>=5*bp+6*N-2*y);
    const matched=prs.reduce((S,[a,b])=>S|1<<b,0), used=prs.reduce((S,[a,b])=>S|1<<a,0);
    const idx=Object.fromEntries(prs.map(([a,b],j)=>[b,j]));
    const iso=prs.map(([a,b])=>!(G[b]&B)), J=Array(m).fill(0);
    if(iso.includes(true))isoCuts++;
    function join(p,q){assert.notEqual(p,q);J[p]|=1<<q;J[q]|=1<<p;}
    for(const a of bits(A)){
      const incident=G[a]&B;
      const design=[...bits(incident&(B^matched)),...bits(incident&matched)].slice(0,3);
      assert.equal(design.length,3);
      for(let j=0;j<3;j++)for(let h=j+1;h<3;h++)if(design[j] in idx && design[h] in idx)join(idx[design[j]],idx[design[h]]);
    }
    for(let j=0;j<m;j++){
      const [a,b]=prs[j];
      if(!iso[j]){
        const [w]=bits(G[b]&B);
        if(w in idx)join(j,idx[w]);
      }else{
        for(let h=0;h<m;h++)if(!iso[h] && G[b]>>prs[h][0]&1)join(j,h);
      }
    }
    assert(10*J.reduce((s,row)=>s+pc(row),0)/2<=60*N-48*bp+43*m);
    const fillers=bits(A^used).slice(0,N-m);
    assert.equal(fillers.length,N-m);
    for(const k of [...new Set([N-1,N])]){
      const shadows=new Set();
      for(let D=0;D<(1<<N);D++)if(pc(D)===k){
        const active=D&((1<<m)-1);
        for(let I=active;;I=(I-1)&active){
          if(bits(I).every(j=>!(J[j]&I))){
            let large=A, seed=0, toggledIsolate=false,toggledNoniso=false;
            for(const j of bits(D)){
              if(j>=m)seed|=1<<fillers[j-m];
              else{
                const[a,b]=prs[j];
                if(!(I>>j&1))seed|=1<<a;
                else{
                  seed|=1<<b;large|=1<<b;
                  if(!iso[j]){large^=1<<a;toggledNoniso=true;}else toggledIsolate=true;
                }
              }
            }
            assert.equal(seed&large,seed);
            assert.equal(pc(seed),k);
            assert(stalled(large)&&fails(seed));
            assert(!shadows.has(seed));shadows.add(seed);
            if(toggledIsolate)isoPatterns++;
            if(toggledIsolate&&toggledNoniso)mixedRestores++;
            patterns++;
          }
          if(!I)break;
        }
      }
      assert(shadows.size<=failedByK[k]);
      shadowSeeds+=shadows.size;
    }
    cuts++;
  }
}
assert(isoCuts>0 && isoPatterns>0 && mixedRestores>0);
console.log({replays,cuts,patterns,shadowSeeds,isoCuts,isoPatterns,mixedRestores});

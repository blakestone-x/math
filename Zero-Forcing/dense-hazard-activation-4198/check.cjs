'use strict';
const assert = require('node:assert/strict');
let run = 0, positive = 0, liveSets = 0, conflictCases=0;
let state = 314159265;
function r(m) { state=(Math.imul(1664525,state)+1013904223)>>>0; return (state>>>8)%m; }
for (let m=6;m<=12;m++) for(let trial=0;trial<420;trial++){
  const n=2*m, g=Array.from({length:n},()=>new Set());
  const edge=(a,b)=>{g[a].add(b);g[b].add(a);};
  for(let a=0;a<m;a++) for(let b=0;b<m;b++) if((b-a+m)%m<5 || !r(5))edge(a,m+b);
  for(let a=m;a<n;a++) for(let b=a+1;b<n;b++) if(!r(11))edge(a,b);
  const inB=Array.from({length:m},(_,b)=>[...g[m+b]].filter(x=>x>=m).map(x=>x-m));
  const L=inB.map((a,i)=>a.length===1?i:-1).filter(i=>i>=0), I=inB.map((a,i)=>a.length===0?i:-1).filter(i=>i>=0);
  const bit=(i)=>1<<i, has=(S,i)=>Boolean(S&bit(i)), nIn=(S,z)=>z.filter(i=>has(S,i)).length;
  const tr=Array.from({length:m},(_,a)=>{
    const b=[...g[a]].map(x=>x-m);
    for(let i=b.length-1;i>0;i--){const j=r(i+1); [b[i],b[j]]=[b[j],b[i]];}
    return b.slice(0,3);
  });
  for(let plant=0;plant<12;plant++){
    const R=L.reduce((s,b)=>r(2)?s|bit(b):s,0);
    if(L.some(b=>has(R,b)&&has(R,inB[b][0]))||tr.some(t=>nIn(R,t)>1))continue;
    const hazard=I.map(b=>L.filter(c=>g[m+b].has(c)));
    const Q=I.filter((b,j)=>hazard[j].length&&nIn(R,hazard[j])<2);
    let frozen=R;
    for(const b of Q)frozen|=bit(b);
    for(const t of tr)if(nIn(R,t))for(const b of t)frozen|=bit(b);
    for(const b of L)if(has(R,b))frozen|=bit(inB[b][0]);
    const live=((1<<m)-1)^frozen;
    const witness=inB.map((a,b)=>a.filter(c=>!has(R,c)).slice(0,2));
    const H=tr.filter(t=>nIn(R,t)).length;
    assert.ok(nIn(frozen,Array.from({length:m},(_,b)=>b))<=Q.length+2*nIn(R,L)+2*H);
    run++;
    for(let S=live;;S=(S-1)&live){
      if(!tr.some(t=>nIn(S,t)>1)&&!witness.some((w,b)=>has(S,b)&&nIn(S,w))){
        liveSets++;
        const switched=S|R;
        const blue=[...Array(n)].map((_,i)=>i<m?!(inB[i].length===1&&has(switched,i)):has(switched,i-m));
        assert.ok(blue.some(x=>!x));
        for(let i=0;i<n;i++) if(blue[i]) assert.notEqual([...g[i]].filter(j=>!blue[j]).length,1);
        if(I.some((b,j)=>has(S,b)&&nIn(R,hazard[j])>=2))positive++;
        if(I.some((b,j)=>has(S,b)&&nIn(R,hazard[j])>=2&&nIn(S,hazard[j])>=1))conflictCases++;
      }
      if(S===0)break;
    }
  }
}
assert.ok(positive>0 && conflictCases>0);
assert.ok(27n**9n>7500n*10n**9n);
assert.ok(923n*540n+431n*8000n<8000n*540n);
assert.ok(431n*1000n<799n*540n);
assert.ok(15000n*1000n+19n*64n*1000n<18n*64n*15000n);
assert.ok(27n**6n>380n*10n**6n);
assert.ok(240000n+168000n+58800n+13720n+2401n > 2n*240000n);
assert.ok(4192n*152n + 400000n < 18n*400n*152n);
console.log({run,liveSets,positive,conflictCases});

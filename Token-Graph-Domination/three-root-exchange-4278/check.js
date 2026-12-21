"use strict";
const assert = require("node:assert/strict");
const T=7, all=63, pop=x=>{let c=0; for(;x;x&=x-1)c++; return c;};
const sets=k=>Array.from({length:all},(_,i)=>i+1).filter(x=>pop(x)===k);
const qs=sets(4), fs=sets(5), ts=sets(3);
const frozen=qs.filter(q=>pop(q&T)<=1), changed=qs.filter(q=>pop(q&T)>=2);
const qmask=Q=>Q.reduce((m,q)=>m|(1<<qs.indexOf(q)),0);
const fmask=fs.map(f=>qmask(qs.filter(q=>(q&f)===q)));
const tmask=ts.map(t=>qmask(qs.filter(q=>(q&t)===t)));
const rp=[3,5,6], wp=[24,40,48], ws=[8,16,32];
let rng=12, tested=0;
const rand=()=>{rng=(Math.imul(rng,1664525)+1013904223)>>>0; return rng/4294967296;};
for(let trial=0;trial<128;trial++){
  let H=0;
  for(const q of qs) if(rand()<.4 && (!(trial%2)||(q&T)!==T)) H|=qmask([q]);
  for(let i=0;i<fs.length;i++) if(!(H&fmask[i])){
    const p=qs.filter(q=>(q&fs[i])===q && (!(trial%2)||(q&T)!==T));
    H|=qmask([p[Math.floor(rand()*p.length)]]);
  }
  const fixed=H&qmask(frozen), previous=ts.filter((t,i)=>!!(H&tmask[i]));
  for(let bits=0;bits<(1<<changed.length);bits++){
    let current=fixed;
    for(let j=0;j<changed.length;j++) if(bits&(1<<j)) current|=qmask([changed[j]]);
    const gs=rp.map(pair=>wp.map(x=>!!(current&qmask([pair|x]))));
    const s=ws.map(w=>!!(current&qmask([T|w])));
    const gc=gs.every((G,i)=>G.some(Boolean)||!!(fixed&qmask([(rp[i]&-rp[i])|56,(rp[i]&(rp[i]-1))|56])));
    const vc=wp.every((xy,j)=>gs.some(G=>G[j])||ws.some((w,k)=>s[k]&&(w&xy)));
    const preserve=previous.every(t=>{
      const tt=t&T, w=t&56;
      if(pop(tt)===0) return true;
      if(pop(tt)===3) return s.some(Boolean);
      if(pop(tt)===1){
        if(fixed&qmask(qs.filter(q=>(q&t)===t))) return true;
        return gs.some((G,i)=>(tt&rp[i])&&G[wp.indexOf(w)]);
      }
      return s[ws.indexOf(w)]||wp.some((xy,j)=>(w&xy)&&gs[rp.indexOf(tt)][j]);
    });
    assert.equal(gc&&vc,fmask.every(f=>Boolean(f&current)));
    assert.equal(preserve,previous.every(t=>Boolean(current&tmask[ts.indexOf(t)])));
    tested++;
  }
}
assert.equal(tested,524288);
console.log({ tested });
"use strict";
const assert=require("node:assert/strict");
function* words(m,k,w=[]) {
  if(w.length===m) {yield w.slice();return}
  for(let j=0;j<k;j++) {w.push(j);yield* words(m,k,w);w.pop()}
}
function* cuts(m,d,a=[]) {
  if(a.length===d) {yield a.slice();return}
  for(let i=a.at(-1)??0;i<=m;i++){a.push(i);yield* cuts(m,d,a);a.pop()}
}
let fixtures=0, traversals=0, visible=0, strict=0;
for(let k=1;k<=3;k++)for(let d=1;d<=2;d++)
for(const masks of words(d,(1<<k)-1))for(let m=0;m<=(k===3?5:7);m++) {
  const S=masks.map(h=>h+1), stage=Array.from({length:k},(_,j)=>j);
  const goodOut=new Map(), pin=new Map();
  let p=0;
  for(const j of stage) for(let i=0;i<d;i++) if((S[i]>>j)&1) pin.set(j*(d+1)+i,++p);
  const activeOffset=Math.ceil(p/2);
  let strictActual=0;
  for(const w of words(m,k)) {
    const cols=stage.map(j=>w.map((l,idx)=>l===j?idx+1:0).filter(Boolean));
    const good=cols.slice(1).every((g,j)=>g.length&&cols[j].length&&cols[j].at(-1)>g[0]);
    const pairs=new Map(), inverse=new Map();
    for(const a of cuts(m,d)) {
      ++traversals;
      const cs=a.map((z,i)=>{while(z>0&&!((S[i]>>w[z-1])&1))z--;return z});
      const key=cs.join(",");
      const perm=[];
      for(const j of stage) {
        let lo=0;
        for(let i=0;i<=d;i++) {
          const hi=i<d?a[i]:m;
          for(const v of cols[j])if(lo<v&&v<=hi)perm.push(v+activeOffset);
          const id=pin.get(j*(d+1)+i);if(id)perm.push(id<=activeOffset?id:m+id);
          lo=hi;
        }
      }
      const out=perm.join(",");
      if(pairs.has(key))assert.equal(pairs.get(key),out);else pairs.set(key,out);
      if(inverse.has(out))assert.equal(inverse.get(out),key);else inverse.set(out,key);
      if(good) {
        const prev=goodOut.get(out);if(prev!==undefined)assert.equal(prev,w.join(","));
        goodOut.set(out,w.join(","));
      }
    }
    for(const key of pairs.keys()) {const c=key.split(",").map(Number);if(c[0]>0&&c.every((v,i)=>i===0||v>c[i-1]))++strictActual;}
  }
  const choose=d===1?m:m*(m-1)/2;
  const pop=x=>x.toString(2).replaceAll("0","").length;
  const expected=m<d?0:choose*k**(m-d)*S.map(pop).reduce((a,b)=>a*b,1);
  assert.equal(strictActual,expected);
  ++fixtures;visible+=goodOut.size;strict+=strictActual;
}
console.log({fixtures,traversals,visible,strict});

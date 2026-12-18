// Exact integer replay of decoder under common bottom-row truncations.
// This does not enumerate large griddings or prove localization.
const assert = require("node:assert/strict");
let seed = 0x732dd67e;
function rand(n) {seed = (Math.imul(seed,1664525)+1013904223)>>>0; return seed%n;}
function shuffle(a) {for(let i=a.length-1;i>0;i--){const j=rand(i+1); [a[i],a[j]]=[a[j],a[i]];} return a;}
function gen(r,b,k,mode,gap) {
  const c=Array.from({length:2*r},()=>Array.from({length:b*r},()=>[]));
  const words=Array.from({length:b*r},()=>[]);
  const insert=Array.from({length:r-1},()=>[]);
  let y=0, bot=0;
  for(let i=0;i<2*r;i++){
    const w=[];
    for(let t=0;t<b;t++){const j=t*r+i%r; for(let q=0,N=8+rand(8);q<N;q++){w.push(j);words[j].push(i);}}
    for(const j of shuffle(w))c[i][j].push(++y);
    if(i<r-1) for(let z=0;z<k[i];z++)insert[i].push(++y);
    if(i===r-1)bot=y;
  }
  const pi=[], holds=[];
  for(let j=0;j<b*r;j++){
    if(j===gap*r)for(let i=r-2;i>=0;i--){
      const sign=Array.isArray(mode)?mode[i]:mode;
      const values=sign<0?[...insert[i]].reverse():insert[i];
      const slots=values.map(v=>{pi.push(v);return pi.length-1;});
      holds[i]=slots;
    }
    const seen=Array(2*r).fill(0);
    for(const i of shuffle(words[j])) pi.push(c[i][j][seen[i]++]);
  }
  return {pi, holds, bot};
}
function pieces(pi,h) {
  const v=pi.flatMap((x,i)=>x<=h?[[x,i]]:[]);
  const d=[];
  for(let j=1;j<v.length;j++)if(v[j-1][0]>v[j][0])d.push(j);
  return [v,d];
}
let trials=0;
for(const b of [2,3]) for(let r=2;r<=7;r++) for(let rep=0;rep<64;rep++){
  const k=Array.from({length:r-1},()=>1+rand(6)), gap=1+rand(b-1);
  const modes=Array.from({length:r-1},()=>rand(2)?1:-1);
  const {pi,holds,bot}=gen(r,b,k,modes,gap);
  for(let h=bot-7;h<=bot;h++){
    const [v,all]=pieces(pi,h);
    const d=all.filter(j=>v[j-1][0]-v[j][0]>1);
    assert.equal(d.length,b+r-2);
    for(let i=0;i<r-1;i++){
      const j=gap-1+i;
      assert.deepEqual(v.slice(d[j],d[j+1]).map(x=>x[1]),holds[r-2-i]);
    }
    trials++;
  }
}
for(const sign of [1,-1])for(let rep=0;rep<128;rep++){
  const k=1+rand(10), gap=1+rand(2);
  const {pi,holds,bot}=gen(2,3,[k],sign,gap);
  for(let h=bot-7;h<=bot;h++){
    const [v,d]=pieces(pi,h), units=d.filter(j=>v[j-1][0]-v[j][0]===1);
    assert.equal(d.length,sign<0?k+2:3);
    assert.equal(units.length,sign<0?k-1:0);
    const decoded=units.length?v.slice(units[0]-1,units.at(-1)+1):v.slice(d[gap-1],d[gap]);
    assert.deepEqual(decoded.map(x=>x[1]),holds[0]); trials++;
  }
}
console.log("Exact common-prefix descent decoder checks:",trials);

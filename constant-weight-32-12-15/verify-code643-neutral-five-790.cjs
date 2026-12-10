"use strict";
const assert=require("node:assert/strict");
const fs=require("node:fs"),crypto=require("node:crypto");
const input=fs.readFileSync(process.argv[2]||"code643.txt");
assert.equal(crypto.createHash("sha256").update(input).digest("hex"),"2965e01080a94d7f5cb8ff6e8409d2397231bc6e6e2a034eb0ba020bb4239522");
const seed=input.toString("ascii").trim().split(/\s+/).map(s => {
  assert.match(s, /^[0-9a-f]{8}$/i);
  return parseInt(s, 16) >>> 0;
});
function pc(x) {
  x -= (x >>> 1) & 0x55555555;
  x = (x & 0x33333333) + ((x >>> 2) & 0x33333333);
  return Math.imul((x + (x >>> 4)) & 0x0f0f0f0f, 0x01010101) >>> 24;
}
assert.equal(seed.length, 643);
for (let i = 0; i < seed.length; i++) {
  assert.equal(pc(seed[i]), 15);
  for (let j = 0; j < i; j++) assert(pc(seed[i] ^ seed[j]) >= 12);
}
const pivot = new Uint32Array(32), basis = [];
for (const w of seed) {
  let y = (w ^ seed[0]) >>> 0;
  while (y) {
    const p = 31 - Math.clz32(y);
    if (pivot[p]) y = (y ^ pivot[p]) >>> 0;
    else { pivot[p] = y; basis.push(y); break; }
  }
}
assert.equal(basis.length, 20);
const old = new Set(seed), candidates = [], blockers = Array(11).fill(0);
let layer = 0;
let w = seed[0];
for (let m = 0; m < 2 ** basis.length; m++) {
  if (m) w = (w ^ basis[31 - Math.clz32(m & -m)]) >>> 0;
  if (pc(w) !== 15) continue;
  layer++;
  if (old.has(w)) continue;
  const b = [];
  for (let i = 0; i < seed.length; i++) {
    if (pc(w ^ seed[i]) < 12) b.push(i);
    if (b.length > 10) break;
  }
  if (b.length <= 10) {
    candidates.push([w, b]);
    blockers[b.length]++;
  }
}
assert.equal(layer, 285139);
assert.deepEqual(blockers.slice(0,6), [0, 6, 171, 978, 4065, 10892]);
candidates.sort((a, b) => a[1].length - b[1].length || a[0] - b[0]);
const pos = Array.from({length: seed.length}, () => []);
for (let i = 0; i < candidates.length; i++) {
  for (const b of candidates[i][1]) pos[b].push(i);
}

const neutral=[], B=5, n=blockers.slice(0,6).reduce((a,b)=>a+b,0);
function collect(list,used,which){
 for(let a=0;a<list.length;a++){
  const j=list[a], [v,b]=candidates[j], u=new Set(used);
  for(const k of b)u.add(k);
  if(u.size>B)continue;
  const q=[...which,j];
  if(q.length===5){assert(u.size===5);neutral.push([q.map(i=>candidates[i][0]),[...u].sort((x,y)=>x-y)]);continue;}
  const r=[];
  for(let i=a+1;i<list.length;i++){
   const k=list[i], [w,c]=candidates[k]; if(pc(v^w)<12)continue;
   let d=0;for(const t of c)if(!u.has(t))d++;
   if(d+u.size<=B)r.push(k);
  }
  if(r.length)collect(r,u,q);
 }
}
for(let i=0;i<n;i++){
 const [v,b]=candidates[i], rem=5-b.length, later=[], common=new Map();
 for(let j=i+1;j<n&&candidates[j][1].length<=rem;j++)if(pc(v^candidates[j][0])>=12)later.push(j);
 for(const r of b)for(const j of pos[r]){
  if(j>=n)break;
  if(j>i&&candidates[j][1].length>rem)common.set(j,(common.get(j)??0)+1);
 }
 for(const [j,x] of common)if(candidates[j][1].length-x<=rem&&pc(v^candidates[j][0])>=12)later.push(j);
 collect(later,new Set(b),[i]);
}
assert.equal(neutral.length,46);
console.log(JSON.stringify({blockers,neutral:neutral.length}));
const budget=5, sum=Array(7).fill(0);
let bmax=0;
for(const [newSeed,removed] of neutral){
 const oldDeleted=new Set(removed), incoming=new Set(newSeed), D=[];
 function consider(w,b){
  const conflicts=b.filter(i=>!oldDeleted.has(i));
  for(let i=0;i<5;i++)if(pc(w^newSeed[i])<12)conflicts.push(643+i);
  if(conflicts.length<=budget)D.push([w,conflicts]);
 }
 for(const [w,b] of candidates)if(!incoming.has(w))consider(w,b);
 for(const i of removed)consider(seed[i],[]);
 bmax=Math.max(bmax,D.length);
 D.sort((a,b)=>b[1].length-a[1].length||a[0]-b[0]);
 const occupied=new Uint8Array(648), groups=new Map(), pos=Array.from({length:648},()=>[]);
 const start=Array(6).fill(D.length), hits=new Uint8Array(D.length), stack=[];
 for(let i=D.length-1;i>=0;i--)start[D[i][1].length]=i;
 for(let i=0;i<D.length;i++){
  const key=D[i][1].join(",");
  if(!groups.has(key))groups.set(key,[]);
  groups.get(key).push(i);
  for(const v of D[i][1])pos[v].push(i);
 }
 let used=0;
 function push(b){for(const i of b)if(!occupied[i]++)used++;}
 function pop(b){for(const i of b)if(!--occupied[i])used--;}
 function rec(depth){
  sum[depth]++;
  if(depth>used) {
   const keep=seed.filter((w,i)=>!oldDeleted.has(i)&&!occupied[i]).concat(newSeed.filter((w,i)=>!occupied[643+i]),stack.map(i=>D[i][0]));
   for(let i=0;i<keep.length;i++){assert.equal(pc(keep[i]),15);for(let j=0;j<i;j++)assert(pc(keep[i]^keep[j])>=12);}
   throw Error(JSON.stringify({gain:keep.length,seed:keep.map(w=>w.toString(16).padStart(8,"0"))}));
  }
  if(depth===used)sum[0]++;
 }
 function visit(list,depth){
  for(let a=0;a<list.length;a++){
   const k=list[a],[v,b]=D[k];
   push(b);assert(used<=budget);stack.push(k);rec(depth);
   const tail=[];
   for(let j=a+1;j<list.length;j++){
    const [w,c]=D[list[j]];
    let q=used;for(const d of c)if(!occupied[d])q++;
    if(q<=budget&&pc(v^w)>=12)tail.push(list[j]);
   }
   if(tail.length)visit(tail,depth+1);
   stack.pop();pop(b);
  }
 }
 for(let i=0;i<D.length;i++){
  const [v,b]=D[i], rem=budget-b.length, tail=[];
  if(!rem){
   for(let m=0;m<(1<<b.length);m++){
    const key=b.filter((_,k)=>m&(1<<k)).join(",");
    for(const j of groups.get(key)??[])if(j>i&&pc(v^D[j][0])>=12)tail.push(j);
   }
  }else{
   let cut=D.length;for(let c=0;c<=rem;c++)cut=Math.min(cut,start[c]);
   for(let j=Math.max(cut,i+1);j<D.length;j++)if(pc(v^D[j][0])>=12)tail.push(j);
   const found=[];
   for(const x of b)for(const j of pos[x]){
    if(j>=cut)break;
    if(j>i&&!hits[j]++)found.push(j);
   }
   for(const j of found){
    if(D[j][1].length-hits[j]<=rem&&pc(v^D[j][0])>=12)tail.push(j);
    hits[j]=0;
   }
  }
  push(b);stack.push(i);rec(1);visit(tail,2);stack.pop();pop(b);
 }
}
assert.deepEqual({budget,sum,bmax},{budget:5,sum:[13351,666000,8651808,6515551,572002,4902,0],bmax:15995});
console.log(JSON.stringify({budget,sum,bmax}));

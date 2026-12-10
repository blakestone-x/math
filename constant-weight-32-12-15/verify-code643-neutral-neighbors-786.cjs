"use strict";
const assert=require("node:assert/strict");
const fs=require("node:fs"), crypto=require("node:crypto");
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
const old = new Set(seed), candidates = [], blockers = Array(8).fill(0);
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
    if (b.length > 7) break;
  }
  if (b.length <= 7) {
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
let nonempty=0,totalC=0,bmax=0,totalPairs=0,totalTriple=0,found=null;
for(const [added,removed] of neutral){
 const r=new Set(removed), z=new Set(added), D=[];
 function blockersToNeighbor(w,B){
  const a=B.filter(i=>!r.has(i));
  if(a.length>2)return;
  for(let i=0;i<5;i++)if(pc(w^added[i])<12){a.push(643+i);if(a.length>2)return;}
  D.push([w,a]);
 }
 for(const [w,b] of candidates)if(!z.has(w))blockersToNeighbor(w,b);
 // The removed baseline words also become eligible, with no baseline blockers.
 for(const i of removed)blockersToNeighbor(seed[i],[]);
 totalC+=D.length;bmax=Math.max(bmax,D.length);if(D.length)nonempty++;
 function check(list,used,addedNow){
  for(let a=0;a<list.length;a++){
   const [v,b]=D[list[a]], u=new Set(used);
   for(const x of b)u.add(x);if(u.size>2)continue;
   const q=[...addedNow,v];
   if(q.length===2)totalPairs++;
   if(q.length===3)totalTriple++;
   if(q.length>u.size){
    found={newWords:q,delete:[...u],earlierAdded:added,earlierRemoved:removed};return;
   }
   if(q.length===3)continue;
   const nxt=[];for(let j=a+1;j<list.length;j++)if(pc(v^D[list[j]][0])>=12)nxt.push(list[j]);
   if(nxt.length)check(nxt,u,q);
   if(found)return;
  }
 }
 check(Array.from({length:D.length},(_,i)=>i),new Set(),[]);
 if(found)break;
}
assert.deepEqual({nonempty,totalC,bmax,totalPairs,totalTriple,found},{nonempty:46,totalC:7386,bmax:195,totalPairs:1249,totalTriple:0,found:null});
console.log(JSON.stringify({nonempty,totalC,bmax,totalPairs,totalTriple,found}));
if(found){
 const {newWords,delete:del,earlierAdded,earlierRemoved}=found;
 const gone=new Set(earlierRemoved),last=new Set(del),ans=seed.filter((x,i)=>!gone.has(i)&&!last.has(i));
 earlierAdded.forEach((v,i)=>{if(!last.has(643+i))ans.push(v);});
 ans.push(...newWords);
 for(let i=0;i<ans.length;i++){assert.equal(pc(ans[i]),15);for(let j=0;j<i;j++)assert(pc(ans[i]^ans[j])>=12);}
 console.log("verified size "+ans.length);
}
